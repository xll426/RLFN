#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
from dataclasses import dataclass
from pathlib import Path
from typing import Any

import numpy as np
import onnx
import torch

if __package__ in {None, ""}:
    import sys

    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from fixed_qat.artifact import DEFAULT_ARTIFACT_DIR, TyAssistArtifact, write_json
from fixed_qat.model import TrainableRelayFixedQAT
from fixed_qat.relay_ops import attrs_of


INT8_TYPES = {"int8", "uint8"}
CONV_OPS = {"nn.conv2d", "nn.contrib_conv2d_winograd1d_without_weight_transform"}


@dataclass(frozen=True)
class ScaleInfo:
    name: str
    out_dtype: str
    scale: np.ndarray


@dataclass(frozen=True)
class ActivationPoint:
    """One scale_record activation that can be observed in PyTorch features."""

    record_index: int
    quant_node_name: str
    node_type: str
    output_tensor: str
    observe_tensor: str
    observe_domain: str
    old_scale: np.ndarray
    out_dtype: str
    policy: str
    apply_supported: bool
    reason: str

    @property
    def quant_min(self) -> int:
        return 0 if self.out_dtype == "uint8" else -128

    @property
    def quant_max(self) -> int:
        return 255 if self.out_dtype == "uint8" else 127


@dataclass(frozen=True)
class SkippedActivation:
    record_index: int
    quant_node_name: str | None
    node_type: str | None
    reason: str


def _is_quantized_scale_info(info: dict[str, Any]) -> bool:
    return info.get("name") is not None and info.get("out_dtype") in INT8_TYPES and "scale" in info


def _scale_info_by_name(records: list[dict[str, Any]]) -> dict[str, ScaleInfo]:
    by_name: dict[str, ScaleInfo] = {}
    for record in records:
        for info in record.get("scale_info", {}).values():
            if not _is_quantized_scale_info(info):
                continue
            name = str(info["name"])
            if name in by_name:
                continue
            by_name[name] = ScaleInfo(
                name=name,
                out_dtype=str(info["out_dtype"]),
                scale=np.asarray(info["scale"], dtype=np.float64).reshape(-1),
            )
    return by_name


def _find_next(nodes: list[onnx.NodeProto], start: int, op_types: set[str]) -> int:
    for index in range(start, len(nodes)):
        if nodes[index].op_type in op_types:
            return index
    raise ValueError(f"could not find next node of type {sorted(op_types)} after ONNX index {start}")


def _find_next_clip(
    nodes: list[onnx.NodeProto],
    start: int,
    *,
    contains: str | None = None,
    exclude_contains: str | None = None,
) -> int:
    for index in range(start, len(nodes)):
        node = nodes[index]
        if node.op_type != "clip" or not node.output:
            continue
        output = node.output[0]
        if contains is not None and contains not in output:
            continue
        if exclude_contains is not None and exclude_contains in output:
            continue
        return index
    raise ValueError(f"could not find next clip after ONNX index {start}")


def _find_requant_clip_after(nodes: list[onnx.NodeProto], add_index: int) -> int:
    add_output = nodes[add_index].output[0]
    # TyAssist add requant pattern is add -> multiply -> round_right_shift -> clip.
    # Keep the search local so branch clips before the real add are not selected.
    for index in range(add_index + 1, min(add_index + 8, len(nodes))):
        node = nodes[index]
        if node.op_type != "clip":
            continue
        producers = {out: i for i, n in enumerate(nodes[add_index + 1 : index], start=add_index + 1) for out in n.output}
        rrs_index = producers.get(node.input[0])
        if rrs_index is None or nodes[rrs_index].op_type != "round_right_shift":
            continue
        mul_index = producers.get(nodes[rrs_index].input[0])
        if mul_index is None or nodes[mul_index].op_type != "multiply":
            continue
        if add_output in nodes[mul_index].input:
            return index
    raise ValueError(f"could not find add requant clip after ONNX index {add_index}")


