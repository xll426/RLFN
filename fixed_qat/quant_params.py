from __future__ import annotations

import json
from dataclasses import dataclass
from pathlib import Path
from typing import Any

import numpy as np
import onnx
from onnx import numpy_helper


@dataclass(frozen=True)
class ConvQuantGroup:
    """One coupled conv quantization parameter group.

    If `weight_scale` changes, the following values must be regenerated
    together: int8 weight, int32 bias, requant multiplier, requant shift, and
    scale_record metadata.
    """

    index: int
    scale_record_index: int
    quant_node_name: str
    node_type: str
    weight_name: str
    bias_name: str
    multiplier_name: str
    shift_name: str
    input_quant_name: str
    input_scale: np.ndarray
    weight_scale: np.ndarray
    output_scale: np.ndarray

    @property
    def channels(self) -> int:
        return int(self.weight_scale.size)


@dataclass(frozen=True)
class RequantTensor:
    """One multiply + round_right_shift initializer pair."""

    multiplier_name: str
    shift_name: str
    multiplier_dtype: str
    shift_dtype: str
    multiplier_shape: tuple[int, ...]
    shift_shape: tuple[int, ...]


@dataclass(frozen=True)
class AddQuantGroup:
    """One coupled quantized add group.

    TyAssist add usually quantizes each branch into a common accumulator scale,
    performs int32 add, then requantizes to the output int8 scale.  Some
    branches are already in the accumulator scale and therefore have no branch
    requant nodes.
    """

    index: int
    scale_record_index: int
    quant_node_name: str
    input_quant_names: tuple[str, str]
    input_scales: tuple[np.ndarray, np.ndarray]
    accumulator_scale: np.ndarray
    output_scale: np.ndarray
    branch_requants: tuple[RequantTensor | None, RequantTensor | None]
    final_requant: RequantTensor

    @property
    def channels(self) -> int:
        return int(self.accumulator_scale.size)


def _as_channel_scale(scale: Any, channels: int) -> np.ndarray:
    arr = np.asarray(scale, dtype=np.float64).reshape(-1)
    if arr.size == 1:
        return np.full((channels,), float(arr[0]), dtype=np.float64)
    if arr.size != channels:
        raise ValueError(f"scale length {arr.size} does not match channels {channels}")
    return arr


def find_output_scale(records: list[dict[str, Any]], quant_node_name: str, channels: int) -> np.ndarray:
    """Find the int8/uint8 activation scale consumed after one conv group."""

    for record in records:
        for info in record.get("scale_info", {}).values():
            if info.get("name") != quant_node_name:
                continue
            if info.get("out_dtype") not in {"int8", "uint8"}:
                continue
            return _as_channel_scale(info.get("scale", []), channels)
    raise KeyError(f"failed to find output activation scale for {quant_node_name}")


def _initializer_dtype_shape(initializers: dict[str, np.ndarray], name: str) -> tuple[str, tuple[int, ...]]:
    if name not in initializers:
        raise KeyError(f"expected initializer {name!r}")
    arr = initializers[name]
    return str(arr.dtype), tuple(int(dim) for dim in arr.shape)


def _producer_map(nodes: list[onnx.NodeProto]) -> dict[str, int]:
    return {out: index for index, node in enumerate(nodes) for out in node.output}


def _find_next(nodes: list[onnx.NodeProto], start: int, op_types: set[str]) -> int:
    for index in range(start, len(nodes)):
        if nodes[index].op_type in op_types:
            return index
    raise ValueError(f"failed to find next node of type {sorted(op_types)} after {start}")


