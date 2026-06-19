#!/usr/bin/env python3
from __future__ import annotations

import argparse
import csv
import json
import math
import re
from pathlib import Path
from typing import Any

import numpy as np
import onnx
import torch
import torch.nn.functional as F
from onnx import numpy_helper


THIS_DIR = Path(__file__).resolve().parent
DEFAULT_ANALYSIS_DIR = THIS_DIR.parent
DEFAULT_OUT_DIR = DEFAULT_ANALYSIS_DIR / "golden"


def safe_name(name: str) -> str:
    out = re.sub(r"[^0-9A-Za-z_]+", "_", name).strip("_")
    return out or "tensor"


def attrs_of(node: onnx.NodeProto) -> dict[str, Any]:
    attrs: dict[str, Any] = {}
    for attr in node.attribute:
        if attr.type == onnx.AttributeProto.INT:
            attrs[attr.name] = int(attr.i)
        elif attr.type == onnx.AttributeProto.INTS:
            attrs[attr.name] = [int(v) for v in attr.ints]
        elif attr.type == onnx.AttributeProto.FLOAT:
            attrs[attr.name] = float(attr.f)
        elif attr.type == onnx.AttributeProto.STRING:
            attrs[attr.name] = attr.s.decode("utf-8")
    return attrs


def np_dtype(dtype: str | None, fallback: np.dtype = np.float32) -> np.dtype:
    return {
        "float16": np.dtype(np.float16),
        "float32": np.dtype(np.float32),
        "float": np.dtype(np.float32),
        "int8": np.dtype(np.int8),
        "uint8": np.dtype(np.uint8),
        "int16": np.dtype(np.int16),
        "int24": np.dtype(np.int32),
        "int32": np.dtype(np.int32),
        "int64": np.dtype(np.int64),
        "": fallback,
        None: fallback,
    }.get(dtype, fallback)


def cast_for_out_dtype(x: np.ndarray, dtype_name: str | None) -> np.ndarray:
    if not dtype_name:
        return x
    dtype = np_dtype(dtype_name, x.dtype)
    if dtype == x.dtype:
        return x
    return x.astype(dtype)


def binary_out_dtype(attrs: dict[str, Any]) -> np.dtype | None:
    dtype_name = attrs.get("out_dtype") or attrs.get("dtype")
    if not dtype_name:
        return None
    return np_dtype(dtype_name)


def load_input(path: Path) -> np.ndarray:
    arr = np.load(path)
    return np.asarray(arr)


def round_right_shift(x: np.ndarray, shift: np.ndarray) -> np.ndarray:
    xx = x.astype(np.int64, copy=False)
    ss = shift.astype(np.int64, copy=False)
    bias = np.zeros_like(ss, dtype=np.int64)
    mask = ss != 0
    bias[mask] = np.left_shift(np.int64(1), ss[mask] - 1)
    return (xx + bias) >> ss


def round_to_nearest_even(x: np.ndarray) -> np.ndarray:
    return np.rint(x)


def conv2d_nchw(x: np.ndarray, w: np.ndarray, attrs: dict[str, Any]) -> np.ndarray:
    padding_attr = attrs.get("padding", attrs.get("pads", [0, 0]))
    if len(padding_attr) == 2:
        pads = (int(padding_attr[0]), int(padding_attr[1]), int(padding_attr[0]), int(padding_attr[1]))
    elif len(padding_attr) == 4:
        pads = tuple(int(v) for v in padding_attr)
    else:
        pads = (0, 0, 0, 0)
    strides = tuple(int(v) for v in attrs.get("strides", [1, 1]))
    dilations = tuple(int(v) for v in attrs.get("dilation", attrs.get("dilations", [1, 1])))
    groups = int(attrs.get("groups", attrs.get("group", 1)))
    xt = torch.from_numpy(x.astype(np.float32))
    wt = torch.from_numpy(w.astype(np.float32))
    if any(pads):
        xt = F.pad(xt, (pads[1], pads[3], pads[0], pads[2]))
    y = F.conv2d(xt, wt, None, stride=strides, padding=0, dilation=dilations, groups=groups)
    return y.detach().cpu().numpy()


