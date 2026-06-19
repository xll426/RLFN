from __future__ import annotations

import json
from pathlib import Path
from typing import Any

import numpy as np
import onnx
import torch
import torch.nn as nn
from onnx import numpy_helper

from .artifact import TyAssistArtifact
from .quant_params import (
    AddQuantGroup,
    ConvQuantGroup,
    RequantTensor,
    channel_view,
    encode_requant_multiplier_shift,
    extract_add_quant_groups,
    extract_conv_quant_groups,
    quantize_bias_np,
    quantize_weight_np,
    update_scale_record,
)
from .relay_ops import (
    attrs_of,
    binary_out_dtype,
    cast_for_out_dtype_torch,
    depth_to_space_crd,
    half_ste,
    np_dtype_name,
    round_clip_ste,
    round_ste,
    safe_key,
    torch_conv2d_nchw,
    torch_max_pool2d,
    torch_resize_half_pixel_floor,
    torch_winograd1d_conv_nchw,
)


class RelayNodeModule(nn.Module):
    """One executable Relay-ONNX node.

    The node does not own weights; constants live in the parent model as
    parameters or buffers.  Keeping every node as a module gives a readable
    `ModuleList` and makes feature distillation by node index straightforward.
    """

    def __init__(self, index: int, proto: onnx.NodeProto) -> None:
        super().__init__()
        self.index = int(index)
        self.proto = proto
        self.op_type = proto.op_type
        self.input_names = tuple(proto.input)
        self.output_name = proto.output[0]
        self.attrs = attrs_of(proto)

    def extra_repr(self) -> str:
        return f"{self.index}: {self.op_type} -> {self.output_name}"

    def forward(
        self,
        graph: "TrainableRelayFixedQAT",
        values: dict[str, torch.Tensor],
        device: torch.device,
    ) -> torch.Tensor:
        return graph.execute_node(self, values, device)


