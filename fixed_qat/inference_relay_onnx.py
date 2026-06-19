#!/usr/bin/env python3
from __future__ import annotations

import argparse
from pathlib import Path

import numpy as np

if __package__ in {None, ""}:
    import sys

    root = Path(__file__).resolve().parents[1]
    sys.path.insert(0, str(root))
    sys.path.insert(0, str(root / "ptq_artifact_replay_handoff" / "scripts"))

from dump_quantized_onnx_golden import QuantizedOnnxInterpreter  # type: ignore  # noqa: E402
from fixed_qat.artifact import (
    DEFAULT_ARTIFACT_DIR,
    TyAssistArtifact,
    compare_uint8,
    save_uint8_bundle,
    write_json,
)


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Run fixed-semantics Relay-ONNX replay and compare with fixed output.")
    parser.add_argument("--artifact-dir", type=Path, default=DEFAULT_ARTIFACT_DIR)
    parser.add_argument("--onnx", type=Path, default=None, help="Relay custom-op ONNX. Defaults to artifact quantized.onnx.")
    parser.add_argument("--input-npy", type=Path, default=None)
    parser.add_argument("--reference-npy", type=Path, default=None)
    parser.add_argument("--out-dir", type=Path, default=Path("outputs/fixed_qat_inference/relay_onnx"))
    parser.add_argument("--dump-features", action="store_true")
    parser.add_argument("--allow-mismatch", action="store_true")
    return parser.parse_args()


def main() -> int:
    args = parse_args()
    artifact = TyAssistArtifact(args.artifact_dir)
    artifact.validate()
    onnx_path = args.onnx or artifact.quantized_onnx
    x_np = artifact.load_input(args.input_npy)
    ref = artifact.load_fixed_output(args.reference_npy)

    interpreter = QuantizedOnnxInterpreter(onnx_path, x_np)
    output, features = interpreter.run()
    if output.dtype != np.uint8:
        output = np.clip(np.rint(output), 0, 255).astype(np.uint8)
    y = output.astype(np.uint8, copy=False)
    metrics = compare_uint8(ref, y)
    output_paths = save_uint8_bundle(args.out_dir, "relay_onnx_output_uint8_1x1x640x960", y)

    feature_index = []
    if args.dump_features:
        feature_dir = args.out_dir / "features"
        feature_dir.mkdir(parents=True, exist_ok=True)
        for index, (name, arr) in enumerate(features.items()):
            path = feature_dir / f"{index:04d}.npy"
            np.save(path, np.asarray(arr))
            feature_index.append({"index": index, "tensor": name, "path": str(path)})

    report = {
        "kind": "relay_onnx_fixed_replay",
        "artifact_dir": str(args.artifact_dir),
        "onnx": str(onnx_path),
        "onnxruntime_note": "This Relay custom-op ONNX is not a vanilla onnxruntime graph.",
        "input": str(args.input_npy or artifact.default_input_npy),
        "reference": str(args.reference_npy or artifact.fixed_output_npy),
        "output": output_paths,
        "output_vs_fixed": metrics,
        "features": feature_index,
    }
    write_json(args.out_dir / "compare_report.json", report)
    print(
        "Relay-ONNX replay vs tvm_fixed_out_0.npy: "
        f"exact={metrics['exact']} mismatch={metrics['mismatch_count']}/{metrics['total_count']} "
        f"max_abs={metrics['max_abs']} rmse={metrics['rmse']}"
    )
    print(f"output: {output_paths['npy']}")
    print(f"report: {args.out_dir / 'compare_report.json'}")
    if not metrics["exact"] and not args.allow_mismatch:
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
