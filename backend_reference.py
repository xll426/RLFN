from __future__ import annotations

import json
import sys
from dataclasses import dataclass
from pathlib import Path
from typing import Any

import numpy as np
import onnxruntime as ort
import torch

THIS_DIR = Path(__file__).resolve().parent
MAKE_RELAY_DIR = THIS_DIR / "make_relay"
if str(MAKE_RELAY_DIR) not in sys.path:
    sys.path.insert(0, str(MAKE_RELAY_DIR))

from backend_spec_replay import (  # noqa: E402
    DEFAULT_INPUT,
    DEFAULT_PARAMS_JSON,
    DEFAULT_PARAMS_NPZ,
    DEFAULT_SCALES,
    TorchRelayFirstReference,
    load_backend_input,
)
from rlfn_x4_build_relay_qat import load_layers  # noqa: E402


DEFAULT_RELAY_FIRST_ONNX = THIS_DIR / "onnx_relay_first/rlfn_x4_qat_v2_qdq_relay_first.onnx"
DEFAULT_RELAY_FIRST_REPORT = THIS_DIR / "onnx_relay_first/rlfn_x4_qat_v2_qdq_relay_first.report.json"
DEFAULT_DEBUG_ONNX = THIS_DIR / "analysis/backend_relay_first/relay_first_reference.onnx"
DEFAULT_DEBUG_REPORT = THIS_DIR / "analysis/backend_relay_first/relay_first_reference_report.json"


@dataclass
class BackendReferenceBundle:
    model: TorchRelayFirstReference
    return_keys: list[str]
    params_json: Path
    params_npz: Path
    scales: Path
    clip_min: int
    height: int
    width: int


def compare_arrays(a: np.ndarray, b: np.ndarray) -> dict[str, Any]:
    aa = np.asarray(a)
    bb = np.asarray(b)
    shape_a = list(aa.shape)
    shape_b = list(bb.shape)
    if aa.shape != bb.shape:
        slices = tuple(slice(0, min(aa.shape[i], bb.shape[i])) for i in range(min(aa.ndim, bb.ndim)))
        aa = aa[slices]
        bb = bb[slices]
    af = aa.astype(np.float32)
    bf = bb.astype(np.float32)
    diff = af - bf
    ad = np.abs(diff)
    if ad.size == 0:
        max_abs = mean_abs = rmse = p99_abs = 0.0
        exact_rate = round_exact_rate = 0.0
    else:
        max_abs = float(ad.max())
        mean_abs = float(ad.mean())
        rmse = float(np.sqrt(np.mean(diff * diff)))
        p99_abs = float(np.percentile(ad, 99.0))
        exact_rate = float(np.mean(aa == bb))
        round_exact_rate = float(np.mean(np.rint(af) == np.rint(bf)))
    denom = float(np.linalg.norm(af.reshape(-1).astype(np.float64)) * np.linalg.norm(bf.reshape(-1).astype(np.float64)))
    cosine = float(np.dot(af.reshape(-1).astype(np.float64), bf.reshape(-1).astype(np.float64)) / denom) if denom else 0.0
    return {
        "shape_a": shape_a,
        "shape_b": shape_b,
        "numel": int(ad.size),
        "max_abs": max_abs,
        "mean_abs": mean_abs,
        "rmse": rmse,
        "p99_abs": p99_abs,
        "exact_rate": exact_rate,
        "round_exact_rate": round_exact_rate,
        "cosine_similarity": cosine,
    }


def mismatch_percent(a: np.ndarray, b: np.ndarray) -> float:
    aa = np.asarray(a)
    bb = np.asarray(b)
    if aa.shape != bb.shape:
        slices = tuple(slice(0, min(aa.shape[i], bb.shape[i])) for i in range(min(aa.ndim, bb.ndim)))
        aa = aa[slices]
        bb = bb[slices]
    if aa.size == 0:
        return 0.0
    return float(np.mean(aa != bb) * 100.0)


def load_debug_output_map(report_path: Path) -> dict[str, str]:
    if not report_path.exists():
        return {}
    report = json.loads(report_path.read_text(encoding="utf-8"))
    debug_map = report.get("debug_output_map", {})
    return debug_map if isinstance(debug_map, dict) else {}


def build_backend_reference(
    *,
    params_json: Path = DEFAULT_PARAMS_JSON,
    params_npz: Path = DEFAULT_PARAMS_NPZ,
    scales_path: Path = DEFAULT_SCALES,
    height: int = 160,
    width: int = 240,
    clip_min: int = -127,
    return_keys: list[str] | None = None,
) -> BackendReferenceBundle:
    layers = load_layers(params_json)
    arrays = np.load(params_npz)
    scales = json.loads(scales_path.read_text(encoding="utf-8"))
    keys = list(return_keys or [])
    model = TorchRelayFirstReference(
        layers,
        arrays,
        scales,
        height=height,
        width=width,
        clip_min=clip_min,
        return_keys=keys,
        esa_fp16=True,
    ).eval()
    return BackendReferenceBundle(
        model=model,
        return_keys=keys,
        params_json=params_json,
        params_npz=params_npz,
        scales=scales_path,
        clip_min=clip_min,
        height=height,
        width=width,
    )


@torch.no_grad()
def run_backend_reference(bundle: BackendReferenceBundle, x_u8: np.ndarray | torch.Tensor) -> dict[str, np.ndarray]:
    if isinstance(x_u8, np.ndarray):
        x_tensor = torch.from_numpy(x_u8)
    else:
        x_tensor = x_u8
    outputs = bundle.model(x_tensor)
    if isinstance(outputs, torch.Tensor):
        output_list = [outputs]
    else:
        output_list = list(outputs)
    names = ["output_uint8", *bundle.return_keys]
    return {
        name: value.detach().cpu().numpy()
        for name, value in zip(names, output_list)
    }


def run_onnx_outputs(path: Path, x: np.ndarray) -> dict[str, np.ndarray]:
    opts = ort.SessionOptions()
    opts.graph_optimization_level = ort.GraphOptimizationLevel.ORT_DISABLE_ALL
    sess = ort.InferenceSession(str(path), sess_options=opts, providers=["CPUExecutionProvider"])
    input_name = sess.get_inputs()[0].name
    output_names = [item.name for item in sess.get_outputs()]
    outputs = sess.run(output_names, {input_name: x})
    return dict(zip(output_names, outputs))


def load_default_input(path: Path = DEFAULT_INPUT, *, height: int = 160, width: int = 240) -> np.ndarray:
    return load_backend_input(path, height, width)
