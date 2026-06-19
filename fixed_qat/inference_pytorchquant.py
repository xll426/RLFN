#!/usr/bin/env python3
from __future__ import annotations

import argparse
from pathlib import Path

import numpy as np
import torch

if __package__ in {None, ""}:
    import sys

    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from fixed_qat.artifact import (
    DEFAULT_ARTIFACT_DIR,
    TyAssistArtifact,
    compare_uint8,
    save_uint8_bundle,
    write_json,
)
from fixed_qat.model import TrainableRelayFixedQAT


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Run PyTorch fixed-QAT inference and compare with TyAssist fixed output.")
    parser.add_argument("--artifact-dir", type=Path, default=DEFAULT_ARTIFACT_DIR)
    parser.add_argument("--input-npy", type=Path, default=None)
    parser.add_argument("--reference-npy", type=Path, default=None)
    parser.add_argument("--checkpoint", type=Path, default=None)
    parser.add_argument("--quant-policy", choices=["frozen", "scale_aware"], default="scale_aware")
    parser.add_argument("--out-dir", type=Path, default=Path("outputs/fixed_qat_inference/pytorchquant"))
    parser.add_argument("--dump-features", action="store_true")
    parser.add_argument("--device", default="cuda" if torch.cuda.is_available() else "cpu")
    parser.add_argument("--allow-mismatch", action="store_true")
    return parser.parse_args()


def main() -> int:
    args = parse_args()
    artifact = TyAssistArtifact(args.artifact_dir)
    artifact.validate()
    x_np = artifact.load_input(args.input_npy)
    ref = artifact.load_fixed_output(args.reference_npy)

    model = TrainableRelayFixedQAT(
        artifact.quantized_onnx,
        quant_policy=args.quant_policy,
        scale_record_path=artifact.scale_record_json,
    ).to(args.device)
    if args.checkpoint is not None:
        model.load_trainable_checkpoint(args.checkpoint)
    model.eval()
    with torch.no_grad():
        output, features = model(torch.from_numpy(x_np.astype(np.float32)).to(args.device), output_uint8=True, return_features=True)
    y = output.cpu().numpy().astype(np.uint8, copy=False)
    metrics = compare_uint8(ref, y)

    output_paths = save_uint8_bundle(args.out_dir, "pytorchquant_output_uint8_1x1x640x960", y)
    feature_index = []
    if args.dump_features:
        feature_dir = args.out_dir / "features"
        feature_dir.mkdir(parents=True, exist_ok=True)
        for index, (name, tensor) in enumerate(features.items()):
            path = feature_dir / f"{index:04d}.npy"
            np.save(path, tensor.detach().cpu().numpy())
            feature_index.append({"index": index, "tensor": name, "path": str(path)})

    report = {
        "kind": "pytorch_fixed_qat",
        "artifact_dir": str(args.artifact_dir),
        "source_quantized_json": str(artifact.quantized_json),
        "source_quantized_onnx": str(artifact.quantized_onnx),
        "note": "Weights/scales/shifts are initialized from the TyAssist quantized ONNX from the same artifact as quantized.json.",
        "checkpoint": str(args.checkpoint) if args.checkpoint else None,
        "input": str(args.input_npy or artifact.default_input_npy),
        "reference": str(args.reference_npy or artifact.fixed_output_npy),
        "output": output_paths,
        "output_vs_fixed": metrics,
        "parameter_coupling": model.parameter_coupling_report(),
        "features": feature_index,
    }
    write_json(args.out_dir / "compare_report.json", report)
    print(
        "PyTorch fixed-QAT vs tvm_fixed_out_0.npy: "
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