def winograd1d_inverse_weight(u: np.ndarray) -> np.ndarray:
    # The visual ONNX stores already-transformed 1D Winograd weights with shape
    # O,I,3,4. Inverting the transform gives a standard 3x3 reference conv.
    # Final-output exactness decides whether this approximation is acceptable.
    g_t = np.array(
        [
            [1.0, 0.5, 0.5, 0.0],
            [0.0, 0.5, -0.5, 0.0],
            [0.0, 0.5, 0.5, 1.0],
        ],
        dtype=np.float32,
    )
    return np.matmul(u.astype(np.float32), np.linalg.pinv(g_t).astype(np.float32))


def winograd1d_conv_nchw(x: np.ndarray, u: np.ndarray, attrs: dict[str, Any]) -> np.ndarray:
    """Execute TyTVM's stored F(2,3) 1D Winograd conv reference.

    The kernel is transformed only along width and keeps the normal 3-row
    vertical dimension, so the transformed weight shape is O,I,3,4.
    """

    strides = tuple(int(v) for v in attrs.get("strides", [1, 1]))
    dilation = tuple(int(v) for v in attrs.get("dilation", attrs.get("dilations", [1, 1])))
    groups = int(attrs.get("groups", attrs.get("group", 1)))
    padding_attr = attrs.get("padding", [0, 0])
    if strides != (1, 1) or dilation != (1, 1) or groups != 1:
        return conv2d_nchw(x, winograd1d_inverse_weight(u), attrs)
    if len(padding_attr) == 2:
        pad_h, pad_w = int(padding_attr[0]), int(padding_attr[1])
    elif len(padding_attr) == 4:
        pad_h, pad_w = int(padding_attr[0]), int(padding_attr[1])
    else:
        pad_h, pad_w = 0, 0
    if pad_h != 1 or pad_w != 1 or x.shape[-1] % 2 != 0:
        return conv2d_nchw(x, winograd1d_inverse_weight(u), attrs)

    xf = x.astype(np.float32, copy=False)
    uf = u.astype(np.float32, copy=False)
    xp = np.pad(xf, ((0, 0), (0, 0), (pad_h, pad_h), (pad_w, pad_w)), mode="constant")
    n, _ic, out_h, out_w = x.shape
    oc = uf.shape[0]
    tiles = out_w // 2
    m = [np.zeros((n, oc, out_h, tiles), dtype=np.float32) for _ in range(4)]
    for kh in range(3):
        rows = slice(kh, kh + out_h)
        d0 = xp[:, :, rows, 0 : out_w : 2]
        d1 = xp[:, :, rows, 1 : out_w + 1 : 2]
        d2 = xp[:, :, rows, 2 : out_w + 2 : 2]
        d3 = xp[:, :, rows, 3 : out_w + 3 : 2]
        v = (d0 - d2, d1 + d2, -d1 + d2, d1 - d3)
        for t in range(4):
            # v[t]: N,I,H,T ; u[:, :, kh, t]: O,I
            acc = np.tensordot(v[t], uf[:, :, kh, t], axes=([1], [1]))
            m[t] += np.moveaxis(acc, -1, 1)
    y = np.empty((n, oc, out_h, out_w), dtype=np.float32)
    y[:, :, :, 0::2] = m[0] + m[1] + m[2]
    y[:, :, :, 1::2] = m[1] - m[2] - m[3]
    return y


def max_pool2d(x: np.ndarray, attrs: dict[str, Any]) -> np.ndarray:
    pool = tuple(int(v) for v in attrs.get("pool_size", [1, 1]))
    strides = tuple(int(v) for v in attrs.get("strides", pool))
    padding = attrs.get("padding", [0, 0, 0, 0])
    if len(padding) == 2:
        pad = (int(padding[0]), int(padding[1]))
    else:
        pad = (int(padding[0]), int(padding[1]))
    y = F.max_pool2d(
        torch.from_numpy(x.astype(np.float32)),
        kernel_size=pool,
        stride=strides,
        padding=pad,
        ceil_mode=bool(attrs.get("ceil_mode", 0)),
    )
    return y.detach().cpu().numpy().astype(x.dtype, copy=False)


