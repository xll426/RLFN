#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
import re
from dataclasses import dataclass
from pathlib import Path
from typing import Any

import numpy as np
import onnx
from onnx import numpy_helper


def load_init_map(model: onnx.ModelProto) -> dict[str, np.ndarray]:
    return {init.name: numpy_helper.to_array(init) for init in model.graph.initializer}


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


def producer_map(model: onnx.ModelProto) -> dict[str, onnx.NodeProto]:
    return {out: node for node in model.graph.node for out in node.output}


def consumer_map(model: onnx.ModelProto) -> dict[str, list[onnx.NodeProto]]:
    consumers: dict[str, list[onnx.NodeProto]] = {}
    for node in model.graph.node:
        for inp in node.input:
            consumers.setdefault(inp, []).append(node)
    return consumers


class ConstResolver:
    def __init__(self, model: onnx.ModelProto):
        self.init_map = load_init_map(model)
        self.producers = producer_map(model)
        self.cache: dict[str, np.ndarray] = {}

    def resolve(self, name: str) -> np.ndarray:
        if name in self.cache:
            return self.cache[name]
        if name in self.init_map:
            self.cache[name] = self.init_map[name]
            return self.cache[name]
        node = self.producers.get(name)
        if node is None:
            raise KeyError(f"cannot resolve constant tensor {name!r}")
        if node.op_type == "Constant":
            for attr in node.attribute:
                if attr.name == "value":
                    self.cache[name] = numpy_helper.to_array(attr.t)
                    return self.cache[name]
        if node.op_type == "Identity":
            self.cache[name] = self.resolve(node.input[0])
            return self.cache[name]
        if node.op_type == "Cast":
            self.cache[name] = self.resolve(node.input[0])
            return self.cache[name]
        if node.op_type == "Clip":
            arr = self.resolve(node.input[0]).copy()
            if len(node.input) >= 2 and node.input[1]:
                arr = np.maximum(arr, self.resolve(node.input[1]))
            if len(node.input) >= 3 and node.input[2]:
                arr = np.minimum(arr, self.resolve(node.input[2]))
            self.cache[name] = arr
            return arr
        raise KeyError(f"unsupported constant producer {node.op_type!r} for {name!r}")


def module_name_from_conv_node(node_name: str) -> str:
    name = node_name
    if name.startswith("/model/"):
        name = name[len("/model/") :]
    if name.endswith("/Conv"):
        name = name[: -len("/Conv")]
    name = name.replace("/upsampler.", ".upsampler.")
    name = name.replace("/", ".")
    name = name.replace("upsampler.upsampler.0", "upsampler.0")
    return name


def safe_key(name: str) -> str:
    return re.sub(r"[^0-9A-Za-z_]+", "_", name).strip("_")


def as_scalar_or_vector(x: np.ndarray) -> np.ndarray:
    arr = np.asarray(x)
    return arr.reshape(-1)


def choose_ms(m_real: np.ndarray, max_m: int = 32767, max_s: int = 31) -> tuple[np.ndarray, np.ndarray]:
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


def quantize_weight_from_float(weight: np.ndarray, w_scale: np.ndarray, qmin: int = -127, qmax: int = 127) -> np.ndarray:
    scale = np.asarray(w_scale, dtype=np.float32).reshape(-1, 1, 1, 1)
    q = np.rint(weight.astype(np.float32) / scale)
    return np.clip(q, qmin, qmax).astype(np.int8)


def winograd1d_transform_weight_float(weight: np.ndarray) -> np.ndarray:
    """Transform normal OIHW 3x3 float weight to TyTVM 1D Winograd OIH(3)x4."""
    if tuple(weight.shape[2:4]) != (3, 3):
        raise ValueError(f"Winograd1D transform expects 3x3 OIHW weight, got {weight.shape}")
    g_t = np.array(
        [
            [1.0, 0.5, 0.5, 0.0],
            [0.0, 0.5, -0.5, 0.0],
            [0.0, 0.5, 0.5, 1.0],
        ],
        dtype=np.float32,
    )
    return np.matmul(weight.astype(np.float32), g_t)


def derive_per_channel_scale(weight: np.ndarray, qmax: int = 127) -> np.ndarray:
    max_abs = np.max(np.abs(weight.astype(np.float32)), axis=(1, 2, 3))
    scale = max_abs / float(qmax)
    # Keep zero-valued channels representable without producing divide-by-zero.
    scale = np.where(scale > 0.0, scale, np.float32(1.0 / qmax))
    return scale.astype(np.float32)