def _find_add_final_clip(nodes: list[onnx.NodeProto], add_index: int) -> int:
    add_output = nodes[add_index].output[0]
    local_producers: dict[str, int] = {}
    for index in range(add_index + 1, min(add_index + 8, len(nodes))):
        node = nodes[index]
        for output in node.output:
            local_producers[output] = index
        if node.op_type != "clip":
            continue
        rrs_index = local_producers.get(node.input[0])
        if rrs_index is None or nodes[rrs_index].op_type != "round_right_shift":
            continue
        mul_index = local_producers.get(nodes[rrs_index].input[0])
        if mul_index is None or nodes[mul_index].op_type != "multiply":
            continue
        if add_output in nodes[mul_index].input:
            return index
    raise ValueError(f"failed to find final add requant clip after ONNX node {add_index}")


def _requant_from_multiply_rrs(
    nodes: list[onnx.NodeProto],
    initializers: dict[str, np.ndarray],
    multiply_index: int,
    rrs_index: int,
) -> RequantTensor:
    mul_node = nodes[multiply_index]
    rrs_node = nodes[rrs_index]
    multiplier_name = next((name for name in mul_node.input if name in initializers), None)
    shift_name = next((name for name in rrs_node.input if name in initializers), None)
    if multiplier_name is None or shift_name is None:
        raise KeyError(f"missing requant initializer around ONNX nodes {multiply_index}/{rrs_index}")
    multiplier_dtype, multiplier_shape = _initializer_dtype_shape(initializers, multiplier_name)
    shift_dtype, shift_shape = _initializer_dtype_shape(initializers, shift_name)
    return RequantTensor(
        multiplier_name=multiplier_name,
        shift_name=shift_name,
        multiplier_dtype=multiplier_dtype,
        shift_dtype=shift_dtype,
        multiplier_shape=multiplier_shape,
        shift_shape=shift_shape,
    )


def _branch_requant_for_add_input(
    nodes: list[onnx.NodeProto],
    producers: dict[str, int],
    initializers: dict[str, np.ndarray],
    tensor_name: str,
) -> RequantTensor | None:
    clip_index = producers.get(tensor_name)
    if clip_index is None or nodes[clip_index].op_type != "clip":
        return None
    rrs_index = producers.get(nodes[clip_index].input[0])
    if rrs_index is None or nodes[rrs_index].op_type != "round_right_shift":
        return None
    multiply_index = producers.get(nodes[rrs_index].input[0])
    if multiply_index is None or nodes[multiply_index].op_type != "multiply":
        return None
    mul_node = nodes[multiply_index]
    source_name = next((name for name in mul_node.input if name not in initializers), None)
    source_producer = producers.get(source_name) if source_name is not None else None
    # If the source is a bias_add, this multiply/shift belongs to a conv group,
    # not an add-branch requant.
    if source_producer is not None and nodes[source_producer].op_type == "nn.bias_add":
        return None
    return _requant_from_multiply_rrs(nodes, initializers, multiply_index, rrs_index)


def extract_conv_quant_groups(onnx_path: str | Path, scale_record_path: str | Path) -> list[ConvQuantGroup]:
    model = onnx.load(str(onnx_path))
    initializers = {init.name for init in model.graph.initializer}
    records = json.loads(Path(scale_record_path).read_text(encoding="utf-8"))
    conv_records = [record for record in records if "conv2d" in record.get("node_type", "")]
    groups: list[ConvQuantGroup] = []
    conv_pattern_index = 0
    nodes = list(model.graph.node)
    for node_index, node in enumerate(nodes):
        if node.op_type not in {"nn.conv2d", "nn.contrib_conv2d_winograd1d_without_weight_transform"}:
            continue
        if conv_pattern_index >= len(conv_records):
            raise ValueError("more conv nodes in ONNX than conv records in scale_record.json")
        bias_node = nodes[node_index + 1]
        mul_node = nodes[node_index + 2]
        rrs_node = nodes[node_index + 3]
        if bias_node.op_type != "nn.bias_add" or mul_node.op_type != "multiply" or rrs_node.op_type != "round_right_shift":
            raise ValueError(f"unexpected conv quant pattern at ONNX node {node_index}")
        weight_name = node.input[1]
        bias_name = bias_node.input[1]
        multiplier_name = mul_node.input[1] if mul_node.input[0] == bias_node.output[0] else mul_node.input[0]
        shift_name = rrs_node.input[1]
        for name in (weight_name, bias_name, multiplier_name, shift_name):
            if name not in initializers:
                raise KeyError(f"expected initializer {name!r} for conv group at node {node_index}")

        record = conv_records[conv_pattern_index]
        info = record["scale_info"]
        weight_scale = np.asarray(info["arg_1"]["scale"], dtype=np.float64).reshape(-1)
        channels = int(weight_scale.size)
        groups.append(
            ConvQuantGroup(
                index=conv_pattern_index,
                scale_record_index=records.index(record),
                quant_node_name=record["quant_node_name"],
                node_type=record["node_type"],
                weight_name=weight_name,
                bias_name=bias_name,
                multiplier_name=multiplier_name,
                shift_name=shift_name,
                input_quant_name=info["arg_0"]["name"],
                input_scale=_as_channel_scale(info["arg_0"]["scale"], channels),
                weight_scale=weight_scale,
                output_scale=find_output_scale(records, record["quant_node_name"], channels),
            )
        )
        conv_pattern_index += 1
    if conv_pattern_index != len(conv_records):
        raise ValueError("fewer conv nodes in ONNX than conv records in scale_record.json")
    return groups


