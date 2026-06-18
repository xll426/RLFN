#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Compare QLinear ONNX add intermediates against Relay replay add points."""

from __future__ import annotations

import argparse
import csv
import json
import sys
from dataclasses import dataclass
from pathlib import Path
from typing import Any

import numpy as np
import onnx
import onnxruntime as ort
from onnx import TensorProto, helper

THIS_DIR = Path(__file__).resolve().parent
QAT_ROOT = THIS_DIR.parent
if str(THIS_DIR) not in sys.path:
    sys.path.insert(0, str(THIS_DIR))

from compare_qdq_relay_replay import (  # noqa: E402
    DEFAULT_INPUT_Y,
    RelayReplay,
    ReplayConfig,
    load_input_y,
    metrics,
    quantize_u8,
)
from rlfn_x4_build_relay_qat import load_layers  # noqa: E402


DEFAULT_QLINEAR = QAT_ROOT / "onnx_leaky_keep/rlfn_x4_qat_v2_qlinear_extended.onnx"
DEFAULT_META = QAT_ROOT / "onnx_leaky_keep/rlfn_x4_qat_v2_export_meta.json"
DEFAULT_SCALES = QAT_ROOT / "onnx_leaky_keep/rlfn_x4_qat_v2_quant_scales.json"
DEFAULT_PARAMS_JSON = QAT_ROOT / "make_relay/out_qat_params_leaky_keep/conv_params.json"
DEFAULT_PARAMS_NPZ = QAT_ROOT / "make_relay/out_qat_params_leaky_keep/conv_params.npz"
DEFAULT_OUT_DIR = QAT_ROOT / "analysis/qlinear_relay_add_bisect"


@dataclass(frozen=True)
class OrtTarget:
    key: str
    add_name: str
    kind: str
    tensor: str
    scale_key: str | None = None
    is_u8_symmetric: bool = False


def scalar_scale(scales: dict[str, dict[str, Any]], key: str) -> float:
    return float(np.asarray(scales[key]["scale"], dtype=np.float32).reshape(-1)[0])


def build_node_maps(model: onnx.ModelProto) -> tuple[dict[str, onnx.NodeProto], dict[str, onnx.NodeProto]]:
    by_name: dict[str, onnx.NodeProto] = {}
    by_output: dict[str, onnx.NodeProto] = {}
    for node in model.graph.node:
        if node.name:
            by_name[node.name] = node
        for out in node.output:
            by_output[out] = node
    return by_name, by_output


def elem_type_for_tensor(tensor: str, by_output: dict[str, onnx.NodeProto]) -> int:
    node = by_output.get(tensor)
    if node is None:
        return TensorProto.FLOAT
    if node.op_type in {"QuantizeLinear", "QLinearAdd", "QLinearConv", "QLinearLeakyRelu"}:
        return TensorProto.UINT8
    if node.op_type in {"DequantizeLinear", "Add", "Resize"}:
        return TensorProto.FLOAT
    return TensorProto.FLOAT


def with_extra_outputs(model: onnx.ModelProto, targets: list[OrtTarget]) -> onnx.ModelProto:
    out = onnx.ModelProto()
    out.CopyFrom(model)
    _, by_output = build_node_maps(out)
    existing = {o.name for o in out.graph.output}
    for target in targets:
        if target.tensor in existing:
            continue
        elem_type = elem_type_for_tensor(target.tensor, by_output)
        out.graph.output.append(helper.make_tensor_value_info(target.tensor, elem_type, None))
        existing.add(target.tensor)
    return out


