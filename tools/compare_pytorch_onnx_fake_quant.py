#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

import numpy as np
import onnxruntime as ort
import torch

THIS_DIR = Path(__file__).resolve().parent
QAT_ROOT = THIS_DIR.parent
if str(QAT_ROOT) not in sys.path:
    sys.path.insert(0, str(QAT_ROOT))

from export_rlfn_qdq import load_qat_model  # noqa: E402


DEFAULT_INPUT = QAT_ROOT.parent / "RLFNx4_yint_nox255/outputs_exp03_block6_tail_island_300/nnp310/result/0_input_uint8_1x1x160x240.npy"
DEFAULT_CHECKPOINT = Path("/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_V2_Y_LEAKY_KEEP/best.pth")
DEFAULT_TEACHER = Path("/mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth")
DEFAULT_ONNX = QAT_ROOT / "onnx_leaky_keep/rlfn_x4_qat_v2_qdq.onnx"
DEFAULT_META = QAT_ROOT / "onnx_leaky_keep/rlfn_x4_qat_v2_export_meta.json"


def load_input(path: Path, height: int, width: int) -> np.ndarray:
    if path.suffix == ".npy":
        arr = np.load(path)
    else:
        raw = np.fromfile(path, dtype=np.uint8)
        arr = raw[: height * width].reshape(1, 1, height, width)
    arr = np.asarray(arr, dtype=np.float32)
    if arr.shape == (height, width):
        arr = arr.reshape(1, 1, height, width)
    if arr.ndim == 3:
        arr = arr.reshape(1, *arr.shape)
    if arr.shape[-2:] != (height, width):
        raise ValueError(f"input shape {arr.shape} does not match height={height} width={width}")
    return arr


def crop_like(a: np.ndarray, b: np.ndarray) -> tuple[np.ndarray, np.ndarray]:
    if a.shape == b.shape:
        return a, b
    ndim = min(a.ndim, b.ndim)
    slices = tuple(slice(0, min(a.shape[i], b.shape[i])) for i in range(ndim))
    return a[slices], b[slices]


def metrics(a: np.ndarray, b: np.ndarray) -> dict[str, float]:
    aa, bb = crop_like(a.astype(np.float32), b.astype(np.float32))
    diff = aa - bb
    ad = np.abs(diff)
    aa64 = aa.reshape(-1).astype(np.float64)
    bb64 = bb.reshape(-1).astype(np.float64)
    denom = np.linalg.norm(aa64) * np.linalg.norm(bb64)
    mse = float(np.mean(diff * diff))
    rmse = float(np.sqrt(mse))
    return {
        "max_abs": float(ad.max()),
        "mean_abs": float(ad.mean()),
        "rmse": rmse,
        "mean_signed": float(diff.mean()),
        "p95_abs": float(np.percentile(ad, 95.0)),
        "p99_abs": float(np.percentile(ad, 99.0)),
        "cosine_similarity": float(np.dot(aa64, bb64) / denom) if denom else 0.0,
        "exact_rate_after_round": float(np.mean(np.rint(aa) == np.rint(bb))),
        "within1_rate_after_round": float(np.mean(np.abs(np.rint(aa) - np.rint(bb)) <= 1.0)),
    }


def load_meta(path: Path) -> dict:
    if path.exists():
        return json.loads(path.read_text(encoding="utf-8"))
    return {}


def run_onnx(path: Path, x: np.ndarray) -> np.ndarray:
    opts = ort.SessionOptions()
    opts.graph_optimization_level = ort.GraphOptimizationLevel.ORT_DISABLE_ALL
    sess = ort.InferenceSession(str(path), sess_options=opts, providers=["CPUExecutionProvider"])
    input_name = sess.get_inputs()[0].name
    return sess.run(None, {input_name: x})[0]


@torch.no_grad()
def run_pytorch(args: argparse.Namespace, meta: dict, x: np.ndarray) -> np.ndarray:
    torch.backends.mkldnn.enabled = False
    model, _ = load_qat_model(
        args.checkpoint,
        args.teacher,
        torch.device("cpu"),
        float_final_conv=meta.get("float_final_conv"),
        quantize_mask=meta.get("quantize_mask"),
        leaky_keep_input_scale=meta.get("leaky_keep_input_scale"),
    )
    y = model(torch.from_numpy(x))
    return y.detach().cpu().numpy()


def parse_args() -> argparse.Namespace:
    p = argparse.ArgumentParser(description="Compare PyTorch fake-quant RLFN QAT output with exported ONNX QDQ output.")
    p.add_argument("--checkpoint", type=Path, default=DEFAULT_CHECKPOINT)
    p.add_argument("--teacher", type=Path, default=DEFAULT_TEACHER)
    p.add_argument("--onnx", type=Path, default=DEFAULT_ONNX)
    p.add_argument("--meta", type=Path, default=DEFAULT_META)
    p.add_argument("--input", type=Path, default=DEFAULT_INPUT)
    p.add_argument("--height", type=int, default=160)
    p.add_argument("--width", type=int, default=240)
    p.add_argument("--out-json", type=Path, default=QAT_ROOT / "analysis/pytorch_onnx_fake_quant_compare.json")
    p.add_argument("--save-outputs", action="store_true")
    return p.parse_args()


def main() -> None:
    args = parse_args()
    meta = load_meta(args.meta)
    x = load_input(args.input, args.height, args.width)
    pt = run_pytorch(args, meta, x)
    ox = run_onnx(args.onnx, x)
    report = {
        "checkpoint": str(args.checkpoint),
        "onnx": str(args.onnx),
        "input": str(args.input),
        "input_shape": list(x.shape),
        "pytorch_shape": list(pt.shape),
        "onnx_shape": list(ox.shape),
        "execution": {
            "pytorch_mkldnn_enabled": False,
            "onnxruntime_graph_optimization": "ORT_DISABLE_ALL",
            "providers": ["CPUExecutionProvider"],
        },
        "metrics_pytorch_minus_onnx": metrics(pt, ox),
    }
    args.out_json.parent.mkdir(parents=True, exist_ok=True)
    args.out_json.write_text(json.dumps(report, indent=2), encoding="utf-8")
    if args.save_outputs:
        np.save(args.out_json.with_suffix(".pytorch.npy"), pt)
        np.save(args.out_json.with_suffix(".onnx.npy"), ox)
    m = report["metrics_pytorch_minus_onnx"]
    print(
        "rmse={rmse:.8f} max={max_abs:.8f} p99={p99_abs:.8f} cosine={cosine_similarity:.10f} round_exact={exact_rate_after_round:.4%}".format(
            **m
        )
    )
    print(f"wrote {args.out_json}")


if __name__ == "__main__":
    main()
