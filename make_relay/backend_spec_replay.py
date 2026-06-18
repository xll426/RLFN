#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Export backend-first Relay replay tensors, spec, and an ONNX reference graph.

This tool treats the last netbin-producing QAT Relay path as the source of
truth:

  uint8 input -> conv_1 uint8-direct params -> int8 conv + M/S requant
  -> native Q11 LeakyReLU keep-scale -> Relay PTQ-style add
  -> ESA fp16 sigmoid/mul island -> int8 tail -> uint8 output.

The generated ONNX is a standard-operator reference graph for alignment.  It is
not the TyTVM visual ONNX and it does not encode TyTVM's custom Winograd op; the
spec records where the backend Relay uses Winograd1D.
"""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import re
import shutil
import sys
from pathlib import Path
from typing import Any

import numpy as np
import torch
import torch.nn.functional as F

THIS_DIR = Path(__file__).resolve().parent
QAT_ROOT = THIS_DIR.parent
if str(THIS_DIR) not in sys.path:
    sys.path.insert(0, str(THIS_DIR))

import compare_qdq_relay_replay as replay_mod  # noqa: E402
from compare_qdq_relay_replay import RelayReplay, ReplayConfig, metrics  # noqa: E402
from rlfn_x4_build_relay_qat import load_layers  # noqa: E402


DEFAULT_PARAMS_JSON = QAT_ROOT / "make_relay/out_qat_params_leaky_keep/conv_params.json"
DEFAULT_PARAMS_NPZ = QAT_ROOT / "make_relay/out_qat_params_leaky_keep/conv_params.npz"
DEFAULT_SCALES = QAT_ROOT / "onnx_leaky_keep/rlfn_x4_qat_v2_quant_scales.json"
DEFAULT_INPUT = (
    QAT_ROOT.parent
    / "RLFNx4_yint_nox255/outputs_exp03_block6_tail_island_300/nnp310/result/0_input_uint8_1x1x160x240.npy"
)
DEFAULT_RELAY_TEXT = QAT_ROOT / "make_relay/out_rlfn_x4_qat_relay_leaky_keep/rlfn_x4_qat_relay_leaky_keep.relay"
DEFAULT_RELAY_VISUAL_ONNX = QAT_ROOT / "make_relay/out_rlfn_x4_qat_relay_leaky_keep/relay_visual.onnx"
DEFAULT_OUT_DIR = QAT_ROOT / "analysis/backend_relay_first"


def safe_name(name: str) -> str:
    out = re.sub(r"[^0-9A-Za-z_]+", "_", name).strip("_")
    return out or "tensor"


def scalar_scale(scales: dict[str, dict[str, Any]], key: str) -> float:
    return float(np.asarray(scales[key]["scale"], dtype=np.float32).reshape(-1)[0])


def load_backend_input(path: Path, height: int, width: int) -> np.ndarray:
    if path.suffix == ".npy":
        arr = np.load(path)
    else:
        raw = np.fromfile(path, dtype=np.uint8)
        need = height * width
        if raw.size < need:
            raise ValueError(f"{path} has {raw.size} bytes, need at least {need}")
        arr = raw[:need].reshape(1, 1, height, width)
    arr = np.asarray(arr)
    if arr.shape == (height, width):
        arr = arr.reshape(1, 1, height, width)
    if arr.shape != (1, 1, height, width):
        raise ValueError(f"expected input shape (1,1,{height},{width}), got {arr.shape}")
    return np.clip(np.rint(arr), 0, 255).astype(np.uint8)


def tensor_summary(name: str, npz_key: str, arr: np.ndarray) -> dict[str, Any]:
    value = np.asarray(arr)
    flat = value.astype(np.float64).reshape(-1)
    return {
        "name": name,
        "npz_key": npz_key,
        "shape": list(value.shape),
        "dtype": str(value.dtype),
        "min": float(flat.min()) if flat.size else 0.0,
        "max": float(flat.max()) if flat.size else 0.0,
        "mean": float(flat.mean()) if flat.size else 0.0,
        "std": float(flat.std()) if flat.size else 0.0,
        "sha256_16": hashlib.sha256(value.tobytes()).hexdigest()[:16],
    }


def save_intermediates(
    out_dir: Path,
    features: dict[str, np.ndarray],
    *,
    compressed: bool,
) -> list[dict[str, Any]]:
    arrays: dict[str, np.ndarray] = {}
    rows: list[dict[str, Any]] = []
    used: set[str] = set()
    for name in sorted(features):
        base = safe_name(name)
        npz_key = base
        suffix = 1
        while npz_key in used:
            suffix += 1
            npz_key = f"{base}_{suffix}"
        used.add(npz_key)
        arr = np.asarray(features[name])
        arrays[npz_key] = arr
        rows.append(tensor_summary(name, npz_key, arr))

    npz_path = out_dir / "backend_intermediates.npz"
    if compressed:
        np.savez_compressed(npz_path, **arrays)
    else:
        np.savez(npz_path, **arrays)

    json_path = out_dir / "backend_intermediates.json"
    json_path.write_text(json.dumps(rows, indent=2, ensure_ascii=False), encoding="utf-8")

    csv_path = out_dir / "backend_intermediates.csv"
    with csv_path.open("w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(
            f,
            fieldnames=["name", "npz_key", "shape", "dtype", "min", "max", "mean", "std", "sha256_16"],
        )
        writer.writeheader()
        for row in rows:
            out = dict(row)
            out["shape"] = "x".join(str(v) for v in row["shape"])
            writer.writerow(out)
    return rows


def replay_backend(
    *,
    layers: dict[str, Any],
    arrays: np.lib.npyio.NpzFile,
    scales: dict[str, dict[str, Any]],
    manifest_by_name: dict[str, dict[str, Any]],
    x_u8: np.ndarray,
    height: int,
    width: int,
    clip_min: int,
) -> tuple[np.ndarray, np.ndarray, dict[str, np.ndarray]]:
    replay_mod.CLIP_MIN_INT8 = int(clip_min)
    cfg = ReplayConfig(
        name="backend_relay_uint8_fixed",
        input_mode="relay_uint8_fixed",
        conv_mode="plain_int",
        leaky_mode="relay_keep",
        add_mode="relay",
        esa_dtype="fp16",
        output_uint8=True,
    )
    replay = RelayReplay(layers, arrays, scales, manifest_by_name, cfg, height, width)
    out_float, features, out_u8 = replay.forward(x_u8.astype(np.float32))
    if out_u8 is None:
        raise RuntimeError("backend replay did not produce uint8 output")
    features = dict(features)
    features["output_uint8"] = out_u8
    return out_float, out_u8, features


class TorchRelayFirstReference(torch.nn.Module):
    def __init__(
        self,
        layers: dict[str, Any],
        arrays: np.lib.npyio.NpzFile,
        scales: dict[str, dict[str, Any]],
        *,
        height: int,
        width: int,
        clip_min: int,
        return_keys: list[str],
        esa_fp16: bool,
    ) -> None:
        super().__init__()
        self.layers = layers
        self.scales = scales
        self.height = int(height)
        self.width = int(width)
        self.clip_min = int(clip_min)
        self.return_keys = list(return_keys)
        self.esa_fp16 = bool(esa_fp16)
        self.buffer_names: dict[str, str] = {}

        needed: set[str] = set()
        for layer in layers.values():
            for key in (
                layer.weight_key,
                layer.bias_key,
                layer.multiplier_key,
                layer.shift_key,
                layer.uint8_direct_bias_key,
                layer.uint8_direct_multiplier_key,
                layer.uint8_direct_shift_key,
            ):
                if key is not None:
                    needed.add(key)
        for idx, key in enumerate(sorted(needed)):
            if key not in arrays:
                continue
            name = f"buf_{idx:04d}"
            arr = arrays[key]
            tensor = torch.from_numpy(np.asarray(arr))
            self.register_buffer(name, tensor)
            self.buffer_names[key] = name

    def buf(self, key: str | None) -> torch.Tensor:
        if key is None:
            raise KeyError("missing array key")
        return getattr(self, self.buffer_names[key])

    def save(self, features: dict[str, torch.Tensor], name: str, q: torch.Tensor, scale: float) -> None:
        features[name] = q.to(torch.float32) * float(scale)

    def round_clip(self, x: torch.Tensor, min_value: int | float, max_value: int | float) -> torch.Tensor:
        return torch.clamp(torch.round(x), float(min_value), float(max_value))

    def requant_ms(self, acc: torch.Tensor, multiplier_key: str, shift_key: str) -> torch.Tensor:
        mult = self.buf(multiplier_key).to(torch.float64).view(1, -1, 1, 1)
        shift = self.buf(shift_key).to(torch.float64).view(1, -1, 1, 1)
        denom = torch.pow(torch.tensor(2.0, dtype=torch.float64, device=acc.device), shift)
        y = torch.round(acc.to(torch.float64) * mult / denom)
        return torch.clamp(y, self.clip_min, 127.0).to(torch.float32)

    def requant_scale(self, q: torch.Tensor, real_multiplier: float, *, max_m: int, clip: bool = True) -> torch.Tensor:
        mult, shift = replay_mod.choose_ms(np.asarray(real_multiplier, dtype=np.float64), max_m=max_m)
        denom = float(2 ** int(shift.reshape(-1)[0]))
        y = torch.round(q.to(torch.float64) * float(mult.reshape(-1)[0]) / denom)
        if clip:
            y = torch.clamp(y, self.clip_min, 127.0)
        return y.to(torch.float32)

    def conv(
        self,
        q: torch.Tensor,
        scale: float,
        name: str,
        features: dict[str, torch.Tensor],
    ) -> tuple[torch.Tensor, float]:
        layer = self.layers[name]
        attrs = layer.attrs
        use_u8_direct = name == "conv_1"
        weight = self.buf(layer.weight_key).to(torch.float32)
        bias_key = layer.uint8_direct_bias_key if use_u8_direct else layer.bias_key
        multiplier_key = layer.uint8_direct_multiplier_key if use_u8_direct else layer.multiplier_key
        shift_key = layer.uint8_direct_shift_key if use_u8_direct else layer.shift_key

        pads = tuple(int(v) for v in attrs.get("pads", [0, 0, 0, 0]))
        if len(pads) == 4 and any(pads):
            q_pad = F.pad(q.to(torch.float32), (pads[1], pads[3], pads[0], pads[2]))
            padding = (0, 0)
        else:
            q_pad = q.to(torch.float32)
            padding = (0, 0)
        acc = F.conv2d(
            q_pad,
            weight,
            None,
            stride=tuple(int(v) for v in attrs.get("strides", [1, 1])),
            padding=padding,
            dilation=tuple(int(v) for v in attrs.get("dilations", [1, 1])),
            groups=int(attrs.get("group", 1)),
        ).to(torch.float64)
        bias = self.buf(bias_key).to(torch.float64).view(1, -1, 1, 1)
        y = self.requant_ms(acc + bias, multiplier_key, shift_key)
        y_scale = float(layer.y_scale.reshape(-1)[0])
        self.save(features, name, y, y_scale)
        return y, y_scale

    def leaky(
        self,
        q: torch.Tensor,
        scale: float,
        name: str,
        features: dict[str, torch.Tensor],
    ) -> tuple[torch.Tensor, float]:
        alpha_q11 = int(round(0.05 * (1 << 11)))
        neg = torch.round(q.to(torch.float64) * float(alpha_q11) / float(1 << 11))
        y = torch.where(q >= 0, q.to(torch.float64), neg)
        y = torch.clamp(y, self.clip_min, 127.0).to(torch.float32)
        self.save(features, name, y, scale)
        return y, scale

    def add(
        self,
        lhs_q: torch.Tensor,
        lhs_scale: float,
        rhs_q: torch.Tensor,
        rhs_scale: float,
        add_name: str,
        features: dict[str, torch.Tensor],
    ) -> tuple[torch.Tensor, float]:
        out_scale = scalar_scale(self.scales, f"{add_name}.output_quant")
        mid_scale = max(float(lhs_scale), float(rhs_scale))
        lhs_mid = self.requant_scale(lhs_q, float(lhs_scale) / mid_scale, max_m=127, clip=True)
        rhs_mid = self.requant_scale(rhs_q, float(rhs_scale) / mid_scale, max_m=127, clip=True)
        features[f"{add_name}.relay_lhs_mid"] = lhs_mid.to(torch.float32) * mid_scale
        features[f"{add_name}.relay_rhs_mid"] = rhs_mid.to(torch.float32) * mid_scale
        raw = lhs_mid.to(torch.float64) + rhs_mid.to(torch.float64)
        features[f"{add_name}.relay_raw"] = raw.to(torch.float32) * mid_scale
        y = self.requant_scale(raw, mid_scale / out_scale, max_m=32767, clip=True)
        self.save(features, add_name, y, out_scale)
        return y, out_scale

    def max_pool(self, q: torch.Tensor, scale: float, name: str, features: dict[str, torch.Tensor]) -> tuple[torch.Tensor, float]:
        y = F.max_pool2d(q.to(torch.float32), kernel_size=7, stride=3, padding=0, ceil_mode=False)
        y = torch.round(y).to(torch.float32)
        features[f"{name}.pool_raw"] = y * scale
        features[f"{name}.pool"] = y * scale
        return y, scale

    def resize_half_pixel_floor(self, q: torch.Tensor) -> torch.Tensor:
        in_h = int(q.shape[2])
        in_w = int(q.shape[3])
        device = q.device
        yy = (torch.arange(self.height, dtype=torch.float32, device=device) + 0.5) * float(in_h / self.height) - 0.5
        xx = (torch.arange(self.width, dtype=torch.float32, device=device) + 0.5) * float(in_w / self.width) - 0.5
        y0_raw = torch.floor(yy)
        x0_raw = torch.floor(xx)
        wy = (yy - y0_raw).view(1, 1, self.height, 1)
        wx = (xx - x0_raw).view(1, 1, 1, self.width)
        y0 = torch.clamp(y0_raw.to(torch.long), 0, in_h - 1)
        x0 = torch.clamp(x0_raw.to(torch.long), 0, in_w - 1)
        y1 = torch.clamp(y0_raw.to(torch.long) + 1, 0, in_h - 1)
        x1 = torch.clamp(x0_raw.to(torch.long) + 1, 0, in_w - 1)
        xf = q.to(torch.float32)
        v00 = torch.index_select(torch.index_select(xf, 2, y0), 3, x0)
        v01 = torch.index_select(torch.index_select(xf, 2, y0), 3, x1)
        v10 = torch.index_select(torch.index_select(xf, 2, y1), 3, x0)
        v11 = torch.index_select(torch.index_select(xf, 2, y1), 3, x1)
        top = v00 * (1.0 - wx) + v01 * wx
        bottom = v10 * (1.0 - wx) + v11 * wx
        return top * (1.0 - wy) + bottom * wy

    def requant(
        self,
        q: torch.Tensor,
        scale: float,
        scale_key: str,
        feature_name: str,
        features: dict[str, torch.Tensor],
    ) -> tuple[torch.Tensor, float]:
        out_scale = scalar_scale(self.scales, scale_key)
        y = self.round_clip(q.to(torch.float32) * float(scale) / float(out_scale), self.clip_min, 127.0).to(torch.float32)
        features[feature_name] = y * out_scale
        return y, out_scale

    def resize(self, q: torch.Tensor, scale: float, name: str, features: dict[str, torch.Tensor]) -> tuple[torch.Tensor, float]:
        y = self.resize_half_pixel_floor(q)
        y = self.round_clip(y, self.clip_min, 127.0).to(torch.float32)
        features[f"{name}.resize"] = y * scale
        return y, scale

    def esa(
        self,
        q: torch.Tensor,
        scale: float,
        block: str,
        features: dict[str, torch.Tensor],
    ) -> tuple[torch.Tensor, float]:
        feature_q, feature_scale = q, scale
        c1q, c1s = self.conv(q, scale, f"{block}.esa.conv1", features)
        c2q, c2s = self.conv(c1q, c1s, f"{block}.esa.conv2", features)
        pool_q, pool_s = self.max_pool(c2q, c2s, f"{block}.esa.conv2", features)
        pool_q, pool_s = self.requant(pool_q, pool_s, f"{block}.esa.conv3.input_quant", f"{block}.esa.conv2.pool.input_quant", features)
        c3q, c3s = self.conv(pool_q, pool_s, f"{block}.esa.conv3", features)
        c3q, c3s = self.resize(c3q, c3s, f"{block}.esa.conv3", features)
        cfq, cfs = self.conv(c1q, c1s, f"{block}.esa.conv_f", features)
        add_q, add_s = self.add(c3q, c3s, cfq, cfs, f"{block}.esa.add", features)
        c4q, c4s = self.conv(add_q, add_s, f"{block}.esa.conv4", features)

        if self.esa_fp16:
            # Keep the fp16 rounding boundaries, but do arithmetic in float32 so
            # the exported ONNX runs on CPU ORT without native fp16 kernels.
            mask = (c4q.to(torch.float32) * float(np.float16(c4s))).to(torch.float16).to(torch.float32)
            mask = torch.sigmoid(mask).to(torch.float16).to(torch.float32)
            feat = (feature_q.to(torch.float32) * float(np.float16(feature_scale))).to(torch.float16).to(torch.float32)
            y = (feat * mask).to(torch.float16).to(torch.float32)
        else:
            mask = torch.sigmoid(c4q.to(torch.float32) * float(c4s))
            feat = feature_q.to(torch.float32) * float(feature_scale)
            y = feat * mask
        out_scale = scalar_scale(self.scales, f"{block}.esa.mul.output_quant")
        yq = self.round_clip(y.to(torch.float32) / float(out_scale), self.clip_min, 127.0).to(torch.float32)
        features[f"{block}.esa.mul"] = yq * out_scale
        return yq, out_scale

    def block(
        self,
        q: torch.Tensor,
        scale: float,
        idx: int,
        features: dict[str, torch.Tensor],
    ) -> tuple[torch.Tensor, float]:
        block = f"block_{idx}"
        residual_q, residual_scale = q, scale
        yq, ys = self.conv(q, scale, f"{block}.c1_r", features)
        yq, ys = self.leaky(yq, ys, f"{block}.act.output_quant", features)
        yq, ys = self.conv(yq, ys, f"{block}.c2_r", features)
        yq, ys = self.leaky(yq, ys, f"{block}.act_1.output_quant", features)
        yq, ys = self.conv(yq, ys, f"{block}.c3_r", features)
        yq, ys = self.leaky(yq, ys, f"{block}.act_2.output_quant", features)
        yq, ys = self.add(yq, ys, residual_q, residual_scale, f"{block}.add", features)
        yq, ys = self.conv(yq, ys, f"{block}.c5", features)
        yq, ys = self.esa(yq, ys, block, features)
        features[block] = yq * ys
        return yq, ys

    def forward(self, x: torch.Tensor) -> tuple[torch.Tensor, ...]:
        features: dict[str, torch.Tensor] = {}
        yq = torch.clamp(torch.round(x.to(torch.float32)), 0.0, 255.0).to(torch.float32)
        ys = 1.0
        features["input_uint8"] = yq
        out_feature_q, out_feature_s = self.conv(yq, ys, "conv_1", features)
        yq, ys = out_feature_q, out_feature_s
        for idx in range(1, 7):
            yq, ys = self.block(yq, ys, idx, features)
        yq, ys = self.conv(yq, ys, "conv_2", features)
        yq, ys = self.add(yq, ys, out_feature_q, out_feature_s, "add", features)
        features["pre_upsampler"] = yq * ys
        yq, ys = self.conv(yq, ys, "upsampler.0", features)
        out_float = F.pixel_shuffle(yq * ys, upscale_factor=4)
        features["upsampler"] = out_float
        out_u8 = torch.clamp(torch.round(out_float), 0.0, 255.0).to(torch.uint8)
        features["output_uint8"] = out_u8
        outputs: list[torch.Tensor] = [out_u8]
        for key in self.return_keys:
            if key in features:
                outputs.append(features[key])
        return tuple(outputs)


def write_relay_first_onnx(
    out_dir: Path,
    *,
    layers: dict[str, Any],
    arrays: np.lib.npyio.NpzFile,
    scales: dict[str, dict[str, Any]],
    x_u8: np.ndarray,
    features: dict[str, np.ndarray],
    height: int,
    width: int,
    clip_min: int,
    export_key_outputs: bool,
) -> dict[str, Any]:
    report: dict[str, Any] = {
        "path": str(out_dir / "relay_first_reference.onnx"),
        "exported": False,
        "ort_ran": False,
        "notes": [],
    }
    try:
        import onnx
        import onnxruntime as ort
    except Exception as exc:  # pragma: no cover - depends on local env
        report["error"] = f"missing onnx/onnxruntime: {exc!r}"
        return report

    key_outputs = sorted(features) if export_key_outputs else []
    dummy = torch.from_numpy(x_u8)
    onnx_path = out_dir / "relay_first_reference.onnx"
    fp16_attempt = out_dir / "relay_first_reference_fp16_attempt.onnx"
    if fp16_attempt.exists():
        fp16_attempt.unlink()
    output_names = ["output_uint8", *[f"dbg_{safe_name(k)}" for k in key_outputs]]

    def export_and_check(path: Path, *, esa_fp16: bool) -> tuple[np.ndarray, dict[str, Any]]:
        model = TorchRelayFirstReference(
            layers,
            arrays,
            scales,
            height=height,
            width=width,
            clip_min=clip_min,
            return_keys=key_outputs,
            esa_fp16=esa_fp16,
        ).eval()
        with torch.no_grad():
            torch.onnx.export(
                model,
                dummy,
                str(path),
                input_names=["input"],
                output_names=output_names,
                opset_version=17,
                do_constant_folding=True,
            )
        onnx_model = onnx.load(str(path))
        onnx.checker.check_model(onnx_model)
        opts = ort.SessionOptions()
        opts.graph_optimization_level = ort.GraphOptimizationLevel.ORT_DISABLE_ALL
        sess = ort.InferenceSession(str(path), sess_options=opts, providers=["CPUExecutionProvider"])
        ort_outputs = sess.run([sess.get_outputs()[0].name], {"input": x_u8})
        ort_u8 = np.asarray(ort_outputs[0])
        return ort_u8, {
            "esa_fp16": esa_fp16,
            "onnx_checker": "ok",
            "ort_output_shape": list(ort_u8.shape),
            "ort_output_dtype": str(ort_u8.dtype),
        }

    try:
        ort_u8, check_report = export_and_check(onnx_path, esa_fp16=True)
    except Exception as exc:
        if onnx_path.exists():
            shutil.move(str(onnx_path), str(fp16_attempt))
        report["notes"].append(f"fp16 ESA ONNX failed ORT/check: {exc!r}")
        report["fp16_attempt_path"] = str(fp16_attempt)
        report["fallback"] = "esa_fp32"
        ort_u8, check_report = export_and_check(onnx_path, esa_fp16=False)

    report["exported"] = True
    report["output_names"] = output_names
    report["debug_output_map"] = {f"dbg_{safe_name(k)}": k for k in key_outputs}
    report.update(check_report)
    report["ort_ran"] = True
    report["ort_vs_backend_output_uint8"] = metrics(ort_u8.astype(np.float32), features["output_uint8"].astype(np.float32))
    report["ort_uint8_mismatch_percent"] = float(np.mean(ort_u8 != features["output_uint8"]) * 100.0)
    np.save(out_dir / "relay_first_reference_ort_output_uint8.npy", ort_u8)
    return report


def copy_and_check_visual_onnx(src: Path, out_dir: Path) -> dict[str, Any]:
    report: dict[str, Any] = {"source": str(src), "copied": False}
    if not src.exists():
        report["error"] = "missing"
        return report
    dst = out_dir / "relay_visual_from_netbin_path.onnx"
    shutil.copy2(src, dst)
    report["path"] = str(dst)
    report["copied"] = True
    try:
        import onnx

        model = onnx.load(str(dst))
        onnx.checker.check_model(model)
        report["onnx_checker"] = "ok"
        report["nodes"] = len(model.graph.node)
        report["inputs"] = [i.name for i in model.graph.input]
        report["outputs"] = [o.name for o in model.graph.output]
    except Exception as exc:
        report["onnx_checker"] = f"failed: {exc!r}"
    return report


def selected_conv_keys(layer: Any, use_winograd: bool) -> dict[str, str | None]:
    if use_winograd and layer.winograd_weight_key is not None:
        if layer.name == "conv_1":
            return {
                "weight": layer.winograd_weight_key,
                "bias": layer.uint8_direct_winograd_bias_key,
                "multiplier": layer.uint8_direct_winograd_multiplier_key,
                "shift": layer.uint8_direct_winograd_shift_key,
            }
        return {
            "weight": layer.winograd_weight_key,
            "bias": layer.winograd_bias_key,
            "multiplier": layer.winograd_multiplier_key,
            "shift": layer.winograd_shift_key,
        }
    if layer.name == "conv_1":
        return {
            "weight": layer.weight_key,
            "bias": layer.uint8_direct_bias_key,
            "multiplier": layer.uint8_direct_multiplier_key,
            "shift": layer.uint8_direct_shift_key,
        }
    return {
        "weight": layer.weight_key,
        "bias": layer.bias_key,
        "multiplier": layer.multiplier_key,
        "shift": layer.shift_key,
    }


def parse_relay_clip_mins(relay_text: Path) -> list[float]:
    if not relay_text.exists():
        return []
    text = relay_text.read_text(encoding="utf-8", errors="ignore")
    return sorted({float(v) for v in re.findall(r"a_min=([-0-9.]+)", text)})


def build_backend_spec(
    *,
    args: argparse.Namespace,
    manifest: dict[str, Any],
    layers: dict[str, Any],
    scales: dict[str, dict[str, Any]],
    tensor_rows: list[dict[str, Any]],
) -> dict[str, Any]:
    relay_clip_mins = parse_relay_clip_mins(args.relay_text)
    conv_layers: list[dict[str, Any]] = []
    for item in manifest["params"]:
        layer = layers[item["name"]]
        use_winograd = bool(layer.winograd1d and layer.winograd_weight_key is not None)
        keys = selected_conv_keys(layer, use_winograd)
        conv_layers.append(
            {
                "name": layer.name,
                "source": layer.source,
                "backend_op": "winograd1d_without_weight_transform" if use_winograd else "conv2d",
                "onnx_reference_op": "Conv + fixed-point M/S requant",
                "attrs": layer.attrs,
                "input_scale": 1.0 if layer.name == "conv_1" else float(layer.x_scale.reshape(-1)[0]),
                "output_scale": float(layer.y_scale.reshape(-1)[0]),
                "keys": keys,
            }
        )

    leaky_layers = []
    add_layers = []
    for idx in range(1, 7):
        block = f"block_{idx}"
        for act in ("act", "act_1", "act_2"):
            key = f"{block}.{act}.output_quant"
            leaky_layers.append(
                {
                    "name": key,
                    "alpha_q11": int(round(0.05 * (1 << 11))),
                    "scale_policy": "keep_input_scale",
                    "q_formula": "q>=0 ? q : round(q * 102 / 2048)",
                }
            )
        for add_name in (f"{block}.add", f"{block}.esa.add"):
            add_layers.append(
                {
                    "name": add_name,
                    "mode": "relay_mid_scale",
                    "mid_scale": "max(lhs_scale, rhs_scale)",
                    "output_scale": scalar_scale(scales, f"{add_name}.output_quant"),
                }
            )
    add_layers.append(
        {
            "name": "add",
            "mode": "relay_mid_scale",
            "mid_scale": "max(lhs_scale, rhs_scale)",
            "output_scale": scalar_scale(scales, "add.output_quant"),
        }
    )

    return {
        "format": "rlfn_x4_backend_relay_first_spec.v1",
        "source_files": {
            "params_json": str(args.params_json),
            "params_npz": str(args.params_npz),
            "scales": str(args.scales),
            "input": str(args.input),
            "relay_text": str(args.relay_text),
            "relay_visual_onnx": str(args.relay_visual_onnx),
        },
        "backend_mode": {
            "input": "uint8_direct",
            "conv1_uint8_direct_params": True,
            "skip_input_quant": True,
            "leaky": "native_q11_keep_input_scale",
            "add": "relay_ptq_mid_scale",
            "esa_dtype": "fp16_sigmoid_mul_island",
            "output": "uint8",
            "replay_conv_mode": "plain_int_reference",
            "backend_relay_winograd1d": True,
        },
        "numerics": {
            "clip_min_used_by_replay": int(args.clip_min),
            "clip_max": 127,
            "clip_mins_seen_in_relay_text": relay_clip_mins,
            "round": "round-to-nearest-even via numpy.rint / ONNX Round",
            "leaky_alpha_q11": int(round(0.05 * (1 << 11))),
        },
        "inputs": [{"name": "input", "shape": [1, 1, args.height, args.width], "dtype": "uint8", "scale": 1.0}],
        "outputs": [{"name": "output_uint8", "shape": [1, 1, args.height * 4, args.width * 4], "dtype": "uint8"}],
        "conv_layers": conv_layers,
        "leaky_layers": leaky_layers,
        "add_layers": add_layers,
        "tensor_dump": {
            "npz": "backend_intermediates.npz",
            "csv": "backend_intermediates.csv",
            "json": "backend_intermediates.json",
            "count": len(tensor_rows),
        },
        "key_tensors": tensor_rows,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="Export backend-first RLFN Relay replay spec/tensors/ONNX.")
    parser.add_argument("--params-json", type=Path, default=DEFAULT_PARAMS_JSON)
    parser.add_argument("--params-npz", type=Path, default=DEFAULT_PARAMS_NPZ)
    parser.add_argument("--scales", type=Path, default=DEFAULT_SCALES)
    parser.add_argument("--input", type=Path, default=DEFAULT_INPUT)
    parser.add_argument("--relay-text", type=Path, default=DEFAULT_RELAY_TEXT)
    parser.add_argument("--relay-visual-onnx", type=Path, default=DEFAULT_RELAY_VISUAL_ONNX)
    parser.add_argument("--out-dir", type=Path, default=DEFAULT_OUT_DIR)
    parser.add_argument("--height", type=int, default=160)
    parser.add_argument("--width", type=int, default=240)
    parser.add_argument("--clip-min", type=int, default=-127, choices=(-128, -127))
    parser.add_argument("--no-compress", action="store_true", help="Use np.savez instead of np.savez_compressed.")
    parser.add_argument("--onnx-debug-outputs", action="store_true", help="Expose all dumped tensors as ONNX graph outputs.")
    parser.add_argument("--skip-onnx-export", action="store_true")
    args = parser.parse_args()

    args.out_dir.mkdir(parents=True, exist_ok=True)
    manifest = json.loads(args.params_json.read_text(encoding="utf-8"))
    manifest_by_name = {item["name"]: item for item in manifest["params"]}
    layers = load_layers(args.params_json)
    arrays = np.load(args.params_npz)
    scales = json.loads(args.scales.read_text(encoding="utf-8"))
    x_u8 = load_backend_input(args.input, args.height, args.width)

    print(f"[Input] {args.input} shape={tuple(x_u8.shape)} dtype={x_u8.dtype} range=({x_u8.min()},{x_u8.max()})")
    out_float, out_u8, features = replay_backend(
        layers=layers,
        arrays=arrays,
        scales=scales,
        manifest_by_name=manifest_by_name,
        x_u8=x_u8,
        height=args.height,
        width=args.width,
        clip_min=args.clip_min,
    )
    np.save(args.out_dir / "backend_replay_output_float.npy", out_float.astype(np.float32))
    np.save(args.out_dir / "backend_replay_output_uint8.npy", out_u8.astype(np.uint8))
    tensor_rows = save_intermediates(args.out_dir, features, compressed=not args.no_compress)
    print(f"[OK] dumped {len(tensor_rows)} tensors -> {args.out_dir / 'backend_intermediates.npz'}")

    spec = build_backend_spec(args=args, manifest=manifest, layers=layers, scales=scales, tensor_rows=tensor_rows)
    spec_path = args.out_dir / "backend_spec.json"
    spec_path.write_text(json.dumps(spec, indent=2, ensure_ascii=False), encoding="utf-8")
    print(f"[OK] wrote backend spec -> {spec_path}")

    visual_report = copy_and_check_visual_onnx(args.relay_visual_onnx, args.out_dir)
    (args.out_dir / "relay_visual_report.json").write_text(
        json.dumps(visual_report, indent=2, ensure_ascii=False),
        encoding="utf-8",
    )

    if args.skip_onnx_export:
        onnx_report = {"exported": False, "skipped": True}
    else:
        onnx_report = write_relay_first_onnx(
            args.out_dir,
            layers=layers,
            arrays=arrays,
            scales=scales,
            x_u8=x_u8,
            features=features,
            height=args.height,
            width=args.width,
            clip_min=args.clip_min,
            export_key_outputs=args.onnx_debug_outputs,
        )
    (args.out_dir / "relay_first_reference_report.json").write_text(
        json.dumps(onnx_report, indent=2, ensure_ascii=False),
        encoding="utf-8",
    )
    if onnx_report.get("exported"):
        print(f"[OK] wrote relay-first ONNX -> {args.out_dir / 'relay_first_reference.onnx'}")
        if onnx_report.get("ort_ran"):
            print(
                "[ORT] output_uint8 mismatch="
                f"{onnx_report['ort_uint8_mismatch_percent']:.6f}% "
                f"metrics={onnx_report['ort_vs_backend_output_uint8']}"
            )
    else:
        print(f"[Skip] relay-first ONNX export: {onnx_report.get('error', onnx_report.get('skipped'))}")


if __name__ == "__main__":
    main()
