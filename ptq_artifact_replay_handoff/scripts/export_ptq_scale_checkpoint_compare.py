#!/usr/bin/env python3
from __future__ import annotations

import argparse
import csv
import json
import subprocess
import sys
from pathlib import Path
from typing import Any

import numpy as np
import torch

QAT_ROOT = Path(__file__).resolve().parents[3]
STD_ROOT = QAT_ROOT.parent / "rlfn_x4_standard"
for path in (QAT_ROOT, QAT_ROOT / "make_relay", STD_ROOT):
    if str(path) not in sys.path:
        sys.path.insert(0, str(path))

from export_rlfn_qdq import (  # noqa: E402
    checkpoint_has_qat_state,
    export_model,
    load_qat_model,
)
from make_relay.qat_mixed_param_parser import module_name_from_conv_node  # noqa: E402
from quant_ops import (  # noqa: E402
    ChannelWeightFakeQuant,
    TensorFakeQuant,
    disable_observers_enable_quant,
    export_quantizer_scales,
    refresh_weight_amax,
    set_fake_quant_enabled,
)
from rlfn_qat_model import RLFNSQAT  # noqa: E402
from rlfn_x4.models import build_model, checkpoint_state, load_weights  # noqa: E402


def parse_args() -> argparse.Namespace:
    p = argparse.ArgumentParser(
        description=(
            "Wrap a checkpoint with RLFNSQAT, inject TyAssist PTQ scale_record "
            "scales, export relay-first ONNX, and compare one output against "
            "PTQ tvm_fixed_out_0.npy."
        )
    )
    p.add_argument("--checkpoint", type=Path, required=True)
    p.add_argument("--teacher", type=Path, default=Path("/mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth"))
    p.add_argument("--scale-record", type=Path, required=True)
    p.add_argument("--input-npy", type=Path, required=True)
    p.add_argument("--ptq-output", type=Path, required=True)
    p.add_argument("--out-dir", type=Path, required=True)
    p.add_argument("--height", type=int, default=160)
    p.add_argument("--width", type=int, default=240)
    p.add_argument("--clip-min", type=int, default=-127, choices=(-128, -127))
    p.add_argument("--model-name", default="rlfn_x4_ptq_scale_relay_first.onnx")
    p.add_argument("--allow-vector-collapse", action="store_true")
    return p.parse_args()


def module_from_ptq_node(node: str) -> str | None:
    if not node:
        return None
    if node.endswith("/Conv"):
        return module_name_from_conv_node(node)
    if node == "/model/Add":
        return "add"
    if node.startswith("/model/block_") and node.endswith("/Add"):
        return node[len("/model/") : -len("/Add")].replace("/", ".") + ".add"
    if node.startswith("/model/block_") and "/esa/Add" in node:
        return node[len("/model/") : -len("/Add")].replace("/", ".") + ".add"
    if node.startswith("/model/block_") and node.endswith("/LeakyRelu"):
        return node[len("/model/") : -len("/LeakyRelu")].replace("/", ".")
    if node.startswith("/model/block_") and node.endswith("/esa/Mul"):
        return node[len("/model/") : -len("/Mul")].replace("/", ".") + ".mul"
    return None


def scale_list(info: dict[str, Any]) -> list[float]:
    return [float(x) for x in info.get("scale", [])]


def scalarize(values: list[float], key: str, warnings: list[str], *, allow_vector_collapse: bool) -> list[float]:
    if len(values) <= 1:
        return values
    arr = np.asarray(values, dtype=np.float64)
    if np.allclose(arr, arr[0], rtol=1.0e-5, atol=1.0e-7):
        warnings.append(f"{key}: collapsed repeated vector scale len={len(values)} to scalar {arr[0]:.9g}")
        return [float(arr[0])]
    if not allow_vector_collapse:
        raise ValueError(
            f"{key}: PTQ scale is vector len={len(values)} but QAT target is scalar; "
            "rerun with --allow-vector-collapse to use the first element as a quick approximation"
        )
    warnings.append(
        f"{key}: collapsed non-uniform vector scale len={len(values)} "
        f"min={arr.min():.9g} max={arr.max():.9g} to first={arr[0]:.9g}"
    )
    return [float(arr[0])]