def resize_half_pixel_floor(x: np.ndarray, size: list[int]) -> np.ndarray:
    out_h, out_w = int(size[0]), int(size[1])
    n, c, in_h, in_w = x.shape
    del n, c
    y_scale = np.float32(np.float32(in_h) / np.float32(out_h))
    x_scale = np.float32(np.float32(in_w) / np.float32(out_w))
    y_offset = np.float32(np.float32(y_scale * np.float32(0.5)) - np.float32(0.5))
    x_offset = np.float32(np.float32(x_scale * np.float32(0.5)) - np.float32(0.5))
    y_one_minus_offset = np.float32(np.float32(1.0) - y_offset)
    x_one_minus_offset = np.float32(np.float32(1.0) - x_offset)

    y_out = np.arange(out_h, dtype=np.float32)
    x_out = np.arange(out_w, dtype=np.float32)
    y_mul = np.float32(y_out * y_scale)
    x_mul = np.float32(x_out * x_scale)
    yy = np.float32(y_mul + y_offset)
    xx = np.float32(x_mul + x_offset)
    y_floor_raw = np.floor(yy).astype(np.int64)
    x_floor_raw = np.floor(xx).astype(np.int64)
    y_ceil_raw = np.ceil(yy).astype(np.int64)
    x_ceil_raw = np.ceil(xx).astype(np.int64)

    # Match the TyTVM LLVM CPU lowering for TOPI resize2d. It emits scalar
    # float32 mul/add operations in this order, not a mathematically equivalent
    # vector expression. The difference is only a few ULPs, but it changes int8
    # truncation at integer boundaries.
    wy = np.float32(np.float32(y_mul - y_floor_raw.astype(np.float32)) + y_offset)
    wx = np.float32(np.float32(x_mul - x_floor_raw.astype(np.float32)) + x_offset)
    one_minus_y = np.float32(
        np.float32(y_floor_raw.astype(np.float32) - y_mul) + y_one_minus_offset
    )
    one_minus_x = np.float32(
        np.float32(x_floor_raw.astype(np.float32) - x_mul) + x_one_minus_offset
    )

    y_floor = np.clip(y_floor_raw, 0, in_h - 1)
    x_floor = np.clip(x_floor_raw, 0, in_w - 1)
    y_ceil = np.clip(y_ceil_raw, 0, in_h - 1)
    x_ceil = np.clip(x_ceil_raw, 0, in_w - 1)
    xf = x.astype(np.float32)
    ceil_ceil = xf[:, :, y_ceil, :][:, :, :, x_ceil]
    ceil_floor = xf[:, :, y_ceil, :][:, :, :, x_floor]
    floor_ceil = xf[:, :, y_floor, :][:, :, :, x_ceil]
    floor_floor = xf[:, :, y_floor, :][:, :, :, x_floor]
    wx4 = wx.reshape(1, 1, 1, out_w)
    one_x4 = one_minus_x.reshape(1, 1, 1, out_w)
    wy4 = wy.reshape(1, 1, out_h, 1)
    one_y4 = one_minus_y.reshape(1, 1, out_h, 1)
    top = np.float32(np.float32(ceil_floor * one_x4) + np.float32(ceil_ceil * wx4))
    bottom = np.float32(np.float32(floor_floor * one_x4) + np.float32(floor_ceil * wx4))
    return np.float32(np.float32(bottom * one_y4) + np.float32(top * wy4))


def depth_to_space_crd(x: np.ndarray, block: int) -> np.ndarray:
    n, c, h, w = x.shape
    out_c = c // (block * block)
    y = x.reshape(n, block, block, out_c, h, w)
    y = y.transpose(0, 3, 4, 1, 5, 2)
    return y.reshape(n, out_c, h * block, w * block)


