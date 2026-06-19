#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any

import numpy as np
import torch

THIS_DIR = Path(__file__).resolve().parent
QAT_ROOT = THIS_DIR.parent
if str(QAT_ROOT) not in sys.path:
    sys.path.insert(0, str(QAT_ROOT))

from backend_reference import (  # noqa: E402
    DEFAULT_DEBUG_ONNX,
    DEFAULT_DEBUG_REPORT,
    DEFAULT_INPUT,
    DEFAULT_PARAMS_JSON,
    DEFAULT_PARAMS_NPZ,
    DEFAULT_RELAY_FIRST_ONNX,
    DEFAULT_SCALES,
    build_backend_reference,
    compare_arrays,
    load_debug_output_map,
    load_default_input,
    mismatch_percent,
    run_backend_reference,
    run_onnx_outputs,
)
from export_rlfn_qdq import load_qat_model  # noqa: E402


DEFAULT_CHECKPOINT = Path("/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_V2_Y_LEAKY_KEEP/best.pth")
DEFAULT_TEACHER = Path("/mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth")
DEFAULT_QAT_META = QAT_ROOT / "onnx_leaky_keep/rlfn_x4_qat_v2_export_meta.json"
DEFAULT_OUT_JSON = QAT_ROOT / "analysis/pytorch_relay_first_compare.json"


def load_json(path: Path) -> dict[str, Any]:
    if not path.exists():
        return {}
    return json.loads(path.read_text(encoding="utf-8"))


def output_debug_keys(onnx_outputs: dict[str, np.ndarray], debug_map: dict[str, str]) -> list[str]:
    keys = []
    for name in onnx_outputs:
        if name == "output_uint8":
            continue
        if name in debug_map:
            keys.append(debug_map[name])
    return keys


@torch.no_grad()
def run_qat_pytorch(args: argparse.Namespace, meta: dict[str, Any], x_u8: np.ndarray) -> dict[str, np.ndarray]:
    torch.backends.mkldnn.enabled = False
    model, _ = load_qat_model(
        args.checkpoint,
        args.teacher,
        torch.device("cpu"),
        float_final_conv=meta.get("float_final_conv"),
        quantize_mask=meta.get("quantize_mask"),
        leaky_keep_input_scale=meta.get("leaky_keep_input_scale"),
        backend_qat=args.backend_qat,
        backend_scale_bindings=args.backend_qat or meta.get("backend_scale_bindings"),
        backend_output_uint8=args.backend_output_uint8,
        backend_clip_min=args.clip_min,
    )
    y = model(torch.from_numpy(x_u8.astype(np.float32)))
    y_float = y.detach().cpu().numpy()
    y_u8 = np.clip(np.rint(y_float), 0, 255).astype(np.uint8)
    return {
        "output_float": y_float,
        "output_uint8": y_u8,
    }


def compare_backend_outputs(
    reference_outputs: dict[str, np.ndarray],
    onnx_outputs: dict[str, np.ndarray],
    debug_map: dict[str, str],
) -> dict[str, Any]:
    rows = []
    for onnx_name, onnx_value in onnx_outputs.items():
        ref_key = "output_uint8" if onnx_name == "output_uint8" else debug_map.get(onnx_name)
        if ref_key is None or ref_key not in reference_outputs:
            rows.append({"onnx_output": onnx_name, "missing_reference_key": ref_key})
            continue
        ref_value = reference_outputs[ref_key]
        row = {
            "onnx_output": onnx_name,
            "reference_key": ref_key,
            **compare_arrays(ref_value, onnx_value),
        }
        if ref_key == "output_uint8":
            row["mismatch_percent"] = mismatch_percent(ref_value, onnx_value)
        rows.append(row)
    worst = sorted(
        [row for row in rows if "rmse" in row],
        key=lambda row: (float(row["rmse"]), float(row["p99_abs"])),
        reverse=True,
    )[:20]
    return {
        "num_outputs": len(rows),
        "rows": rows,
        "worst_by_rmse": worst,
    }


