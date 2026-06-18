#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
from pathlib import Path

import onnx
import onnxruntime as ort


def count_ops(path: Path) -> dict[str, int]:
    model = onnx.load(str(path))
    counts: dict[str, int] = {}
    for node in model.graph.node:
        counts[node.op_type] = counts.get(node.op_type, 0) + 1
    return dict(sorted(counts.items()))


def optimize_with_ort(input_path: Path, output_path: Path, *, level: str) -> dict[str, object]:
    output_path.parent.mkdir(parents=True, exist_ok=True)
    levels = {
        "disable": ort.GraphOptimizationLevel.ORT_DISABLE_ALL,
        "basic": ort.GraphOptimizationLevel.ORT_ENABLE_BASIC,
        "extended": ort.GraphOptimizationLevel.ORT_ENABLE_EXTENDED,
        "all": ort.GraphOptimizationLevel.ORT_ENABLE_ALL,
    }
    so = ort.SessionOptions()
    so.graph_optimization_level = levels[level]
    so.optimized_model_filepath = str(output_path)
    providers = ["CPUExecutionProvider"]
    ort.InferenceSession(str(input_path), sess_options=so, providers=providers)
    onnx.checker.check_model(onnx.load(str(output_path)))
    return {
        "input": str(input_path),
        "output": str(output_path),
        "level": level,
        "input_counts": count_ops(input_path),
        "output_counts": count_ops(output_path),
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="Optimize QDQ ONNX with ORT and check QLinearConv fusion.")
    parser.add_argument("--input", type=Path, default=Path("/mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_v2/onnx/rlfn_x4_qat_v2_qdq.onnx"))
    parser.add_argument("--output", type=Path, default=Path("/mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_v2/onnx/rlfn_x4_qat_v2_qlinear.onnx"))
    parser.add_argument("--level", choices=["disable", "basic", "extended", "all"], default="all")
    parser.add_argument("--report", type=Path, default=None)
    args = parser.parse_args()

    report = optimize_with_ort(args.input, args.output, level=args.level)
    report_path = args.report or args.output.with_suffix(".report.json")
    report_path.write_text(json.dumps(report, indent=2), encoding="utf-8")
    print(f"[ORT] optimized={args.output}")
    print(f"[ORT] input ops={report['input_counts']}")
    print(f"[ORT] output ops={report['output_counts']}")
    print(f"[ORT] QLinearConv count={report['output_counts'].get('QLinearConv', 0)}")
    print(f"[ORT] report={report_path}")


if __name__ == "__main__":
    main()