def build_ptq_scale_overlay(
    scale_record: Path,
    target_shapes: dict[str, int],
    *,
    allow_vector_collapse: bool,
) -> tuple[dict[str, list[float]], dict[str, Any]]:
    records = json.loads(scale_record.read_text(encoding="utf-8"))
    overlay: dict[str, list[float]] = {}
    warnings: list[str] = []
    producer_consumers: dict[str, list[dict[str, Any]]] = {}

    for item in records:
        for arg_name, info in item.get("scale_info", {}).items():
            if not arg_name.startswith("arg_") or not isinstance(info, dict):
                continue
            producer = info.get("name")
            if producer:
                producer_consumers.setdefault(str(producer), []).append(info)

    def put(key: str, values: list[float]) -> None:
        if key not in target_shapes:
            return
        target_len = target_shapes[key]
        out = list(values)
        if target_len == 1 and len(out) > 1:
            out = scalarize(out, key, warnings, allow_vector_collapse=allow_vector_collapse)
        if target_len > 1 and len(out) == 1:
            out = out * target_len
            warnings.append(f"{key}: expanded scalar scale to len={target_len}")
        if len(out) != target_len:
            warnings.append(f"{key}: skipped incompatible scale len={len(out)} target_len={target_len}")
            return
        overlay[key] = out

    def producer_output_scale(qname: str | None) -> list[float] | None:
        if not qname:
            return None
        candidates = producer_consumers.get(qname, [])
        if not candidates:
            return None
        int8_candidates = [
            item for item in candidates if item.get("out_dtype") in {"int8", "uint8"} and item.get("scale")
        ]
        if int8_candidates:
            return scale_list(int8_candidates[0])
        for item in candidates:
            if item.get("scale"):
                return scale_list(item)
        return None

    for item in records:
        node = item.get("node") or ""
        module = module_from_ptq_node(node)
        qname = item.get("quant_node_name")
        scale_info = item.get("scale_info", {})
        if not module or not isinstance(scale_info, dict):
            continue

        if node.endswith("/Conv"):
            if "arg_0" in scale_info:
                put(f"{module}.input_quant", scale_list(scale_info["arg_0"]))
            if "arg_1" in scale_info:
                put(f"{module}.weight_quant", scale_list(scale_info["arg_1"]))
            out_scale = producer_output_scale(qname)
            if out_scale is not None:
                put(f"{module}.output_quant", out_scale)
            continue

        if node.endswith("/LeakyRelu"):
            if "output" in scale_info:
                put(f"{module}.output_quant", scale_list(scale_info["output"]))
            elif "arg_0" in scale_info:
                put(f"{module}.output_quant", scale_list(scale_info["arg_0"]))
            continue

        if node.endswith("/Add"):
            if "arg_0" in scale_info:
                put(f"{module}.lhs_quant", scale_list(scale_info["arg_0"]))
            if "arg_1" in scale_info:
                put(f"{module}.rhs_quant", scale_list(scale_info["arg_1"]))
            out_scale = producer_output_scale(qname)
            if out_scale is not None:
                put(f"{module}.output_quant", out_scale)
            continue

        if node.endswith("/esa/Mul"):
            if "arg_0" in scale_info:
                put(f"{module}.feature_quant", scale_list(scale_info["arg_0"]))
            out_scale = producer_output_scale(qname)
            if out_scale is not None:
                put(f"{module}.output_quant", out_scale)

    report = {
        "scale_record": str(scale_record),
        "target_quantizers": len(target_shapes),
        "overridden_quantizers": len(overlay),
        "missing_quantizers": sorted(set(target_shapes) - set(overlay)),
        "warnings": warnings,
    }
    return overlay, report


def set_quantizer_scale(module: TensorFakeQuant | ChannelWeightFakeQuant, values: list[float]) -> None:
    tensor = torch.tensor(values, dtype=torch.float32).reshape(module.export_scale.shape)
    with torch.no_grad():
        module.export_scale.copy_(tensor.to(module.export_scale))
        if isinstance(module, TensorFakeQuant):
            module.amax.copy_(torch.clamp(tensor.reshape(module.amax.shape), min=module.eps) * float(module.qmax))
            module.log_scale_delta.zero_()
            module.scale_delta_folded = True
        else:
            module.amax.copy_(torch.clamp(tensor.reshape(module.amax.shape), min=module.eps) * 127.0)
    module.use_export_scale = True