def write_markdown(report: dict[str, Any], path: Path) -> None:
    backend = report["backend_reference_vs_onnx"]
    qat = report.get("qat_pytorch_vs_relay_first")
    lines = [
        "# PyTorch Relay-first Compare",
        "",
        f"Golden ONNX: `{report['golden_onnx']}`",
        f"Input: `{report['input']}`",
        "",
        "## Backend Reference vs ONNX",
        "",
        "| output | ref key | rmse | p99 | max | exact | mismatch |",
        "|---|---|---:|---:|---:|---:|---:|",
    ]
    for row in backend["worst_by_rmse"]:
        lines.append(
            "| `{onnx_output}` | `{reference_key}` | {rmse:.6g} | {p99:.6g} | {maxv:.6g} | {exact:.2%} | {mismatch} |".format(
                onnx_output=row["onnx_output"],
                reference_key=row["reference_key"],
                rmse=float(row["rmse"]),
                p99=float(row["p99_abs"]),
                maxv=float(row["max_abs"]),
                exact=float(row["exact_rate"]),
                mismatch=(
                    f"{float(row['mismatch_percent']):.6f}%"
                    if "mismatch_percent" in row
                    else ""
                ),
            )
        )
    if qat is not None:
        lines.extend(
            [
                "",
                "## QAT PyTorch vs Relay-first ONNX",
                "",
                "| compare | rmse | p99 | max | exact | mismatch |",
                "|---|---:|---:|---:|---:|---:|",
            ]
        )
        for name, row in qat.items():
            if not isinstance(row, dict) or "rmse" not in row:
                continue
            lines.append(
                "| `{name}` | {rmse:.6g} | {p99:.6g} | {maxv:.6g} | {exact:.2%} | {mismatch} |".format(
                    name=name,
                    rmse=float(row["rmse"]),
                    p99=float(row["p99_abs"]),
                    maxv=float(row["max_abs"]),
                    exact=float(row["exact_rate"]),
                    mismatch=(
                        f"{float(row['mismatch_percent']):.6f}%"
                        if "mismatch_percent" in row
                        else ""
                    ),
                )
            )
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def parse_args() -> argparse.Namespace:
    p = argparse.ArgumentParser(description="Compare PyTorch backend reference and QAT model against Relay-first ONNX.")
    p.add_argument("--onnx", type=Path, default=DEFAULT_RELAY_FIRST_ONNX)
    p.add_argument("--onnx-report", type=Path, default=None, help="Report containing debug_output_map for debug-output ONNX.")
    p.add_argument("--use-debug-onnx", action="store_true", help="Use analysis/backend_relay_first/relay_first_reference.onnx with debug outputs.")
    p.add_argument("--params-json", type=Path, default=DEFAULT_PARAMS_JSON)
    p.add_argument("--params-npz", type=Path, default=DEFAULT_PARAMS_NPZ)
    p.add_argument("--scales", type=Path, default=DEFAULT_SCALES)
    p.add_argument("--input", type=Path, default=DEFAULT_INPUT)
    p.add_argument("--height", type=int, default=160)
    p.add_argument("--width", type=int, default=240)
    p.add_argument("--clip-min", type=int, default=-127, choices=(-128, -127))
    p.add_argument("--checkpoint", type=Path, default=DEFAULT_CHECKPOINT)
    p.add_argument("--teacher", type=Path, default=DEFAULT_TEACHER)
    p.add_argument("--meta", type=Path, default=DEFAULT_QAT_META)
    p.add_argument("--skip-qat", action="store_true")
    p.add_argument(
        "--backend-qat",
        action="store_true",
        help="Run the PyTorch model with trainable backend integer/Relay semantics enabled.",
    )
    p.add_argument(
        "--backend-output-uint8",
        dest="backend_output_uint8",
        action="store_true",
        default=None,
        help="Append the trainable uint8 tail for the PyTorch QAT run. Defaults to on with --backend-qat.",
    )
    p.add_argument("--no-backend-output-uint8", dest="backend_output_uint8", action="store_false")
    p.add_argument("--out-json", type=Path, default=DEFAULT_OUT_JSON)
    p.add_argument("--save-outputs", action="store_true")
    args = p.parse_args()
    if args.backend_output_uint8 is None:
        args.backend_output_uint8 = args.backend_qat
    return args


