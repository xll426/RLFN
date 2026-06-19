from __future__ import annotations

import json
import math
from dataclasses import dataclass
from pathlib import Path
from typing import Any

import numpy as np


DEFAULT_ARTIFACT_DIR = (
    Path(__file__).resolve().parents[1]
    / "ptq_artifact_replay_handoff"
    / "artifacts"
    / "pure_int_percentile_0p9999"
)


@dataclass(frozen=True)
class TyAssistArtifact:
    """Paths for one TyAssist quantization case.

    The graph metadata lives in `quantized.json`, while the visual
    Relay-ONNX file carries the concrete tensors used by the current replay:
    int8 weights, int32 biases, int16/int32 requant constants, and float16
    scales.  Keeping these paths together makes experiments reproducible and
    avoids silently mixing tensors from another quant run.
    """

    artifact_dir: Path = DEFAULT_ARTIFACT_DIR

    @property
    def quantized_json(self) -> Path:
        return self.artifact_dir / "quantized.json"

    @property
    def scale_record_json(self) -> Path:
        return self.artifact_dir / "scale_record.json"

    @property
    def quantized_onnx(self) -> Path:
        return self.artifact_dir / "quantized.onnx"

    @property
    def default_input_npy(self) -> Path:
        return self.artifact_dir / "0_input_uint8_1x1x160x240.npy"

    @property
    def fixed_output_npy(self) -> Path:
        return self.artifact_dir / "tvm_fixed_out_0.npy"

    def validate(self) -> None:
        missing = [
            path
            for path in (
                self.quantized_json,
                self.scale_record_json,
                self.quantized_onnx,
                self.default_input_npy,
                self.fixed_output_npy,
            )
            if not path.exists()
        ]
        if missing:
            raise FileNotFoundError("missing TyAssist artifact files: " + ", ".join(str(p) for p in missing))

    def load_input(self, input_npy: Path | None = None) -> np.ndarray:
        path = input_npy or self.default_input_npy
        return np.load(path).astype(np.uint8, copy=False)

    def load_fixed_output(self, reference_npy: Path | None = None) -> np.ndarray:
        path = reference_npy or self.fixed_output_npy
        return np.load(path).astype(np.uint8, copy=False)

    def load_quantized_json_header(self) -> dict[str, Any]:
        """Read a small, human-checkable summary from TyAssist quantized.json.

        TyAssist stores this file as a JSON string containing TVM Relay JSON.
        The heavy graph is not parsed during normal training because all
        executable constants are already embedded in `quantized.onnx`.
        """

        raw = json.loads(self.quantized_json.read_text(encoding="utf-8"))
        graph = json.loads(raw) if isinstance(raw, str) else raw
        return {
            "root": graph.get("root"),
            "node_count": len(graph.get("nodes", [])),
            "attrs": sorted(graph.keys()),
        }


def compare_uint8(reference: np.ndarray, candidate: np.ndarray) -> dict[str, Any]:
    ref = np.asarray(reference).astype(np.uint8, copy=False)
    cand = np.asarray(candidate).astype(np.uint8, copy=False)
    if ref.shape != cand.shape:
        return {
            "exact": False,
            "shape_match": False,
            "reference_shape": list(ref.shape),
            "candidate_shape": list(cand.shape),
            "mismatch_count": int(ref.size),
            "total_count": int(ref.size),
            "mismatch_rate": 1.0,
            "max_abs": None,
            "rmse": None,
            "p99_abs": None,
        }
    diff = cand.astype(np.float32) - ref.astype(np.float32)
    abs_diff = np.abs(diff)
    mismatch_count = int(np.sum(ref != cand))
    return {
        "exact": mismatch_count == 0,
        "shape_match": True,
        "reference_shape": list(ref.shape),
        "candidate_shape": list(cand.shape),
        "mismatch_count": mismatch_count,
        "total_count": int(ref.size),
        "mismatch_rate": float(mismatch_count / ref.size) if ref.size else 0.0,
        "max_abs": float(abs_diff.max()) if abs_diff.size else 0.0,
        "rmse": float(math.sqrt(float(np.mean(diff * diff)))) if diff.size else 0.0,
        "p99_abs": float(np.percentile(abs_diff, 99.0)) if abs_diff.size else 0.0,
    }


def as_uint8_nchw(x: np.ndarray) -> np.ndarray:
    arr = np.asarray(x)
    if arr.ndim == 2:
        arr = arr.reshape(1, 1, arr.shape[0], arr.shape[1])
    if arr.ndim != 4:
        raise ValueError(f"expected NCHW-compatible tensor, got shape {arr.shape}")
    return np.rint(arr).clip(0, 255).astype(np.uint8)


def save_uint8_bundle(out_dir: Path, prefix: str, tensor: np.ndarray) -> dict[str, str]:
    """Save an output as npy/bin/png for debugging and board-style compare."""

    out_dir.mkdir(parents=True, exist_ok=True)
    arr = as_uint8_nchw(tensor)
    npy_path = out_dir / f"{prefix}.npy"
    bin_path = out_dir / f"{prefix}.bin"
    png_path = out_dir / f"{prefix}.png"
    np.save(npy_path, arr)
    arr.tofile(bin_path)
    if arr.shape[0] == 1 and arr.shape[1] == 1:
        try:
            import cv2

            cv2.imwrite(str(png_path), arr[0, 0])
        except ImportError:
            from PIL import Image

            Image.fromarray(arr[0, 0], mode="L").save(png_path)
    return {"npy": str(npy_path), "bin": str(bin_path), "png": str(png_path)}


def write_json(path: Path, payload: dict[str, Any]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(payload, indent=2, ensure_ascii=False, sort_keys=True) + "\n", encoding="utf-8")
