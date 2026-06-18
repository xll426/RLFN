#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Replay TyTVM's quantized RLFN x4 Relay-ONNX as a hand-built Relay graph.

This is the first QAT v2 build scaffold. It intentionally starts from the
known-good TyTVM PTQ artifact:

    RLFNx4_yint_nox255/outputs/nnp310/result/quantized.onnx

That file already contains the lowered quantized chain:

    conv/bias_add -> multiply(M) -> round_right_shift(S) -> clip(int8)

The next QAT step is to keep this graph/boundary builder and replace the
parameter source with QDQ/QLinearConv-derived scales and weights.
"""

from __future__ import annotations

import argparse
import json
import os
from collections import Counter
from pathlib import Path
from typing import Any

import numpy as np
import onnx
from onnx import numpy_helper

try:
    import tvm
    from tvm import relay

    if hasattr(tvm, "IRModule"):
        IRModule = tvm.IRModule
    elif hasattr(getattr(tvm, "ir", None), "IRModule"):
        IRModule = tvm.ir.IRModule
    else:
        IRModule = None
    TVM_OK = True
    TVM_IMPORT_ERROR = None
except Exception as exc:
    tvm = None
    IRModule = None
    relay = None
    TVM_OK = False
    TVM_IMPORT_ERROR = exc


DEFAULT_ONNX = (
    "/mnt/d/molchip_SR/repos/RLFN/RLFNx4_yint_nox255/"
    "outputs/nnp310/result/quantized.onnx"
)
DEFAULT_OUT_DIR = "out_rlfn_x4_int8_replay"
DEFAULT_MODEL_NAME = "rlfn_x4_int8_replay"


ONNX_DTYPE_TO_RELAY = {
    1: "float32",
    2: "uint8",
    3: "int8",
    4: "uint16",
    5: "int16",
    6: "int32",
    7: "int64",
    10: "float16",
}


def decode_attr_value(attr: onnx.AttributeProto) -> Any:
    if attr.type == onnx.AttributeProto.INT:
        return int(attr.i)
    if attr.type == onnx.AttributeProto.INTS:
        return [int(v) for v in attr.ints]
    if attr.type == onnx.AttributeProto.FLOAT:
        return float(attr.f)
    if attr.type == onnx.AttributeProto.FLOATS:
        return [float(v) for v in attr.floats]
    if attr.type == onnx.AttributeProto.STRING:
        return attr.s.decode("utf-8")
    if attr.type == onnx.AttributeProto.STRINGS:
        return [s.decode("utf-8") for s in attr.strings]
    return None


def attrs_of(node: onnx.NodeProto) -> dict[str, Any]:
    return {attr.name: decode_attr_value(attr) for attr in node.attribute}


def shape_of(value_info: onnx.ValueInfoProto) -> tuple[int, ...]:
    return tuple(int(d.dim_value) for d in value_info.type.tensor_type.shape.dim)


def dtype_of(value_info: onnx.ValueInfoProto) -> str:
    elem = int(value_info.type.tensor_type.elem_type)
    if elem not in ONNX_DTYPE_TO_RELAY:
        raise RuntimeError(f"Unsupported ONNX tensor dtype id {elem} for {value_info.name}")
    return ONNX_DTYPE_TO_RELAY[elem]


def load_init_map(model: onnx.ModelProto) -> dict[str, np.ndarray]:
    return {t.name: numpy_helper.to_array(t) for t in model.graph.initializer}


def relay_const(arr: np.ndarray):
    return relay.const(arr)


def get_out_dtype(attrs: dict[str, Any]) -> str:
    return str(attrs.get("out_dtype") or "")


def call_with_optional_out_dtype(func, args: list[Any], attrs: dict[str, Any]):
    out_dtype = get_out_dtype(attrs)
    if out_dtype:
        try:
            return func(*args, out_dtype=out_dtype)
        except TypeError:
            # Some Relay builds do not expose out_dtype on elementwise ops.
            # Cast before the op so an int8 add does not overflow before an
            # after-the-fact cast to int32/int64.
            widened_args = [relay.cast(arg, out_dtype) for arg in args]
            return func(*widened_args)
    return func(*args)


def relay_clip(x, attrs: dict[str, Any]):
    a_min = float(attrs.get("a_min", -np.inf))
    a_max = float(attrs.get("a_max", np.inf))
    out_dtype = get_out_dtype(attrs)
    if out_dtype:
        try:
            return relay.op.clip(x, a_min=a_min, a_max=a_max, out_dtype=out_dtype)
        except TypeError:
            return relay.cast(relay.op.clip(x, a_min=a_min, a_max=a_max), out_dtype)
    return relay.op.clip(x, a_min=a_min, a_max=a_max)


def relay_bias_add(x, bias, attrs: dict[str, Any]):
    axis = int(attrs.get("axis", 1))
    out_dtype = get_out_dtype(attrs)
    if out_dtype:
        try:
            return relay.nn.bias_add(x, bias, axis=axis, out_dtype=out_dtype)
        except TypeError:
            return relay.cast(relay.nn.bias_add(x, bias, axis=axis), out_dtype)
    return relay.nn.bias_add(x, bias, axis=axis)


def relay_round_right_shift(x, shift, attrs: dict[str, Any]):
    out_dtype = get_out_dtype(attrs)
    mode = attrs.get("mode", "round")
    kwargs = {}
    if out_dtype:
        kwargs["out_dtype"] = out_dtype
    if mode:
        kwargs["mode"] = mode
    try:
        return relay.op.round_right_shift(x, shift, **kwargs)
    except TypeError:
        kwargs.pop("mode", None)
        return relay.op.round_right_shift(x, shift, **kwargs)


def relay_resize2d(x, attrs: dict[str, Any]):
    kwargs = {
        "size": tuple(attrs["size"]),
        "layout": attrs.get("layout", "NCHW"),
        "method": attrs.get("method", "linear"),
        "coordinate_transformation_mode": attrs.get("coordinate_transformation_mode", "half_pixel"),
        "rounding_method": attrs.get("rounding_method", "floor"),
        "cubic_alpha": float(attrs.get("cubic_alpha", -0.75)),
        "cubic_exclude": int(attrs.get("cubic_exclude", 0)),
    }
    out_dtype = get_out_dtype(attrs)
    if out_dtype:
        kwargs["out_dtype"] = out_dtype
    try:
        return relay.image.resize2d(x, **kwargs)
    except TypeError:
        kwargs.pop("out_dtype", None)
        kwargs.pop("cubic_exclude", None)
        return relay.image.resize2d(x, **kwargs)


def relay_conv2d(x, weight, attrs: dict[str, Any]):
    kwargs = {
        "strides": tuple(attrs.get("strides", [1, 1])),
        "padding": tuple(attrs.get("padding", [0, 0])),
        "dilation": tuple(attrs.get("dilation", [1, 1])),
        "groups": int(attrs.get("groups", 1)),
        "channels": int(attrs["channels"]) if "channels" in attrs else None,
        "kernel_size": tuple(attrs["kernel_size"]) if "kernel_size" in attrs else None,
        "data_layout": attrs.get("data_layout", "NCHW"),
        "kernel_layout": attrs.get("kernel_layout", "OIHW"),
        "out_layout": attrs.get("out_layout", ""),
        "out_dtype": get_out_dtype(attrs) or "",
    }
    kwargs = {k: v for k, v in kwargs.items() if v is not None}
    return relay.nn.conv2d(x, weight, **kwargs)


def relay_winograd1d_without_weight_transform(x, weight, attrs: dict[str, Any]):
    op = getattr(relay.nn, "contrib_conv2d_winograd1d_without_weight_transform", None)
    if op is None:
        raise RuntimeError(
            "This TyTVM quantized ONNX contains "
            "nn.contrib_conv2d_winograd1d_without_weight_transform, but the "
            "current TVM relay.nn module does not expose that op. Run inside "
            "the TyTVM SDK environment used by RLFNx4_yint_nox255."
        )
    kwargs = {
        "strides": tuple(attrs.get("strides", [1, 1])),
        "padding": tuple(attrs.get("padding", [0, 0])),
        "dilation": tuple(attrs.get("dilation", [1, 1])),
        "groups": int(attrs.get("groups", 1)),
        "channels": int(attrs["channels"]) if "channels" in attrs else None,
        "kernel_size": tuple(attrs["kernel_size"]) if "kernel_size" in attrs else None,
        "data_layout": attrs.get("data_layout", "NCHW"),
        "kernel_layout": attrs.get("kernel_layout", "OIHW"),
        "out_layout": attrs.get("out_layout", ""),
        "out_dtype": get_out_dtype(attrs) or "",
        "tile_size": int(attrs.get("tile_size", 2)),
    }
    kwargs = {k: v for k, v in kwargs.items() if v is not None}
    return op(x, weight, **kwargs)


class RelayReplayBuilder:
    def __init__(self, model: onnx.ModelProto):
        if not TVM_OK:
            raise RuntimeError("TVM is not installed. Use --dry-run for inspection only.")
        self.model = model
        self.init_map = load_init_map(model)
        self.env: dict[str, Any] = {}
        self.params: list[Any] = []

    def get(self, name: str):
        if name in self.env:
            return self.env[name]
        if name in self.init_map:
            value = relay_const(self.init_map[name])
            self.env[name] = value
            return value
        raise KeyError(f"Tensor {name!r} not found in env or initializers")

    def bind_inputs(self) -> None:
        for graph_input in self.model.graph.input:
            if graph_input.name in self.init_map:
                continue
            var = relay.var(
                graph_input.name,
                shape=shape_of(graph_input),
                dtype=dtype_of(graph_input),
            )
            self.env[graph_input.name] = var
            self.params.append(var)

    def visit(self, node: onnx.NodeProto) -> None:
        attrs = attrs_of(node)
        op_type = node.op_type
        inputs = [self.get(name) for name in node.input]

        if op_type == "nn.conv2d":
            y = relay_conv2d(inputs[0], inputs[1], attrs)
        elif op_type == "nn.contrib_conv2d_winograd1d_without_weight_transform":
            y = relay_winograd1d_without_weight_transform(inputs[0], inputs[1], attrs)
        elif op_type == "nn.bias_add":
            y = relay_bias_add(inputs[0], inputs[1], attrs)
        elif op_type == "multiply":
            y = call_with_optional_out_dtype(relay.op.multiply, inputs, attrs)
        elif op_type == "add":
            y = call_with_optional_out_dtype(relay.op.add, inputs, attrs)
        elif op_type == "round_right_shift":
            y = relay_round_right_shift(inputs[0], inputs[1], attrs)
        elif op_type == "clip":
            y = relay_clip(inputs[0], attrs)
        elif op_type == "maximum":
            y = call_with_optional_out_dtype(relay.op.maximum, inputs, attrs)
        elif op_type == "minimum":
            y = call_with_optional_out_dtype(relay.op.minimum, inputs, attrs)
        elif op_type == "cast":
            y = relay.cast(inputs[0], str(attrs["dtype"]))
        elif op_type == "round":
            y = relay.round(inputs[0])
        elif op_type == "sigmoid":
            y = relay.op.sigmoid(inputs[0])
        elif op_type == "nn.max_pool2d":
            y = relay.nn.max_pool2d(
                inputs[0],
                pool_size=tuple(attrs.get("pool_size", [1, 1])),
                strides=tuple(attrs.get("strides", [1, 1])),
                padding=tuple(attrs.get("padding", [0, 0, 0, 0])),
                layout=attrs.get("layout", "NCHW"),
                ceil_mode=bool(attrs.get("ceil_mode", 0)),
            )
        elif op_type == "image.resize2d":
            y = relay_resize2d(inputs[0], attrs)
        elif op_type == "nn.depth_to_space":
            y = relay.nn.depth_to_space(
                inputs[0],
                block_size=int(attrs["block_size"]),
                layout=attrs.get("layout", "NCHW"),
                mode=attrs.get("mode", "CRD"),
            )
        else:
            raise NotImplementedError(f"Unsupported op_type {op_type!r} at node {node.name!r}")

        if len(node.output) != 1:
            raise RuntimeError(f"Expected single-output node, got {node.name}: {list(node.output)}")
        self.env[node.output[0]] = y

    def build(self):
        self.bind_inputs()
        for node in self.model.graph.node:
            self.visit(node)

        outputs = [self.get(o.name) for o in self.model.graph.output]
        body = outputs[0] if len(outputs) == 1 else relay.Tuple(outputs)
        func = relay.Function(self.params, body)

        if IRModule is not None and hasattr(relay, "transform"):
            mod = IRModule.from_expr(func)
            mod = relay.transform.InferType()(mod)
            return mod

        if hasattr(relay, "Module") and hasattr(relay.Module, "from_expr"):
            # TyTVM v1.0.40 uses the pre-IRModule Relay API.
            return relay.Module.from_expr(func)

        return func


def get_main_func(mod_or_func):
    try:
        return mod_or_func["main"]
    except Exception:
        return mod_or_func


def save_relay_json(mod_or_func, path: Path) -> bool:
    if hasattr(tvm, "ir") and hasattr(tvm.ir, "save_json"):
        path.write_text(tvm.ir.save_json(mod_or_func), encoding="utf-8")
        return True
    if hasattr(tvm, "save_json"):
        path.write_text(tvm.save_json(mod_or_func), encoding="utf-8")
        return True
    return False


def write_report(model: onnx.ModelProto, out_dir: Path) -> Path:
    init_map = load_init_map(model)
    nodes = list(model.graph.node)
    counts = Counter(n.op_type for n in nodes)
    report_path = out_dir / "quantized_replay_report.md"

    lines: list[str] = []
    lines.append("# RLFN x4 TyTVM Quantized Replay Report")
    lines.append("")
    lines.append("## Op Counts")
    lines.append("")
    for op, count in counts.most_common():
        lines.append(f"- `{op}`: {count}")
    lines.append("")
    lines.append("## Inputs / Outputs")
    lines.append("")
    for i in model.graph.input:
        if i.name not in init_map:
            lines.append(f"- input `{i.name}`: `{dtype_of(i)}` `{shape_of(i)}`")
    for o in model.graph.output:
        lines.append(f"- output `{o.name}`: `{dtype_of(o)}` `{shape_of(o)}`")
    lines.append("")
    lines.append("## Quantization Boundaries")
    lines.append("")
    lines.append("- Conv: `conv/bias_add -> multiply -> round_right_shift -> clip int8`")
    lines.append("- LeakyRelu: `maximum/minimum -> negative requant -> add -> clip int8`")
    lines.append("- Add: explicit input requant, int32 add, output requant, `clip int8`")
    lines.append("- MaxPool: int8 pool followed by `clip int8`")
    lines.append("- Resize: `image.resize2d -> multiply -> round_right_shift -> clip int8`")
    lines.append("- ESA sigmoid/mul: fp16 island, then `round -> clip -> cast int8`")
    lines.append("- Tail: int8 upsampler, `DepthToSpace x4`, fp16 scale, `clip/round/cast uint8`")
    lines.append("")
    lines.append("## Named Clip Outputs")
    lines.append("")
    for idx, node in enumerate(nodes):
        if node.op_type == "clip" and node.name.startswith("/model/"):
            lines.append(f"- `{idx:03d}` `{node.name}`")
    lines.append("")

    report_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return report_path


def dry_run(model: onnx.ModelProto, out_dir: Path | None) -> None:
    nodes = list(model.graph.node)
    counts = Counter(n.op_type for n in nodes)
    print(f"[INFO] TVM available: {TVM_OK}")
    if not TVM_OK and TVM_IMPORT_ERROR is not None:
        print(f"[INFO] TVM import error: {TVM_IMPORT_ERROR!r}")
    print(f"[INFO] nodes: {len(nodes)}")
    print(f"[INFO] initializers: {len(model.graph.initializer)}")
    print("[INFO] op counts:")
    for op, count in counts.most_common():
        print(f"  {op}: {count}")
    unsupported = sorted(set(counts) - SUPPORTED_OPS)
    if unsupported:
        print("[FAIL] unsupported ops:", unsupported)
    else:
        print("[OK] all ops are covered by the replay builder")
    if out_dir is not None:
        out_dir.mkdir(parents=True, exist_ok=True)
        report_path = write_report(model, out_dir)
        print(f"[OK] wrote report: {report_path}")


SUPPORTED_OPS = {
    "nn.conv2d",
    "nn.contrib_conv2d_winograd1d_without_weight_transform",
    "nn.bias_add",
    "multiply",
    "add",
    "round_right_shift",
    "clip",
    "maximum",
    "minimum",
    "cast",
    "round",
    "sigmoid",
    "nn.max_pool2d",
    "image.resize2d",
    "nn.depth_to_space",
}


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--onnx", default=DEFAULT_ONNX, help="TyTVM quantized ONNX path")
    parser.add_argument("--out-dir", default=DEFAULT_OUT_DIR, help="Output directory")
    parser.add_argument("--model-name", default=DEFAULT_MODEL_NAME, help="Model name for deepeye")
    parser.add_argument("--dry-run", action="store_true", help="Inspect only; do not require TVM")
    parser.add_argument("--dump-report", action="store_true", help="Write markdown report")
    parser.add_argument("--skip-deepeye", action="store_true", help="Build Relay only")
    args = parser.parse_args()

    onnx_path = Path(args.onnx)
    out_dir = Path(args.out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)

    model = onnx.load(str(onnx_path))
    if args.dry_run:
        dry_run(model, out_dir if args.dump_report or True else None)
        return

    if args.dump_report:
        report_path = write_report(model, out_dir)
        print(f"[OK] wrote report: {report_path}")

    if not TVM_OK:
        raise RuntimeError("TVM is not installed. Re-run with --dry-run or run inside TyTVM docker.")

    dry_run(model, out_dir)
    builder = RelayReplayBuilder(model)
    mod = builder.build()
    main_func = get_main_func(mod)

    relay_path = out_dir / f"{args.model_name}.relay"
    relay_path.write_text(str(mod), encoding="utf-8")
    print(f"[OK] wrote Relay text: {relay_path}")

    json_path = out_dir / f"{args.model_name}.json"
    if save_relay_json(mod, json_path):
        print(f"[OK] wrote Relay json: {json_path}")
    else:
        print("[Skip] Relay json export is unavailable in this TVM build")

    try:
        from tvm.contrib.export import RelayExporter

        visual_path = out_dir / "relay_visual.onnx"
        RelayExporter().save(main_func, str(visual_path), None)
        print(f"[OK] wrote Relay visual ONNX: {visual_path}")
    except Exception as exc:
        print(f"[Skip] Relay visual export failed: {exc}")

    if args.skip_deepeye:
        return

    try:
        import deepeye

        input_info = {"input": {"layout": "NCHW", "dtype": "uint8"}}
        print("[INFO] calling deepeye.make_netbin()")
        deepeye.make_netbin(
            main_func,
            "nnp310",
            str(out_dir),
            input_info,
            params=None,
            model_name=args.model_name,
            debug_level=0,
            opt_cfg={"SUPPRESS_LONG_FUNC": False, "FUNC_RUN_TIME_MAX": 0},
            extra_info="",
        )
        print(f"[OK] deepeye output dir: {out_dir}")
    except Exception as exc:
        print(f"[Skip] deepeye.make_netbin failed: {exc}")


if __name__ == "__main__":
    main()