def compare_arrays(reference: np.ndarray, candidate: np.ndarray) -> dict[str, float]:
    ref = np.asarray(reference)
    cand = np.asarray(candidate)
    diff = cand.astype(np.float32) - ref.astype(np.float32)
    abs_diff = np.abs(diff)
    if abs_diff.size == 0:
        return {"exact": 1.0, "mismatch_rate": 0.0, "max_abs": 0.0, "rmse": 0.0, "p99_abs": 0.0}
    return {
        "exact": float(ref.shape == cand.shape and np.array_equal(ref, cand)),
        "mismatch_rate": float(np.mean(ref != cand)) if ref.shape == cand.shape else 1.0,
        "max_abs": float(abs_diff.max()),
        "rmse": float(math.sqrt(float(np.mean(diff * diff)))),
        "p99_abs": float(np.percentile(abs_diff, 99.0)),
    }


class QuantizedOnnxInterpreter:
    def __init__(self, model_path: Path, input_array: np.ndarray):
        self.model_path = model_path
        self.model = onnx.load(model_path)
        self.leaky_relu_clip_sources = self._find_leaky_relu_clip_sources()
        self.float32_attention_multiply_outputs = self._find_float32_attention_multiply_outputs()
        self.sigmoid_int8_scale_sources = self._find_sigmoid_int8_scale_sources()
        self.dequant_int8_scale_sources = self._find_dequant_int8_scale_sources()
        self.final_float32_dequant_outputs = self._find_final_float32_dequant_outputs()
        self.values: dict[str, np.ndarray] = {}
        for init in self.model.graph.initializer:
            self.values[init.name] = numpy_helper.to_array(init)
        self.values[self.model.graph.input[0].name] = input_array
        self.features: dict[str, np.ndarray] = {}

    def _find_leaky_relu_clip_sources(self) -> dict[str, str]:
        producers = {out: node for node in self.model.graph.node for out in node.output}
        clip_sources: dict[str, str] = {}
        for node in self.model.graph.node:
            if node.op_type != "clip" or not node.output or "LeakyRelu" not in node.output[0]:
                continue
            add_node = producers.get(node.input[0])
            if add_node is None or add_node.op_type != "add":
                continue
            for add_input in add_node.input:
                max_node = producers.get(add_input)
                if max_node is None or max_node.op_type != "maximum":
                    continue
                for max_input in max_node.input:
                    clip_node = producers.get(max_input)
                    if clip_node is not None and clip_node.op_type == "clip":
                        clip_sources[max_input] = clip_node.input[0]
        return clip_sources

    def _find_float32_attention_multiply_outputs(self) -> set[str]:
        consumers: dict[str, list[onnx.NodeProto]] = {}
        for node in self.model.graph.node:
            for node_input in node.input:
                consumers.setdefault(node_input, []).append(node)
        outputs: set[str] = set()
        for node in self.model.graph.node:
            if node.op_type != "sigmoid":
                continue
            for first_mul in consumers.get(node.output[0], []):
                if first_mul.op_type != "multiply":
                    continue
                outputs.add(first_mul.output[0])
                for second_mul in consumers.get(first_mul.output[0], []):
                    if second_mul.op_type == "multiply":
                        outputs.add(second_mul.output[0])
        return outputs

    def _find_sigmoid_int8_scale_sources(self) -> dict[str, tuple[str, str]]:
        producers = {out: node for node in self.model.graph.node for out in node.output}
        initializers = {init.name for init in self.model.graph.initializer}
        sources: dict[str, tuple[str, str]] = {}
        for node in self.model.graph.node:
            if node.op_type != "sigmoid":
                continue
            mul_node = producers.get(node.input[0])
            if mul_node is None or mul_node.op_type != "multiply":
                continue
            for idx, mul_input in enumerate(mul_node.input):
                cast_node = producers.get(mul_input)
                if cast_node is None or cast_node.op_type != "cast":
                    continue
                scale_name = mul_node.input[1 - idx]
                if scale_name not in initializers:
                    continue
                attrs = attrs_of(cast_node)
                if attrs.get("dtype") != "float16":
                    continue
                sources[node.output[0]] = (cast_node.input[0], scale_name)
        return sources

    def _find_dequant_int8_scale_sources(self) -> dict[str, tuple[str, str]]:
        producers = {out: node for node in self.model.graph.node for out in node.output}
        initializers = {init.name for init in self.model.graph.initializer}
        sources: dict[str, tuple[str, str]] = {}
        for node in self.model.graph.node:
            if node.op_type != "multiply" or len(node.input) != 2:
                continue
            for idx, node_input in enumerate(node.input):
                cast_node = producers.get(node_input)
                if cast_node is None or cast_node.op_type != "cast":
                    continue
                scale_name = node.input[1 - idx]
                if scale_name not in initializers:
                    continue
                attrs = attrs_of(cast_node)
                if attrs.get("dtype") == "float16":
                    sources[node.output[0]] = (cast_node.input[0], scale_name)
        return sources

    def _find_final_float32_dequant_outputs(self) -> set[str]:
        producers = {out: node for node in self.model.graph.node for out in node.output}
        consumers: dict[str, list[onnx.NodeProto]] = {}
        for node in self.model.graph.node:
            for node_input in node.input:
                consumers.setdefault(node_input, []).append(node)
        outputs: set[str] = set()
        for node in self.model.graph.node:
            if node.op_type != "cast" or not node.input:
                continue
            attrs = attrs_of(node)
            if attrs.get("dtype") != "uint8":
                continue
            round_node = producers.get(node.input[0])
            if round_node is None or round_node.op_type != "round":
                continue
            clip_node = producers.get(round_node.input[0])
            if clip_node is None or clip_node.op_type != "clip":
                continue
            mul_node = producers.get(clip_node.input[0])
            if mul_node is None or mul_node.op_type != "multiply":
                continue
            if mul_node.output[0] in self.dequant_int8_scale_sources:
                outputs.add(mul_node.output[0])
        return outputs

    def value(self, name: str) -> np.ndarray:
        if name not in self.values:
            raise KeyError(f"missing tensor {name!r}")
        return self.values[name]

    def leaky_relu_value(self, name: str) -> np.ndarray:
        if name not in self.leaky_relu_clip_sources:
            return self.value(name)
        return np.clip(self.value(self.leaky_relu_clip_sources[name]), -256, 255).astype(np.int16)

    def attention_float32_value(self, name: str, value: np.ndarray) -> np.ndarray:
        if name in self.sigmoid_int8_scale_sources:
            int8_name, scale_name = self.sigmoid_int8_scale_sources[name]
            sig_in = self.value(int8_name).astype(np.float32) * self.value(scale_name).astype(
                np.float32
            )
            return 1.0 / (1.0 + np.exp(-sig_in))
        if name not in self.dequant_int8_scale_sources:
            return value.astype(np.float32)
        int8_name, scale_name = self.dequant_int8_scale_sources[name]
        return self.value(int8_name).astype(np.float32) * self.value(scale_name).astype(np.float32)

    def run_node(self, node: onnx.NodeProto) -> np.ndarray:
        attrs = attrs_of(node)
        op = node.op_type
        xs = [self.value(name) for name in node.input]
        if op == "nn.conv2d":
            y = conv2d_nchw(xs[0], xs[1], attrs)
        elif op == "nn.contrib_conv2d_winograd1d_without_weight_transform":
            y = winograd1d_conv_nchw(xs[0], xs[1], attrs)
        elif op == "nn.bias_add":
            axis = int(attrs.get("axis", 1))
            shape = [1] * xs[0].ndim
            shape[axis] = xs[1].shape[0]
            y = xs[0] + xs[1].reshape(shape)
        elif op == "multiply":
            dtype = binary_out_dtype(attrs)
            if dtype is not None:
                y = xs[0].astype(dtype) * xs[1].astype(dtype)
            elif node.output[0] in self.final_float32_dequant_outputs:
                y = self.attention_float32_value(node.input[0], xs[0]) * self.attention_float32_value(
                    node.input[1], xs[1]
                )
            elif node.output[0] in self.float32_attention_multiply_outputs:
                y = self.attention_float32_value(node.input[0], xs[0]) * self.attention_float32_value(
                    node.input[1], xs[1]
                )
            else:
                y = xs[0] * xs[1]
        elif op == "add":
            dtype = binary_out_dtype(attrs)
            if dtype is not None:
                y = xs[0].astype(dtype) + xs[1].astype(dtype)
            else:
                y = xs[0] + xs[1]
        elif op == "maximum":
            y = np.maximum(*(self.leaky_relu_value(name) for name in node.input))
        elif op == "minimum":
            y = np.minimum(*(self.leaky_relu_value(name) for name in node.input))
        elif op == "round_right_shift":
            y = round_right_shift(xs[0], xs[1])
        elif op == "round":
            y = round_to_nearest_even(xs[0])
        elif op == "clip":
            y = np.clip(xs[0], float(attrs.get("a_min", -np.inf)), float(attrs.get("a_max", np.inf)))
        elif op == "cast":
            y = xs[0]
        elif op == "nn.max_pool2d":
            y = max_pool2d(xs[0], attrs)
        elif op == "image.resize2d":
            y = resize_half_pixel_floor(xs[0], attrs["size"])
            # TOPI resize2d returns out_dtype when set, otherwise the input dtype.
            # For this int8 Relay graph that means bilinear float math is cast
            # back to int8 before the following fused quantized ops.
            if not attrs.get("out_dtype"):
                y = y.astype(xs[0].dtype, copy=False)
        elif op == "sigmoid":
            if node.output[0] in self.sigmoid_int8_scale_sources:
                int8_name, scale_name = self.sigmoid_int8_scale_sources[node.output[0]]
                sig_in = self.value(int8_name).astype(np.float32) * self.value(scale_name).astype(
                    np.float32
                )
                y = 1.0 / (1.0 + np.exp(-sig_in))
                y = y.astype(np.float16)
            else:
                y = 1.0 / (1.0 + np.exp(-xs[0].astype(np.float32)))
                if xs[0].dtype == np.float16:
                    y = y.astype(np.float16)
        elif op == "nn.leaky_relu":
            alpha = float(attrs.get("alpha", 0.05))
            y = np.where(xs[0] >= 0, xs[0], xs[0] * alpha)
        elif op == "nn.depth_to_space":
            y = depth_to_space_crd(xs[0], int(attrs["block_size"]))
        else:
            raise NotImplementedError(f"unsupported op {op!r} at {node.name!r}")
        y = cast_for_out_dtype(y, attrs.get("out_dtype") or attrs.get("dtype"))
        return y

    def run(self) -> tuple[np.ndarray, dict[str, np.ndarray]]:
        for node in self.model.graph.node:
            y = self.run_node(node)
            if len(node.output) != 1:
                raise NotImplementedError(f"node {node.name!r} has {len(node.output)} outputs")
            out_name = node.output[0]
            self.values[out_name] = y
            self.features[out_name] = y
        output_name = self.model.graph.output[0].name
        return self.value(output_name), self.features