def _find_next_attention_mul_cast(nodes: list[onnx.NodeProto], start: int) -> tuple[int, int]:
    for cast_index in range(start, len(nodes)):
        cast_node = nodes[cast_index]
        if cast_node.op_type != "cast" or not cast_node.output or "Mul_" not in cast_node.output[0]:
            continue
        if attrs_of(cast_node).get("dtype") != "int8":
            continue
        for mul_index in range(cast_index - 1, max(start - 1, cast_index - 8), -1):
            mul_node = nodes[mul_index]
            if mul_node.op_type == "multiply" and mul_node.output and mul_node.output[0].endswith("/Mul"):
                return mul_index, cast_index
    raise ValueError(f"could not find attention multiply cast after ONNX index {start}")


def build_activation_points(
    onnx_path: str | Path,
    scale_record_path: str | Path,
) -> tuple[list[ActivationPoint], list[SkippedActivation]]:
    """Map scale_record activation names to executable PyTorch feature tensors.

    `scale_record.json` uses TyAssist quant node names, while the Relay-ONNX
    file exposes tensor names.  The mapping is pattern-based and follows the
    same fixed graph order used by `TrainableRelayFixedQAT`.
    """

    model = onnx.load(str(onnx_path))
    nodes = list(model.graph.node)
    records = json.loads(Path(scale_record_path).read_text(encoding="utf-8"))
    scales = _scale_info_by_name(records)
    points: list[ActivationPoint] = []
    skipped: list[SkippedActivation] = []
    cursor = 0

    def add_point(
        record_index: int,
        record: dict[str, Any],
        output_tensor: str,
        observe_tensor: str,
        observe_domain: str,
        policy: str,
        apply_supported: bool,
        reason: str,
    ) -> None:
        quant_node_name = record.get("quant_node_name")
        scale_info = scales.get(str(quant_node_name))
        if scale_info is None:
            skipped.append(
                SkippedActivation(record_index, quant_node_name, record.get("node_type"), "no int8/uint8 scale entry")
            )
            return
        points.append(
            ActivationPoint(
                record_index=record_index,
                quant_node_name=str(quant_node_name),
                node_type=str(record.get("node_type")),
                output_tensor=output_tensor,
                observe_tensor=observe_tensor,
                observe_domain=observe_domain,
                old_scale=scale_info.scale,
                out_dtype=scale_info.out_dtype,
                policy=policy,
                apply_supported=apply_supported,
                reason=reason,
            )
        )

    for record_index, record in enumerate(records):
        node_type = record.get("node_type")
        quant_node_name = record.get("quant_node_name")
        try:
            if node_type in {"conv2d_bias_add", "conv2d_winograd1d_bias_add"}:
                conv_index = _find_next(nodes, cursor, CONV_OPS)
                clip_index = conv_index + 4
                if clip_index >= len(nodes) or nodes[clip_index].op_type != "clip":
                    raise ValueError(f"unexpected conv requant pattern at ONNX index {conv_index}")
                clip_node = nodes[clip_index]
                add_point(
                    record_index,
                    record,
                    clip_node.output[0],
                    clip_node.input[0],
                    "quantized_code",
                    "producer_requant_supported",
                    True,
                    "conv output scale is coupled with conv multiplier/shift and downstream conv input scales",
                )
                cursor = clip_index + 1
            elif node_type == "nn_leaky_relu":
                clip_index = _find_next_clip(nodes, cursor, contains="LeakyRelu")
                clip_node = nodes[clip_index]
                add_point(
                    record_index,
                    record,
                    clip_node.output[0],
                    clip_node.input[0],
                    "quantized_code",
                    "tied_to_input_scale",
                    False,
                    "current graph keeps positive path unrequanted; refreshing this independently needs leaky branch constants",
                )
                cursor = clip_index + 1
            elif node_type == "add":
                add_index = _find_next(nodes, cursor, {"add"})
                clip_index = _find_requant_clip_after(nodes, add_index)
                clip_node = nodes[clip_index]
                add_point(
                    record_index,
                    record,
                    clip_node.output[0],
                    clip_node.input[0],
                    "quantized_code",
                    "add_requant_supported",
                    True,
                    "add branch requants and final add requant are coupled and rewritten by the exporter",
                )
                cursor = clip_index + 1
            elif node_type == "nn_max_pool2d":
                pool_index = _find_next(nodes, cursor, {"nn.max_pool2d"})
                clip_index = _find_next_clip(nodes, pool_index + 1)
                clip_node = nodes[clip_index]
                add_point(
                    record_index,
                    record,
                    clip_node.output[0],
                    clip_node.input[0],
                    "quantized_code",
                    "tied_to_input_scale",
                    False,
                    "maxpool has no requant constants; output scale must follow the input scale",
                )
                cursor = clip_index + 1
            elif node_type == "image_resize2d":
                resize_index = _find_next(nodes, cursor, {"image.resize2d"})
                resize_node = nodes[resize_index]
                add_point(
                    record_index,
                    record,
                    resize_node.output[0],
                    resize_node.output[0],
                    "quantized_code",
                    "tied_to_input_scale",
                    False,
                    "resize has no independent requant constants; output scale must follow the input scale",
                )
                cursor = resize_index + 1
            elif node_type == "sigmoid":
                sigmoid_index = _find_next(nodes, cursor, {"sigmoid"})
                skipped.append(
                    SkippedActivation(
                        record_index,
                        quant_node_name,
                        node_type,
                        f"sigmoid output {nodes[sigmoid_index].output[0]} is float, not an int8 activation scale",
                    )
                )
                cursor = sigmoid_index + 1
            elif node_type == "multiply":
                mul_index, cast_index = _find_next_attention_mul_cast(nodes, cursor)
                mul_node = nodes[mul_index]
                cast_node = nodes[cast_index]
                add_point(
                    record_index,
                    record,
                    cast_node.output[0],
                    mul_node.output[0],
                    "real_value",
                    "attention_requant_supported",
                    True,
                    "attention dequant scale and output inverse-scale constants are coupled and rewritten by the exporter",
                )
                cursor = cast_index + 1
            elif node_type == "nn_depth_to_space":
                d2s_index = _find_next(nodes, cursor, {"nn.depth_to_space"})
                d2s_node = nodes[d2s_index]
                add_point(
                    record_index,
                    record,
                    d2s_node.output[0],
                    d2s_node.output[0],
                    "quantized_code",
                    "tied_to_input_scale",
                    False,
                    "depth_to_space only rearranges int8 codes; output scale must follow the input scale",
                )
                cursor = d2s_index + 1
            elif node_type == "clip":
                skipped.append(
                    SkippedActivation(record_index, quant_node_name, node_type, "final uint8 clip is handled by output cast")
                )
            else:
                skipped.append(SkippedActivation(record_index, quant_node_name, node_type, "unsupported or empty scale record"))
        except Exception as exc:
            skipped.append(SkippedActivation(record_index, quant_node_name, node_type, f"mapping failed: {exc}"))

    return points, skipped