def quantize_weight_with_derived_scale(weight: np.ndarray, qmin: int = -127, qmax: int = 127) -> tuple[np.ndarray, np.ndarray]:
    scale = derive_per_channel_scale(weight, qmax=qmax)
    q = quantize_weight_from_float(weight, scale, qmin=qmin, qmax=qmax)
    return q, scale


def quantize_bias_from_float(bias: np.ndarray | None, x_scale: np.ndarray, w_scale: np.ndarray, out_channels: int) -> np.ndarray:
    if bias is None:
        return np.zeros((out_channels,), dtype=np.int32)
    scale = np.asarray(x_scale, dtype=np.float64).reshape(-1)
    if scale.size != 1:
        raise ValueError(f"activation x_scale must be per-tensor, got shape {scale.shape}")
    b_scale = scale[0] * np.asarray(w_scale, dtype=np.float64).reshape(-1)
    return np.rint(bias.astype(np.float64).reshape(-1) / b_scale).astype(np.int32)


@dataclass
class ConvParams:
    name: str
    source: str
    node_name: str
    quantized: bool
    weight_key: str | None
    bias_key: str | None
    multiplier_key: str | None
    shift_key: str | None
    attrs: dict[str, Any]
    x_scale: list[float] | None
    w_scale: list[float] | None
    y_scale: list[float] | None
    x_zero_point: list[int] | None
    w_zero_point: list[int] | None
    y_zero_point: list[int] | None
    weight_shape: list[int] | None
    bias_shape: list[int] | None
    winograd1d: bool = False
    winograd_weight_key: str | None = None
    winograd_bias_key: str | None = None
    winograd_multiplier_key: str | None = None
    winograd_shift_key: str | None = None
    winograd_w_scale: list[float] | None = None
    winograd_weight_shape: list[int] | None = None
    winograd_bias_shape: list[int] | None = None
    uint8_direct_bias_key: str | None = None
    uint8_direct_multiplier_key: str | None = None
    uint8_direct_shift_key: str | None = None
    uint8_direct_winograd_bias_key: str | None = None
    uint8_direct_winograd_multiplier_key: str | None = None
    uint8_direct_winograd_shift_key: str | None = None


def is_winograd1d_conv(attrs: dict[str, Any], weight: np.ndarray) -> bool:
    return (
        tuple(weight.shape[2:4]) == (3, 3)
        and tuple(int(v) for v in attrs.get("kernel_shape", [3, 3])) == (3, 3)
        and tuple(int(v) for v in attrs.get("strides", [1, 1])) == (1, 1)
        and tuple(int(v) for v in attrs.get("dilations", [1, 1])) == (1, 1)
        and int(attrs.get("group", 1)) == 1
    )