def main() -> None:
    args = parse_args()
    if args.use_debug_onnx:
        args.onnx = DEFAULT_DEBUG_ONNX
        if args.onnx_report is None:
            args.onnx_report = DEFAULT_DEBUG_REPORT

    debug_map = load_debug_output_map(args.onnx_report) if args.onnx_report else {}
    x_u8 = load_default_input(args.input, height=args.height, width=args.width)
    onnx_outputs = run_onnx_outputs(args.onnx, x_u8)
    return_keys = output_debug_keys(onnx_outputs, debug_map)
    bundle = build_backend_reference(
        params_json=args.params_json,
        params_npz=args.params_npz,
        scales_path=args.scales,
        height=args.height,
        width=args.width,
        clip_min=args.clip_min,
        return_keys=return_keys,
    )
    reference_outputs = run_backend_reference(bundle, x_u8)
    backend_compare = compare_backend_outputs(reference_outputs, onnx_outputs, debug_map)

    report: dict[str, Any] = {
        "golden_onnx": str(args.onnx),
        "onnx_report": str(args.onnx_report) if args.onnx_report else "",
        "input": str(args.input),
        "input_shape": list(x_u8.shape),
        "params_json": str(args.params_json),
        "params_npz": str(args.params_npz),
        "scales": str(args.scales),
        "clip_min": args.clip_min,
        "backend_return_keys": return_keys,
        "backend_reference_vs_onnx": backend_compare,
    }

    if not args.skip_qat:
        meta = load_json(args.meta)
        qat_outputs = run_qat_pytorch(args, meta, x_u8)
        golden_u8 = onnx_outputs["output_uint8"].astype(np.uint8)
        qat_compare = {
            "output_float_minus_golden_uint8_float": compare_arrays(qat_outputs["output_float"], golden_u8.astype(np.float32)),
            "rounded_uint8_minus_golden_uint8": compare_arrays(qat_outputs["output_uint8"], golden_u8),
        }
        qat_compare["rounded_uint8_minus_golden_uint8"]["mismatch_percent"] = mismatch_percent(qat_outputs["output_uint8"], golden_u8)
        report["qat_pytorch_vs_relay_first"] = qat_compare
        report["qat_checkpoint"] = str(args.checkpoint)
        report["qat_meta"] = str(args.meta)
        report["qat_backend_mode"] = {
            "backend_qat": args.backend_qat,
            "backend_output_uint8": args.backend_output_uint8,
        }

    args.out_json.parent.mkdir(parents=True, exist_ok=True)
    args.out_json.write_text(json.dumps(report, indent=2), encoding="utf-8")
    write_markdown(report, args.out_json.with_suffix(".md"))

    out0 = backend_compare["rows"][0]
    print(
        "backend_ref vs ONNX output_uint8: "
        f"rmse={float(out0['rmse']):.8g} p99={float(out0['p99_abs']):.8g} "
        f"max={float(out0['max_abs']):.8g} mismatch={float(out0.get('mismatch_percent', 0.0)):.6f}%"
    )
    if "qat_pytorch_vs_relay_first" in report:
        row = report["qat_pytorch_vs_relay_first"]["rounded_uint8_minus_golden_uint8"]
        print(
            "qat PyTorch rounded uint8 vs relay-first ONNX: "
            f"rmse={float(row['rmse']):.8g} p99={float(row['p99_abs']):.8g} "
            f"max={float(row['max_abs']):.8g} mismatch={float(row['mismatch_percent']):.6f}%"
        )
    print(f"wrote {args.out_json}")
    print(f"wrote {args.out_json.with_suffix('.md')}")

    if args.save_outputs:
        np.save(args.out_json.with_suffix(".backend_ref_output_uint8.npy"), reference_outputs["output_uint8"])
        np.save(args.out_json.with_suffix(".onnx_output_uint8.npy"), onnx_outputs["output_uint8"])


if __name__ == "__main__":
    main()