class ActivationAccumulator:
    """Streaming-ish observer with bounded percentile samples per channel."""

    def __init__(self, point: ActivationPoint, sample_limit: int) -> None:
        self.point = point
        self.sample_limit = int(sample_limit)
        self.channels = int(point.old_scale.size)
        self.total_values = np.zeros((self.channels,), dtype=np.int64)
        self.max_abs = np.zeros((self.channels,), dtype=np.float64)
        self.max_value = np.full((self.channels,), -np.inf, dtype=np.float64)
        self.min_value = np.full((self.channels,), np.inf, dtype=np.float64)
        self.samples: list[list[np.ndarray]] = [[] for _ in range(self.channels)]
        self.sample_counts = np.zeros((self.channels,), dtype=np.int64)
        self.saturated = 0
        self.output_count = 0

    def update(self, features: dict[str, torch.Tensor]) -> None:
        if self.point.observe_tensor not in features:
            raise KeyError(f"missing observed tensor {self.point.observe_tensor!r}")
        observed = features[self.point.observe_tensor].detach().cpu().numpy().astype(np.float64)
        real = self._to_real_values(observed)
        by_channel = self._values_by_channel(real)
        for channel, values in enumerate(by_channel):
            flat = np.asarray(values, dtype=np.float64).reshape(-1)
            if flat.size == 0:
                continue
            self.total_values[channel] += int(flat.size)
            self.max_abs[channel] = max(self.max_abs[channel], float(np.max(np.abs(flat))))
            self.max_value[channel] = max(self.max_value[channel], float(np.max(flat)))
            self.min_value[channel] = min(self.min_value[channel], float(np.min(flat)))
            remaining = self.sample_limit - int(self.sample_counts[channel])
            if remaining <= 0:
                continue
            if flat.size > remaining:
                step = max(1, int(np.ceil(flat.size / remaining)))
                flat = flat[::step][:remaining]
            self.samples[channel].append(flat.astype(np.float32, copy=False))
            self.sample_counts[channel] += int(flat.size)

        output = features.get(self.point.output_tensor)
        if output is not None:
            q = output.detach().cpu().numpy()
            self.saturated += int(np.sum((q <= self.point.quant_min) | (q >= self.point.quant_max)))
            self.output_count += int(q.size)

    def _to_real_values(self, observed: np.ndarray) -> np.ndarray:
        if self.point.observe_domain == "real_value":
            return observed
        if self.point.old_scale.size == 1:
            return observed * float(self.point.old_scale[0])
        if observed.ndim < 2 or observed.shape[1] != self.point.old_scale.size:
            raise ValueError(
                f"tensor {self.point.observe_tensor!r} shape {observed.shape} does not match "
                f"{self.point.old_scale.size} channel scales"
            )
        return observed * self.point.old_scale.reshape(1, -1, *([1] * (observed.ndim - 2)))

    def _values_by_channel(self, real: np.ndarray) -> list[np.ndarray]:
        if self.point.old_scale.size == 1:
            return [real.reshape(-1)]
        moved = np.moveaxis(real, 1, 0)
        return [moved[channel].reshape(-1) for channel in range(moved.shape[0])]

    def proposed_scale(self, method: str, percentile: float, scale_floor: float) -> np.ndarray:
        denom = 255.0 if self.point.out_dtype == "uint8" else 127.0
        values = self.max_value if self.point.out_dtype == "uint8" else self.max_abs
        if method == "percentile":
            proposed = np.zeros((self.channels,), dtype=np.float64)
            for channel in range(self.channels):
                if self.samples[channel]:
                    sample = np.concatenate(self.samples[channel]).astype(np.float64, copy=False)
                    if self.point.out_dtype == "uint8":
                        statistic = float(np.percentile(sample, percentile * 100.0))
                    else:
                        statistic = float(np.percentile(np.abs(sample), percentile * 100.0))
                else:
                    statistic = float(values[channel])
                proposed[channel] = max(statistic / denom, scale_floor)
            return proposed
        return np.maximum(values / denom, scale_floor).astype(np.float64)

    def report(self, method: str, percentile: float, scale_floor: float) -> dict[str, Any]:
        proposed = self.proposed_scale(method, percentile, scale_floor)
        old = self.point.old_scale.astype(np.float64)
        ratio = proposed / np.maximum(old, scale_floor)
        return {
            "record_index": self.point.record_index,
            "quant_node_name": self.point.quant_node_name,
            "node_type": self.point.node_type,
            "output_tensor": self.point.output_tensor,
            "observe_tensor": self.point.observe_tensor,
            "observe_domain": self.point.observe_domain,
            "out_dtype": self.point.out_dtype,
            "policy": self.point.policy,
            "apply_supported": self.point.apply_supported,
            "reason": self.point.reason,
            "scale_len": int(old.size),
            "old_scale_min": float(np.min(old)),
            "old_scale_max": float(np.max(old)),
            "proposed_scale_min": float(np.min(proposed)),
            "proposed_scale_max": float(np.max(proposed)),
            "proposed_over_old_min": float(np.min(ratio)),
            "proposed_over_old_max": float(np.max(ratio)),
            "observed_min": float(np.min(self.min_value)),
            "observed_max": float(np.max(self.max_value)),
            "observed_abs_max": float(np.max(self.max_abs)),
            "sampled_values_per_channel_min": int(np.min(self.sample_counts)),
            "sampled_values_per_channel_max": int(np.max(self.sample_counts)),
            "total_values_per_channel_min": int(np.min(self.total_values)),
            "total_values_per_channel_max": int(np.max(self.total_values)),
            "saturation_count": int(self.saturated),
            "output_count": int(self.output_count),
            "saturation_rate": float(self.saturated / self.output_count) if self.output_count else None,
            "proposed_scale": proposed.astype(float).tolist(),
        }