def add_targets(model: onnx.ModelProto) -> list[OrtTarget]:
    by_name, _ = build_node_maps(model)
    targets: list[OrtTarget] = []

    for idx in range(1, 7):
        add_name = f"block_{idx}.add"
        scope = f"/model/block_{idx}/add"
        q = by_name[f"{scope}/output_quant/QuantizeLinear"]
        targets.extend(
            [
                OrtTarget(f"{add_name}.lhs_quant", add_name, "block_lhs", f"{scope}/lhs_quant/DequantizeLinear_output_0"),
                OrtTarget(f"{add_name}.rhs_quant", add_name, "block_rhs", f"{scope}/rhs_quant/DequantizeLinear_output_0"),
                OrtTarget(f"{add_name}.raw", add_name, "block_raw", f"{scope}/Add_output_0"),
                OrtTarget(
                    add_name,
                    add_name,
                    "block_out",
                    q.output[0],
                    scale_key=f"{add_name}.output_quant",
                    is_u8_symmetric=True,
                ),
            ]
        )

        esa_name = f"block_{idx}.esa.add"
        esa = by_name[f"/model/block_{idx}/esa/add/Add"]
        targets.extend(
            [
                OrtTarget(
                    f"{esa_name}.lhs_quant",
                    esa_name,
                    "esa_lhs",
                    esa.input[0],
                    scale_key=f"{esa_name}.lhs_quant",
                    is_u8_symmetric=True,
                ),
                OrtTarget(
                    f"{esa_name}.rhs_quant",
                    esa_name,
                    "esa_rhs",
                    esa.input[3],
                    scale_key=f"{esa_name}.rhs_quant",
                    is_u8_symmetric=True,
                ),
                OrtTarget(
                    esa_name,
                    esa_name,
                    "esa_out",
                    esa.output[0],
                    scale_key=f"{esa_name}.output_quant",
                    is_u8_symmetric=True,
                ),
            ]
        )

    add_name = "add"
    add = by_name["/model/add/Add"]
    q = by_name["/model/add/output_quant/QuantizeLinear"]
    targets.extend(
        [
            OrtTarget("add.lhs_quant", add_name, "global_lhs", add.input[0]),
            OrtTarget("add.rhs_quant", add_name, "global_rhs", add.input[1]),
            OrtTarget("add.raw", add_name, "global_raw", add.output[0]),
            OrtTarget(
                add_name,
                add_name,
                "global_out",
                q.output[0],
                scale_key="add.output_quant",
                is_u8_symmetric=True,
            ),
        ]
    )

    return targets


def run_ort(model: onnx.ModelProto, x: np.ndarray) -> dict[str, np.ndarray]:
    opts = ort.SessionOptions()
    opts.graph_optimization_level = ort.GraphOptimizationLevel.ORT_DISABLE_ALL
    sess = ort.InferenceSession(model.SerializeToString(), sess_options=opts, providers=["CPUExecutionProvider"])
    input_name = sess.get_inputs()[0].name
    output_names = [o.name for o in sess.get_outputs()]
    outputs = sess.run(output_names, {input_name: x.astype(np.float32)})
    return dict(zip(output_names, outputs))


def ort_target_value(target: OrtTarget, outputs: dict[str, np.ndarray], scales: dict[str, dict[str, Any]]) -> np.ndarray:
    value = outputs[target.tensor]
    if not target.is_u8_symmetric:
        return value.astype(np.float32)
    if target.scale_key is None:
        raise ValueError(f"missing scale_key for {target.key}")
    signed = value.astype(np.int16) - 128
    return signed.astype(np.float32) * np.float32(scalar_scale(scales, target.scale_key))


def compare_arrays(a: np.ndarray, b: np.ndarray) -> dict[str, Any]:
    m = metrics(a, b)
    aa = np.asarray(a)
    bb = np.asarray(b)
    af = aa.astype(np.float32)
    bf = bb.astype(np.float32)
    return {
        "shape": "x".join(str(v) for v in aa.shape),
        **m,
        "round_exact": float(np.mean(np.rint(af) == np.rint(bf))) if aa.shape == bb.shape else 0.0,
    }


def write_csv(rows: list[dict[str, Any]], path: Path) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        writer.writeheader()
        writer.writerows(rows)


