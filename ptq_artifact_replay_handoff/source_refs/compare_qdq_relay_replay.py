#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Compare QAT PyTorch/QDQ ONNX against the hand-written Relay replay path.

This is a numerical bisection tool, not a compiler entry point.  It reuses the
same mixed manifest consumed by rlfn_x4_build_relay_qat.py and lets us toggle
the places where the Relay graph intentionally differs from the exported QDQ
graph:

  * input boundary: QAT signed input quant vs Relay uint8 direct input
  * 3x3 conv weight: normal QDQ int8 weight vs parser-derived Winograd weight
  * LeakyReLU: QAT fake-quant output scale vs Relay native int8 keep-scale
  * Add: QAT fake-quant lhs/rhs/output vs Relay PTQ-style branch requant
  * ESA sigmoid/mul island: fp32 vs fp16

The Winograd replay is an approximation: it dequantizes parser-derived
transformed int8 weights and projects them back to an equivalent spatial 3x3
weight.  That isolates transform scale/rounding error before requiring an exact
Python implementation of TyTVM's contrib Winograd1D operator.
"""

from __future__ import annotations

import argparse
import json
import sys
from dataclasses import dataclass
from pathlib import Path
from typing import Any

import numpy as np
import onnxruntime as ort
import torch
import torch.nn.functional as F

THIS_DIR = Path(__file__).resolve().parent
QAT_ROOT = THIS_DIR.parent
STD_ROOT = QAT_ROOT / "rlfn_x4_standard"
if str(QAT_ROOT) not in sys.path:
    sys.path.insert(0, str(QAT_ROOT))
if str(STD_ROOT) not in sys.path:
    sys.path.insert(0, str(STD_ROOT))
if str(THIS_DIR) not in sys.path:
    sys.path.insert(0, str(THIS_DIR))

from export_rlfn_qdq import load_qat_model  # noqa: E402
from rlfn_x4_build_relay_qat import choose_ms, load_layers  # noqa: E402


ROOT = QAT_ROOT
DEFAULT_QDQ = ROOT / "onnx_smoke_int8_final/rlfn_x4_qat_v2_qdq.onnx"
DEFAULT_ORT_REFERENCE = DEFAULT_QDQ
DEFAULT_META = ROOT / "onnx_smoke_int8_final/rlfn_x4_qat_v2_export_meta.json"
DEFAULT_SCALES = ROOT / "onnx_smoke_int8_final/rlfn_x4_qat_v2_quant_scales.json"
DEFAULT_PARAMS_JSON = ROOT / "make_relay/out_qat_params_int8_final/conv_params.json"
DEFAULT_PARAMS_NPZ = ROOT / "make_relay/out_qat_params_int8_final/conv_params.npz"
DEFAULT_INPUT_Y = Path("/mnt/d/molchip_SR/repos/RLFN/data/akiyo_cif_240x160.yuv")
CLIP_MIN_INT8 = -128
CLIP_MAX_INT8 = 127


@dataclass
class QT:
    q: np.ndarray
    scale: float
    name: str

    def f32(self) -> np.ndarray:
        return self.q.astype(np.float32) * np.float32(self.scale)


@dataclass(frozen=True)
class ReplayConfig:
    name: str
    input_mode: str = "qat"
    conv_mode: str = "plain_int"
    leaky_mode: str = "qat"
    add_mode: str = "qat"
    esa_dtype: str = "fp32"
    output_uint8: bool = False


def scalar_scale(scales: dict[str, dict[str, Any]], key: str) -> float:
    arr = np.asarray(scales[key]["scale"], dtype=np.float32).reshape(-1)
    if arr.size != 1:
        raise ValueError(f"expected scalar scale for {key}, got {arr.shape}")
    return float(arr[0])


def quantize_s8(x: np.ndarray, scale: float) -> np.ndarray:
    q = np.rint(x.astype(np.float32) / np.float32(scale))
    return np.clip(q, CLIP_MIN_INT8, CLIP_MAX_INT8).astype(np.int16)


def quantize_u8(x: np.ndarray) -> np.ndarray:
    q = np.rint(x.astype(np.float32))
    return np.clip(q, 0, 255).astype(np.uint8)


def round_right_shift(x: np.ndarray, shift: np.ndarray) -> np.ndarray:
    denom = np.power(2.0, shift.astype(np.float64))
    return np.rint(x.astype(np.float64) / denom).astype(np.int64)


def requant_by_ms(acc: np.ndarray, multiplier: np.ndarray, shift: np.ndarray, clip: bool = True) -> np.ndarray:
    m = np.asarray(multiplier, dtype=np.int64).reshape(1, -1, 1, 1)
    s = np.asarray(shift, dtype=np.int32).reshape(1, -1, 1, 1)
    y = round_right_shift(acc.astype(np.int64) * m, s)
    if clip:
        y = np.clip(y, CLIP_MIN_INT8, CLIP_MAX_INT8)
    return y.astype(np.int16)


def requant_by_scale(q: np.ndarray, real_multiplier: float | np.ndarray, *, max_m: int = 32767, clip: bool = True) -> np.ndarray:
    mult, shift = choose_ms(np.asarray(real_multiplier, dtype=np.float64), max_m=max_m)
    return requant_by_ms(q.astype(np.int64), mult, shift, clip=clip)


def requant_by_scale_i64(q: np.ndarray, real_multiplier: float | np.ndarray, *, max_m: int = 32767) -> np.ndarray:
    mult, shift = choose_ms(np.asarray(real_multiplier, dtype=np.float64), max_m=max_m)
    m = np.asarray(mult, dtype=np.int64).reshape(1, -1, 1, 1)
    s = np.asarray(shift, dtype=np.int32).reshape(1, -1, 1, 1)
    return round_right_shift(q.astype(np.int64) * m, s)


def conv2d_np(x: np.ndarray, w: np.ndarray, bias: np.ndarray | None, attrs: dict[str, Any]) -> np.ndarray:
    pads = tuple(int(v) for v in attrs.get("pads", [0, 0, 0, 0]))
    strides = tuple(int(v) for v in attrs.get("strides", [1, 1]))
    dilations = tuple(int(v) for v in attrs.get("dilations", [1, 1]))
    groups = int(attrs.get("group", 1))
    xt = torch.from_numpy(x.astype(np.float32))
    wt = torch.from_numpy(w.astype(np.float32))
    bt = torch.from_numpy(bias.astype(np.float32)) if bias is not None else None
    if len(pads) == 4 and any(pads):
        xt = F.pad(xt, (pads[1], pads[3], pads[0], pads[2]))
        padding = (0, 0)
    else:
        padding = (0, 0)
    y = F.conv2d(xt, wt, bt, stride=strides, padding=padding, dilation=dilations, groups=groups)
    return y.detach().cpu().numpy()


def resize_half_pixel_floor_np(x: np.ndarray, out_h: int, out_w: int) -> np.ndarray:
    """NCHW bilinear resize matching Relay resize2d half_pixel/floor settings."""
    n, c, in_h, in_w = x.shape
    del n, c
    yy = (np.arange(out_h, dtype=np.float32) + np.float32(0.5)) * np.float32(in_h / out_h) - np.float32(0.5)
    xx = (np.arange(out_w, dtype=np.float32) + np.float32(0.5)) * np.float32(in_w / out_w) - np.float32(0.5)
    y0_raw = np.floor(yy).astype(np.int64)
    x0_raw = np.floor(xx).astype(np.int64)
    wy = (yy - y0_raw.astype(np.float32)).reshape(1, 1, out_h, 1)
    wx = (xx - x0_raw.astype(np.float32)).reshape(1, 1, 1, out_w)
    y0 = np.clip(y0_raw, 0, in_h - 1)
    x0 = np.clip(x0_raw, 0, in_w - 1)
    y1 = np.clip(y0_raw + 1, 0, in_h - 1)
    x1 = np.clip(x0_raw + 1, 0, in_w - 1)
    xf = x.astype(np.float32)
    v00 = xf[:, :, y0, :][:, :, :, x0]
    v01 = xf[:, :, y0, :][:, :, :, x1]
    v10 = xf[:, :, y1, :][:, :, :, x0]
    v11 = xf[:, :, y1, :][:, :, :, x1]
    top = v00 * (np.float32(1.0) - wx) + v01 * wx
    bottom = v10 * (np.float32(1.0) - wx) + v11 * wx
    return top * (np.float32(1.0) - wy) + bottom * wy


def winograd1d_inverse_weight(u_deq: np.ndarray) -> np.ndarray:
    g_t = np.array(
        [
            [1.0, 0.5, 0.5, 0.0],
            [0.0, 0.5, -0.5, 0.0],
            [0.0, 0.5, 0.5, 1.0],
        ],
        dtype=np.float32,
    )
    return np.matmul(u_deq.astype(np.float32), np.linalg.pinv(g_t).astype(np.float32))


def load_input_y(path: Path, height: int, width: int) -> np.ndarray:
    raw = np.fromfile(path, dtype=np.uint8)
    need = height * width
    if raw.size < need:
        raise ValueError(f"{path} has {raw.size} bytes, need at least {need}")
    return raw[:need].reshape(1, 1, height, width).astype(np.float32)


def metrics(a: np.ndarray, b: np.ndarray) -> dict[str, float]:
    aa = a.astype(np.float32)
    bb = b.astype(np.float32)
    d = aa - bb
    ad = np.abs(d)
    return {
        "max": float(ad.max()),
        "mean": float(ad.mean()),
        "rmse": float(np.sqrt(np.mean(d * d))),
        "p99": float(np.percentile(ad, 99.0)),
    }


def fmt_metrics(m: dict[str, float]) -> str:
    return f"max={m['max']:.6g} mean={m['mean']:.6g} rmse={m['rmse']:.6g} p99={m['p99']:.6g}"


class RelayReplay:
    def __init__(
        self,
        layers: dict[str, Any],
        arrays: np.lib.npyio.NpzFile,
        scales: dict[str, dict[str, Any]],
        manifest_by_name: dict[str, dict[str, Any]],
        cfg: ReplayConfig,
        height: int,
        width: int,
    ) -> None:
        self.layers = layers
        self.arrays = arrays
        self.scales = scales
        self.manifest_by_name = manifest_by_name
        self.cfg = cfg
        self.height = height
        self.width = width
        self.features: dict[str, np.ndarray] = {}

    def arr(self, key: str | None) -> np.ndarray:
        if key is None:
            raise KeyError("missing manifest array key")
        return self.arrays[key]

    def is_wino(self, name: str) -> bool:
        layer = self.layers[name]
        return (
            self.cfg.conv_mode == "winograd_inverse"
            and bool(layer.winograd1d)
            and layer.winograd_weight_key is not None
            and tuple(self.arr(layer.weight_key).shape[2:4]) == (3, 3)
            and tuple(int(v) for v in layer.attrs.get("strides", [1, 1])) == (1, 1)
        )

    def use_float_conv(self, name: str) -> bool:
        layer = self.layers[name]
        if self.cfg.conv_mode == "plain_float":
            return True
        if self.cfg.conv_mode == "qlinear_hybrid":
            # ORT's optimized graph is mixed: fused QLinearConv nodes use int
            # semantics, while the remaining QDQ Conv nodes still execute as
            # DQ -> float Conv -> Q. Mirror that split for the deployment
            # reference replay.
            return layer.source == "qdq"
        return False

    def input_quant(self, x: np.ndarray) -> QT:
        if self.cfg.input_mode in {"relay_uint8", "relay_uint8_fixed"}:
            return QT(np.clip(np.rint(x), 0, 255).astype(np.int16), 1.0, "input_uint8")
        scale = float(self.layers["conv_1"].x_scale.reshape(-1)[0])
        return QT(quantize_s8(x, scale), scale, "input_quant")

    def conv(self, x: QT, name: str) -> QT:
        layer = self.layers[name]
        y_scale = float(layer.y_scale.reshape(-1)[0])
        use_u8_direct = name == "conv_1" and self.cfg.input_mode == "relay_uint8_fixed"
        if self.is_wino(name):
            u_q = self.arr(layer.winograd_weight_key).astype(np.float32)
            manifest_w_scale = np.asarray(self.manifest_by_name[name]["winograd_w_scale"], dtype=np.float32)
            u_deq = u_q * manifest_w_scale.reshape(-1, 1, 1, 1)
            w = winograd1d_inverse_weight(u_deq)
            bias_key = layer.uint8_direct_winograd_bias_key if use_u8_direct else layer.winograd_bias_key
            bq = self.arr(bias_key).astype(np.float32)
            bias = bq * (np.float32(x.scale) * manifest_w_scale.astype(np.float32))
            y_float = conv2d_np(x.f32(), w, bias, layer.attrs)
            out = QT(quantize_s8(y_float, y_scale), y_scale, name)
            self.features[name] = out.f32()
            return out

        if self.use_float_conv(name):
            item = self.manifest_by_name[name]
            w_scale = np.asarray(item["w_scale"], dtype=np.float32)
            w = self.arr(layer.weight_key).astype(np.float32) * w_scale.reshape(-1, 1, 1, 1)
            bias_key = layer.uint8_direct_bias_key if use_u8_direct else layer.bias_key
            bq = self.arr(bias_key).astype(np.float32)
            bias = bq * (np.float32(x.scale) * w_scale.astype(np.float32))
            y_float = conv2d_np(x.f32(), w, bias, layer.attrs)
            out = QT(quantize_s8(y_float, y_scale), y_scale, name)
            self.features[name] = out.f32()
            return out

        w = self.arr(layer.weight_key).astype(np.float32)
        acc = conv2d_np(x.q.astype(np.float32), w, None, layer.attrs)
        acc = np.rint(acc).astype(np.int64)
        bias_key = layer.uint8_direct_bias_key if use_u8_direct else layer.bias_key
        multiplier_key = layer.uint8_direct_multiplier_key if use_u8_direct else layer.multiplier_key
        shift_key = layer.uint8_direct_shift_key if use_u8_direct else layer.shift_key
        bias = self.arr(bias_key).astype(np.int64).reshape(1, -1, 1, 1)
        acc = acc + bias
        if self.cfg.conv_mode == "exact_int_scale":
            item = self.manifest_by_name[name]
            w_scale = np.asarray(item["w_scale"], dtype=np.float64).reshape(1, -1, 1, 1)
            real_multiplier = np.float64(x.scale) * w_scale / np.float64(y_scale)
            yq = np.rint(acc.astype(np.float64) * real_multiplier)
            yq = np.clip(yq, CLIP_MIN_INT8, CLIP_MAX_INT8).astype(np.int16)
            out = QT(yq, y_scale, name)
            self.features[name] = out.f32()
            return out
        yq = requant_by_ms(acc, self.arr(multiplier_key), self.arr(shift_key), clip=True)
        out = QT(yq, y_scale, name)
        self.features[name] = out.f32()
        return out

    def leaky(self, x: QT, scale_key: str, feature_name: str | None = None) -> QT:
        name = feature_name or scale_key
        if self.cfg.leaky_mode == "relay_keep":
            alpha_q11 = int(round(0.05 * (1 << 11)))
            q = x.q.astype(np.int64)
            # TyTVM's native integer LeakyReLU uses Q11 for the negative slope.
            # The net effect after relu_right_shift(11) is identity for the
            # positive branch and round(q * alpha_q11 / 2^11) for negatives.
            y = np.where(q >= 0, q, np.rint(q.astype(np.float64) * alpha_q11 / float(1 << 11)))
            y = np.clip(y, CLIP_MIN_INT8, CLIP_MAX_INT8).astype(np.int16)
            out = QT(y, x.scale, name)
            self.features[name] = out.f32()
            return out
        out_scale = scalar_scale(self.scales, scale_key)
        y_float = np.where(x.q >= 0, x.f32(), x.f32() * np.float32(0.05))
        out = QT(quantize_s8(y_float, out_scale), out_scale, name)
        self.features[name] = out.f32()
        return out

    def add(self, lhs: QT, rhs: QT, add_name: str) -> QT:
        out_scale = scalar_scale(self.scales, f"{add_name}.output_quant")
        add_mode = self.cfg.add_mode
        if add_mode == "relay_block_only":
            add_mode = "relay" if add_name.startswith("block_") and ".esa." not in add_name else "qat"
        elif add_mode == "relay_esa_only":
            add_mode = "relay" if ".esa.add" in add_name else "qat"
        elif add_mode == "relay_global_only":
            add_mode = "relay" if add_name == "add" else "qat"

        if add_mode == "relay":
            mid_scale = max(lhs.scale, rhs.scale)
            lhs_q = requant_by_scale(lhs.q, lhs.scale / mid_scale, max_m=127, clip=True)
            rhs_q = requant_by_scale(rhs.q, rhs.scale / mid_scale, max_m=127, clip=True)
            self.features[f"{add_name}.relay_lhs_mid"] = lhs_q.astype(np.float32) * np.float32(mid_scale)
            self.features[f"{add_name}.relay_rhs_mid"] = rhs_q.astype(np.float32) * np.float32(mid_scale)
            y = lhs_q.astype(np.int64) + rhs_q.astype(np.int64)
            self.features[f"{add_name}.relay_raw"] = y.astype(np.float32) * np.float32(mid_scale)
            yq = requant_by_scale(y, mid_scale / out_scale, max_m=32767, clip=True)
            out = QT(yq, out_scale, add_name)
            self.features[add_name] = out.f32()
            return out

        lhs_scale = scalar_scale(self.scales, f"{add_name}.lhs_quant")
        rhs_scale = scalar_scale(self.scales, f"{add_name}.rhs_quant")
        lhs_q = quantize_s8(lhs.f32(), lhs_scale)
        rhs_q = quantize_s8(rhs.f32(), rhs_scale)
        self.features[f"{add_name}.lhs_quant"] = lhs_q.astype(np.float32) * np.float32(lhs_scale)
        self.features[f"{add_name}.rhs_quant"] = rhs_q.astype(np.float32) * np.float32(rhs_scale)
        if add_mode == "qlinear_ms":
            lhs_y = requant_by_scale_i64(lhs_q, lhs_scale / out_scale, max_m=32767)
            rhs_y = requant_by_scale_i64(rhs_q, rhs_scale / out_scale, max_m=32767)
            self.features[f"{add_name}.raw"] = (lhs_y + rhs_y).astype(np.float32) * np.float32(out_scale)
            yq = np.clip(lhs_y + rhs_y, CLIP_MIN_INT8, CLIP_MAX_INT8).astype(np.int16)
            out = QT(yq, out_scale, add_name)
            self.features[add_name] = out.f32()
            return out

        y_float = lhs_q.astype(np.float32) * lhs_scale + rhs_q.astype(np.float32) * rhs_scale
        self.features[f"{add_name}.raw"] = y_float
        out = QT(quantize_s8(y_float, out_scale), out_scale, add_name)
        self.features[add_name] = out.f32()
        return out

    def max_pool(self, x: QT) -> QT:
        xt = torch.from_numpy(x.q.astype(np.float32))
        y = F.max_pool2d(xt, kernel_size=7, stride=3, padding=0, ceil_mode=False)
        yq = np.rint(y.detach().cpu().numpy()).astype(np.int16)
        self.features[f"{x.name}.pool_raw"] = yq.astype(np.float32) * np.float32(x.scale)
        out = QT(yq, x.scale, f"{x.name}.pool")
        self.features[out.name] = out.f32()
        return out

    def requant(self, x: QT, scale_key: str, feature_name: str | None = None) -> QT:
        out_scale = scalar_scale(self.scales, scale_key)
        out = QT(quantize_s8(x.f32(), out_scale), out_scale, feature_name or scale_key)
        self.features[out.name] = out.f32()
        return out

    def resize(self, x: QT) -> QT:
        if self.cfg.add_mode == "relay":
            y = resize_half_pixel_floor_np(x.q.astype(np.float32), self.height, self.width)
            q = np.clip(np.rint(y), CLIP_MIN_INT8, CLIP_MAX_INT8).astype(np.int16)
            out = QT(q, x.scale, f"{x.name}.resize")
            self.features[out.name] = out.f32()
            return out
        y = resize_half_pixel_floor_np(x.f32(), self.height, self.width)
        out = QT(quantize_s8(y, x.scale), x.scale, f"{x.name}.resize")
        self.features[out.name] = out.f32()
        return out

    def esa(self, x: QT, block: str) -> QT:
        feature = x
        c1_ = self.conv(x, f"{block}.esa.conv1")
        c1 = self.conv(c1_, f"{block}.esa.conv2")
        pooled = self.max_pool(c1)
        pooled = self.requant(
            pooled,
            f"{block}.esa.conv3.input_quant",
            feature_name=f"{block}.esa.conv2.pool.input_quant",
        )
        c3 = self.conv(pooled, f"{block}.esa.conv3")
        c3 = self.resize(c3)
        cf = self.conv(c1_, f"{block}.esa.conv_f")
        c4_in = self.add(c3, cf, f"{block}.esa.add")
        c4 = self.conv(c4_in, f"{block}.esa.conv4")

        dtype = np.float16 if self.cfg.esa_dtype == "fp16" else np.float32
        mask = (c4.q.astype(dtype) * dtype(c4.scale)).astype(dtype)
        mask = (1.0 / (1.0 + np.exp(-mask.astype(np.float32)))).astype(dtype)
        feat = (feature.q.astype(dtype) * dtype(feature.scale)).astype(dtype)
        y = (feat * mask).astype(dtype)
        out_scale = scalar_scale(self.scales, f"{block}.esa.mul.output_quant")
        out = QT(quantize_s8(y.astype(np.float32), out_scale), out_scale, f"{block}.esa.mul")
        self.features[f"{block}.esa.mul"] = out.f32()
        return out

    def block(self, x: QT, idx: int) -> QT:
        block = f"block_{idx}"
        residual = x
        if self.cfg.leaky_mode == "qlinear":
            y = self.leaky(
                self.conv(x, f"{block}.c1_r"),
                f"{block}.c2_r.input_quant",
                feature_name=f"{block}.act.output_quant",
            )
            y = self.leaky(
                self.conv(y, f"{block}.c2_r"),
                f"{block}.c3_r.input_quant",
                feature_name=f"{block}.act_1.output_quant",
            )
            y = self.leaky(
                self.conv(y, f"{block}.c3_r"),
                f"{block}.add.lhs_quant",
                feature_name=f"{block}.act_2.output_quant",
            )
        else:
            y = self.leaky(self.conv(x, f"{block}.c1_r"), f"{block}.act.output_quant")
            y = self.leaky(self.conv(y, f"{block}.c2_r"), f"{block}.act_1.output_quant")
            y = self.leaky(self.conv(y, f"{block}.c3_r"), f"{block}.act_2.output_quant")
        y = self.add(y, residual, f"{block}.add")
        y = self.conv(y, f"{block}.c5")
        y = self.esa(y, block)
        self.features[block] = y.f32()
        return y

    def forward(self, x: np.ndarray) -> tuple[np.ndarray, dict[str, np.ndarray], np.ndarray | None]:
        self.features = {}
        y0 = self.input_quant(x)
        self.features[y0.name] = y0.f32()
        out_feature = self.conv(y0, "conv_1")
        self.features["conv_1"] = out_feature.f32()
        y = out_feature
        for idx in range(1, 7):
            y = self.block(y, idx)
        y = self.conv(y, "conv_2")
        self.features["conv_2"] = y.f32()
        y = self.add(y, out_feature, "add")
        self.features["pre_upsampler"] = y.f32()
        y = self.conv(y, "upsampler.0")
        self.features["upsampler.0"] = y.f32()
        yt = torch.from_numpy(y.f32())
        out_float = F.pixel_shuffle(yt, upscale_factor=4).detach().cpu().numpy()
        self.features["upsampler"] = out_float
        out_u8 = quantize_u8(out_float) if self.cfg.output_uint8 else None
        return out_float, self.features, out_u8


def ort_optimization_level(name: str) -> ort.GraphOptimizationLevel:
    return {
        "disable": ort.GraphOptimizationLevel.ORT_DISABLE_ALL,
        "basic": ort.GraphOptimizationLevel.ORT_ENABLE_BASIC,
        "extended": ort.GraphOptimizationLevel.ORT_ENABLE_EXTENDED,
        "all": ort.GraphOptimizationLevel.ORT_ENABLE_ALL,
    }[name]


def run_ort(onnx_path: Path, x: np.ndarray, *, optimization: str) -> np.ndarray:
    opts = ort.SessionOptions()
    opts.graph_optimization_level = ort_optimization_level(optimization)
    sess = ort.InferenceSession(str(onnx_path), sess_options=opts, providers=["CPUExecutionProvider"])
    inp = sess.get_inputs()[0].name
    return sess.run(None, {inp: x.astype(np.float32)})[0]


def run_pytorch(checkpoint: Path, teacher: Path, x: np.ndarray) -> tuple[np.ndarray, dict[str, np.ndarray]]:
    torch.backends.mkldnn.enabled = False
    device = torch.device("cpu")
    model, _ = load_qat_model(
        checkpoint,
        teacher,
        device,
        float_final_conv=False,
        quantize_mask=False,
        leaky_keep_input_scale=True,
    )
    with torch.no_grad():
        y, features = model(torch.from_numpy(x.astype(np.float32)), return_features=True)
    return y.detach().cpu().numpy(), {k: v.detach().cpu().numpy() for k, v in features.items()}


def print_stage_table(reference: dict[str, np.ndarray], variants: dict[str, dict[str, np.ndarray]]) -> None:
    stages = ["conv_1", "block_1", "block_2", "block_3", "block_4", "block_5", "block_6", "conv_2", "pre_upsampler", "upsampler"]
    print("\n[Stage error vs PyTorch QAT fake-quant features]")
    print("stage              variant                         max        mean       rmse       p99")
    for stage in stages:
        if stage not in reference:
            continue
        for name, feats in variants.items():
            if stage not in feats:
                continue
            m = metrics(feats[stage], reference[stage])
            print(f"{stage:<18} {name:<30} {m['max']:<10.5g} {m['mean']:<10.5g} {m['rmse']:<10.5g} {m['p99']:<10.5g}")


def main() -> None:
    parser = argparse.ArgumentParser(description="Numerically compare QDQ ONNX and QAT Relay replay.")
    parser.add_argument("--qdq", type=Path, default=DEFAULT_QDQ)
    parser.add_argument("--ort-reference", type=Path, default=DEFAULT_ORT_REFERENCE)
    parser.add_argument("--ort-optimization", choices=["disable", "basic", "extended", "all"], default="disable")
    parser.add_argument("--meta", type=Path, default=DEFAULT_META)
    parser.add_argument("--scales", type=Path, default=DEFAULT_SCALES)
    parser.add_argument("--params-json", type=Path, default=DEFAULT_PARAMS_JSON)
    parser.add_argument("--params-npz", type=Path, default=DEFAULT_PARAMS_NPZ)
    parser.add_argument("--input-y", type=Path, default=DEFAULT_INPUT_Y)
    parser.add_argument("--height", type=int, default=160)
    parser.add_argument("--width", type=int, default=240)
    parser.add_argument("--only", default="", help="Comma-separated replay config names to run.")
    args = parser.parse_args()

    meta = json.loads(args.meta.read_text(encoding="utf-8"))
    checkpoint = Path(meta["checkpoint"])
    teacher = Path(meta["teacher"])
    scales = json.loads(args.scales.read_text(encoding="utf-8"))
    manifest = json.loads(args.params_json.read_text(encoding="utf-8"))
    manifest_by_name = {item["name"]: item for item in manifest["params"]}
    layers = load_layers(args.params_json)
    arrays = np.load(args.params_npz)
    x = load_input_y(args.input_y, args.height, args.width)

    print(f"[Input] {args.input_y} shape={tuple(x.shape)} range=({x.min():.1f},{x.max():.1f}) mean={x.mean():.3f}")
    pt_out, pt_features = run_pytorch(checkpoint, teacher, x)
    ort_out = run_ort(args.ort_reference, x, optimization=args.ort_optimization)
    print(f"[ORT reference] {args.ort_reference} optimization={args.ort_optimization}")
    print(f"[PyTorch vs ORT reference] {fmt_metrics(metrics(pt_out, ort_out))}")
    print(f"[PyTorch/ORT rounded uint8 mismatch] {np.mean(quantize_u8(pt_out) != quantize_u8(ort_out)) * 100.0:.4f}%")

    configs = [
        ReplayConfig(
            name="qat_like_plain",
            input_mode="qat",
            conv_mode="plain_int",
            leaky_mode="qat",
            add_mode="qat",
            esa_dtype="fp32",
            output_uint8=False,
        ),
        ReplayConfig(
            name="qat_like_plain_float",
            input_mode="qat",
            conv_mode="plain_float",
            leaky_mode="qat",
            add_mode="qat",
            esa_dtype="fp32",
            output_uint8=False,
        ),
        ReplayConfig(
            name="qlinear_hybrid",
            input_mode="qat",
            conv_mode="qlinear_hybrid",
            leaky_mode="qat",
            add_mode="qat",
            esa_dtype="fp32",
            output_uint8=False,
        ),
        ReplayConfig(
            name="exact_int_scale",
            input_mode="qat",
            conv_mode="exact_int_scale",
            leaky_mode="qat",
            add_mode="qat",
            esa_dtype="fp32",
            output_uint8=False,
        ),
        ReplayConfig(
            name="qlinear_leaky_plain_float",
            input_mode="qat",
            conv_mode="plain_float",
            leaky_mode="qlinear",
            add_mode="qat",
            esa_dtype="fp32",
            output_uint8=False,
        ),
        ReplayConfig(
            name="qlinear_leaky_plain",
            input_mode="qat",
            conv_mode="plain_int",
            leaky_mode="qlinear",
            add_mode="qat",
            esa_dtype="fp32",
            output_uint8=False,
        ),
        ReplayConfig(
            name="qlinear_semantics",
            input_mode="qat",
            conv_mode="plain_int",
            leaky_mode="qlinear",
            add_mode="relay",
            esa_dtype="fp16",
            output_uint8=True,
        ),
        ReplayConfig(
            name="qlinear_add_ms",
            input_mode="qat",
            conv_mode="plain_int",
            leaky_mode="qlinear",
            add_mode="qlinear_ms",
            esa_dtype="fp32",
            output_uint8=False,
        ),
        ReplayConfig(
            name="qlinear_add_ms_relay_esa",
            input_mode="qat",
            conv_mode="plain_int",
            leaky_mode="qlinear",
            add_mode="qlinear_ms",
            esa_dtype="fp16",
            output_uint8=True,
        ),
        ReplayConfig(
            name="qlinear_relay_block_add",
            input_mode="qat",
            conv_mode="plain_int",
            leaky_mode="qlinear",
            add_mode="relay_block_only",
            esa_dtype="fp32",
            output_uint8=False,
        ),
        ReplayConfig(
            name="qlinear_relay_esa_add",
            input_mode="qat",
            conv_mode="plain_int",
            leaky_mode="qlinear",
            add_mode="relay_esa_only",
            esa_dtype="fp32",
            output_uint8=False,
        ),
        ReplayConfig(
            name="qlinear_relay_global_add",
            input_mode="qat",
            conv_mode="plain_int",
            leaky_mode="qlinear",
            add_mode="relay_global_only",
            esa_dtype="fp32",
            output_uint8=False,
        ),
        ReplayConfig(
            name="exact_int_scale_relay",
            input_mode="qat",
            conv_mode="exact_int_scale",
            leaky_mode="relay_keep",
            add_mode="relay",
            esa_dtype="fp16",
            output_uint8=True,
        ),
        ReplayConfig(
            name="qlinear_hybrid_relay",
            input_mode="qat",
            conv_mode="qlinear_hybrid",
            leaky_mode="relay_keep",
            add_mode="relay",
            esa_dtype="fp16",
            output_uint8=True,
        ),
        ReplayConfig(
            name="relay_leaky_only",
            input_mode="qat",
            conv_mode="plain_int",
            leaky_mode="relay_keep",
            add_mode="qat",
            esa_dtype="fp32",
            output_uint8=False,
        ),
        ReplayConfig(
            name="relay_leaky_add_fp32esa",
            input_mode="qat",
            conv_mode="plain_int",
            leaky_mode="relay_keep",
            add_mode="relay",
            esa_dtype="fp32",
            output_uint8=False,
        ),
        ReplayConfig(
            name="relay_plain_qat_input",
            input_mode="qat",
            conv_mode="plain_int",
            leaky_mode="relay_keep",
            add_mode="relay",
            esa_dtype="fp16",
            output_uint8=True,
        ),
        ReplayConfig(
            name="relay_plain_float_qat_input",
            input_mode="qat",
            conv_mode="plain_float",
            leaky_mode="relay_keep",
            add_mode="relay",
            esa_dtype="fp16",
            output_uint8=True,
        ),
        ReplayConfig(
            name="relay_plain_uint8_input",
            input_mode="relay_uint8",
            conv_mode="plain_int",
            leaky_mode="relay_keep",
            add_mode="relay",
            esa_dtype="fp16",
            output_uint8=True,
        ),
        ReplayConfig(
            name="relay_plain_uint8_fixed",
            input_mode="relay_uint8_fixed",
            conv_mode="plain_int",
            leaky_mode="relay_keep",
            add_mode="relay",
            esa_dtype="fp16",
            output_uint8=True,
        ),
        ReplayConfig(
            name="wino_inv_qat_bounds",
            input_mode="qat",
            conv_mode="winograd_inverse",
            leaky_mode="qat",
            add_mode="qat",
            esa_dtype="fp32",
            output_uint8=False,
        ),
        ReplayConfig(
            name="wino_inv_relay_qat_input",
            input_mode="qat",
            conv_mode="winograd_inverse",
            leaky_mode="relay_keep",
            add_mode="relay",
            esa_dtype="fp16",
            output_uint8=True,
        ),
        ReplayConfig(
            name="wino_inv_relay_bounds",
            input_mode="relay_uint8",
            conv_mode="winograd_inverse",
            leaky_mode="relay_keep",
            add_mode="relay",
            esa_dtype="fp16",
            output_uint8=True,
        ),
        ReplayConfig(
            name="wino_inv_relay_fixed",
            input_mode="relay_uint8_fixed",
            conv_mode="winograd_inverse",
            leaky_mode="relay_keep",
            add_mode="relay",
            esa_dtype="fp16",
            output_uint8=True,
        ),
    ]
    if args.only:
        wanted = {name.strip() for name in args.only.split(",") if name.strip()}
        configs = [cfg for cfg in configs if cfg.name in wanted]
        missing = sorted(wanted - {cfg.name for cfg in configs})
        if missing:
            raise ValueError(f"unknown replay configs in --only: {missing}")
    outputs: dict[str, np.ndarray] = {}
    features: dict[str, dict[str, np.ndarray]] = {}
    uint8_outputs: dict[str, np.ndarray] = {}
    for cfg in configs:
        replay = RelayReplay(layers, arrays, scales, manifest_by_name, cfg, args.height, args.width)
        out, feats, out_u8 = replay.forward(x)
        outputs[cfg.name] = out
        features[cfg.name] = feats
        if out_u8 is not None:
            uint8_outputs[cfg.name] = out_u8

    print("\n[Final float error]")
    for name, out in outputs.items():
        print(f"{name:<30} vs PyTorch {fmt_metrics(metrics(out, pt_out))}")
        print(f"{name:<30} vs ORT reference {fmt_metrics(metrics(out, ort_out))}")

    print("\n[Final uint8 error, deployment-style rounded output]")
    qdq_u8 = quantize_u8(ort_out)
    for name, out_u8 in uint8_outputs.items():
        diff = out_u8.astype(np.int16) - qdq_u8.astype(np.int16)
        print(
            f"{name:<30} mismatch={np.mean(diff != 0) * 100.0:.4f}% "
            f"max={np.max(np.abs(diff))} mean_abs={np.mean(np.abs(diff)):.6g}"
        )

    print_stage_table(pt_features, features)

    print("\n[Delta between replay variants]")
    pairs = [
        ("conv M/S rounding", "qat_like_plain_float", "qat_like_plain"),
        ("conv exact scale vs M/S", "exact_int_scale", "qat_like_plain"),
        ("ORT mixed Conv semantics", "qat_like_plain", "qlinear_hybrid"),
        ("QLinear leaky scales float conv", "qat_like_plain_float", "qlinear_leaky_plain_float"),
        ("QLinear leaky scales M/S conv", "qat_like_plain", "qlinear_leaky_plain"),
        ("QLinear add M/S", "qlinear_leaky_plain", "qlinear_add_ms"),
        ("QLinear add M/S plus ESA fp16", "qlinear_add_ms", "qlinear_add_ms_relay_esa"),
        ("Relay block add only", "qlinear_leaky_plain", "qlinear_relay_block_add"),
        ("Relay ESA add only", "qlinear_leaky_plain", "qlinear_relay_esa_add"),
        ("Relay global add only", "qlinear_leaky_plain", "qlinear_relay_global_add"),
        ("QLinear leaky to relay add/ESA", "qlinear_leaky_plain", "qlinear_semantics"),
        ("exact int to relay bounds", "exact_int_scale", "exact_int_scale_relay"),
        ("Hybrid to relay bounds", "qlinear_hybrid", "qlinear_hybrid_relay"),
        ("winograd transform only", "qat_like_plain_float", "wino_inv_qat_bounds"),
        ("relay bounds conv rounding", "relay_plain_float_qat_input", "relay_plain_qat_input"),
        ("winograd under relay bounds", "relay_plain_float_qat_input", "wino_inv_relay_qat_input"),
        ("input boundary", "relay_plain_qat_input", "relay_plain_uint8_input"),
        ("uint8 direct conv1 fix", "relay_plain_uint8_input", "relay_plain_uint8_fixed"),
        ("fixed uint8 vs QAT input", "relay_plain_qat_input", "relay_plain_uint8_fixed"),
        ("uint8 input plus wino approx", "relay_plain_uint8_input", "wino_inv_relay_bounds"),
        ("fixed uint8 plus wino", "relay_plain_uint8_fixed", "wino_inv_relay_fixed"),
        ("Relay leaky keep-scale", "qat_like_plain", "relay_leaky_only"),
        ("Relay add requant", "relay_leaky_only", "relay_leaky_add_fp32esa"),
        ("ESA fp16 island", "relay_leaky_add_fp32esa", "relay_plain_qat_input"),
        ("Relay leaky/add/ESA total", "qat_like_plain", "relay_plain_qat_input"),
    ]
    for label, a, b in pairs:
        if a in outputs and b in outputs:
            print(f"{label:<28} {a} -> {b}: {fmt_metrics(metrics(outputs[a], outputs[b]))}")


if __name__ == "__main__":
    main()