def load_model(args: argparse.Namespace, device: torch.device) -> tuple[RLFNSQAT, dict[str, Any]]:
    if checkpoint_has_qat_state(args.checkpoint, device):
        model, meta = load_qat_model(
            args.checkpoint,
            args.teacher,
            device,
            float_final_conv=False,
            quantize_mask=False,
            leaky_keep_input_scale=True,
            backend_qat=False,
            backend_scale_bindings=False,
            backend_output_uint8=False,
            backend_clip_min=args.clip_min,
        )
        meta["checkpoint_kind"] = "qat"
        return model, meta

    base = build_model("y").to(device)
    state = checkpoint_state(args.checkpoint)
    template = base.state_dict()
    direct_y = all(key in state and tuple(state[key].shape) == tuple(value.shape) for key, value in template.items())
    if direct_y:
        base.load_state_dict(state, strict=True)
    else:
        load_weights(base, "y", args.checkpoint, scale=4)
    model = RLFNSQAT(
        base,
        quantize_final_conv=True,
        quantize_mask=False,
        leaky_keep_input_scale=True,
        backend_qat=False,
        backend_scale_bindings=False,
        backend_output_uint8=False,
        backend_clip_min=args.clip_min,
    ).to(device)
    model.eval()
    disable_observers_enable_quant(model)
    set_fake_quant_enabled(model, True)
    refresh_weight_amax(model)
    return model, {
        "checkpoint": str(args.checkpoint),
        "teacher": str(args.teacher),
        "checkpoint_kind": "fp32_wrapped_as_qat",
        "float_final_conv": False,
        "quantize_mask": False,
        "leaky_keep_input_scale": True,
        "backend_qat": False,
        "backend_scale_bindings": False,
        "backend_output_uint8": False,
        "backend_clip_min": args.clip_min,
    }


def run(cmd: list[str]) -> None:
    subprocess.run(cmd, cwd=QAT_ROOT, check=True)


def compare_arrays(reference_path: Path, candidate_path: Path) -> dict[str, float]:
    ref = np.load(reference_path).astype(np.float32)
    cand = np.load(candidate_path).astype(np.float32)
    if ref.shape != cand.shape:
        raise ValueError(f"shape mismatch: reference {ref.shape}, candidate {cand.shape}")
    diff = cand - ref
    abs_diff = np.abs(diff)
    return {
        "numel": float(ref.size),
        "exact_rate": float(np.mean(ref == cand)),
        "within1_rate": float(np.mean(abs_diff <= 1.0)),
        "mismatch_percent": float(np.mean(ref != cand) * 100.0),
        "rmse": float(np.sqrt(np.mean(diff * diff))),
        "mae": float(np.mean(abs_diff)),
        "max_abs": float(np.max(abs_diff)),
        "p95_abs": float(np.percentile(abs_diff, 95)),
        "p99_abs": float(np.percentile(abs_diff, 99)),
    }


def write_compare_reports(out_dir: Path, summary: dict[str, Any]) -> None:
    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "compare_summary.json").write_text(json.dumps(summary, indent=2, ensure_ascii=False), encoding="utf-8")
    row = {
        "case": summary["case"],
        "checkpoint": summary["checkpoint"],
        "scale_record": summary["scale_record"],
        "ptq_output": summary["ptq_output"],
        "candidate_output": summary["candidate_output"],
        **summary["metrics"],
        "conclusion": summary["conclusion"],
    }
    with (out_dir / "compare_summary.csv").open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=list(row))
        writer.writeheader()
        writer.writerow(row)
    m = summary["metrics"]
    lines = [
        "# PTQ Scale Checkpoint Compare",
        "",
        f"Case: `{summary['case']}`",
        "",
        f"- checkpoint: `{summary['checkpoint']}`",
        f"- checkpoint kind: `{summary['checkpoint_kind']}`",
        f"- scale_record: `{summary['scale_record']}`",
        f"- PTQ output: `{summary['ptq_output']}`",
        f"- candidate output: `{summary['candidate_output']}`",
        "",
        "| metric | value |",
        "| --- | ---: |",
        f"| exact_rate | {m['exact_rate']:.6%} |",
        f"| within1_rate | {m['within1_rate']:.6%} |",
        f"| mismatch_percent | {m['mismatch_percent']:.6f} |",
        f"| rmse | {m['rmse']:.6f} |",
        f"| mae | {m['mae']:.6f} |",
        f"| max_abs | {m['max_abs']:.6f} |",
        f"| p99_abs | {m['p99_abs']:.6f} |",
        "",
        f"Conclusion: **{summary['conclusion']}**",
        "",
    ]
    if summary["scale_overlay_report"]["warnings"]:
        lines.extend(["## Scale warnings", ""])
        lines.extend(f"- {item}" for item in summary["scale_overlay_report"]["warnings"][:40])
        if len(summary["scale_overlay_report"]["warnings"]) > 40:
            lines.append(f"- ... {len(summary['scale_overlay_report']['warnings']) - 40} more")
        lines.append("")
    (out_dir / "compare_summary.md").write_text("\n".join(lines), encoding="utf-8")