def write_markdown(rows: list[dict[str, Any]], path: Path) -> None:
    lines = [
        "# QLinear vs Relay Replay Add Bisection",
        "",
        "| add | kind | replay | rmse | mean | p99 | max | round exact | shape |",
        "|---|---|---|---:|---:|---:|---:|---:|---|",
    ]
    for row in rows:
        lines.append(
            "| `{add}` | {kind} | `{variant}` | {rmse:.6g} | {mean:.6g} | {p99:.6g} | {max:.6g} | {round_exact:.2%} | {shape} |".format(
                **row
            )
        )
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def summarize(rows: list[dict[str, Any]]) -> dict[str, Any]:
    worst = sorted(rows, key=lambda r: float(r["rmse"]), reverse=True)[:20]
    worst_by_kind: dict[str, dict[str, Any]] = {}
    for row in rows:
        current = worst_by_kind.get(row["kind"])
        if current is None or float(row["rmse"]) > float(current["rmse"]):
            worst_by_kind[row["kind"]] = row
    return {"num_rows": len(rows), "worst_by_rmse": worst, "worst_by_kind": worst_by_kind}


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--qlinear", type=Path, default=DEFAULT_QLINEAR)
    parser.add_argument("--meta", type=Path, default=DEFAULT_META)
    parser.add_argument("--scales", type=Path, default=DEFAULT_SCALES)
    parser.add_argument("--params-json", type=Path, default=DEFAULT_PARAMS_JSON)
    parser.add_argument("--params-npz", type=Path, default=DEFAULT_PARAMS_NPZ)
    parser.add_argument("--input-y", type=Path, default=DEFAULT_INPUT_Y)
    parser.add_argument("--height", type=int, default=160)
    parser.add_argument("--width", type=int, default=240)
    parser.add_argument("--out-dir", type=Path, default=DEFAULT_OUT_DIR)
    args = parser.parse_args()

    scales = json.loads(args.scales.read_text(encoding="utf-8"))
    manifest = json.loads(args.params_json.read_text(encoding="utf-8"))
    manifest_by_name = {item["name"]: item for item in manifest["params"]}
    layers = load_layers(args.params_json)
    arrays = np.load(args.params_npz)
    x = load_input_y(args.input_y, args.height, args.width)

    model = onnx.load(args.qlinear)
    targets = add_targets(model)
    ort_outputs = run_ort(with_extra_outputs(model, targets), x)

    configs = [
        ReplayConfig("qlinear_leaky_plain", input_mode="qat", conv_mode="plain_int", leaky_mode="qlinear", add_mode="qat", esa_dtype="fp32"),
        ReplayConfig("qlinear_semantics", input_mode="qat", conv_mode="plain_int", leaky_mode="qlinear", add_mode="relay", esa_dtype="fp16", output_uint8=True),
        ReplayConfig("qlinear_add_ms", input_mode="qat", conv_mode="plain_int", leaky_mode="qlinear", add_mode="qlinear_ms", esa_dtype="fp32"),
    ]
    replay_features: dict[str, dict[str, np.ndarray]] = {}
    for cfg in configs:
        replay = RelayReplay(layers, arrays, scales, manifest_by_name, cfg, args.height, args.width)
        out, feats, out_u8 = replay.forward(x)
        feats = dict(feats)
        feats["output_uint8"] = out_u8 if out_u8 is not None else quantize_u8(out)
        replay_features[cfg.name] = feats

    rows: list[dict[str, Any]] = []
    for target in targets:
        ort_value = ort_target_value(target, ort_outputs, scales)
        for variant, feats in replay_features.items():
            replay_key = target.key
            if variant == "qlinear_semantics" and target.kind in {
                "block_lhs",
                "block_rhs",
                "block_raw",
                "esa_lhs",
                "esa_rhs",
                "global_lhs",
                "global_rhs",
                "global_raw",
            }:
                replay_key = {
                    "block_lhs": f"{target.add_name}.relay_lhs_mid",
                    "block_rhs": f"{target.add_name}.relay_rhs_mid",
                    "block_raw": f"{target.add_name}.relay_raw",
                    "esa_lhs": f"{target.add_name}.relay_lhs_mid",
                    "esa_rhs": f"{target.add_name}.relay_rhs_mid",
                    "global_lhs": f"{target.add_name}.relay_lhs_mid",
                    "global_rhs": f"{target.add_name}.relay_rhs_mid",
                    "global_raw": f"{target.add_name}.relay_raw",
                }.get(target.kind, replay_key)
            if replay_key not in feats:
                continue
            m = compare_arrays(feats[replay_key], ort_value)
            rows.append(
                {
                    "add": target.add_name,
                    "kind": target.kind,
                    "target": target.key,
                    "variant": variant,
                    "rmse": m["rmse"],
                    "mean": m["mean"],
                    "p99": m["p99"],
                    "max": m["max"],
                    "round_exact": m["round_exact"],
                    "shape": m["shape"],
                }
            )

    rows.sort(key=lambda r: (r["add"], r["kind"], r["variant"]))
    args.out_dir.mkdir(parents=True, exist_ok=True)
    write_csv(rows, args.out_dir / "add_bisect.csv")
    write_markdown(rows, args.out_dir / "add_bisect.md")
    (args.out_dir / "add_bisect.json").write_text(json.dumps({"summary": summarize(rows), "rows": rows}, indent=2), encoding="utf-8")

    print(f"[OK] wrote {len(rows)} rows to {args.out_dir}")
    print("[Worst by RMSE]")
    for row in sorted(rows, key=lambda r: float(r["rmse"]), reverse=True)[:12]:
        print(
            f"{row['add']:<18} {row['kind']:<10} {row['variant']:<22} "
            f"rmse={row['rmse']:.6g} p99={row['p99']:.6g} max={row['max']:.6g}"
        )


if __name__ == "__main__":
    main()
