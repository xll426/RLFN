#!/usr/bin/env python3
from __future__ import annotations

import argparse
import shutil
from pathlib import Path

if __package__ in {None, ""}:
    import sys

    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from fixed_qat.artifact import DEFAULT_ARTIFACT_DIR, TyAssistArtifact, write_json
from fixed_qat.model import TrainableRelayFixedQAT
from fixed_qat.tvm_json import patch_quantized_json_from_onnx, validate_quantized_json_matches_onnx


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description=(
            "Export a TyAssist-style Relay artifact bundle with unchanged graph "
            "semantics and updated trainable constants."
        )
    )
    parser.add_argument("--artifact-dir", type=Path, default=DEFAULT_ARTIFACT_DIR)
    parser.add_argument("--checkpoint", type=Path, default=None)
    parser.add_argument("--quant-policy", choices=["scale_aware", "frozen"], default="scale_aware")
    parser.add_argument("--out-dir", type=Path, default=Path("outputs/fixed_qat_artifact_export"))
    return parser.parse_args()


def copy_if_exists(src: Path, dst: Path) -> str | None:
    if not src.exists():
        return None
    dst.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(src, dst)
    return str(dst)


def main() -> int:
    args = parse_args()
    artifact = TyAssistArtifact(args.artifact_dir)
    artifact.validate()
    args.out_dir.mkdir(parents=True, exist_ok=True)

    model = TrainableRelayFixedQAT(
        artifact.quantized_onnx,
        quant_policy=args.quant_policy,
        scale_record_path=artifact.scale_record_json,
    )
    if args.checkpoint is not None:
        model.load_trainable_checkpoint(args.checkpoint)

    quantized_onnx = model.export_quantized_onnx(args.out_dir / "quantized.onnx")
    quantized_json = patch_quantized_json_from_onnx(
        artifact.quantized_json,
        quantized_onnx,
        args.out_dir / "quantized.json",
    )
    quantized_json_validation = validate_quantized_json_matches_onnx(quantized_json, quantized_onnx)
    copied = {
        "quantized_json": str(quantized_json),
        "frontend_json": copy_if_exists(artifact.artifact_dir / "frontend.json", args.out_dir / "frontend.json"),
        "frontend_onnx": copy_if_exists(artifact.artifact_dir / "frontend.onnx", args.out_dir / "frontend.onnx"),
    }
    if args.quant_policy == "scale_aware":
        scale_record_path = model.export_scale_record(args.out_dir / "scale_record.json")
        copied["scale_record_json"] = str(scale_record_path)
    else:
        copied["scale_record_json"] = copy_if_exists(artifact.scale_record_json, args.out_dir / "scale_record.json")
    manifest = {
        "kind": "relay_artifact_bundle",
        "source_artifact_dir": str(artifact.artifact_dir),
        "checkpoint": str(args.checkpoint) if args.checkpoint else None,
        "out_dir": str(args.out_dir),
        "quantized_onnx": str(quantized_onnx),
        "copied_files": copied,
        "semantic_contract": {
            "graph_semantics": "unchanged",
            "op_order_and_attrs": "copied from source TyAssist artifact",
            "changed_values": (
                "trainable initializer tensors rounded/exported from PyTorch fixed-QAT; "
                "activation scale overrides are applied only when present in the checkpoint"
            ),
            "current_scale_policy": args.quant_policy,
        },
        "parameter_coupling": model.parameter_coupling_report(),
        "quantized_json_validation": quantized_json_validation,
        "onnxruntime_note": (
            "The exported quantized.onnx remains a TyAssist/Relay custom-op ONNX. "
            "Use TyAssist or fixed_qat/inference_relay_onnx.py, not vanilla onnxruntime."
        ),
    }
    write_json(args.out_dir / "artifact_manifest.json", manifest)
    print(f"exported artifact bundle: {args.out_dir}")
    print(f"quantized.onnx: {quantized_onnx}")
    print(f"manifest: {args.out_dir / 'artifact_manifest.json'}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
