#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
from collections import Counter
from pathlib import Path

import onnx


def producer_map(model: onnx.ModelProto):
    return {out: node for node in model.graph.node for out in node.output}


def initializer_names(model: onnx.ModelProto) -> set[str]:
    return {init.name for init in model.graph.initializer}


def qdq_conv_coverage(model: onnx.ModelProto) -> list[dict[str, object]]:
    producers = producer_map(model)
    initializers = initializer_names(model)
    rows = []
    for node in model.graph.node:
        if node.op_type != "Conv":
            continue
        x_producer = producers.get(node.input[0])
        w_producer = producers.get(node.input[1])
        x_is_dq = x_producer is not None and x_producer.op_type == "DequantizeLinear"
        w_is_dq = w_producer is not None and w_producer.op_type == "DequantizeLinear"
        bias_is_init = len(node.input) >= 3 and node.input[2] in initializers
        rows.append(
            {
                "name": node.name,
                "input_is_dq": x_is_dq,
                "weight_is_dq": w_is_dq,
                "bias_is_initializer": bias_is_init,
                "qlinear_candidate": x_is_dq and w_is_dq and bias_is_init,
            }
        )
    return rows


def count_ops(model: onnx.ModelProto) -> dict[str, int]:
    return dict(sorted(Counter(node.op_type for node in model.graph.node).items()))


def main() -> None:
    parser = argparse.ArgumentParser(description="Inspect QDQ Conv and QLinearConv coverage.")
    parser.add_argument("--qdq", type=Path, required=True)
    parser.add_argument("--qlinear", type=Path, default=None)
    parser.add_argument("--report", type=Path, default=None)
    args = parser.parse_args()

    qdq_model = onnx.load(str(args.qdq))
    rows = qdq_conv_coverage(qdq_model)
    qdq_candidates = [row for row in rows if row["qlinear_candidate"]]
    report = {
        "qdq": str(args.qdq),
        "qdq_ops": count_ops(qdq_model),
        "conv_total": len(rows),
        "qdq_qlinear_candidates": len(qdq_candidates),
        "conv_rows": rows,
    }
    if args.qlinear:
        qlinear_model = onnx.load(str(args.qlinear))
        report["qlinear"] = str(args.qlinear)
        report["qlinear_ops"] = count_ops(qlinear_model)
        report["qlinear_conv_count"] = report["qlinear_ops"].get("QLinearConv", 0)

    report_path = args.report or args.qdq.with_suffix(".inspect.json")
    report_path.write_text(json.dumps(report, indent=2), encoding="utf-8")
    print(f"[Inspect] qdq conv total={report['conv_total']}")
    print(f"[Inspect] qdq qlinear candidates={report['qdq_qlinear_candidates']}")
    if args.qlinear:
        print(f"[Inspect] ORT QLinearConv={report['qlinear_conv_count']}")
    print(f"[Inspect] report={report_path}")


if __name__ == "__main__":
    main()

