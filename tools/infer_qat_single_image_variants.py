#!/usr/bin/env python3
from __future__ import annotations

import argparse
import csv
import json
import math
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


def read_rgb(path: Path) -> np.ndarray:
    try:
        import cv2

        bgr = cv2.imread(str(path), cv2.IMREAD_COLOR)
        if bgr is None:
            raise FileNotFoundError(path)
        return cv2.cvtColor(bgr, cv2.COLOR_BGR2RGB)
    except ImportError:
        from PIL import Image

        return np.asarray(Image.open(path).convert("RGB"))


def rgb_to_y_u8(rgb: np.ndarray) -> np.ndarray:
    y = (
        0.299 * rgb[..., 0].astype(np.float32)
        + 0.587 * rgb[..., 1].astype(np.float32)
        + 0.114 * rgb[..., 2].astype(np.float32)
    )
    return np.rint(y).clip(0, 255).astype(np.uint8)


def save_y_png(path: Path, y: np.ndarray) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    yy = np.asarray(y)
    if yy.ndim == 4:
        yy = yy[0, 0]
    if yy.ndim == 3:
        yy = yy[0]
    yy = np.rint(yy).clip(0, 255).astype(np.uint8)
    try:
        import cv2

        cv2.imwrite(str(path), yy)
    except ImportError:
        from PIL import Image

        Image.fromarray(yy, mode="L").save(path)


def load_hr_y(path: Path | None, shape: tuple[int, int]) -> np.ndarray | None:
    if path is None or not path.exists():
        return None
    if path.suffix == ".bin":
        raw = np.fromfile(path, dtype=np.uint8)
        expected = shape[0] * shape[1]
        if raw.size < expected:
            raise ValueError(f"{path} has {raw.size} bytes, expected at least {expected}")
        return raw[:expected].reshape(shape)
    if path.suffix == ".npy":
        arr = np.load(path)
        return np.asarray(arr).reshape(shape).astype(np.uint8)
    return rgb_to_y_u8(read_rgb(path))


def make_ort_session(path: Path) -> ort.InferenceSession:
    opts = ort.SessionOptions()
    opts.graph_optimization_level = ort.GraphOptimizationLevel.ORT_DISABLE_ALL
    return ort.InferenceSession(str(path), sess_options=opts, providers=["CPUExecutionProvider"])


def run_onnx(path: Path, x_u8: np.ndarray) -> np.ndarray:
    sess = make_ort_session(path)
    inp = sess.get_inputs()[0]
    out_name = sess.get_outputs()[0].name
    x = np.ascontiguousarray(x_u8)
    if "float" in inp.type:
        x = x.astype(np.float32)
    else:
        x = x.astype(np.uint8)
    return sess.run([out_name], {inp.name: x})[0]


@torch.no_grad()
def run_pth_backend(args: argparse.Namespace, x_u8: np.ndarray) -> np.ndarray:
    torch.backends.mkldnn.enabled = False
    device = torch.device(args.device)
    model, _ = load_qat_model(
        args.checkpoint,
        args.teacher,
        device,
        float_final_conv=None,
        quantize_mask=None,
        leaky_keep_input_scale=None,
        backend_qat=True,
        backend_scale_bindings=True,
        backend_output_uint8=True,
    )
    model.eval()
    y = model(torch.from_numpy(x_u8.astype(np.float32)).to(device))
    return y.detach().cpu().numpy()


def to_u8_image(arr: np.ndarray) -> np.ndarray:
    yy = np.asarray(arr)
    if yy.ndim == 4:
        yy = yy[0, 0]
    elif yy.ndim == 3:
        yy = yy[0]
    return np.rint(yy).clip(0, 255).astype(np.uint8)


def psnr(a: np.ndarray, b: np.ndarray) -> float:
    diff = a.astype(np.float64) - b.astype(np.float64)
    mse = float(np.mean(diff * diff))
    if mse <= 1.0e-12:
        return 99.0
    return 20.0 * math.log10(255.0 / math.sqrt(mse))