def save_case(
    *,
    name: str,
    case_dir: Path,
    out_dir: Path,
    require_exact: bool,
) -> dict[str, Any]:
    input_path = case_dir / "0_input_uint8_1x1x160x240.npy"
    if not input_path.exists():
        input_path = case_dir / "0_input_uint8_1x1x160x240_norm.npy"
    interpreter = QuantizedOnnxInterpreter(case_dir / "quantized.onnx", load_input(input_path))
    output, features = interpreter.run()
    reference = np.load(case_dir / "tvm_fixed_out_0.npy")
    if output.dtype != reference.dtype:
        output_for_compare = np.clip(np.rint(output), 0, 255).astype(reference.dtype)
    else:
        output_for_compare = output
    metrics = compare_arrays(reference, output_for_compare)
    report = {
        "case": name,
        "case_dir": str(case_dir),
        "input": str(input_path),
        "feature_count": len(features),
        **metrics,
        "status": "exact" if metrics["exact"] == 1.0 else "mismatch",
        "note": "validated against tvm_fixed_out_0.npy",
    }

    if require_exact and metrics["exact"] != 1.0:
        failed_out = out_dir / "_failed" / name
        failed_out.mkdir(parents=True, exist_ok=True)
        (failed_out / "report.json").write_text(json.dumps(report, indent=2), encoding="utf-8")
        raise RuntimeError(
            f"{name} is not exact vs tvm_fixed_out_0.npy: "
            f"mismatch_rate={metrics['mismatch_rate']:.6%} "
            f"max_abs={metrics['max_abs']} rmse={metrics['rmse']}. "
            f"Failure report: {failed_out / 'report.json'}"
        )

    case_out = out_dir / name
    feature_dir = case_out / "features"
    feature_dir.mkdir(parents=True, exist_ok=True)
    np.save(case_out / "output_uint8.npy", output_for_compare.astype(np.uint8, copy=False))
    np.save(case_out / "tvm_fixed_out_0.npy", reference.astype(np.uint8, copy=False))

    rows: list[dict[str, Any]] = []
    used: set[str] = set()
    for tensor_name, arr in sorted(features.items()):
        base = safe_name(tensor_name)
        file_stem = base
        suffix = 1
        while file_stem in used:
            suffix += 1
            file_stem = f"{base}_{suffix}"
        used.add(file_stem)
        rel_path = Path("features") / f"{file_stem}.npy"
        np.save(case_out / rel_path, np.asarray(arr))
        rows.append(
            {
                "tensor": tensor_name,
                "file": str(rel_path),
                "shape": "x".join(str(v) for v in np.asarray(arr).shape),
                "dtype": str(np.asarray(arr).dtype),
            }
        )
    with (case_out / "feature_index.csv").open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=["tensor", "file", "shape", "dtype"])
        writer.writeheader()
        writer.writerows(rows)
    report["feature_count"] = len(rows)
    (case_out / "report.json").write_text(json.dumps(report, indent=2), encoding="utf-8")
    return report