def main() -> None:
    args = parse_args()
    device = torch.device("cpu")
    args.out_dir.mkdir(parents=True, exist_ok=True)
    onnx_dir = args.out_dir / "onnx"
    params_dir = args.out_dir / "params"
    relay_dir = args.out_dir / "onnx_relay_first"

    model, meta = load_model(args, device)
    target_shapes = {
        name: int(module.scale().detach().reshape(-1).numel())
        for name, module in model.named_modules()
        if isinstance(module, (TensorFakeQuant, ChannelWeightFakeQuant))
    }
    overlay, overlay_report = build_ptq_scale_overlay(
        args.scale_record,
        target_shapes,
        allow_vector_collapse=args.allow_vector_collapse,
    )
    module_map = dict(model.named_modules())
    for key, values in overlay.items():
        module = module_map[key]
        if not isinstance(module, (TensorFakeQuant, ChannelWeightFakeQuant)):
            raise TypeError(f"{key} is not a quantizer")
        set_quantizer_scale(module, values)

    qdq_path = onnx_dir / "rlfn_x4_qat_v2_qdq.onnx"
    export_counts = export_model(
        model,
        qdq_path,
        height=args.height,
        width=args.width,
        opset=13,
        output_uint8=False,
        do_constant_folding=False,
    )
    scales_path = onnx_dir / "rlfn_x4_qat_v2_quant_scales.json"
    scales_path.write_text(json.dumps(export_quantizer_scales(model), indent=2), encoding="utf-8")
    meta.update(
        {
            "height": args.height,
            "width": args.width,
            "qdq_path": str(qdq_path),
            "quant_scales": str(scales_path),
            "qdq_counts": export_counts,
            "scale_overlay_report": overlay_report,
        }
    )
    (onnx_dir / "rlfn_x4_qat_v2_export_meta.json").write_text(
        json.dumps(meta, indent=2, ensure_ascii=False, default=str),
        encoding="utf-8",
    )
    (onnx_dir / "ptq_scale_overlay_report.json").write_text(
        json.dumps(overlay_report, indent=2, ensure_ascii=False),
        encoding="utf-8",
    )

    qlinear_path = onnx_dir / "rlfn_x4_qat_v2_qlinear_extended.onnx"
    run(
        [
            sys.executable,
            "optimize_qdq_to_qlinear.py",
            "--input",
            str(qdq_path),
            "--output",
            str(qlinear_path),
            "--level",
            "extended",
            "--report",
            str(onnx_dir / "rlfn_x4_qat_v2_qlinear_extended.report.json"),
        ]
    )
    params_dir.mkdir(parents=True, exist_ok=True)
    run(
        [
            sys.executable,
            "make_relay/qat_mixed_param_parser.py",
            "--qdq",
            str(qdq_path),
            "--qlinear",
            str(qlinear_path),
            "--scales",
            str(scales_path),
            "--out-json",
            str(params_dir / "conv_params.json"),
            "--out-npz",
            str(params_dir / "conv_params.npz"),
        ]
    )
    run(
        [
            sys.executable,
            "make_relay/generate_relay_first_qdq_onnx.py",
            "--source-qdq",
            str(qdq_path),
            "--params-json",
            str(params_dir / "conv_params.json"),
            "--params-npz",
            str(params_dir / "conv_params.npz"),
            "--scales",
            str(scales_path),
            "--input",
            str(args.input_npy),
            "--height",
            str(args.height),
            "--width",
            str(args.width),
            "--clip-min",
            str(args.clip_min),
            "--out-dir",
            str(relay_dir),
            "--out-name",
            args.model_name,
        ]
    )

    candidate = relay_dir / "rlfn_x4_qat_v2_qdq_relay_first.output_uint8.npy"
    metrics = compare_arrays(args.ptq_output, candidate)
    conclusion = "match" if metrics["mismatch_percent"] == 0.0 else "not_match"
    summary = {
        "case": args.out_dir.name,
        "checkpoint": str(args.checkpoint),
        "checkpoint_kind": meta["checkpoint_kind"],
        "scale_record": str(args.scale_record),
        "input": str(args.input_npy),
        "ptq_output": str(args.ptq_output),
        "candidate_output": str(candidate),
        "relay_first_onnx": str(relay_dir / args.model_name),
        "metrics": metrics,
        "conclusion": conclusion,
        "scale_overlay_report": overlay_report,
    }
    write_compare_reports(args.out_dir, summary)
    print(
        "[compare] "
        f"conclusion={conclusion} mismatch={metrics['mismatch_percent']:.6f}% "
        f"rmse={metrics['rmse']:.6f} max_abs={metrics['max_abs']:.6f} "
        f"exact={metrics['exact_rate']:.6%}"
    )
    print(f"[compare] report={args.out_dir / 'compare_summary.md'}")


if __name__ == "__main__":
    main()