def _iter_input_arrays(artifact: TyAssistArtifact, input_npy: Path | None, input_dir: Path | None):
    if input_dir is not None:
        paths = sorted(input_dir.glob("*.npy"))
        if not paths:
            raise FileNotFoundError(f"no .npy calibration inputs found in {input_dir}")
        for path in paths:
            yield path, np.load(path)
        return
    path = input_npy or artifact.default_input_npy
    yield path, artifact.load_input(path)


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Observe and plan activation-scale refresh for fixed Relay-QAT.")
    parser.add_argument("--artifact-dir", type=Path, default=DEFAULT_ARTIFACT_DIR)
    parser.add_argument("--checkpoint", type=Path, default=None)
    parser.add_argument("--input-npy", type=Path, default=None)
    parser.add_argument("--input-dir", type=Path, default=None)
    parser.add_argument("--quant-policy", choices=["scale_aware", "frozen"], default="scale_aware")
    parser.add_argument("--method", choices=["percentile", "max"], default="percentile")
    parser.add_argument("--percentile", type=float, default=0.9999)
    parser.add_argument("--scale-floor", type=float, default=1.0e-12)
    parser.add_argument("--sample-limit-per-channel", type=int, default=2_000_000)
    parser.add_argument(
        "--apply-mode",
        choices=["none", "conv", "all-observed"],
        default="none",
        help=(
            "none writes reports only; conv writes currently supported conv producer scales; "
            "all-observed writes every observed scale and is for experiments until non-conv constants are refreshed."
        ),
    )
    parser.add_argument("--out-dir", type=Path, default=Path("outputs/fixed_qat_activation_observer"))
    parser.add_argument("--device", default="cuda" if torch.cuda.is_available() else "cpu")
    return parser.parse_args()


