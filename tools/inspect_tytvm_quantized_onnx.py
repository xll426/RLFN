#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Inspect TyTVM-exported quantized Relay-ONNX for RLFN x4.

This tool intentionally does not require TVM. It is used before the Relay
builder to verify op coverage, constant shapes, and quantization boundaries.
"""

from __future__ import annotations

import argparse
from collections import Counter
from pathlib import Path

import numpy as np
import onnx
from onnx import numpy_helper


DEFAULT_ONNX = (
    "/mnt/d/molchip_SR/repos/RLFN/RLFNx4_yint_nox255/"
    "outputs/nnp310/result/quantized.onnx"
)


def load_init_map(model: onnx.ModelProto) -> dict[str, np.ndarray]:
    return {t.name: numpy_helper.to_array(t) for t in model.graph.initializer}


def tensor_type_name(elem_type: int) -> str:
    return {
        1: "float32",
        2: "uint8",
        3: "int8",
        4: "uint16",
        5: "int16",
        6: "int32",
        7: "int64",
        10: "float16",
    }.get(elem_type, f"onnx_type_{elem_type}")


def shape_of(value) -> list[int]:
    return [d.dim_value for d in value.type.tensor_type.shape.dim]


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--onnx", default=DEFAULT_ONNX, help="TyTVM quantized ONNX path")
    parser.add_argument("--head", type=int, default=70, help="Print first N nodes")
    parser.add_argument("--tail", type=int, default=60, help="Print last N nodes")
    args = parser.parse_args()

    onnx_path = Path(args.onnx)
    model = onnx.load(str(onnx_path))
    init_map = load_init_map(model)
    nodes = list(model.graph.node)
    counts = Counter(n.op_type for n in nodes)

    print(f"onnx: {onnx_path}")
    print(f"ir_version: {model.ir_version}")
    print(f"opset: {[(o.domain, o.version) for o in model.opset_import]}")
    print(f"nodes: {len(nodes)}")
    print(f"initializers: {len(init_map)}")
    print("op_counts:")
    for op, count in counts.most_common():
        print(f"  {op}: {count}")

    print("inputs:")
    for i in model.graph.input:
        if i.name in init_map:
            continue
        print(f"  {i.name}: {tensor_type_name(i.type.tensor_type.elem_type)} {shape_of(i)}")

    print("outputs:")
    for o in model.graph.output:
        print(f"  {o.name}: {tensor_type_name(o.type.tensor_type.elem_type)} {shape_of(o)}")

    print("initializer_samples:")
    for name in list(init_map)[:40]:
        arr = init_map[name]
        flat = arr.reshape(-1) if arr.size else arr
        minmax = (flat.min().item(), flat.max().item()) if arr.size else (None, None)
        print(f"  {name}: dtype={arr.dtype} shape={arr.shape} minmax={minmax}")

    def print_node(idx: int, node: onnx.NodeProto) -> None:
        print(f"{idx:03d} {node.op_type:48s} {node.name}")
        print(f"      in : {list(node.input)}")
        print(f"      out: {list(node.output)}")

    print("head_nodes:")
    for i, node in enumerate(nodes[: args.head]):
        print_node(i, node)

    print("tail_nodes:")
    start = max(0, len(nodes) - args.tail)
    for i, node in enumerate(nodes[start:], start=start):
        print_node(i, node)

    print("boundary_counts:")
    print(f"  conv ops: {counts['nn.conv2d'] + counts['nn.contrib_conv2d_winograd1d_without_weight_transform']}")
    print(f"  leaky relu expanded clips: {sum(1 for n in nodes if 'LeakyRelu' in (n.name or ''))}")
    print(f"  residual/esa add clips: {sum(1 for n in nodes if n.op_type == 'clip' and (n.name or '').endswith('/Add'))}")
    print(f"  resize ops: {counts['image.resize2d']}")
    print(f"  sigmoid fp16 islands: {counts['sigmoid']}")
    print(f"  depth_to_space ops: {counts['nn.depth_to_space']}")


if __name__ == "__main__":
    main()

