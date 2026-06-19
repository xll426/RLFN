#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any

import cv2
import numpy as np

THIS_DIR = Path(__file__).resolve().parent
ROOT = THIS_DIR.parent
if str(THIS_DIR) not in sys.path:
    sys.path.insert(0, str(THIS_DIR))

from dump_quantized_onnx_golden import QuantizedOnnxInterpreter, compare_arrays  # noqa: E402


def compare_uint8(reference: np.ndarray, candidate: np.ndarray) -> dict[str, Any]:
    metrics = compare_arrays(reference, candidate)
    return {
        "exact": bool(metrics["exact"]),
        "mismatch_count": int(np.sum(reference != candidate))
        if reference.shape == candidate.shape
        else int(reference.size),
        "total_count": int(reference.size),
        "mismatch_rate": float(metrics["mismatch_rate"]),
        "max_abs": float(metrics["max_abs"]),
        "rmse": float(metrics["rmse"]),
        "p99_abs": float(metrics["p99_abs"]),
    }


def image_to_y_nchw(rgb_image: Path, expected_hw: tuple[int, int]) -> np.ndarray:
    bgr = cv2.imread(str(rgb_image), cv2.IMREAD_COLOR)
    if bgr is None:
        raise FileNotFoundError(f"failed to read image: {rgb_image}")
    expected_h, expected_w = expected_hw
    if bgr.shape[:2] != (expected_h, expected_w):
        raise ValueError(
            f"image shape must be HxW={expected_h}x{expected_w}, got {bgr.shape[:2]}"
        )

    # This matches the TyAssist input artifact byte-for-byte for the sample
    # image. cv2.imread gives BGR, then YCrCb channel 0 is the Y plane.
    y = cv2.cvtColor(bgr, cv2.COLOR_BGR2YCrCb)[:, :, 0]
    return y.reshape(1, 1, expected_h, expected_w).astype(np.uint8, copy=False)


def load_y_bin(input_bin: Path, expected_shape: tuple[int, int, int, int]) -> np.ndarray:
    arr = np.fromfile(input_bin, dtype=np.uint8)
    expected_size = int(np.prod(expected_shape))
    if arr.size != expected_size:
        raise ValueError(f"bin size must be {expected_size} bytes, got {arr.size}: {input_bin}")
    return arr.reshape(expected_shape)


def save_uint8_tensor(prefix: Path, arr: np.ndarray) -> dict[str, str]:
    prefix.parent.mkdir(parents=True, exist_ok=True)
    npy_path = prefix.with_suffix(".npy")
    bin_path = prefix.with_suffix(".bin")
    np.save(npy_path, arr.astype(np.uint8, copy=False))
    arr.astype(np.uint8, copy=False).tofile(bin_path)
    paths = {"npy": str(npy_path), "bin": str(bin_path)}
    if arr.ndim == 4 and arr.shape[0] == 1 and arr.shape[1] == 1:
        png_path = prefix.with_suffix(".png")
        cv2.imwrite(str(png_path), arr[0, 0])
        paths["png"] = str(png_path)
    return paths


def run_inference(input_nchw: np.ndarray, onnx_path: Path) -> np.ndarray:
    interpreter = QuantizedOnnxInterpreter(onnx_path, input_nchw)
    output, _features = interpreter.run()
    if output.dtype != np.uint8:
        output = np.clip(np.rint(output), 0, 255).astype(np.uint8)
    return output.astype(np.uint8, copy=False)


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description=(
            "Convert the RGB sample to TyAssist-compatible Y uint8 bin, run the "
            "fixed-semantics Relay-ONNX replay, save the output, and compare it "
            "with tvm_fixed_out_0.npy."
        )
    )
    parser.add_argument(
        "--rgb-image",
        type=Path,
        default=ROOT / "input_image" / "akiyo_cif_240x160_frame0_rgb.png",
        help="RGB image used to generate the model input Y plane.",
    )
    parser.add_argument(
        "--input-bin",
        type=Path,
        default=None,
        help="Optional prebuilt uint8 Y bin. When set, --rgb-image conversion is skipped.",
    )
    parser.add_argument(
        "--case-dir",
        type=Path,
        default=ROOT / "artifacts" / "pure_int_percentile_0p9999",
        help="TyAssist artifact directory containing quantized.onnx and tvm_fixed_out_0.npy.",
    )
    parser.add_argument(
        "--reference-input",
        type=Path,
        default=None,
        help="Optional TyAssist input npy/bin used only to verify generated input bytes.",
    )
    parser.add_argument(
        "--out-dir",
        type=Path,
        default=ROOT / "run_debug_allow_mismatch" / "relay_onnx_ybin_inference",
        help="Directory for generated input, replay output, and compare report.",
    )
    parser.add_argument("--height", type=int, default=160)
    parser.add_argument("--width", type=int, default=240)
    parser.add_argument("--allow-mismatch", action="store_true")
    return parser.parse_args()