def compare(a: np.ndarray, b: np.ndarray) -> dict[str, float]:
    aa = to_u8_image(a).astype(np.float32)
    bb = to_u8_image(b).astype(np.float32)
    h = min(aa.shape[0], bb.shape[0])
    w = min(aa.shape[1], bb.shape[1])
    aa = aa[:h, :w]
    bb = bb[:h, :w]
    diff = aa - bb
    ad = np.abs(diff)
    return {
        "mae": float(ad.mean()),
        "rmse": float(np.sqrt(np.mean(diff * diff))),
        "max_abs": float(ad.max()),
        "p95_abs": float(np.percentile(ad, 95.0)),
        "p99_abs": float(np.percentile(ad, 99.0)),
        "exact_rate": float(np.mean(ad == 0.0)),
        "within1_rate": float(np.mean(ad <= 1.0)),
        "psnr_db": psnr(aa, bb),
    }


def write_metrics(rows: list[dict[str, object]], path: Path) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        writer.writeheader()
        writer.writerows(rows)


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Run one image through QAT PTH backend-QAT and relay-first ONNX.")
    parser.add_argument("--image", type=Path, default=QAT_ROOT / "inputs/akiyo_cif_240x160_frame0_rgb.png")
    parser.add_argument("--hr-y", type=Path, default=QAT_ROOT.parent / "RLFNx4_yint_nox255/akiyo_cif_960x640_raw_20f_frame0_y_u8.bin")
    parser.add_argument("--checkpoint", type=Path, required=True)
    parser.add_argument("--teacher", type=Path, default=Path("/mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth"))
    parser.add_argument("--relay-first-onnx", type=Path, required=True)
    parser.add_argument("--out-dir", type=Path, required=True)
    parser.add_argument("--device", default="cpu")
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    args.out_dir.mkdir(parents=True, exist_ok=True)

    lr_y = rgb_to_y_u8(read_rgb(args.image))
    x_u8 = lr_y[None, None, :, :]
    expected_hr_shape = (lr_y.shape[0] * 4, lr_y.shape[1] * 4)

    outputs = {
        "pth_backend_qat": run_pth_backend(args, x_u8),
        "relay_first": run_onnx(args.relay_first_onnx, x_u8),
    }
    hr_y = load_hr_y(args.hr_y, expected_hr_shape)

    save_y_png(args.out_dir / "input_y.png", lr_y)
    np.save(args.out_dir / "input_y_1x1x160x240_uint8.npy", x_u8.astype(np.uint8))
    for name, value in outputs.items():
        yy = to_u8_image(value)
        save_y_png(args.out_dir / f"{name}_sr_y.png", yy)
        np.save(args.out_dir / f"{name}_sr_y.npy", yy)
    if hr_y is not None:
        save_y_png(args.out_dir / "hr_reference_y.png", hr_y)

    pair_rows: list[dict[str, object]] = []
    names = list(outputs)
    for i, lhs in enumerate(names):
        for rhs in names[i + 1 :]:
            row = {"lhs": lhs, "rhs": rhs, **compare(outputs[lhs], outputs[rhs])}
            pair_rows.append(row)
    write_metrics(pair_rows, args.out_dir / "pairwise_metrics.csv")

    ref_rows: list[dict[str, object]] = []
    if hr_y is not None:
        for name, value in outputs.items():
            ref_rows.append({"name": name, **compare(value, hr_y)})
        write_metrics(ref_rows, args.out_dir / "hr_reference_metrics.csv")

    summary = {
        "image": str(args.image),
        "hr_y": str(args.hr_y) if args.hr_y and args.hr_y.exists() else "",
        "checkpoint": str(args.checkpoint),
        "relay_first_onnx": str(args.relay_first_onnx),
        "input_shape": list(x_u8.shape),
        "output_shape": list(to_u8_image(outputs["relay_first"]).shape),
        "pairwise_metrics": pair_rows,
        "hr_reference_metrics": ref_rows,
    }
    (args.out_dir / "summary.json").write_text(json.dumps(summary, indent=2), encoding="utf-8")
    print(f"wrote {args.out_dir}")
    for row in pair_rows:
        print(
            "{lhs} vs {rhs}: rmse={rmse:.6f} max={max_abs:.0f} exact={exact_rate:.4%} psnr={psnr_db:.4f}".format(
                **row
            )
        )


if __name__ == "__main__":
    main()