def extract_add_quant_groups(onnx_path: str | Path, scale_record_path: str | Path) -> list[AddQuantGroup]:
    model = onnx.load(str(onnx_path))
    nodes = list(model.graph.node)
    producers = _producer_map(nodes)
    initializers = {init.name: numpy_helper.to_array(init) for init in model.graph.initializer}
    records = json.loads(Path(scale_record_path).read_text(encoding="utf-8"))
    add_records = [record for record in records if record.get("node_type") == "add"]
    groups: list[AddQuantGroup] = []
    cursor = 0

    for add_index_in_records, record in enumerate(add_records):
        while True:
            add_index = _find_next(nodes, cursor, {"add"})
            try:
                final_clip_index = _find_add_final_clip(nodes, add_index)
                break
            except ValueError:
                cursor = add_index + 1
        add_node = nodes[add_index]
        final_rrs_index = producers[nodes[final_clip_index].input[0]]
        final_multiply_index = producers[nodes[final_rrs_index].input[0]]
        final_requant = _requant_from_multiply_rrs(nodes, initializers, final_multiply_index, final_rrs_index)
        branch_requants = tuple(
            _branch_requant_for_add_input(nodes, producers, initializers, tensor_name)
            for tensor_name in add_node.input[:2]
        )
        info = record["scale_info"]
        accumulator_scale = np.asarray(info["output"]["scale"], dtype=np.float64).reshape(-1)
        channels = int(accumulator_scale.size)
        input_scales = (
            _as_channel_scale(info["arg_0"]["scale"], channels),
            _as_channel_scale(info["arg_1"]["scale"], channels),
        )
        groups.append(
            AddQuantGroup(
                index=add_index_in_records,
                scale_record_index=records.index(record),
                quant_node_name=record["quant_node_name"],
                input_quant_names=(info["arg_0"]["name"], info["arg_1"]["name"]),
                input_scales=input_scales,
                accumulator_scale=accumulator_scale,
                output_scale=find_output_scale(records, record["quant_node_name"], channels),
                branch_requants=(branch_requants[0], branch_requants[1]),
                final_requant=final_requant,
            )
        )
        cursor = final_clip_index + 1

    return groups


