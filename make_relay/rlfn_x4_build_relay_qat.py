#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Build a hand-written QAT RLFN x4 Relay graph from mixed QDQ/QLinear params.

This is the QAT builder branch. It does not replay TyTVM's PTQ lowered ONNX
and it does not consume TyTVM's Winograd-transformed weights. Instead it reads:

  1. conv_params.json / conv_params.npz from qat_mixed_param_parser.py
  2. rlfn_x4_qat_v2_quant_scales.json from export_rlfn_qdq.py

Then it rebuilds the known RLFN topology with parser-derived conv params:

  uint8 input -> input requant int8
  conv2d/winograd1d(int8, int8) + bias(int32) -> M/S requant -> clip int8
  LeakyReLU/Add in explicit integer form
  ESA sigmoid/mul as a controlled fp16 island -> requant int8
  optional float final upsampler -> DepthToSpace -> uint8
"""

from __future__ import annotations

import argparse
import json
from dataclasses import dataclass
from pathlib import Path
from typing import Any

import numpy as np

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
    relay = None
    IRModule = None
    TVM_OK = False
    TVM_IMPORT_ERROR = exc


ROOT = Path(__file__).resolve().parents[1]
DEFAULT_PARAM_JSON = ROOT / "make_relay/out_qat_params_int8_final/conv_params.json"
DEFAULT_PARAM_NPZ = ROOT / "make_relay/out_qat_params_int8_final/conv_params.npz"
DEFAULT_SCALE_JSON = ROOT / "onnx_smoke_int8_final/rlfn_x4_qat_v2_quant_scales.json"
DEFAULT_OUT_DIR = ROOT / "make_relay/out_rlfn_x4_qat_relay"
DEFAULT_MODEL_NAME = "rlfn_x4_qat_relay"

CLIP_MIN_INT8 = -128
CLIP_MAX_INT8 = 127
INNER_STOP_POINTS = {
    "block_c1",
    "block_c2",
    "block_c3",
    "block_add",
    "block_c5",
    "esa_c1",
    "esa_pool",
    "esa_pool_requant",
    "esa_c3",
    "esa_c3_resize",
    "esa_cf",
    "esa_add",
    "esa_conv4",
    "esa_mask",
    "esa_out",
}


@dataclass(frozen=True)
class ConvLayer:
    name: str
    source: str
    quantized: bool
    attrs: dict[str, Any]
    weight_key: str | None
    bias_key: str | None
    multiplier_key: str | None
    shift_key: str | None
    x_scale: np.ndarray | None
    y_scale: np.ndarray | None
    winograd1d: bool
    winograd_weight_key: str | None
    winograd_bias_key: str | None
    winograd_multiplier_key: str | None
    winograd_shift_key: str | None
    uint8_direct_bias_key: str | None
    uint8_direct_multiplier_key: str | None
    uint8_direct_shift_key: str | None
    uint8_direct_winograd_bias_key: str | None
    uint8_direct_winograd_multiplier_key: str | None
    uint8_direct_winograd_shift_key: str | None


@dataclass(frozen=True)
class QTensor:
    expr: Any
    scale: float | None
    dtype: str
    name: str = ""


def as_array(value: Any, dtype: str = "float32") -> np.ndarray:
    return np.asarray(value, dtype=dtype).reshape(-1)


def scalar_scale(scales: dict[str, dict[str, Any]], key: str) -> float:
    if key not in scales:
        raise KeyError(f"Missing quant scale {key!r}")
    arr = as_array(scales[key]["scale"], "float32")
    if arr.size != 1:
        raise ValueError(f"Expected per-tensor scale for {key}, got {arr.shape}")
    return float(arr[0])


def choose_ms(m_real: np.ndarray | float, max_m: int = 32767, max_s: int = 31) -> tuple[np.ndarray, np.ndarray]:
    m = np.asarray(m_real, dtype=np.float64).reshape(-1)
    s_space = np.arange(max_s + 1, dtype=np.int32)
    scaled = m[:, None] * (2.0 ** s_space[None, :])
    m_cand = np.rint(scaled).astype(np.int64)
    valid = np.abs(m_cand) <= max_m
    approx = m_cand / (2.0 ** s_space[None, :])
    err = np.abs(approx - m[:, None])
    err[~valid] = np.inf
    best = np.argmin(err, axis=1)
    return m_cand[np.arange(m.size), best].astype(np.int16), s_space[best].astype(np.int32)


def load_layers(param_json: Path) -> dict[str, ConvLayer]:
    manifest = json.loads(param_json.read_text(encoding="utf-8"))
    layers: dict[str, ConvLayer] = {}
    for item in manifest["params"]:
        layers[item["name"]] = ConvLayer(
            name=item["name"],
            source=item["source"],
            quantized=bool(item["quantized"]),
            attrs=dict(item["attrs"]),
            weight_key=item.get("weight_key"),
            bias_key=item.get("bias_key"),
            multiplier_key=item.get("multiplier_key"),
            shift_key=item.get("shift_key"),
            x_scale=as_array(item["x_scale"], "float32") if item.get("x_scale") is not None else None,
            y_scale=as_array(item["y_scale"], "float32") if item.get("y_scale") is not None else None,
            winograd1d=bool(item.get("winograd1d", False)),
            winograd_weight_key=item.get("winograd_weight_key"),
            winograd_bias_key=item.get("winograd_bias_key"),
            winograd_multiplier_key=item.get("winograd_multiplier_key"),
            winograd_shift_key=item.get("winograd_shift_key"),
            uint8_direct_bias_key=item.get("uint8_direct_bias_key"),
            uint8_direct_multiplier_key=item.get("uint8_direct_multiplier_key"),
            uint8_direct_shift_key=item.get("uint8_direct_shift_key"),
            uint8_direct_winograd_bias_key=item.get("uint8_direct_winograd_bias_key"),
            uint8_direct_winograd_multiplier_key=item.get("uint8_direct_winograd_multiplier_key"),
            uint8_direct_winograd_shift_key=item.get("uint8_direct_winograd_shift_key"),
        )
    return layers


def pads_to_relay(pads: list[int] | tuple[int, ...]) -> tuple[int, ...]:
    pads = tuple(int(v) for v in pads)
    if len(pads) == 4 and pads[0] == pads[2] and pads[1] == pads[3]:
        return (pads[0], pads[1])
    return pads


def np_const(value: Any, dtype: str):
    return relay.const(np.asarray(value).astype(dtype), dtype=dtype)


def is_winograd1d_eligible(layer: ConvLayer, weight: np.ndarray) -> bool:
    attrs = layer.attrs
    return (
        layer.quantized
        and layer.winograd1d
        and layer.winograd_weight_key is not None
        and tuple(weight.shape[2:4]) == (3, 3)
        and tuple(int(v) for v in attrs.get("kernel_shape", [3, 3])) == (3, 3)
        and tuple(int(v) for v in attrs.get("strides", [1, 1])) == (1, 1)
        and tuple(int(v) for v in attrs.get("dilations", [1, 1])) == (1, 1)
        and int(attrs.get("group", 1)) == 1
    )


def call_with_optional_out_dtype(func, args: list[Any], out_dtype: str | None = None):
    if out_dtype:
        try:
            return func(*args, out_dtype=out_dtype)
        except TypeError:
            widened = [relay.cast(arg, out_dtype) for arg in args]
            return func(*widened)
    return func(*args)


def relay_clip(x, a_min: float, a_max: float, out_dtype: str | None = None):
    if out_dtype:
        try:
            return relay.op.clip(x, a_min=a_min, a_max=a_max, out_dtype=out_dtype)
        except TypeError:
            return relay.cast(relay.op.clip(x, a_min=a_min, a_max=a_max), out_dtype)
    return relay.op.clip(x, a_min=a_min, a_max=a_max)


def relay_bias_add(x, bias, out_dtype: str | None = None):
    if out_dtype:
        try:
            return relay.nn.bias_add(x, bias, axis=1, out_dtype=out_dtype)
        except TypeError:
            return relay.cast(relay.nn.bias_add(x, bias, axis=1), out_dtype)
    return relay.nn.bias_add(x, bias, axis=1)


def relay_round_right_shift(x, shift, out_dtype: str = "int64"):
    try:
        return relay.op.round_right_shift(x, shift, out_dtype=out_dtype, mode="round")
    except TypeError:
        try:
            return relay.op.round_right_shift(x, shift, out_dtype=out_dtype)
        except TypeError:
            return relay.op.round_right_shift(x, shift)


def relay_relu_right_shift(x, shift: int, out_dtype: str = "int32"):
    op = getattr(relay.nn, "relu_right_shift", None)
    if op is None:
        raise RuntimeError("relay.nn.relu_right_shift is unavailable in this TyTVM build")
    try:
        return op(x, np_const(np.array(shift, dtype=np.int32), "int32"), out_dtype=out_dtype, mode="round")
    except TypeError:
        try:
            return op(x, shift, out_dtype=out_dtype, mode="round")
        except TypeError:
            return op(x, shift, mode="round")


def requant_by_ms(x, multiplier: np.ndarray, shift: np.ndarray, *, clip: bool = True):
    m = np.asarray(multiplier, dtype=np.int16)
    s = np.asarray(shift, dtype=np.int32)
    y = call_with_optional_out_dtype(relay.op.multiply, [x, np_const(m, "int16")], "int64")
    y = relay_round_right_shift(y, np_const(s, "int32"), out_dtype="int64")
    if clip:
        y = relay_clip(y, CLIP_MIN_INT8, CLIP_MAX_INT8, out_dtype="int8")
    return y


def requant_by_scale(x, m_real: float | np.ndarray, *, clip: bool = True):
    mult, shift = choose_ms(m_real)
    shape = (-1, 1, 1) if mult.size > 1 else (1, 1, 1)
    return requant_by_ms(x, mult.reshape(shape), shift.reshape(shape), clip=clip)


def requant_by_scale_typed(
    x,
    m_real: float | np.ndarray,
    *,
    max_m: int,
    m_dtype: str,
    mul_out_dtype: str,
    shift_out_dtype: str,
    clip: bool = True,
):
    mult, shift = choose_ms(m_real, max_m=max_m)
    shape = (-1, 1, 1) if mult.size > 1 else (1, 1, 1)
    y = call_with_optional_out_dtype(relay.op.multiply, [x, np_const(mult.reshape(shape), m_dtype)], mul_out_dtype)
    y = relay_round_right_shift(y, np_const(shift.reshape(shape), "int32"), out_dtype=shift_out_dtype)
    if clip:
        y = relay_clip(y, CLIP_MIN_INT8, CLIP_MAX_INT8, out_dtype="int8")
    return y


class QATRelayBuilder:
    def __init__(
        self,
        layers: dict[str, ConvLayer],
        arrays: np.lib.npyio.NpzFile,
        scales: dict[str, dict[str, Any]],
        *,
        input_name: str,
        height: int,
        width: int,
        output_uint8: bool,
        use_winograd1d: bool,
        use_native_leaky: bool,
        leaky_keep_input_scale: bool,
        qlinear_leaky_scales: bool,
        num_blocks: int,
        stop_after: str,
        skip_input_quant: bool,
        conv1_uint8_direct_params: bool,
    ) -> None:
        if not TVM_OK:
            raise RuntimeError("TVM is not installed. Use --dry-run for inspection only.")
        self.layers = layers
        self.arrays = arrays
        self.scales = scales
        self.input_name = input_name
        self.height = int(height)
        self.width = int(width)
        self.output_uint8 = bool(output_uint8)
        self.use_winograd1d = bool(use_winograd1d)
        self.use_native_leaky = bool(use_native_leaky)
        self.leaky_keep_input_scale = bool(leaky_keep_input_scale)
        self.qlinear_leaky_scales = bool(qlinear_leaky_scales)
        self.num_blocks = int(num_blocks)
        self.stop_after = str(stop_after)
        self.skip_input_quant = bool(skip_input_quant)
        self.conv1_uint8_direct_params = bool(conv1_uint8_direct_params)
        self.data = relay.var(input_name, shape=(1, 1, self.height, self.width), dtype="uint8")

    def should_inner_stop(self, idx: int, point: str) -> bool:
        return idx == self.num_blocks and self.stop_after == point

    def arr(self, key: str | None) -> np.ndarray:
        if key is None:
            raise KeyError("Missing array key")
        return self.arrays[key]

    def conv_int8(self, x: QTensor, name: str):
        layer = self.layers[name]
        if not layer.quantized:
            raise ValueError(f"Layer {name} is float, not int8")
        weight = self.arr(layer.weight_key)
        bias = self.arr(layer.bias_key)
        attrs = layer.attrs
        use_u8_direct = (
            name == "conv_1"
            and self.skip_input_quant
            and self.conv1_uint8_direct_params
            and x.dtype == "uint8"
        )
        if self.use_winograd1d and is_winograd1d_eligible(layer, weight):
            op = getattr(relay.nn, "contrib_conv2d_winograd1d_without_weight_transform", None)
            if op is None:
                raise RuntimeError("relay.nn.contrib_conv2d_winograd1d_without_weight_transform is unavailable")
            conv_weight = self.arr(layer.winograd_weight_key)
            if use_u8_direct:
                bias = self.arr(layer.uint8_direct_winograd_bias_key)
                multiplier = self.arr(layer.uint8_direct_winograd_multiplier_key)
                shift = self.arr(layer.uint8_direct_winograd_shift_key)
            else:
                bias = self.arr(layer.winograd_bias_key)
                multiplier = self.arr(layer.winograd_multiplier_key)
                shift = self.arr(layer.winograd_shift_key)
            y = op(
                x.expr,
                np_const(conv_weight, "int8"),
                tile_size=2,
                kernel_size=(3, 3),
                padding=pads_to_relay(attrs.get("pads", [0, 0, 0, 0])),
                strides=(1, 1),
                dilation=(1, 1),
                groups=1,
                channels=int(conv_weight.shape[0]),
                data_layout="NCHW",
                kernel_layout="OIHW",
                out_dtype="int32",
            )
        else:
            if use_u8_direct:
                bias = self.arr(layer.uint8_direct_bias_key)
                multiplier = self.arr(layer.uint8_direct_multiplier_key)
                shift = self.arr(layer.uint8_direct_shift_key)
            else:
                multiplier = self.arr(layer.multiplier_key)
                shift = self.arr(layer.shift_key)
            y = relay.nn.conv2d(
                x.expr,
                np_const(weight, "int8"),
                kernel_size=tuple(int(v) for v in attrs.get("kernel_shape", weight.shape[2:4])),
                padding=pads_to_relay(attrs.get("pads", [0, 0, 0, 0])),
                strides=tuple(int(v) for v in attrs.get("strides", [1, 1])),
                dilation=tuple(int(v) for v in attrs.get("dilations", [1, 1])),
                groups=int(attrs.get("group", 1)),
                channels=int(weight.shape[0]),
                out_dtype="int32",
            )
        y = relay_bias_add(y, np_const(bias, "int32"), out_dtype="int32")
        return requant_by_ms(
            y,
            multiplier,
            shift,
            clip=True,
        )

    def conv_float(self, x: QTensor, name: str):
        layer = self.layers[name]
        if layer.quantized:
            raise ValueError(f"Layer {name} is quantized, not float")
        weight = self.arr(layer.weight_key).astype(np.float16)
        bias = self.arr(layer.bias_key).astype(np.float16)
        attrs = layer.attrs
        y = relay.nn.conv2d(
            x.expr,
            np_const(weight, "float16"),
            kernel_size=tuple(int(v) for v in attrs.get("kernel_shape", weight.shape[2:4])),
            padding=pads_to_relay(attrs.get("pads", [0, 0, 0, 0])),
            strides=tuple(int(v) for v in attrs.get("strides", [1, 1])),
            dilation=tuple(int(v) for v in attrs.get("dilations", [1, 1])),
            groups=int(attrs.get("group", 1)),
            channels=int(weight.shape[0]),
            out_dtype="float16",
        )
        return relay_bias_add(y, np_const(bias, "float16"), out_dtype="float16")

    def conv_int8_q(self, x: QTensor, name: str) -> QTensor:
        y = self.conv_int8(x, name)
        layer = self.layers[name]
        scale = float(layer.y_scale.reshape(-1)[0]) if layer.y_scale is not None else None
        return QTensor(y, scale, "int8", name)

    def input_quantize(self) -> QTensor:
        if self.skip_input_quant:
            # This matches TyTVM PTQ replay: the first conv consumes uint8
            # directly. With --conv1-uint8-direct-params, conv_1 uses bias and
            # M/S regenerated with x_scale=1.0 instead of the QAT fake-quant
            # input scale, so the boundary stays backend-friendly and explicit.
            return QTensor(self.data, 1.0, "uint8", self.input_name)
        # QAT input fake quant: q = round(uint8_pixel / conv_1.input_quant.scale)
        x_scale = float(self.layers["conv_1"].x_scale.reshape(-1)[0])
        x = relay.cast(self.data, "int32")
        return QTensor(requant_by_scale(x, 1.0 / x_scale, clip=True), x_scale, "int8", "input_quant")

    def leaky_relu_int8(self, x: QTensor, output_scale_key: str, negative_slope: float = 0.05) -> QTensor:
        if x.scale is None:
            raise ValueError(f"Missing input scale for LeakyReLU {x.name}")
        output_scale = scalar_scale(self.scales, output_scale_key)
        if self.use_native_leaky:
            # Match TyTVM PTQ lowering: alpha is represented in Q11, then
            # relu_right_shift(11) restores the int domain. A separate requant
            # keeps the QAT activation output scale when it differs from conv_y.
            alpha_q11 = int(round(negative_slope * (1 << 11)))
            y = relay.nn.leaky_relu(x.expr, alpha=alpha_q11, out_dtype="int32")
            y = relay_relu_right_shift(y, 11, out_dtype="int32")
            if self.leaky_keep_input_scale:
                return QTensor(relay_clip(y, CLIP_MIN_INT8, CLIP_MAX_INT8, out_dtype="int8"), x.scale, "int8", output_scale_key)
            return QTensor(requant_by_scale(y, x.scale / output_scale, clip=True), output_scale, "int8", output_scale_key)

        zero = np_const(np.array(0, dtype=np.int8), "int8")
        pos = call_with_optional_out_dtype(relay.op.maximum, [x.expr, zero], None)
        neg = call_with_optional_out_dtype(relay.op.minimum, [x.expr, zero], None)
        pos = requant_by_scale(pos, x.scale / output_scale, clip=False)
        neg = requant_by_scale(neg, x.scale * negative_slope / output_scale, clip=False)
        y = call_with_optional_out_dtype(relay.op.add, [pos, neg], "int64")
        return QTensor(relay_clip(y, CLIP_MIN_INT8, CLIP_MAX_INT8, out_dtype="int8"), output_scale, "int8", output_scale_key)

    def add_int8(
        self,
        lhs: QTensor,
        rhs: QTensor,
        add_name: str,
        *,
        lhs_scale_override: float | None = None,
        rhs_scale_override: float | None = None,
    ) -> QTensor:
        lhs_scale = lhs_scale_override if lhs_scale_override is not None else lhs.scale
        rhs_scale = rhs_scale_override if rhs_scale_override is not None else rhs.scale
        if lhs_scale is None or rhs_scale is None:
            raise ValueError(f"Missing add input scale for {add_name}: lhs={lhs.scale}, rhs={rhs.scale}")
        out_scale = scalar_scale(self.scales, f"{add_name}.output_quant")
        mid_scale = max(float(lhs_scale), float(rhs_scale))

        # Match TyTVM PTQ residual-add lowering: each branch is requanted and
        # clipped to int8 before int32 add; the add result is requanted once.
        lhs_q = requant_by_scale_typed(
            lhs.expr,
            float(lhs_scale) / mid_scale,
            max_m=127,
            m_dtype="int8",
            mul_out_dtype="int32",
            shift_out_dtype="int32",
            clip=True,
        )
        rhs_q = requant_by_scale_typed(
            rhs.expr,
            float(rhs_scale) / mid_scale,
            max_m=127,
            m_dtype="int8",
            mul_out_dtype="int32",
            shift_out_dtype="int32",
            clip=True,
        )
        y = call_with_optional_out_dtype(relay.op.add, [lhs_q, rhs_q], "int32")
        return QTensor(
            requant_by_scale_typed(
                y,
                mid_scale / out_scale,
                max_m=32767,
                m_dtype="int16",
                mul_out_dtype="int64",
                shift_out_dtype="int64",
                clip=True,
            ),
            out_scale,
            "int8",
            add_name,
        )

    def requant_int8(self, x: QTensor, output_scale_key: str, name: str) -> QTensor:
        if x.scale is None:
            raise ValueError(f"Missing requant input scale for {name}")
        out_scale = scalar_scale(self.scales, output_scale_key)
        return QTensor(
            requant_by_scale(x.expr, float(x.scale) / out_scale, clip=True),
            out_scale,
            "int8",
            name,
        )

    def resize_to_input(self, x: QTensor) -> QTensor:
        kwargs = {
            "size": (self.height, self.width),
            "layout": "NCHW",
            "method": "linear",
            "coordinate_transformation_mode": "half_pixel",
            "rounding_method": "floor",
            "cubic_alpha": -0.75,
        }
        try:
            y = relay.image.resize2d(x.expr, **kwargs)
        except TypeError:
            kwargs.pop("cubic_alpha", None)
            y = relay.image.resize2d(x.expr, **kwargs)
        return QTensor(y, x.scale, x.dtype, f"{x.name}.resize")

    def esa(self, x: QTensor, block: str, idx: int) -> QTensor:
        # x is c5 output in int8. The attention multiply intentionally leaves
        # the integer path and returns to int8 only after sigmoid(feature) * x.
        feature_int8 = x
        if feature_int8.scale is None:
            raise ValueError(f"Missing ESA feature scale for {block}")
        feature_scale = feature_int8.scale

        c1_ = self.conv_int8_q(x, f"{block}.esa.conv1")
        if self.should_inner_stop(idx, "esa_c1"):
            return c1_
        c1 = self.conv_int8_q(c1_, f"{block}.esa.conv2")
        pooled = relay.nn.max_pool2d(
            c1.expr,
            pool_size=(7, 7),
            strides=(3, 3),
            padding=(0, 0, 0, 0),
            layout="NCHW",
            ceil_mode=False,
        )
        pooled = QTensor(pooled, c1.scale, "int8", f"{block}.esa.pool")
        if self.should_inner_stop(idx, "esa_pool"):
            return pooled
        pooled = self.requant_int8(
            pooled,
            f"{block}.esa.conv3.input_quant",
            f"{block}.esa.pool.input_quant",
        )
        if self.should_inner_stop(idx, "esa_pool_requant"):
            return pooled
        c3 = self.conv_int8_q(pooled, f"{block}.esa.conv3")
        if self.should_inner_stop(idx, "esa_c3"):
            return c3
        c3 = self.resize_to_input(c3)
        if self.should_inner_stop(idx, "esa_c3_resize"):
            return c3
        cf = self.conv_int8_q(c1_, f"{block}.esa.conv_f")
        if self.should_inner_stop(idx, "esa_cf"):
            return cf
        c4_in = self.add_int8(c3, cf, f"{block}.esa.add")
        if self.should_inner_stop(idx, "esa_add"):
            return c4_in
        c4 = self.conv_int8_q(c4_in, f"{block}.esa.conv4")
        if self.should_inner_stop(idx, "esa_conv4"):
            return c4

        if c4.scale is None:
            raise ValueError(f"Missing ESA mask scale for {block}")
        c4_scale = c4.scale
        mask = relay.cast(c4.expr, "float16")
        mask = relay.multiply(mask, np_const(np.array(c4_scale, dtype=np.float16), "float16"))
        mask = relay.op.sigmoid(mask)
        if self.should_inner_stop(idx, "esa_mask"):
            return QTensor(mask, None, "float16", f"{block}.esa.mask")

        feature = relay.cast(feature_int8.expr, "float16")
        feature = relay.multiply(feature, np_const(np.array(feature_scale, dtype=np.float16), "float16"))
        y = relay.multiply(feature, mask)

        out_scale = scalar_scale(self.scales, f"{block}.esa.mul.output_quant")
        y = relay.multiply(y, np_const(np.array(1.0 / out_scale, dtype=np.float16), "float16"))
        y = relay.round(y)
        y = relay_clip(y, CLIP_MIN_INT8, CLIP_MAX_INT8)
        y = relay.cast(y, "int8")
        y = QTensor(y, out_scale, "int8", f"{block}.esa.mul")
        if self.should_inner_stop(idx, "esa_out"):
            return y
        return y

    def rlfb(self, x: QTensor, idx: int) -> QTensor:
        block = f"block_{idx}"
        residual = x

        y = self.conv_int8_q(x, f"{block}.c1_r")
        y = self.leaky_relu_int8(
            y,
            f"{block}.c2_r.input_quant" if self.qlinear_leaky_scales else f"{block}.act.output_quant",
        )
        if self.should_inner_stop(idx, "block_c1"):
            return y
        y = self.conv_int8_q(y, f"{block}.c2_r")
        y = self.leaky_relu_int8(
            y,
            f"{block}.c3_r.input_quant" if self.qlinear_leaky_scales else f"{block}.act_1.output_quant",
        )
        if self.should_inner_stop(idx, "block_c2"):
            return y
        y = self.conv_int8_q(y, f"{block}.c3_r")
        y = self.leaky_relu_int8(
            y,
            f"{block}.add.lhs_quant" if self.qlinear_leaky_scales else f"{block}.act_2.output_quant",
        )
        if self.should_inner_stop(idx, "block_c3"):
            return y
        y = self.add_int8(y, residual, f"{block}.add")
        if self.should_inner_stop(idx, "block_add"):
            return y
        y = self.conv_int8_q(y, f"{block}.c5")
        if self.should_inner_stop(idx, "block_c5"):
            return y
        return self.esa(y, block, idx)

    def final_upsampler(self, x: QTensor) -> QTensor:
        final = self.layers["upsampler.0"]
        if final.quantized:
            yq = self.conv_int8_q(x, "upsampler.0")
            y = relay.nn.depth_to_space(yq.expr, block_size=4, layout="NCHW", mode="CRD")
            if not self.output_uint8:
                return QTensor(y, yq.scale, "int8", "depth_to_space")
            if yq.scale is None:
                raise ValueError("Missing upsampler.0 output scale")
            scale = yq.scale
            y = relay.cast(y, "float16")
            y = relay.multiply(y, np_const(np.array(scale, dtype=np.float16), "float16"))
        else:
            if x.scale is None:
                raise ValueError("Missing float upsampler input scale")
            y = relay.cast(x.expr, "float16")
            scale = x.scale
            y = relay.multiply(y, np_const(np.array(scale, dtype=np.float16), "float16"))
            y = self.conv_float(QTensor(y, None, "float16", "upsampler_float_input"), "upsampler.0")
            y = relay.nn.depth_to_space(y, block_size=4, layout="NCHW", mode="CRD")
            if not self.output_uint8:
                return QTensor(y, None, "float16", "depth_to_space")

        y = relay_clip(y, 0.0, 255.0)
        y = relay.round(y)
        return QTensor(relay.cast(y, "uint8"), 1.0, "uint8", "output")

    def build(self):
        y0 = self.input_quantize()
        out_feature = self.conv_int8_q(y0, "conv_1")
        if self.stop_after == "conv1":
            y = out_feature
            return self.finish(y)

        y = out_feature
        for idx in range(1, self.num_blocks + 1):
            y = self.rlfb(y, idx)
            if self.stop_after in INNER_STOP_POINTS and idx == self.num_blocks:
                return self.finish(y)
        if self.stop_after == "blocks":
            return self.finish(y)

        y = self.conv_int8_q(y, "conv_2")
        if self.stop_after == "conv2":
            return self.finish(y)

        y = self.add_int8(y, out_feature, "add")
        if self.stop_after == "global_add":
            return self.finish(y)

        y = self.final_upsampler(y)
        return self.finish(y)

    def finish(self, y: QTensor):
        func = relay.Function([self.data], y.expr)
        if IRModule is not None and hasattr(relay, "transform"):
            mod = IRModule.from_expr(func)
            return relay.transform.InferType()(mod)
        if hasattr(relay, "Module") and hasattr(relay.Module, "from_expr"):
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


def save_tyassist_quantized_json(relay_json_path: Path, quantized_json_path: Path) -> None:
    """Write the same JSON-string wrapper TyAssist uses for quantized.json."""
    relay_json_text = relay_json_path.read_text(encoding="utf-8")
    quantized_json_path.write_text(json.dumps(relay_json_text), encoding="utf-8")


def dry_run(
    layers: dict[str, ConvLayer],
    scales: dict[str, dict[str, Any]],
    height: int,
    width: int,
    use_winograd1d: bool,
) -> None:
    quantized = sum(1 for layer in layers.values() if layer.quantized)
    floating = sum(1 for layer in layers.values() if not layer.quantized)
    winograd = 0
    if use_winograd1d:
        arrays = np.load(DEFAULT_PARAM_NPZ if DEFAULT_PARAM_NPZ.exists() else Path("missing.npz")) if DEFAULT_PARAM_NPZ.exists() else None
        if arrays is not None:
            for layer in layers.values():
                if layer.weight_key and layer.weight_key in arrays and is_winograd1d_eligible(layer, arrays[layer.weight_key]):
                    winograd += 1
    print(f"[INFO] TVM available: {TVM_OK}")
    if not TVM_OK and TVM_IMPORT_ERROR is not None:
        print(f"[INFO] TVM import error: {TVM_IMPORT_ERROR!r}")
    print(f"[INFO] input: uint8 NCHW=(1,1,{height},{width})")
    print(f"[INFO] conv layers: quantized={quantized} float={floating}")
    print(f"[INFO] winograd1d enabled={use_winograd1d} eligible={winograd if use_winograd1d else 0}")
    print("[INFO] topology:")
    print("  optional input_quant -> conv_1")
    print("  repeat 6x: c1_r+act -> c2_r+act_1 -> c3_r+act_2 -> add -> c5 -> ESA")
    print("  conv_2 -> global add -> upsampler.0 -> depth_to_space(x4)")
    print("[INFO] quantized boundaries:")
    print("  Conv: int8 conv + int32 bias + M/S requant + int8 clip [-128,127]")
    print("  LeakyReLU: TyTVM native nn.leaky_relu + relu_right_shift; optional expanded max/min fallback")
    print("  Add: PTQ-style branch requant+clip -> int32 add -> post requant+clip")
    print("  ESA Mul: int8 -> fp16 sigmoid/mul island -> output requant int8")
    print(f"[INFO] scale entries: {len(scales)}")
    for name in ["conv_1", "block_1.c1_r", "block_1.esa.conv4", "conv_2", "upsampler.0"]:
        layer = layers[name]
        print(f"  {name}: source={layer.source} quantized={layer.quantized} attrs={layer.attrs}")


def main() -> None:
    parser = argparse.ArgumentParser(description="Build QAT RLFN x4 Relay from mixed QDQ/QLinearConv params.")
    parser.add_argument("--params-json", type=Path, default=DEFAULT_PARAM_JSON)
    parser.add_argument("--params-npz", type=Path, default=DEFAULT_PARAM_NPZ)
    parser.add_argument("--scales", type=Path, default=DEFAULT_SCALE_JSON)
    parser.add_argument("--out-dir", type=Path, default=DEFAULT_OUT_DIR)
    parser.add_argument("--model-name", default=DEFAULT_MODEL_NAME)
    parser.add_argument("--height", type=int, default=160)
    parser.add_argument("--width", type=int, default=240)
    parser.add_argument("--input-name", default="input")
    parser.add_argument("--output-float", action="store_true", help="Keep final output float/int8 instead of uint8.")
    parser.add_argument("--no-winograd1d", action="store_true", help="Use plain nn.conv2d for all QAT conv layers.")
    parser.add_argument("--expanded-leaky", action="store_true", help="Use explicit max/min LeakyReLU instead of TyTVM native nn.leaky_relu.")
    parser.add_argument("--leaky-keep-input-scale", action="store_true", help="Do not requant LeakyReLU to QAT act scale; match PTQ conv-scale LeakyReLU.")
    parser.add_argument("--qlinear-leaky-scales", action="store_true", help="Use ORT QLinearLeakyRelu output scales: c2/c3 input scales and block add lhs scale.")
    parser.add_argument("--skip-input-quant", action="store_true", help="Let conv_1 consume uint8 input directly like TyTVM PTQ replay.")
    parser.add_argument(
        "--conv1-uint8-direct-params",
        action="store_true",
        help="With --skip-input-quant, use conv_1 bias/M/S regenerated for uint8 direct input scale=1.0.",
    )
    parser.add_argument("--num-blocks", type=int, default=6, choices=range(1, 7), help="Build only the first N RLFB blocks.")
    parser.add_argument(
        "--stop-after",
        default="upsample",
        choices=["conv1", *sorted(INNER_STOP_POINTS), "blocks", "conv2", "global_add", "upsample"],
        help="Partial build stop point for backend bisection.",
    )
    parser.add_argument("--dry-run", action="store_true")
    parser.add_argument("--skip-deepeye", action="store_true")
    parser.add_argument(
        "--write-quantized-json",
        action="store_true",
        help="Also write TyAssist-style quantized.json as a JSON-encoded Relay JSON string.",
    )
    args = parser.parse_args()
    if args.qlinear_leaky_scales and args.leaky_keep_input_scale:
        parser.error("--qlinear-leaky-scales conflicts with --leaky-keep-input-scale")

    layers = load_layers(args.params_json)
    scales = json.loads(args.scales.read_text(encoding="utf-8"))
    args.out_dir.mkdir(parents=True, exist_ok=True)
    use_winograd1d = not args.no_winograd1d

    if args.dry_run:
        dry_run(layers, scales, args.height, args.width, use_winograd1d)
        return

    if not TVM_OK:
        raise RuntimeError("TVM is not installed. Re-run with --dry-run or run inside TyTVM docker.")

    arrays = np.load(args.params_npz)
    builder = QATRelayBuilder(
        layers,
        arrays,
        scales,
        input_name=args.input_name,
        height=args.height,
        width=args.width,
        output_uint8=not args.output_float,
        use_winograd1d=use_winograd1d,
        use_native_leaky=not args.expanded_leaky,
        leaky_keep_input_scale=args.leaky_keep_input_scale,
        qlinear_leaky_scales=args.qlinear_leaky_scales,
        num_blocks=args.num_blocks,
        stop_after=args.stop_after,
        skip_input_quant=args.skip_input_quant,
        conv1_uint8_direct_params=args.conv1_uint8_direct_params,
    )
    mod = builder.build()
    main_func = get_main_func(mod)

    relay_path = args.out_dir / f"{args.model_name}.relay"
    relay_path.write_text(str(mod), encoding="utf-8")
    print(f"[OK] wrote Relay text: {relay_path}")

    json_path = args.out_dir / f"{args.model_name}.json"
    if save_relay_json(mod, json_path):
        print(f"[OK] wrote Relay json: {json_path}")
        if args.write_quantized_json:
            quantized_json_path = args.out_dir / "quantized.json"
            save_tyassist_quantized_json(json_path, quantized_json_path)
            print(f"[OK] wrote TyAssist-style quantized json: {quantized_json_path}")
    else:
        print("[Skip] Relay json export is unavailable in this TVM build")

    try:
        from tvm.contrib.export import RelayExporter

        visual_path = args.out_dir / "relay_visual.onnx"
        RelayExporter().save(main_func, str(visual_path), None)
        print(f"[OK] wrote Relay visual ONNX: {visual_path}")
    except Exception as exc:
        print(f"[Skip] Relay visual export failed: {exc}")

    if args.skip_deepeye:
        return

    try:
        import deepeye

        input_info = {args.input_name: {"layout": "NCHW", "dtype": "uint8"}}
        print("[INFO] calling deepeye.make_netbin()")
        deepeye.make_netbin(
            main_func,
            "nnp310",
            str(args.out_dir),
            input_info,
            params=None,
            model_name=args.model_name,
            debug_level=0,
            opt_cfg={"SUPPRESS_LONG_FUNC": False, "FUNC_RUN_TIME_MAX": 0},
            extra_info="",
        )
        print(f"[OK] deepeye output dir: {args.out_dir}")
    except Exception as exc:
        print(f"[Skip] deepeye.make_netbin failed: {exc}")


if __name__ == "__main__":
    main()