def main() -> int:
    args = parse_args()
    artifact = TyAssistArtifact(args.artifact_dir)
    artifact.validate()
    args.out_dir.mkdir(parents=True, exist_ok=True)

    model = TrainableRelayFixedQAT(
        artifact.quantized_onnx,
        quant_policy=args.quant_policy,
        scale_record_path=artifact.scale_record_json,
    ).to(args.device)
    if args.checkpoint is not None:
        model.load_trainable_checkpoint(args.checkpoint)
    model.eval()

    points, skipped = build_activation_points(artifact.quantized_onnx, artifact.scale_record_json)
    accumulators = {
        point.quant_node_name: ActivationAccumulator(point, args.sample_limit_per_channel) for point in points
    }
    observed_inputs: list[str] = []
    with torch.no_grad():
        for path, x_np in _iter_input_arrays(artifact, args.input_npy, args.input_dir):
            observed_inputs.append(str(path))
            x = torch.from_numpy(x_np.astype(np.float32, copy=False)).to(args.device)
            _output, features = model(x, output_uint8=False, return_features=True)
            for accumulator in accumulators.values():
                accumulator.update(features)

    point_reports = [
        accumulator.report(args.method, args.percentile, args.scale_floor) for accumulator in accumulators.values()
    ]
    all_scales = {
        report["quant_node_name"]: report["proposed_scale"]
        for report in point_reports
        if report["scale_len"] > 0
    }
    records = json.loads(artifact.scale_record_json.read_text(encoding="utf-8"))
    record_by_quant = {record.get("quant_node_name"): record for record in records if record.get("quant_node_name")}

    def tied_to_input_scale(quant_name: str, proposed: dict[str, list[float]]) -> list[float]:
        record = record_by_quant[quant_name]
        input_name = record["scale_info"]["arg_0"]["name"]
        if input_name in proposed:
            return proposed[input_name]
        return [float(value) for value in np.asarray(record["scale_info"]["arg_0"]["scale"], dtype=np.float64).reshape(-1)]

    if args.apply_mode == "none":
        apply_scales: dict[str, list[float]] = {}
    elif args.apply_mode == "conv":
        apply_scales = {
            report["quant_node_name"]: report["proposed_scale"]
            for report in point_reports
            if report["policy"] == "producer_requant_supported"
        }
    else:
        apply_scales = dict(all_scales)
        for report in point_reports:
            if report["policy"] == "tied_to_input_scale":
                apply_scales[report["quant_node_name"]] = tied_to_input_scale(report["quant_node_name"], apply_scales)

    activation_scales_path = args.out_dir / "activation_scales.json"
    activation_apply_path = args.out_dir / "activation_scales_apply.json"
    write_json(activation_scales_path, all_scales)
    write_json(activation_apply_path, apply_scales)

    checkpoint_path = None
    if apply_scales:
        model.set_activation_scales({name: np.asarray(scale, dtype=np.float64) for name, scale in apply_scales.items()})
        checkpoint_path = args.out_dir / "checkpoint_with_activation_scales.pth"
        torch.save(
            {
                "model": model.state_dict(),
                "activation_scales": {
                    name: scale.astype(float).tolist() for name, scale in model.activation_scale_overrides.items()
                },
                "source_checkpoint": str(args.checkpoint) if args.checkpoint else None,
                "activation_observer": {
                    "method": args.method,
                    "percentile": args.percentile,
                    "apply_mode": args.apply_mode,
                },
            },
            checkpoint_path,
        )

    skipped_reports = [
        {
            "record_index": item.record_index,
            "quant_node_name": item.quant_node_name,
            "node_type": item.node_type,
            "reason": item.reason,
        }
        for item in skipped
    ]
    report = {
        "kind": "activation_observer_refresh_plan",
        "artifact_dir": str(artifact.artifact_dir),
        "checkpoint": str(args.checkpoint) if args.checkpoint else None,
        "inputs": observed_inputs,
        "method": args.method,
        "percentile": args.percentile,
        "scale_floor": args.scale_floor,
        "sample_limit_per_channel": args.sample_limit_per_channel,
        "point_count": len(point_reports),
        "skipped_count": len(skipped_reports),
        "apply_mode": args.apply_mode,
        "apply_scale_count": len(apply_scales),
        "activation_scales": str(activation_scales_path),
        "activation_scales_apply": str(activation_apply_path),
        "checkpoint_with_activation_scales": str(checkpoint_path) if checkpoint_path else None,
        "policy_note": (
            "Non-conv activations are observed and reported. all-observed applies independent refresh only where "
            "the graph has requant constants; leaky/maxpool/resize/depth_to_space are tied to their input scale."
        ),
        "points": point_reports,
        "skipped": skipped_reports,
    }
    write_json(args.out_dir / "activation_observer_report.json", report)
    print(
        "activation observer: "
        f"points={len(point_reports)} skipped={len(skipped_reports)} apply={len(apply_scales)} "
        f"mode={args.apply_mode}"
    )
    print(f"report: {args.out_dir / 'activation_observer_report.json'}")
    if checkpoint_path is not None:
        print(f"checkpoint: {checkpoint_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