def encode_requant_multiplier_shift(
    real_scale: np.ndarray,
    *,
    max_multiplier: int = 32767,
) -> tuple[np.ndarray, np.ndarray]:
    """Encode real requant scale as int16 multiplier and right shift.

    The fixed graph computes `round_right_shift(acc * multiplier, shift)`.
    This matches TyAssist's observed encoding up to float-record precision.
    """

    scale = np.asarray(real_scale, dtype=np.float64)
    if np.any(scale <= 0):
        raise ValueError("requant real_scale must be positive")
    shift = np.floor(np.log2(float(max_multiplier) / scale)).astype(np.int64)
    shift = np.clip(shift, 0, 62)
    multiplier = np.rint(scale * np.exp2(shift)).astype(np.int64)
    over = multiplier > max_multiplier
    while np.any(over):
        shift[over] -= 1
        multiplier[over] = np.rint(scale[over] * np.exp2(shift[over])).astype(np.int64)
        over = multiplier > max_multiplier
    multiplier = np.clip(multiplier, 0, max_multiplier).astype(np.int64)
    return multiplier.reshape(-1, 1, 1), shift.astype(np.int32).reshape(-1, 1, 1)


def channel_view(scale: np.ndarray, ndim: int) -> np.ndarray:
    shape = [int(scale.size)] + [1] * (ndim - 1)
    return scale.reshape(shape)


def quantize_weight_np(weight_fp: np.ndarray, weight_scale: np.ndarray) -> np.ndarray:
    q = np.rint(weight_fp / channel_view(weight_scale, weight_fp.ndim))
    return np.clip(q, -127, 127).astype(np.int8)


def quantize_bias_np(bias_fp: np.ndarray, input_scale: np.ndarray, weight_scale: np.ndarray) -> np.ndarray:
    q = np.rint(bias_fp.reshape(-1) / (input_scale.reshape(-1) * weight_scale.reshape(-1)))
    return np.clip(q, np.iinfo(np.int32).min, np.iinfo(np.int32).max).astype(np.int32)