def write_summary(rows: list[dict[str, Any]], path: Path) -> None:
    fields = [
        "case",
        "status",
        "exact",
        "mismatch_rate",
        "max_abs",
        "rmse",
        "p99_abs",
        "feature_count",
        "case_dir",
        "input",
        "note",
    ]
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fields)
        writer.writeheader()
        for row in rows:
            writer.writerow({key: row.get(key, "") for key in fields})


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Dump exact-gated local golden tensors from TyTVM visual quantized.onnx.")
    parser.add_argument("--analysis-dir", type=Path, default=DEFAULT_ANALYSIS_DIR)
    parser.add_argument("--out-dir", type=Path, default=DEFAULT_OUT_DIR)
    parser.add_argument(
        "--case",
        choices=["all", "pure", "mixed"],
        default="all",
        help="Limit execution to one artifact case. Default runs both cases.",
    )
    parser.add_argument("--allow-mismatch", action="store_true", help="Write dumps even if output differs from tvm_fixed_out_0.npy.")
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    args.out_dir.mkdir(parents=True, exist_ok=True)
    cases = [
        ("pure", args.analysis_dir / "pure_int_percentile_0p9999"),
        ("mixed", args.analysis_dir / "mixed_p09999_conv1_b1main_b3_6_tail"),
    ]
    if args.case != "all":
        cases = [case for case in cases if case[0] == args.case]
    rows = []
    for name, case_dir in cases:
        rows.append(save_case(name=name, case_dir=case_dir, out_dir=args.out_dir, require_exact=not args.allow_mismatch))
    write_summary(rows, args.out_dir / "compare_summary.csv")
    for row in rows:
        print(
            f"{row['case']}: {row['status']} "
            f"mismatch={row['mismatch_rate']:.6%} max_abs={row['max_abs']:.6g} "
            f"rmse={row['rmse']:.6g} features={row['feature_count']}"
        )
    print(f"wrote {args.out_dir / 'compare_summary.csv'}")


if __name__ == "__main__":
    main()