class TrainableRelayFixedQAT(nn.Module):
    """Trainable PyTorch model for TyAssist fixed Relay semantics.

    Initial parameters are loaded from one TyAssist quant artifact.  Conv
    weights and bias_add constants are stored as float Parameters, then rounded
    with STE before execution/export.  Non-trainable scale, shift, and clamp
    constants stay as buffers.  The initial forward is intended to be bit-exact
    with `tvm_fixed_out_0.npy`.
    """

    def __init__(
        self,
        onnx_path: str | Path,
        *,
        train_bias: bool | None = None,
        quant_policy: str = "frozen",
        scale_record_path: str | Path | None = None,
    ) -> None:
        super().__init__()
        self.onnx_path = Path(onnx_path)
        self.model_proto = onnx.load(str(self.onnx_path))
        self.quant_policy = quant_policy
        if self.quant_policy not in {"frozen", "scale_aware"}:
            raise ValueError(f"unsupported quant_policy: {self.quant_policy}")
        self.scale_record_path = Path(scale_record_path) if scale_record_path is not None else self.onnx_path.with_name("scale_record.json")
        if train_bias is None:
            train_bias = self.quant_policy == "scale_aware"
        self.train_bias = bool(train_bias)
        self.graph_nodes = list(self.model_proto.graph.node)
        self.layers = nn.ModuleList(RelayNodeModule(i, node) for i, node in enumerate(self.graph_nodes))

        # Pattern maps encode the fixed rewrite details discovered during
        # alignment.  They are intentionally graph-derived, not hard-coded to
        # block numbers, so the same code can inspect another TyAssist export.
        self.leaky_relu_clip_sources = self._find_leaky_relu_clip_sources()
        self.float32_attention_multiply_outputs = self._find_float32_attention_multiply_outputs()
        self.sigmoid_int8_scale_sources = self._find_sigmoid_int8_scale_sources()
        self.dequant_int8_scale_sources = self._find_dequant_int8_scale_sources()
        self.final_float32_dequant_outputs = self._find_final_float32_dequant_outputs()
        self.trainable_initializer_names = self._find_trainable_initializer_names()
        self.graph_input_dtype = self._graph_input_dtype()
        self.quant_groups: list[ConvQuantGroup] = []
        self.add_quant_groups: list[AddQuantGroup] = []
        if self.quant_policy == "scale_aware":
            if not self.scale_record_path.exists():
                raise FileNotFoundError(f"scale-aware QAT requires scale_record.json: {self.scale_record_path}")
            self.quant_groups = extract_conv_quant_groups(self.onnx_path, self.scale_record_path)
            self.add_quant_groups = extract_add_quant_groups(self.onnx_path, self.scale_record_path)
        self.group_by_weight = {group.weight_name: group for group in self.quant_groups}
        self.group_by_bias = {group.bias_name: group for group in self.quant_groups}
        self.group_by_multiplier = {group.multiplier_name: group for group in self.quant_groups}
        self.group_by_shift = {group.shift_name: group for group in self.quant_groups}
        self.add_group_by_initializer: dict[str, tuple[AddQuantGroup, str, int | None]] = {}
        for group in self.add_quant_groups:
            for branch_index, requant in enumerate(group.branch_requants):
                if requant is None:
                    continue
                self.add_group_by_initializer[requant.multiplier_name] = (group, "branch_multiplier", branch_index)
                self.add_group_by_initializer[requant.shift_name] = (group, "branch_shift", branch_index)
            self.add_group_by_initializer[group.final_requant.multiplier_name] = (group, "final_multiplier", None)
            self.add_group_by_initializer[group.final_requant.shift_name] = (group, "final_shift", None)
        self.activation_base_scales = self._load_activation_base_scales() if self.quant_policy == "scale_aware" else {}
        self.activation_tensor_to_quant_name = self._build_activation_tensor_to_quant_name() if self.quant_policy == "scale_aware" else {}
        self.float_scale_initializer_sources = self._find_float_scale_initializer_sources() if self.quant_policy == "scale_aware" else {}
        self.inverse_scale_initializer_sources = self._find_inverse_scale_initializer_sources() if self.quant_policy == "scale_aware" else {}
        self.activation_scale_overrides: dict[str, np.ndarray] = {}

        self.param_name_by_tensor: dict[str, str] = {}
        self.buffer_name_by_tensor: dict[str, str] = {}
        self.initializer_dtype: dict[str, str] = {}
        self.scale_param_name_by_weight: dict[str, str] = {}
        self.bias_fp_name_by_tensor: dict[str, str] = {}
        used: set[str] = set()
        for init in self.model_proto.graph.initializer:
            name = init.name
            arr = numpy_helper.to_array(init)
            dtype_name = str(arr.dtype)
            self.initializer_dtype[name] = dtype_name
            key = safe_key(name)
            suffix = 1
            while key in used:
                suffix += 1
                key = f"{safe_key(name)}_{suffix}"
            used.add(key)
            if self.quant_policy == "scale_aware" and name in self.group_by_weight:
                group = self.group_by_weight[name]
                weight_fp = arr.astype(np.float32) * channel_view(group.weight_scale.astype(np.float32), arr.ndim)
                self.param_name_by_tensor[name] = key
                self.register_parameter(key, nn.Parameter(torch.from_numpy(weight_fp.copy()).to(torch.float32)))
                scale_key = f"{key}_log_scale"
                self.scale_param_name_by_weight[name] = scale_key
                self.register_parameter(
                    scale_key,
                    nn.Parameter(torch.log(torch.from_numpy(group.weight_scale.astype(np.float32).copy()))),
                )
                continue
            if self.quant_policy == "scale_aware" and name in self.group_by_bias:
                group = self.group_by_bias[name]
                bias_fp = arr.astype(np.float64).reshape(-1) * (group.input_scale * group.weight_scale)
                self.bias_fp_name_by_tensor[name] = key
                tensor = torch.from_numpy(bias_fp.astype(np.float32).copy())
                if self.train_bias:
                    self.register_parameter(key, nn.Parameter(tensor))
                else:
                    self.register_buffer(key, tensor)
                continue
            tensor = torch.from_numpy(arr.copy())
            if self.quant_policy == "frozen" and name in self.trainable_initializer_names:
                self.param_name_by_tensor[name] = key
                self.register_parameter(key, nn.Parameter(tensor.to(torch.float32)))
            else:
                self.buffer_name_by_tensor[name] = key
                self.register_buffer(key, tensor)
        self._runtime_dtypes: dict[str, str] = {}

    @classmethod
    def from_artifact(
        cls,
        artifact_dir: str | Path,
        *,
        train_bias: bool | None = None,
        quant_policy: str = "frozen",
    ) -> "TrainableRelayFixedQAT":
        artifact = TyAssistArtifact(Path(artifact_dir))
        artifact.validate()
        return cls(
            artifact.quantized_onnx,
            train_bias=train_bias,
            quant_policy=quant_policy,
            scale_record_path=artifact.scale_record_json,
        )

    @property
    def input_name(self) -> str:
        return self.model_proto.graph.input[0].name

    @property
    def output_name(self) -> str:
        return self.model_proto.graph.output[0].name

    def feature_names(self) -> list[str]:
        return [layer.output_name for layer in self.layers]

    def parameter_coupling_report(self) -> dict[str, Any]:
        """Describe which quantized tensors are trainable under this policy.

        In `frozen` mode, int8 convolution weight codes train through STE and
        all quantization scales stay fixed. In `scale_aware` mode, each conv
        owns a master FP weight, a per-channel learnable weight scale, an FP
        bias, and derived int8/int32/requant export tensors.
        """

        trainable = sorted(self.param_name_by_tensor)
        frozen = sorted(self.buffer_name_by_tensor)
        if self.quant_policy == "scale_aware":
            return {
                "policy": "scale_aware_coupled_conv_qat",
                "train_bias": self.train_bias,
                "conv_group_count": len(self.quant_groups),
                "add_group_count": len(self.add_quant_groups),
                "trainable_weight_count": len(self.group_by_weight),
                "trainable_weight_scale_count": len(self.scale_param_name_by_weight),
                "trainable_bias_fp_count": len(self.bias_fp_name_by_tensor) if self.train_bias else 0,
                "activation_scale_override_count": len(self.activation_scale_overrides),
                "note": (
                    "Master weights and per-channel weight scales are trainable. "
                    "Export derives int8 weight, int32 bias, requant multiplier, "
                    "requant shift, add branch/final requant constants, attention "
                    "float scale constants, activation-scale metadata, and "
                    "scale_record metadata as coupled groups."
                ),
            }
        return {
            "policy": "frozen_scale_weight_code_ste",
            "train_bias": self.train_bias,
            "trainable_initializer_count": len(trainable),
            "frozen_initializer_count": len(frozen),
            "trainable_initializers": trainable,
            "note": (
                "Conv int8 weights are trainable code values. Bias, scales, "
                "multipliers, and shifts are frozen as one coupled TyAssist "
                "artifact; they are not learned independently."
            ),
        }

    def _graph_input_dtype(self) -> str:
        elem_type = self.model_proto.graph.input[0].type.tensor_type.elem_type
        return {
            onnx.TensorProto.UINT8: "uint8",
            onnx.TensorProto.INT8: "int8",
            onnx.TensorProto.INT16: "int16",
            onnx.TensorProto.INT32: "int32",
            onnx.TensorProto.INT64: "int64",
            onnx.TensorProto.FLOAT16: "float16",
            onnx.TensorProto.FLOAT: "float32",
        }.get(elem_type, "float32")

    def _producers(self) -> dict[str, onnx.NodeProto]:
        return {out: node for node in self.graph_nodes for out in node.output}

    def _consumers(self) -> dict[str, list[onnx.NodeProto]]:
        consumers: dict[str, list[onnx.NodeProto]] = {}
        for node in self.graph_nodes:
            for node_input in node.input:
                consumers.setdefault(node_input, []).append(node)
        return consumers

    def _scale_records(self) -> list[dict[str, Any]]:
        return json.loads(self.scale_record_path.read_text(encoding="utf-8"))

    def _load_activation_base_scales(self) -> dict[str, np.ndarray]:
        scales: dict[str, np.ndarray] = {}
        for record in self._scale_records():
            for info in record.get("scale_info", {}).values():
                if info.get("name") is None or info.get("out_dtype") not in {"int8", "uint8"}:
                    continue
                scales.setdefault(str(info["name"]), np.asarray(info["scale"], dtype=np.float64).reshape(-1))
        return scales

    def _next_node_index(self, start: int, op_types: set[str]) -> int:
        for index in range(start, len(self.graph_nodes)):
            if self.graph_nodes[index].op_type in op_types:
                return index
        raise ValueError(f"failed to find next {sorted(op_types)} after ONNX node {start}")

    def _next_clip_index(self, start: int, contains: str | None = None) -> int:
        for index in range(start, len(self.graph_nodes)):
            node = self.graph_nodes[index]
            if node.op_type != "clip" or not node.output:
                continue
            if contains is not None and contains not in node.output[0]:
                continue
            return index
        raise ValueError(f"failed to find clip after ONNX node {start}")

    def _add_final_clip_index(self, add_index: int) -> int:
        add_output = self.graph_nodes[add_index].output[0]
        local_producers: dict[str, int] = {}
        for index in range(add_index + 1, min(add_index + 8, len(self.graph_nodes))):
            node = self.graph_nodes[index]
            for output in node.output:
                local_producers[output] = index
            if node.op_type != "clip":
                continue
            rrs_index = local_producers.get(node.input[0])
            if rrs_index is None or self.graph_nodes[rrs_index].op_type != "round_right_shift":
                continue
            mul_index = local_producers.get(self.graph_nodes[rrs_index].input[0])
            if mul_index is None or self.graph_nodes[mul_index].op_type != "multiply":
                continue
            if add_output in self.graph_nodes[mul_index].input:
                return index
        raise ValueError(f"failed to find add final clip after ONNX node {add_index}")

    def _next_attention_mul_cast(self, start: int) -> tuple[int, int]:
        for cast_index in range(start, len(self.graph_nodes)):
            cast_node = self.graph_nodes[cast_index]
            if cast_node.op_type != "cast" or not cast_node.output or "Mul_" not in cast_node.output[0]:
                continue
            if attrs_of(cast_node).get("dtype") != "int8":
                continue
            for mul_index in range(cast_index - 1, max(start - 1, cast_index - 8), -1):
                mul_node = self.graph_nodes[mul_index]
                if mul_node.op_type == "multiply" and mul_node.output and mul_node.output[0].endswith("/Mul"):
                    return mul_index, cast_index
        raise ValueError(f"failed to find attention multiply after ONNX node {start}")

    def _build_activation_tensor_to_quant_name(self) -> dict[str, str]:
        mapping: dict[str, str] = {}
        cursor = 0
        for record in self._scale_records():
            node_type = record.get("node_type")
            quant_name = record.get("quant_node_name")
            if not quant_name:
                continue
            try:
                if node_type in {"conv2d_bias_add", "conv2d_winograd1d_bias_add"}:
                    conv_index = self._next_node_index(
                        cursor, {"nn.conv2d", "nn.contrib_conv2d_winograd1d_without_weight_transform"}
                    )
                    clip_index = conv_index + 4
                    mapping[self.graph_nodes[clip_index].output[0]] = str(quant_name)
                    cursor = clip_index + 1
                elif node_type == "nn_leaky_relu":
                    clip_index = self._next_clip_index(cursor, "LeakyRelu")
                    mapping[self.graph_nodes[clip_index].output[0]] = str(quant_name)
                    cursor = clip_index + 1
                elif node_type == "add":
                    while True:
                        add_index = self._next_node_index(cursor, {"add"})
                        try:
                            clip_index = self._add_final_clip_index(add_index)
                            break
                        except ValueError:
                            cursor = add_index + 1
                    mapping[self.graph_nodes[clip_index].output[0]] = str(quant_name)
                    cursor = clip_index + 1
                elif node_type == "nn_max_pool2d":
                    pool_index = self._next_node_index(cursor, {"nn.max_pool2d"})
                    clip_index = self._next_clip_index(pool_index + 1)
                    mapping[self.graph_nodes[clip_index].output[0]] = str(quant_name)
                    cursor = clip_index + 1
                elif node_type == "image_resize2d":
                    resize_index = self._next_node_index(cursor, {"image.resize2d"})
                    mapping[self.graph_nodes[resize_index].output[0]] = str(quant_name)
                    cursor = resize_index + 1
                elif node_type == "sigmoid":
                    cursor = self._next_node_index(cursor, {"sigmoid"}) + 1
                elif node_type == "multiply":
                    _mul_index, cast_index = self._next_attention_mul_cast(cursor)
                    mapping[self.graph_nodes[cast_index].output[0]] = str(quant_name)
                    cursor = cast_index + 1
                elif node_type == "nn_depth_to_space":
                    d2s_index = self._next_node_index(cursor, {"nn.depth_to_space"})
                    mapping[self.graph_nodes[d2s_index].output[0]] = str(quant_name)
                    cursor = d2s_index + 1
            except ValueError:
                continue
        return mapping

    def _find_float_scale_initializer_sources(self) -> dict[str, str]:
        sources: dict[str, str] = {}
        for int8_name, scale_name in list(self.sigmoid_int8_scale_sources.values()) + list(
            self.dequant_int8_scale_sources.values()
        ):
            quant_name = self.activation_tensor_to_quant_name.get(int8_name)
            if quant_name is not None:
                sources[scale_name] = quant_name
        return sources

    def _find_inverse_scale_initializer_sources(self) -> dict[str, str]:
        initializers = {init.name for init in self.model_proto.graph.initializer}
        sources: dict[str, str] = {}
        cursor = 0
        for record in self._scale_records():
            if record.get("node_type") != "multiply" or not record.get("quant_node_name"):
                continue
            mul_index, cast_index = self._next_attention_mul_cast(cursor)
            mul_output = self.graph_nodes[mul_index].output[0]
            quant_mul = self.graph_nodes[mul_index + 1]
            if quant_mul.op_type != "multiply" or mul_output not in quant_mul.input:
                raise ValueError(f"unexpected attention quant pattern after ONNX node {mul_index}")
            scale_name = next(name for name in quant_mul.input if name in initializers)
            sources[scale_name] = str(record["quant_node_name"])
            cursor = cast_index + 1
        return sources

    def _find_trainable_initializer_names(self) -> set[str]:
        names: set[str] = set()
        initializers = {init.name for init in self.model_proto.graph.initializer}
        for node in self.graph_nodes:
            if node.op_type in {"nn.conv2d", "nn.contrib_conv2d_winograd1d_without_weight_transform"}:
                if len(node.input) >= 2 and node.input[1] in initializers:
                    names.add(node.input[1])
            elif node.op_type == "nn.bias_add" and self.train_bias:
                if len(node.input) >= 2 and node.input[1] in initializers:
                    names.add(node.input[1])
        return names

    def _find_leaky_relu_clip_sources(self) -> dict[str, str]:
        producers = self._producers()
        clip_sources: dict[str, str] = {}
        for node in self.graph_nodes:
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
                        # LeakyRelu negative path reads the preclip value but
                        # clamps it to int16 [-256, 255] before min/max.
                        clip_sources[max_input] = clip_node.input[0]
        return clip_sources

    def _find_float32_attention_multiply_outputs(self) -> set[str]:
        consumers = self._consumers()
        outputs: set[str] = set()
        for node in self.graph_nodes:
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
        producers = self._producers()
        initializers = {init.name for init in self.model_proto.graph.initializer}
        sources: dict[str, tuple[str, str]] = {}
        for node in self.graph_nodes:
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
                if scale_name in initializers and attrs_of(cast_node).get("dtype") == "float16":
                    sources[node.output[0]] = (cast_node.input[0], scale_name)
        return sources

    def _find_dequant_int8_scale_sources(self) -> dict[str, tuple[str, str]]:
        producers = self._producers()
        initializers = {init.name for init in self.model_proto.graph.initializer}
        sources: dict[str, tuple[str, str]] = {}
        for node in self.graph_nodes:
            if node.op_type != "multiply" or len(node.input) != 2:
                continue
            for idx, node_input in enumerate(node.input):
                cast_node = producers.get(node_input)
                if cast_node is None or cast_node.op_type != "cast":
                    continue
                scale_name = node.input[1 - idx]
                if scale_name in initializers and attrs_of(cast_node).get("dtype") == "float16":
                    sources[node.output[0]] = (cast_node.input[0], scale_name)
        return sources

    def _find_final_float32_dequant_outputs(self) -> set[str]:
        producers = self._producers()
        outputs: set[str] = set()
        for node in self.graph_nodes:
            if node.op_type != "cast" or attrs_of(node).get("dtype") != "uint8":
                continue
            round_node = producers.get(node.input[0])
            if round_node is None or round_node.op_type != "round":
                continue
            clip_node = producers.get(round_node.input[0])
            if clip_node is None or clip_node.op_type != "clip":
                continue
            mul_node = producers.get(clip_node.input[0])
            if mul_node is not None and mul_node.output[0] in self.dequant_int8_scale_sources:
                outputs.add(mul_node.output[0])
        return outputs

    def initializer_value(self, name: str, device: torch.device) -> torch.Tensor:
        if self.quant_policy == "scale_aware":
            if name in self.group_by_weight:
                return self.scale_aware_weight_q(name, device)
            if name in self.group_by_bias:
                return self.scale_aware_bias_q(name, device)
            if name in self.group_by_multiplier:
                multiplier, _shift = self.scale_aware_requant_q(self.group_by_multiplier[name], device)
                return multiplier
            if name in self.group_by_shift:
                _multiplier, shift = self.scale_aware_requant_q(self.group_by_shift[name], device)
                return shift
            if name in self.add_group_by_initializer:
                return torch.from_numpy(self.add_requant_initializer_array(name).astype(np.float32)).to(device)
            if name in self.float_scale_initializer_sources or name in self.inverse_scale_initializer_sources:
                return torch.from_numpy(self.float_scale_initializer_array(name)).to(device)
        if name in self.param_name_by_tensor:
            param = getattr(self, self.param_name_by_tensor[name])
            dtype = self.initializer_dtype[name]
            if dtype == "int8":
                # TyAssist weight tensors use signed symmetric [-127, 127].
                return round_clip_ste(param, -127.0, 127.0).to(device)
            if dtype == "uint8":
                return round_clip_ste(param, 0.0, 255.0).to(device)
            if dtype in {"int16", "int32", "int64"}:
                return round_ste(param).to(device)
            return param.to(device)
        buf = getattr(self, self.buffer_name_by_tensor[name])
        return buf.to(device)

    def scale_aware_weight_scale(self, weight_name: str, device: torch.device) -> torch.Tensor:
        log_scale = getattr(self, self.scale_param_name_by_weight[weight_name])
        return torch.exp(log_scale).clamp_min(1.0e-12).to(device)

    def scale_aware_weight_q(self, weight_name: str, device: torch.device) -> torch.Tensor:
        group = self.group_by_weight[weight_name]
        weight = getattr(self, self.param_name_by_tensor[weight_name]).to(device)
        scale = self.scale_aware_weight_scale(weight_name, device)
        view = scale.reshape([group.channels] + [1] * (weight.ndim - 1))
        return round_clip_ste(weight / view, -127.0, 127.0)

    def scale_aware_bias_q(self, bias_name: str, device: torch.device) -> torch.Tensor:
        group = self.group_by_bias[bias_name]
        bias_fp = getattr(self, self.bias_fp_name_by_tensor[bias_name]).to(device)
        weight_scale = self.scale_aware_weight_scale(group.weight_name, device).to(torch.float64)
        input_scale = torch.from_numpy(self.current_group_input_scale_np(group)).to(device=device, dtype=torch.float64)
        bias_scale = input_scale * weight_scale
        return round_ste(bias_fp.to(torch.float64) / bias_scale).to(torch.float64)

    def scale_aware_requant_q(
        self,
        group: ConvQuantGroup,
        device: torch.device,
    ) -> tuple[torch.Tensor, torch.Tensor]:
        weight_scale = self.current_weight_scale_np(group.weight_name)
        input_scale = self.current_group_input_scale_np(group)
        output_scale = self.current_group_output_scale_np(group)
        if (
            np.allclose(weight_scale, group.weight_scale, rtol=1.0e-6, atol=1.0e-12)
            and np.allclose(input_scale, group.input_scale, rtol=1.0e-6, atol=1.0e-12)
            and np.allclose(output_scale, group.output_scale, rtol=1.0e-6, atol=1.0e-12)
        ):
            multiplier = getattr(self, self.buffer_name_by_tensor[group.multiplier_name]).to(device=device, dtype=torch.float32)
            shift = getattr(self, self.buffer_name_by_tensor[group.shift_name]).to(device=device, dtype=torch.float32)
            return multiplier, shift
        real_scale = input_scale * weight_scale / output_scale
        multiplier, shift = encode_requant_multiplier_shift(real_scale)
        return (
            torch.from_numpy(multiplier.astype(np.float32)).to(device),
            torch.from_numpy(shift.astype(np.float32)).to(device),
        )

    def value(self, values: dict[str, torch.Tensor], name: str, device: torch.device) -> torch.Tensor:
        if name in values:
            return values[name]
        if (
            name in self.param_name_by_tensor
            or name in self.buffer_name_by_tensor
            or name in self.group_by_bias
            or name in self.group_by_multiplier
            or name in self.group_by_shift
            or name in self.add_group_by_initializer
            or name in self.float_scale_initializer_sources
            or name in self.inverse_scale_initializer_sources
        ):
            return self.initializer_value(name, device)
        raise KeyError(f"missing tensor {name!r}")

    def leaky_relu_value(self, values: dict[str, torch.Tensor], name: str, device: torch.device) -> torch.Tensor:
        if name not in self.leaky_relu_clip_sources:
            return self.value(values, name, device)
        source = self.value(values, self.leaky_relu_clip_sources[name], device)
        return torch.clamp(source.to(torch.float32), -256.0, 255.0)

    def attention_float32_value(
        self,
        values: dict[str, torch.Tensor],
        name: str,
        value: torch.Tensor,
        device: torch.device,
    ) -> torch.Tensor:
        if name in self.sigmoid_int8_scale_sources:
            int8_name, scale_name = self.sigmoid_int8_scale_sources[name]
            sig_in = self.value(values, int8_name, device).to(torch.float32) * self.value(
                values, scale_name, device
            ).to(torch.float32)
            return torch.sigmoid(sig_in)
        if name not in self.dequant_int8_scale_sources:
            return value.to(torch.float32)
        int8_name, scale_name = self.dequant_int8_scale_sources[name]
        return self.value(values, int8_name, device).to(torch.float32) * self.value(values, scale_name, device).to(
            torch.float32
        )

    def round_right_shift(self, x: torch.Tensor, shift: torch.Tensor) -> torch.Tensor:
        xx = x.to(torch.float64)
        ss = shift.to(device=x.device, dtype=torch.float64)
        two = torch.tensor(2.0, device=x.device, dtype=torch.float64)
        bias = torch.where(ss != 0, torch.pow(two, ss - 1.0), ss)
        exact = torch.floor((xx + bias) / torch.pow(two, ss))
        surrogate = xx / torch.pow(two, ss)
        return surrogate.to(torch.float32) + (exact.to(torch.float32) - surrogate.to(torch.float32)).detach()

    def execute_node(
        self,
        layer: RelayNodeModule,
        values: dict[str, torch.Tensor],
        device: torch.device,
    ) -> torch.Tensor:
        attrs = layer.attrs
        op = layer.op_type
        node = layer.proto
        xs = [self.value(values, name, device) for name in layer.input_names]
        if op == "nn.conv2d":
            y = torch_conv2d_nchw(xs[0], xs[1], attrs)
        elif op == "nn.contrib_conv2d_winograd1d_without_weight_transform":
            y = torch_winograd1d_conv_nchw(xs[0], xs[1], attrs)
        elif op == "nn.bias_add":
            axis = int(attrs.get("axis", 1))
            shape = [1] * xs[0].ndim
            shape[axis] = xs[1].shape[0]
            if attrs.get("out_dtype") == "int32":
                # Refreshed activation scales can make bias_int32 larger than
                # the exact integer range of float32. Keep the accumulator in
                # float64 until the following explicit integer cast/requant.
                y = xs[0].to(torch.float64) + xs[1].to(torch.float64).reshape(shape)
            else:
                y = xs[0].to(torch.float32) + xs[1].to(torch.float32).reshape(shape)
        elif op == "multiply":
            dtype = binary_out_dtype(attrs)
            if dtype is not None:
                y = cast_for_out_dtype_torch(xs[0], dtype) * cast_for_out_dtype_torch(xs[1], dtype)
            elif layer.output_name in self.final_float32_dequant_outputs:
                y = self.attention_float32_value(values, node.input[0], xs[0], device) * self.attention_float32_value(
                    values, node.input[1], xs[1], device
                )
            elif layer.output_name in self.float32_attention_multiply_outputs:
                y = self.attention_float32_value(values, node.input[0], xs[0], device) * self.attention_float32_value(
                    values, node.input[1], xs[1], device
                )
            else:
                y = xs[0].to(torch.float32) * xs[1].to(torch.float32)
        elif op == "add":
            dtype = binary_out_dtype(attrs)
            if dtype is not None:
                y = cast_for_out_dtype_torch(xs[0], dtype) + cast_for_out_dtype_torch(xs[1], dtype)
            else:
                y = xs[0].to(torch.float32) + xs[1].to(torch.float32)
        elif op == "maximum":
            vals = [self.leaky_relu_value(values, name, device).to(torch.float32) for name in layer.input_names]
            y = torch.maximum(vals[0], vals[1])
        elif op == "minimum":
            vals = [self.leaky_relu_value(values, name, device).to(torch.float32) for name in layer.input_names]
            y = torch.minimum(vals[0], vals[1])
        elif op == "round_right_shift":
            y = self.round_right_shift(xs[0], xs[1])
        elif op == "round":
            y = round_ste(xs[0].to(torch.float32))
        elif op == "clip":
            y = torch.clamp(
                xs[0].to(torch.float32),
                float(attrs.get("a_min", -torch.inf)),
                float(attrs.get("a_max", torch.inf)),
            )
        elif op == "cast":
            y = xs[0]
        elif op == "nn.max_pool2d":
            y = torch_max_pool2d(xs[0], attrs)
        elif op == "image.resize2d":
            y = torch_resize_half_pixel_floor(xs[0], attrs["size"])
            if not attrs.get("out_dtype"):
                input_dtype = self._runtime_dtypes.get(layer.input_names[0], "float32")
                y = cast_for_out_dtype_torch(y, input_dtype)
        elif op == "sigmoid":
            if layer.output_name in self.sigmoid_int8_scale_sources:
                int8_name, scale_name = self.sigmoid_int8_scale_sources[layer.output_name]
                sig_in = self.value(values, int8_name, device).to(torch.float32) * self.value(
                    values, scale_name, device
                ).to(torch.float32)
                y = half_ste(torch.sigmoid(sig_in))
            else:
                y = torch.sigmoid(xs[0].to(torch.float32))
                if self._runtime_dtypes.get(layer.input_names[0]) == "float16":
                    y = half_ste(y)
        elif op == "nn.depth_to_space":
            y = depth_to_space_crd(xs[0], int(attrs["block_size"]))
        elif op == "nn.leaky_relu":
            y = torch.where(xs[0] >= 0, xs[0], xs[0] * float(attrs.get("alpha", 0.05)))
        else:
            raise NotImplementedError(f"unsupported op {op!r} at node {layer.index}")
        return cast_for_out_dtype_torch(y, attrs.get("out_dtype") or attrs.get("dtype"))

    def infer_output_dtype(self, layer: RelayNodeModule) -> str:
        explicit = np_dtype_name(layer.attrs.get("out_dtype") or layer.attrs.get("dtype"))
        if explicit:
            return explicit
        input_dtypes = [self._runtime_dtypes.get(name, "float32") for name in layer.input_names]
        if layer.op_type in {"nn.max_pool2d", "image.resize2d", "nn.leaky_relu", "clip", "round"}:
            return input_dtypes[0] if input_dtypes else "float32"
        if layer.op_type == "cast":
            return np_dtype_name(layer.attrs.get("dtype")) or (input_dtypes[0] if input_dtypes else "float32")
        if layer.op_type in {"maximum", "minimum", "add", "multiply"} and input_dtypes:
            for dtype in ["float32", "float16", "int64", "int32", "int16", "uint8", "int8"]:
                if dtype in input_dtypes:
                    return dtype
            return input_dtypes[0]
        if layer.op_type == "sigmoid":
            return "float16" if input_dtypes and input_dtypes[0] == "float16" else "float32"
        if layer.op_type == "nn.depth_to_space":
            return input_dtypes[0] if input_dtypes else "float32"
        return "float32"

    def forward(
        self,
        x: torch.Tensor,
        *,
        return_features: bool = False,
        output_uint8: bool = False,
    ):
        device = x.device
        values: dict[str, torch.Tensor] = {self.input_name: x}
        self._runtime_dtypes = {self.input_name: self.graph_input_dtype}
        self._runtime_dtypes.update(self.initializer_dtype)
        features: dict[str, torch.Tensor] = {}
        for layer in self.layers:
            y = layer(self, values, device)
            values[layer.output_name] = y
            self._runtime_dtypes[layer.output_name] = self.infer_output_dtype(layer)
            features[layer.output_name] = y
        output = values[self.output_name]
        if output_uint8:
            output = torch.clamp(torch.round(output.to(torch.float32)), 0.0, 255.0).to(torch.uint8)
        if return_features:
            return output, features
        return output

    def _trainable_initializer_array(self, name: str) -> np.ndarray:
        if self.quant_policy == "scale_aware":
            if name in self.group_by_weight:
                group = self.group_by_weight[name]
                weight = getattr(self, self.param_name_by_tensor[name]).detach().cpu().numpy()
                scale = self.current_weight_scale_np(name)
                return quantize_weight_np(weight, scale).reshape(weight.shape)
            if name in self.group_by_bias:
                group = self.group_by_bias[name]
                bias_fp = getattr(self, self.bias_fp_name_by_tensor[name]).detach().cpu().numpy()
                scale = self.current_weight_scale_np(group.weight_name)
                return quantize_bias_np(bias_fp, self.current_group_input_scale_np(group), scale)
            if name in self.group_by_multiplier:
                group = self.group_by_multiplier[name]
                weight_scale = self.current_weight_scale_np(group.weight_name)
                input_scale = self.current_group_input_scale_np(group)
                output_scale = self.current_group_output_scale_np(group)
                if (
                    np.allclose(weight_scale, group.weight_scale, rtol=1.0e-6, atol=1.0e-12)
                    and np.allclose(input_scale, group.input_scale, rtol=1.0e-6, atol=1.0e-12)
                    and np.allclose(output_scale, group.output_scale, rtol=1.0e-6, atol=1.0e-12)
                ):
                    return getattr(self, self.buffer_name_by_tensor[name]).detach().cpu().numpy().astype(np.int16)
                real_scale = input_scale * weight_scale / output_scale
                multiplier, _shift = encode_requant_multiplier_shift(real_scale)
                return multiplier.astype(np.int16)
            if name in self.group_by_shift:
                group = self.group_by_shift[name]
                weight_scale = self.current_weight_scale_np(group.weight_name)
                input_scale = self.current_group_input_scale_np(group)
                output_scale = self.current_group_output_scale_np(group)
                if (
                    np.allclose(weight_scale, group.weight_scale, rtol=1.0e-6, atol=1.0e-12)
                    and np.allclose(input_scale, group.input_scale, rtol=1.0e-6, atol=1.0e-12)
                    and np.allclose(output_scale, group.output_scale, rtol=1.0e-6, atol=1.0e-12)
                ):
                    return getattr(self, self.buffer_name_by_tensor[name]).detach().cpu().numpy().astype(np.int32)
                real_scale = input_scale * weight_scale / output_scale
                _multiplier, shift = encode_requant_multiplier_shift(real_scale)
                return shift.astype(np.int32)
            if name in self.add_group_by_initializer:
                return self.add_requant_initializer_array(name)
            if name in self.float_scale_initializer_sources or name in self.inverse_scale_initializer_sources:
                return self.float_scale_initializer_array(name)
        param = getattr(self, self.param_name_by_tensor[name]).detach().cpu().numpy()
        dtype = np.dtype(self.initializer_dtype[name])
        if dtype == np.dtype("int8"):
            return np.clip(np.rint(param), -127, 127).astype(dtype)
        if dtype == np.dtype("uint8"):
            return np.clip(np.rint(param), 0, 255).astype(dtype)
        if np.issubdtype(dtype, np.integer):
            info = np.iinfo(dtype)
            return np.clip(np.rint(param), info.min, info.max).astype(dtype)
        return param.astype(dtype)

    def current_weight_scale_np(self, weight_name: str) -> np.ndarray:
        if self.quant_policy != "scale_aware":
            raise RuntimeError("current_weight_scale_np is only available for scale_aware policy")
        log_scale = getattr(self, self.scale_param_name_by_weight[weight_name]).detach().cpu().numpy()
        return np.maximum(np.exp(log_scale).astype(np.float64), 1.0e-12)

    def current_weight_scales_np(self) -> dict[str, np.ndarray]:
        return {name: self.current_weight_scale_np(name) for name in self.group_by_weight}

    def current_activation_scale_np(
        self,
        quant_name: str,
        fallback: np.ndarray | None = None,
        *,
        channels: int | None = None,
    ) -> np.ndarray:
        if quant_name in self.activation_scale_overrides:
            arr = np.asarray(self.activation_scale_overrides[quant_name], dtype=np.float64).reshape(-1)
        elif quant_name in self.activation_base_scales:
            arr = np.asarray(self.activation_base_scales[quant_name], dtype=np.float64).reshape(-1)
        elif fallback is not None:
            arr = np.asarray(fallback, dtype=np.float64).reshape(-1)
        else:
            raise KeyError(f"missing activation scale for {quant_name!r}")
        if channels is not None and arr.size == 1:
            return np.full((channels,), float(arr[0]), dtype=np.float64)
        if channels is not None and arr.size != channels:
            raise ValueError(f"activation scale {quant_name!r} has {arr.size} values, expected 1 or {channels}")
        return arr

    def add_input_scales_np(self, group: AddQuantGroup) -> tuple[np.ndarray, np.ndarray]:
        return (
            self.current_activation_scale_np(group.input_quant_names[0], group.input_scales[0], channels=group.channels),
            self.current_activation_scale_np(group.input_quant_names[1], group.input_scales[1], channels=group.channels),
        )

    def add_accumulator_scale_np(self, group: AddQuantGroup) -> np.ndarray:
        input_scales = self.add_input_scales_np(group)
        fixed_branches = [
            input_scales[index] for index, requant in enumerate(group.branch_requants) if requant is None
        ]
        if fixed_branches:
            accumulator = fixed_branches[0]
            for other in fixed_branches[1:]:
                if not np.allclose(accumulator, other, rtol=1.0e-6, atol=1.0e-12):
                    raise ValueError(f"add group {group.quant_node_name} has two unrequanted branches with different scales")
            return accumulator
        return np.maximum(input_scales[0], input_scales[1])

    def add_output_scale_np(self, group: AddQuantGroup) -> np.ndarray:
        return self.current_activation_scale_np(group.quant_node_name, group.output_scale, channels=group.channels)

    def _requant_max_multiplier(self, dtype_name: str) -> int:
        if dtype_name == "int8":
            return 127
        if dtype_name == "int16":
            return 32767
        if dtype_name == "int32":
            return 2147483647
        raise ValueError(f"unsupported requant multiplier dtype: {dtype_name}")

    def _shape_requant_array(self, arr: np.ndarray, shape: tuple[int, ...], dtype_name: str) -> np.ndarray:
        dtype = np.dtype(dtype_name)
        values = np.asarray(arr).reshape(-1)
        if shape == ():
            if values.size != 1:
                raise ValueError(f"cannot reshape {values.size} requant values to scalar")
            return np.asarray(values[0], dtype=dtype)
        return values.reshape(shape).astype(dtype)

    def add_requant_initializer_array(self, name: str) -> np.ndarray:
        group, role, branch_index = self.add_group_by_initializer[name]
        input_scales = self.add_input_scales_np(group)
        accumulator_scale = self.add_accumulator_scale_np(group)
        if role.startswith("branch"):
            if branch_index is None:
                raise RuntimeError("branch requant missing branch index")
            requant = group.branch_requants[branch_index]
            if requant is None:
                raise RuntimeError(f"add group {group.quant_node_name} branch {branch_index} has no requant")
            real_scale = input_scales[branch_index] / accumulator_scale
        else:
            requant = group.final_requant
            real_scale = accumulator_scale / self.add_output_scale_np(group)
        multiplier, shift = encode_requant_multiplier_shift(
            real_scale,
            max_multiplier=self._requant_max_multiplier(requant.multiplier_dtype),
        )
        if role.endswith("multiplier"):
            return self._shape_requant_array(multiplier, requant.multiplier_shape, requant.multiplier_dtype)
        return self._shape_requant_array(shift, requant.shift_shape, requant.shift_dtype)

    def float_scale_initializer_array(self, name: str) -> np.ndarray:
        if name in self.float_scale_initializer_sources:
            quant_name = self.float_scale_initializer_sources[name]
            scale = self.current_activation_scale_np(quant_name)
        else:
            quant_name = self.inverse_scale_initializer_sources[name]
            scale = 1.0 / self.current_activation_scale_np(quant_name)
        buffer = getattr(self, self.buffer_name_by_tensor[name])
        arr = np.asarray(scale, dtype=np.float64).reshape(-1)
        shape = tuple(int(dim) for dim in buffer.shape)
        dtype = np.dtype(self.initializer_dtype[name])
        if shape == ():
            if arr.size != 1:
                raise ValueError(f"float scale initializer {name!r} is scalar but {quant_name!r} has {arr.size} scales")
            return np.asarray(arr[0], dtype=dtype)
        return arr.reshape(shape).astype(dtype)

    def set_activation_scales(self, activation_scales: dict[str, np.ndarray]) -> None:
        """Override scale_record activation scales by quant node name.

        These overrides are metadata-level activation scales, keyed by
        TyAssist `scale_record.json` names such as `16_add` or
        `39_multiply`.  Conv bias/requant export consumes them through the
        coupled formula; non-conv op constants must be refreshed by a matching
        calibration policy before those names are used for deployment.
        """

        self.activation_scale_overrides = {
            name: np.asarray(scale, dtype=np.float64).reshape(-1) for name, scale in activation_scales.items()
        }

    def current_group_input_scale_np(self, group: ConvQuantGroup) -> np.ndarray:
        return self.current_activation_scale_np(group.input_quant_name, group.input_scale, channels=group.channels)

    def current_group_output_scale_np(self, group: ConvQuantGroup) -> np.ndarray:
        return self.current_activation_scale_np(group.quant_node_name, group.output_scale, channels=group.channels)

    def export_quantized_onnx(self, out_path: str | Path) -> Path:
        """Write a Relay-ONNX copy with current trainable tensors rounded back."""

        out = Path(out_path)
        proto = onnx.load(str(self.onnx_path))
        for index, init in enumerate(proto.graph.initializer):
            should_export = init.name in self.param_name_by_tensor
            if self.quant_policy == "scale_aware":
                should_export = should_export or init.name in self.group_by_bias
                should_export = should_export or init.name in self.group_by_multiplier
                should_export = should_export or init.name in self.group_by_shift
                should_export = should_export or init.name in self.add_group_by_initializer
                should_export = should_export or init.name in self.float_scale_initializer_sources
                should_export = should_export or init.name in self.inverse_scale_initializer_sources
            if not should_export:
                continue
            arr = self._trainable_initializer_array(init.name)
            proto.graph.initializer[index].CopyFrom(numpy_helper.from_array(arr, name=init.name))
        out.parent.mkdir(parents=True, exist_ok=True)
        onnx.save(proto, str(out))
        return out

    def export_scale_record(self, out_path: str | Path) -> Path:
        if self.quant_policy != "scale_aware":
            raise RuntimeError("scale_record export is only needed for scale_aware policy")
        return update_scale_record(
            self.scale_record_path,
            out_path,
            self.quant_groups,
            self.current_weight_scales_np(),
            activation_scales=self.activation_scale_overrides,
            add_groups=self.add_quant_groups,
        )

    def load_trainable_checkpoint(self, checkpoint_path: str | Path) -> None:
        checkpoint = torch.load(checkpoint_path, map_location="cpu", weights_only=False)
        state = checkpoint["model"] if isinstance(checkpoint, dict) and "model" in checkpoint else checkpoint
        self.load_state_dict(state, strict=True)
        if isinstance(checkpoint, dict) and "activation_scales" in checkpoint:
            self.set_activation_scales(
                {name: np.asarray(scale, dtype=np.float64) for name, scale in checkpoint["activation_scales"].items()}
            )