class QDQConvParser:
    def __init__(self, model: onnx.ModelProto, scales: dict[str, dict[str, Any]] | None = None):
        self.model = model
        self.init_map = load_init_map(model)
        self.producers = producer_map(model)
        self.consumers = consumer_map(model)
        self.const = ConstResolver(model)
        self.scales = scales or {}

    def scale_from_json_or_tensor(self, module: str, quant_name: str, tensor_name: str) -> np.ndarray:
        key = f"{module}.{quant_name}"
        if key in self.scales:
            return np.asarray(self.scales[key]["scale"], dtype=np.float32).reshape(-1)
        return np.asarray(self.const.resolve(tensor_name), dtype=np.float32).reshape(-1)

    def qdq_input(self, tensor_name: str) -> tuple[onnx.NodeProto, np.ndarray, np.ndarray]:
        dq = self.producers.get(tensor_name)
        if dq is None or dq.op_type != "DequantizeLinear":
            raise ValueError(f"{tensor_name} is not produced by DequantizeLinear")
        scale = self.const.resolve(dq.input[1])
        zp = self.const.resolve(dq.input[2])
        return dq, as_scalar_or_vector(scale), as_scalar_or_vector(zp)

    def float_weight_from_weight_dq(self, dq: onnx.NodeProto) -> np.ndarray:
        q = self.producers.get(dq.input[0])
        if q is None or q.op_type != "QuantizeLinear":
            raise ValueError(f"weight DQ {dq.name} does not consume QuantizeLinear")
        return self.const.resolve(q.input[0])

    def output_q(self, conv: onnx.NodeProto) -> tuple[onnx.NodeProto, np.ndarray, np.ndarray] | None:
        out = conv.output[0]
        for consumer in self.consumers.get(out, []):
            if consumer.op_type == "QuantizeLinear":
                scale = self.const.resolve(consumer.input[1])
                zp = self.const.resolve(consumer.input[2])
                return consumer, as_scalar_or_vector(scale), as_scalar_or_vector(zp)
        return None

    def parse_conv(self, conv: onnx.NodeProto, qlinear_names: set[str]) -> tuple[ConvParams, dict[str, np.ndarray]]:
        module = module_name_from_conv_node(conv.name)
        arrays: dict[str, np.ndarray] = {}
        attrs = attrs_of(conv)
        attrs.setdefault("pads", attrs.get("pads", attrs.get("padding", [0, 0, 0, 0])))
        attrs.setdefault("strides", attrs.get("strides", [1, 1]))
        attrs.setdefault("dilations", attrs.get("dilations", [1, 1]))
        attrs.setdefault("group", attrs.get("group", 1))

        weight_shape = None
        bias_shape = None
        try:
            x_dq, x_scale_raw, x_zp = self.qdq_input(conv.input[0])
            w_dq, w_scale_raw, w_zp = self.qdq_input(conv.input[1])
            out_q = self.output_q(conv)
            if out_q is None:
                raise ValueError("Conv output is not QuantizeLinear")
            _, y_scale_raw, y_zp = out_q

            x_scale = self.scale_from_json_or_tensor(module, "input_quant", x_dq.input[1])
            w_scale = self.scale_from_json_or_tensor(module, "weight_quant", w_dq.input[1])
            y_scale = self.scale_from_json_or_tensor(module, "output_quant", out_q[0].input[1])
            weight = self.float_weight_from_weight_dq(w_dq)
            weight_shape = list(weight.shape)
            wq = quantize_weight_from_float(weight, w_scale)
            bias = self.const.resolve(conv.input[2]) if len(conv.input) >= 3 and conv.input[2] else None
            bq = quantize_bias_from_float(bias, x_scale, w_scale, wq.shape[0])
            m_real = x_scale.reshape(-1)[0] * w_scale.reshape(-1) / y_scale.reshape(-1)[0]
            mult, shift = choose_ms(m_real)

            key = safe_key(module)
            arrays[f"{key}.weight_int8"] = wq
            arrays[f"{key}.bias_int32"] = bq
            arrays[f"{key}.requant_multiplier_int16"] = mult.reshape(-1, 1, 1)
            arrays[f"{key}.requant_shift_int32"] = shift.reshape(-1, 1, 1)
            bias_shape = list(bq.shape)
            uint8_direct_bias_key = None
            uint8_direct_multiplier_key = None
            uint8_direct_shift_key = None
            uint8_direct_winograd_bias_key = None
            uint8_direct_winograd_multiplier_key = None
            uint8_direct_winograd_shift_key = None
            if module == "conv_1":
                # Deployment normally feeds raw uint8 Y into the network.  If
                # the Relay graph skips an explicit input fake-quant op, conv_1
                # must use x_scale=1.0 for bias and requant.  These extra
                # arrays keep that backend-friendly input boundary QAT-driven.
                x_scale_u8 = np.asarray([1.0], dtype=np.float32)
                bq_u8 = quantize_bias_from_float(bias, x_scale_u8, w_scale, wq.shape[0])
                m_real_u8 = x_scale_u8.reshape(-1)[0] * w_scale.reshape(-1) / y_scale.reshape(-1)[0]
                mult_u8, shift_u8 = choose_ms(m_real_u8)
                uint8_direct_bias_key = f"{key}.uint8_direct_bias_int32"
                uint8_direct_multiplier_key = f"{key}.uint8_direct_requant_multiplier_int16"
                uint8_direct_shift_key = f"{key}.uint8_direct_requant_shift_int32"
                arrays[uint8_direct_bias_key] = bq_u8
                arrays[uint8_direct_multiplier_key] = mult_u8.reshape(-1, 1, 1)
                arrays[uint8_direct_shift_key] = shift_u8.reshape(-1, 1, 1)

            winograd1d = is_winograd1d_conv(attrs, weight)
            winograd_weight_key = None
            winograd_bias_key = None
            winograd_multiplier_key = None
            winograd_shift_key = None
            winograd_w_scale = None
            winograd_weight_shape = None
            winograd_bias_shape = None
            if winograd1d:
                wino_weight = winograd1d_transform_weight_float(weight)
                wino_wq, wino_w_scale = quantize_weight_with_derived_scale(wino_weight)
                wino_bq = quantize_bias_from_float(bias, x_scale, wino_w_scale, wino_wq.shape[0])
                wino_m_real = x_scale.reshape(-1)[0] * wino_w_scale.reshape(-1) / y_scale.reshape(-1)[0]
                wino_mult, wino_shift = choose_ms(wino_m_real)

                winograd_weight_key = f"{key}.winograd1d_weight_int8"
                winograd_bias_key = f"{key}.winograd1d_bias_int32"
                winograd_multiplier_key = f"{key}.winograd1d_requant_multiplier_int16"
                winograd_shift_key = f"{key}.winograd1d_requant_shift_int32"
                arrays[winograd_weight_key] = wino_wq
                arrays[winograd_bias_key] = wino_bq
                arrays[winograd_multiplier_key] = wino_mult.reshape(-1, 1, 1)
                arrays[winograd_shift_key] = wino_shift.reshape(-1, 1, 1)
                winograd_w_scale = wino_w_scale.astype(float).tolist()
                winograd_weight_shape = list(wino_wq.shape)
                winograd_bias_shape = list(wino_bq.shape)
                if module == "conv_1":
                    x_scale_u8 = np.asarray([1.0], dtype=np.float32)
                    wino_bq_u8 = quantize_bias_from_float(bias, x_scale_u8, wino_w_scale, wino_wq.shape[0])
                    wino_m_real_u8 = x_scale_u8.reshape(-1)[0] * wino_w_scale.reshape(-1) / y_scale.reshape(-1)[0]
                    wino_mult_u8, wino_shift_u8 = choose_ms(wino_m_real_u8)
                    uint8_direct_winograd_bias_key = f"{key}.uint8_direct_winograd1d_bias_int32"
                    uint8_direct_winograd_multiplier_key = f"{key}.uint8_direct_winograd1d_requant_multiplier_int16"
                    uint8_direct_winograd_shift_key = f"{key}.uint8_direct_winograd1d_requant_shift_int32"
                    arrays[uint8_direct_winograd_bias_key] = wino_bq_u8
                    arrays[uint8_direct_winograd_multiplier_key] = wino_mult_u8.reshape(-1, 1, 1)
                    arrays[uint8_direct_winograd_shift_key] = wino_shift_u8.reshape(-1, 1, 1)

            return (
                ConvParams(
                    name=module,
                    source="qlinear+qdq" if module in qlinear_names else "qdq",
                    node_name=conv.name,
                    quantized=True,
                    weight_key=f"{key}.weight_int8",
                    bias_key=f"{key}.bias_int32",
                    multiplier_key=f"{key}.requant_multiplier_int16",
                    shift_key=f"{key}.requant_shift_int32",
                    attrs=attrs,
                    x_scale=x_scale.astype(float).tolist(),
                    w_scale=w_scale.astype(float).tolist(),
                    y_scale=y_scale.astype(float).tolist(),
                    x_zero_point=x_zp.astype(int).tolist(),
                    w_zero_point=w_zp.astype(int).tolist(),
                    y_zero_point=y_zp.astype(int).tolist(),
                    weight_shape=weight_shape,
                    bias_shape=bias_shape,
                    winograd1d=winograd1d,
                    winograd_weight_key=winograd_weight_key,
                    winograd_bias_key=winograd_bias_key,
                    winograd_multiplier_key=winograd_multiplier_key,
                    winograd_shift_key=winograd_shift_key,
                    winograd_w_scale=winograd_w_scale,
                    winograd_weight_shape=winograd_weight_shape,
                    winograd_bias_shape=winograd_bias_shape,
                    uint8_direct_bias_key=uint8_direct_bias_key,
                    uint8_direct_multiplier_key=uint8_direct_multiplier_key,
                    uint8_direct_shift_key=uint8_direct_shift_key,
                    uint8_direct_winograd_bias_key=uint8_direct_winograd_bias_key,
                    uint8_direct_winograd_multiplier_key=uint8_direct_winograd_multiplier_key,
                    uint8_direct_winograd_shift_key=uint8_direct_winograd_shift_key,
                ),
                arrays,
            )
        except Exception:
            weight = self.const.resolve(conv.input[1]) if len(conv.input) >= 2 and conv.input[1] in self.init_map else None
            bias = self.const.resolve(conv.input[2]) if len(conv.input) >= 3 and conv.input[2] in self.init_map else None
            key = safe_key(module)
            if weight is not None:
                arrays[f"{key}.weight_float32"] = weight.astype(np.float32)
                weight_shape = list(weight.shape)
            if bias is not None:
                arrays[f"{key}.bias_float32"] = bias.astype(np.float32)
                bias_shape = list(bias.shape)
            return (
                ConvParams(
                    name=module,
                    source="float",
                    node_name=conv.name,
                    quantized=False,
                    weight_key=f"{key}.weight_float32" if weight is not None else None,
                    bias_key=f"{key}.bias_float32" if bias is not None else None,
                    multiplier_key=None,
                    shift_key=None,
                    attrs=attrs,
                    x_scale=None,
                    w_scale=None,
                    y_scale=None,
                    x_zero_point=None,
                    w_zero_point=None,
                    y_zero_point=None,
                    weight_shape=weight_shape,
                    bias_shape=bias_shape,
                ),
                arrays,
            )

    def parse(self, qlinear_names: set[str]) -> tuple[list[ConvParams], dict[str, np.ndarray]]:
        params: list[ConvParams] = []
        arrays: dict[str, np.ndarray] = {}
        for node in self.model.graph.node:
            if node.op_type != "Conv":
                continue
            parsed, arr = self.parse_conv(node, qlinear_names)
            params.append(parsed)
            arrays.update(arr)
        return params, arrays


