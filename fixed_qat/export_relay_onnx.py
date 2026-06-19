#!/usr/bin/env python3
from __future__ import annotations

import argparse
from pathlib import Path

if __package__ in {None, ""}:
    import sys

    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from fixed_qat.artifact import DEFAULT_ARTIFACT_DIR, TyAssistArtifact, write_json
from fixed_qat.model import TrainableRelayFixedQAT


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Export current PyTorch fixed-QAT parameters back into Relay-ONNX.")
    parser.add_argument("--artifact-dir", type=Path, default=DEFAULT_ARTIFACT_DIR)
    parser.add_argument("--checkpoint", type=Path, default=None)
    parser.add_argument("--quant-policy", choices=["frozen", "scale_aware"], default="scale_aware")
    parser.add_argument("--out-onnx", type=Path, default=Path("outputs/fixed_qat_export/relay_quantized_from_pytorch.onnx"))
    return parser.parse_args()


def main() -> int:
    args = parse_args()
    artifact = TyAssistArtifact(args.artifact_dir)
    artifact.validate()
    model = TrainableRelayFixedQAT(
        artifact.quantized_onnx,
        quant_policy=args.quant_policy,
        scale_record_path=artifact.scale_record_json,
    )
    if args.checkpoint is not None:
        model.load_trainable_checkpoint(args.checkpoint)
    out_path = model.export_quantized_onnx(args.out_onnx)
    write_json(
        out_path.with_suffix(".report.json"),
        {
            "kind": "relay_onnx_export",
            "source_quantized_json": str(artifact.quantized_json),
            "source_quantized_onnx": str(artifact.quantized_onnx),
            "checkpoint": str(args.checkpoint) if args.checkpoint else None,
            "out_onnx": str(out_path),
            "parameter_coupling": model.parameter_coupling_report(),
            "onnxruntime_note": (
                "This is a TyAssist/Relay custom-op ONNX. It is meant for TyAssist or "
                "fixed_qat/inference_relay_onnx.py replay, not vanilla onnxruntime."
            ),
        },
    )
    print(f"exported Relay-ONNX: {out_path}")
    print(f"report: {out_path.with_suffix('.report.json')}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