def update_scale_record(
    source_scale_record: str | Path,
    out_path: str | Path,
    groups: list[ConvQuantGroup],
    new_weight_scales: dict[str, np.ndarray],
    activation_scales: dict[str, np.ndarray] | None = None,
    add_groups: list[AddQuantGroup] | None = None,
) -> Path:
    records = json.loads(Path(source_scale_record).read_text(encoding="utf-8"))
    by_quant_name = {group.quant_node_name: group for group in groups}
    activation_scales = activation_scales or {}

    def current_activation_scale(name: str | None, fallback: np.ndarray) -> np.ndarray:
        if name is None:
            return np.asarray(fallback, dtype=np.float64).reshape(-1)
        if name in activation_scales:
            return np.asarray(activation_scales[name], dtype=np.float64).reshape(-1)
        return np.asarray(fallback, dtype=np.float64).reshape(-1)

    for group in groups:
        weight_scale = np.asarray(new_weight_scales[group.weight_name], dtype=np.float64).reshape(-1)
        input_scale = current_activation_scale(group.input_quant_name, group.input_scale)
        if input_scale.size == 1:
            input_scale = np.full_like(weight_scale, float(input_scale[0]))
        bias_scale = input_scale.reshape(-1) * weight_scale
        record = records[group.scale_record_index]
        record["scale_info"]["arg_0"]["scale"] = input_scale.astype(float).tolist()
        record["scale_info"]["arg_0"]["scale_len"] = int(input_scale.size)
        record["scale_info"]["arg_1"]["scale"] = weight_scale.astype(float).tolist()
        record["scale_info"]["arg_1"]["scale_len"] = int(weight_scale.size)
        record["scale_info"]["arg_2"]["scale"] = bias_scale.astype(float).tolist()
        record["scale_info"]["arg_2"]["scale_len"] = int(bias_scale.size)
        record["scale_info"]["output"]["scale"] = bias_scale.astype(float).tolist()
        record["scale_info"]["output"]["scale_len"] = int(bias_scale.size)

    for group in add_groups or []:
        in0 = current_activation_scale(group.input_quant_names[0], group.input_scales[0])
        in1 = current_activation_scale(group.input_quant_names[1], group.input_scales[1])
        if in0.size == 1:
            in0 = np.full((group.channels,), float(in0[0]), dtype=np.float64)
        if in1.size == 1:
            in1 = np.full((group.channels,), float(in1[0]), dtype=np.float64)
        fixed = [scale for index, scale in enumerate((in0, in1)) if group.branch_requants[index] is None]
        if fixed:
            accumulator = fixed[0]
        else:
            accumulator = np.maximum(in0, in1)
        record = records[group.scale_record_index]
        record["scale_info"]["arg_0"]["scale"] = in0.astype(float).tolist()
        record["scale_info"]["arg_0"]["scale_len"] = int(in0.size)
        record["scale_info"]["arg_1"]["scale"] = in1.astype(float).tolist()
        record["scale_info"]["arg_1"]["scale_len"] = int(in1.size)
        record["scale_info"]["output"]["scale"] = accumulator.astype(float).tolist()
        record["scale_info"]["output"]["scale_len"] = int(accumulator.size)

    # Update later references to conv int32 output scales when the referenced
    # producer is one of the conv groups. Activation output scales stay frozen
    # unless a separate activation-observer policy updates them.
    for record in records:
        for info in record.get("scale_info", {}).values():
            producer = by_quant_name.get(info.get("name"))
            if producer is None:
                if info.get("name") in activation_scales and info.get("out_dtype") in {"int8", "uint8"}:
                    scale = np.asarray(activation_scales[info.get("name")], dtype=np.float64).reshape(-1)
                    info["scale"] = scale.astype(float).tolist()
                    info["scale_len"] = int(scale.size)
                continue
            if info.get("out_dtype") == "int32":
                weight_scale = np.asarray(new_weight_scales[producer.weight_name], dtype=np.float64).reshape(-1)
                input_scale = current_activation_scale(producer.input_quant_name, producer.input_scale)
                if input_scale.size == 1:
                    input_scale = np.full_like(weight_scale, float(input_scale[0]))
                scale = input_scale.reshape(-1) * weight_scale
                info["scale"] = scale.astype(float).tolist()
                info["scale_len"] = int(scale.size)
            elif info.get("out_dtype") in {"int8", "uint8"} and producer.quant_node_name in activation_scales:
                scale = np.asarray(activation_scales[producer.quant_node_name], dtype=np.float64).reshape(-1)
                info["scale"] = scale.astype(float).tolist()
                info["scale_len"] = int(scale.size)
    out = Path(out_path)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(records, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    return out


def validate_requant_encoding(onnx_path: str | Path, scale_record_path: str | Path) -> dict[str, Any]:
    model = onnx.load(str(onnx_path))
    initializers = {init.name: numpy_helper.to_array(init) for init in model.graph.initializer}
    groups = extract_conv_quant_groups(onnx_path, scale_record_path)
    max_multiplier_abs_diff = 0
    max_shift_abs_diff = 0
    mismatched_groups = 0
    for group in groups:
        real_scale = group.input_scale * group.weight_scale / group.output_scale
        multiplier, shift = encode_requant_multiplier_shift(real_scale)
        old_multiplier = initializers[group.multiplier_name].reshape(multiplier.shape).astype(np.int64)
        old_shift = initializers[group.shift_name].reshape(shift.shape).astype(np.int64)
        multiplier_diff = int(np.max(np.abs(multiplier.astype(np.int64) - old_multiplier)))
        shift_diff = int(np.max(np.abs(shift.astype(np.int64) - old_shift)))
        max_multiplier_abs_diff = max(max_multiplier_abs_diff, multiplier_diff)
        max_shift_abs_diff = max(max_shift_abs_diff, shift_diff)
        if multiplier_diff > 1 or shift_diff != 0:
            mismatched_groups += 1
    return {
        "group_count": len(groups),
        "max_multiplier_abs_diff": max_multiplier_abs_diff,
        "max_shift_abs_diff": max_shift_abs_diff,
        "mismatched_groups_gt_tolerance": mismatched_groups,
        "tolerance_note": "Existing TyAssist multiplier matches within <=1 due scale_record float precision.",
    }