def qlinear_conv_names(model: onnx.ModelProto | None) -> set[str]:
    if model is None:
        return set()
    names = set()
    for node in model.graph.node:
        if node.op_type == "QLinearConv":
            names.add(module_name_from_conv_node(node.name))
    return names


def write_outputs(params: list[ConvParams], arrays: dict[str, np.ndarray], json_path: Path, npz_path: Path) -> None:
    json_path.parent.mkdir(parents=True, exist_ok=True)
    npz_path.parent.mkdir(parents=True, exist_ok=True)
    counts: dict[str, int] = {}
    for item in params:
        counts[item.source] = counts.get(item.source, 0) + 1
    manifest = {
        "counts": counts,
        "total_convs": len(params),
        "params": [item.__dict__ for item in params],
    }
    json_path.write_text(json.dumps(manifest, indent=2), encoding="utf-8")
    np.savez(npz_path, **arrays)


def main() -> None:
    parser = argparse.ArgumentParser(description="Parse QAT QDQ/QLinearConv Conv parameters for the RLFN Relay builder.")
    parser.add_argument("--qdq", type=Path, required=True, help="QAT exported QDQ ONNX.")
    parser.add_argument("--qlinear", type=Path, default=None, help="Optional ORT optimized QLinear ONNX.")
    parser.add_argument("--scales", type=Path, default=None, help="Optional export quant scale JSON.")
    parser.add_argument("--out-json", type=Path, default=Path("out_qat_params/conv_params.json"))
    parser.add_argument("--out-npz", type=Path, default=Path("out_qat_params/conv_params.npz"))
    args = parser.parse_args()

    qdq_model = onnx.load(str(args.qdq))
    qlinear_model = onnx.load(str(args.qlinear)) if args.qlinear else None
    scales = json.loads(args.scales.read_text(encoding="utf-8")) if args.scales else None
    names = qlinear_conv_names(qlinear_model)
    params, arrays = QDQConvParser(qdq_model, scales=scales).parse(names)
    write_outputs(params, arrays, args.out_json, args.out_npz)
    counts: dict[str, int] = {}
    for item in params:
        counts[item.source] = counts.get(item.source, 0) + 1
    print(f"[QAT parser] total convs={len(params)} counts={counts}")
    print(f"[QAT parser] arrays={len(arrays)} npz={args.out_npz}")
    print(f"[QAT parser] manifest={args.out_json}")


if __name__ == "__main__":
    main()
