#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Generate an ONNX file that rewrites the QDQ export to Relay-first semantics.

The output graph is executable standard ONNX.  It follows the backend/Relay
numeric contract captured by backend_spec_replay.py and records the source QDQ
model plus the boundary rewrite checklist in a report.
"""

from __future__ import annotations

import argparse
import json
import shutil
import sys
from pathlib import Path
from typing import Any

import numpy as np
import onnxruntime as ort

THIS_DIR = Path(__file__).resolve().parent
QAT_ROOT = THIS_DIR.parent
if str(THIS_DIR) not in sys.path:
    sys.path.insert(0, str(THIS_DIR))

from backend_spec_replay import (  # noqa: E402
    DEFAULT_INPUT,
    DEFAULT_PARAMS_JSON,
    DEFAULT_PARAMS_NPZ,
    DEFAULT_SCALES,
    load_backend_input,
    replay_backend,
    write_relay_first_onnx,
)
from compare_qdq_relay_replay import metrics  # noqa: E402
from rlfn_x4_build_relay_qat import load_layers  # noqa: E402


DEFAULT_QDQ = QAT_ROOT / "onnx_leaky_keep/rlfn_x4_qat_v2_qdq.onnx"
DEFAULT_OUT_DIR = QAT_ROOT / "onnx_relay_first"
DEFAULT_OUT_NAME = "rlfn_x4_qat_v2_qdq_relay_first.onnx"


BOUNDARY_REWRITES = [
    {
        "name": "input_uint8_direct",
        "rewrite": "Remove conv_1 input QDQ; conv_1 consumes uint8 input directly.",
    },
    {
        "name": "conv1_uint8_direct_ms",
        "rewrite": "Use conv_1 uint8-direct bias/M/S generated with input scale 1.0.",
    },
    {
        "name": "integer_conv_ms",
        "rewrite": "Replace float Conv + QDQ with int-domain Conv, int32 bias, fixed M/S requant, clip.",
    },
    {
        "name": "q11_leaky_keep_scale",
        "rewrite": "Replace float LeakyRelu + QDQ with q>=0 ? q : round(q*102/2048), keep input scale.",
    },
    {
        "name": "relay_mid_scale_add",
        "rewrite": "Requant add branches to max(lhs_scale,rhs_scale), clip, int add, post requant.",
    },
    {
        "name": "esa_pool_and_resize",
        "rewrite": "Pool/resize int-domain q values; explicitly requant ESA pool output to conv3 input scale.",
    },
    {
        "name": "esa_fp16_sigmoid_mul",
        "rewrite": "Run ESA sigmoid/mul island with fp16 rounding boundaries before output requant.",
    },
    {
        "name": "output_uint8_tail",
        "rewrite": "Deployment output is round, clip [0,255], cast uint8.",
    },
]


def run_ort(path: Path, x: np.ndarray) -> np.ndarray:
    opts = ort.SessionOptions()
    opts.graph_optimization_level = ort.GraphOptimizationLevel.ORT_DISABLE_ALL
    sess = ort.InferenceSession(str(path), sess_options=opts, providers=["CPUExecutionProvider"])
    input_name = sess.get_inputs()[0].name
    return sess.run([sess.get_outputs()[0].name], {input_name: x})[0]


def parse_args() -> argparse.Namespace:
    p = argparse.ArgumentParser(description="Generate Relay-first ONNX from QDQ source metadata/params.")
    p.add_argument("--source-qdq", type=Path, default=DEFAULT_QDQ)
    p.add_argument("--params-json", type=Path, default=DEFAULT_PARAMS_JSON)
    p.add_argument("--params-npz", type=Path, default=DEFAULT_PARAMS_NPZ)
    p.add_argument("--scales", type=Path, default=DEFAULT_SCALES)
    p.add_argument("--input", type=Path, default=DEFAULT_INPUT)
    p.add_argument("--height", type=int, default=160)
    p.add_argument("--width", type=int, default=240)
    p.add_argument("--clip-min", type=int, default=-127, choices=(-128, -127))
    p.add_argument("--out-dir", type=Path, default=DEFAULT_OUT_DIR)
    p.add_argument("--out-name", default=DEFAULT_OUT_NAME)
    return p.parse_args()


def main() -> None:
    args = parse_args()
    args.out_dir.mkdir(parents=True, exist_ok=True)

    manifest = json.loads(args.params_json.read_text(encoding="utf-8"))
    manifest_by_name = {item["name"]: item for item in manifest["params"]}
    layers = load_layers(args.params_json)
    arrays = np.load(args.params_npz)
    scales = json.loads(args.scales.read_text(encoding="utf-8"))
    x_u8 = load_backend_input(args.input, args.height, args.width)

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
    features = dict(features)
    features["output_uint8"] = out_u8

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
        export_key_outputs=False,
    )
    generated = args.out_dir / "relay_first_reference.onnx"
    final_path = args.out_dir / args.out_name
    if generated.resolve() != final_path.resolve():
        shutil.copy2(generated, final_path)

    relay_ort_u8 = run_ort(final_path, x_u8)
    qdq_float = run_ort(args.source_qdq, x_u8.astype(np.float32))
    qdq_u8 = np.clip(np.rint(qdq_float.astype(np.float32)), 0, 255).astype(np.uint8)

    report: dict[str, Any] = {
        "format": "rlfn_x4_qdq_relay_first_rewrite.v1",
        "source_qdq": str(args.source_qdq),
        "output_onnx": str(final_path),
        "input": {
            "path": str(args.input),
            "shape": [1, 1, args.height, args.width],
            "dtype": "uint8",
        },
        "params_json": str(args.params_json),
        "params_npz": str(args.params_npz),
        "scales": str(args.scales),
        "clip_min": int(args.clip_min),
        "boundary_rewrites": BOUNDARY_REWRITES,
        "validation": {
            "relay_first_export": onnx_report,
            "final_onnx_vs_backend_replay_uint8": {
                "mismatch_percent": float(np.mean(relay_ort_u8 != out_u8) * 100.0),
                "metrics": metrics(relay_ort_u8.astype(np.float32), out_u8.astype(np.float32)),
            },
            "source_qdq_rounded_uint8_vs_relay_first_uint8": {
                "mismatch_percent": float(np.mean(qdq_u8 != relay_ort_u8) * 100.0),
                "metrics": metrics(qdq_u8.astype(np.float32), relay_ort_u8.astype(np.float32)),
            },
            "source_qdq_float_vs_backend_replay_float": metrics(qdq_float.astype(np.float32), out_float.astype(np.float32)),
        },
    }
    report_path = args.out_dir / "rlfn_x4_qat_v2_qdq_relay_first.report.json"
    report_path.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")

    np.save(args.out_dir / "rlfn_x4_qat_v2_qdq_relay_first.output_uint8.npy", relay_ort_u8.astype(np.uint8))
    print(f"[OK] wrote {final_path}")
    print(f"[OK] wrote {report_path}")
    print(
        "[validate] relay_first vs backend replay uint8 mismatch="
        f"{report['validation']['final_onnx_vs_backend_replay_uint8']['mismatch_percent']:.6f}%"
    )
    print(
        "[compare] source QDQ rounded uint8 vs relay_first uint8 mismatch="
        f"{report['validation']['source_qdq_rounded_uint8_vs_relay_first_uint8']['mismatch_percent']:.6f}%"
    )


if __name__ == "__main__":
    main()