def main() -> int:
    args = parse_args()
    case_dir = args.case_dir.resolve()
    onnx_path = case_dir / "quantized.onnx"
    fixed_path = case_dir / "tvm_fixed_out_0.npy"
    if args.reference_input is None:
        args.reference_input = case_dir / "0_input_uint8_1x1x160x240.npy"

    input_shape = (1, 1, args.height, args.width)
    if args.input_bin is not None:
        input_nchw = load_y_bin(args.input_bin.resolve(), input_shape)
        input_source = {"kind": "input_bin", "path": str(args.input_bin.resolve())}
    else:
        input_nchw = image_to_y_nchw(args.rgb_image.resolve(), (args.height, args.width))
        input_source = {
            "kind": "rgb_image_to_y_bin",
            "path": str(args.rgb_image.resolve()),
            "conversion": "cv2.imread(BGR) -> cv2.cvtColor(BGR2YCrCb) -> channel 0",
        }

    args.out_dir.mkdir(parents=True, exist_ok=True)
    input_paths = save_uint8_tensor(args.out_dir / "input_y_uint8_1x1x160x240", input_nchw)

    output = run_inference(input_nchw, onnx_path)
    output_paths = save_uint8_tensor(args.out_dir / "relay_onnx_output_uint8_1x1x640x960", output)

    fixed = np.load(fixed_path).astype(np.uint8, copy=False)
    output_metrics = compare_uint8(fixed, output)

    input_metrics = None
    ref_input_path = args.reference_input.resolve()
    if ref_input_path.exists():
        if ref_input_path.suffix == ".bin":
            ref_input = load_y_bin(ref_input_path, input_shape)
        else:
            ref_input = np.load(ref_input_path).astype(np.uint8, copy=False)
        input_metrics = compare_uint8(ref_input, input_nchw)

    report = {
        "purpose": (
            "Relay-ONNX replay inference from Y uint8 bin and comparison against "
            "TyAssist fixed output."
        ),
        "case_dir": str(case_dir),
        "onnx": str(onnx_path),
        "fixed_reference": str(fixed_path),
        "input_source": input_source,
        "generated_input": input_paths,
        "relay_onnx_output": output_paths,
        "reference_input": str(ref_input_path) if ref_input_path.exists() else None,
        "input_vs_reference": input_metrics,
        "output_vs_tvm_fixed": output_metrics,
        "result": "exact" if output_metrics["exact"] else "mismatch",
    }
    report_path = args.out_dir / "compare_report.json"
    report_path.write_text(json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8")

    print(f"input saved:  {input_paths['bin']}")
    print(f"output saved: {output_paths['npy']}")
    print(f"report saved: {report_path}")
    if input_metrics is not None:
        print(
            "input vs TyAssist input: "
            f"exact={input_metrics['exact']} mismatch={input_metrics['mismatch_count']}"
        )
    print(
        "output vs tvm_fixed_out_0.npy: "
        f"exact={output_metrics['exact']} "
        f"mismatch={output_metrics['mismatch_count']}/{output_metrics['total_count']} "
        f"max_abs={output_metrics['max_abs']:.6g} rmse={output_metrics['rmse']:.6g}"
    )

    if not output_metrics["exact"] and not args.allow_mismatch:
        raise SystemExit(1)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
