#!/usr/bin/env python3
from __future__ import annotations

import argparse
from pathlib import Path

import numpy as np
import onnxruntime as ort

from single_image_sr_io import load_lr_y_input, parse_shape, save_output_bundle, write_json


def make_session(path: Path) -> ort.InferenceSession:
    """Create an ORT session without graph rewrites.

    The relay-first ONNX already encodes the backend integer order explicitly.
    Disabling ORT graph optimization keeps this script as a transparent golden
    runner instead of letting ONNX Runtime fuse or rewrite parts of the graph.
    """

    opts = ort.SessionOptions()
    opts.graph_optimization_level = ort.GraphOptimizationLevel.ORT_DISABLE_ALL
    return ort.InferenceSession(str(path), sess_options=opts, providers=["CPUExecutionProvider"])


def run_onnx(path: Path, x_u8: np.ndarray) -> np.ndarray:
    sess = make_session(path)
    inp = sess.get_inputs()[0]
    out_name = sess.get_outputs()[0].name
    x = np.ascontiguousarray(x_u8)
    # Some generated relay-first graphs expose a float input for convenience;
    # others expose uint8. The stored tensor is always LR Y uint8, so cast only
    # at the graph boundary and keep the same values.
    if "float" in inp.type:
        x = x.astype(np.float32)
    else:
        x = x.astype(np.uint8)
    return sess.run([out_name], {inp.name: x})[0]


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Run one LR Y image through a relay-first ONNX deployment-golden graph.")
    parser.add_argument("--onnx", type=Path, required=True)
    parser.add_argument("--image", type=Path, default=None, help="RGB image path; converted to Y uint8.")
    parser.add_argument("--input-npy", type=Path, default=None, help="Direct NCHW uint8 input npy.")
    parser.add_argument("--input-bin", type=Path, default=None, help="Direct NCHW uint8 input bin.")
    parser.add_argument("--input-shape", default="1,1,160,240")
    parser.add_argument("--out-dir", type=Path, required=True)
    parser.add_argument("--prefix", default="relay_first")
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    input_shape = parse_shape(args.input_shape, (1, 1, 160, 240))
    # Use the same input file as the PTH script when checking exactness.
    x_u8, input_source = load_lr_y_input(
        image=args.image,
        input_npy=args.input_npy,
        input_bin=args.input_bin,
        input_shape=input_shape,
    )
    y = run_onnx(args.onnx, x_u8)
    files = save_output_bundle(args.out_dir, args.prefix, y)
    summary = {
        "mode": "relay_first_onnx",
        "onnx": str(args.onnx),
        "input_source": input_source,
        "input_shape": list(x_u8.shape),
        "output_shape": list(np.asarray(y).shape),
        "files": files,
    }
    write_json(args.out_dir / f"{args.prefix}_summary.json", summary)
    print(f"[Relay-first] wrote {files['npy']}")
    print(f"[Relay-first] wrote {files['bin']}")
    print(f"[Relay-first] wrote {files['png']}")


if __name__ == "__main__":
    main()
