#!/usr/bin/env python3
from __future__ import annotations

import argparse
import csv
import json
import os
import sys
import types
from pathlib import Path
from typing import Any

import numpy as np

THIS_DIR = Path(__file__).resolve().parent
sys.path.insert(0, str(THIS_DIR))

from probe_nnp310_build_link import install_deepeye_package_stub, patch_relay_target_update


def load_relay_func(path: Path):
    import tvm
    from tvm import relay

    with path.open() as f:
        payload = json.load(f)
    obj = tvm.load_json(payload)
    if type(obj).__name__ == "NodeBase" and hasattr(obj, "params") and hasattr(obj, "body"):
        return relay.Function(list(obj.params), obj.body, getattr(obj, "ret_type", None), [])
    return obj


def compare_arrays(reference: np.ndarray, candidate: np.ndarray) -> dict[str, Any]:
    ref = reference.astype(np.int32, copy=False)
    cand = candidate.astype(np.int32, copy=False)
    diff = cand - ref
    mismatch = diff != 0
    return {
        "shape": list(reference.shape),
        "reference_dtype": str(reference.dtype),
        "candidate_dtype": str(candidate.dtype),
        "mismatch_count": int(mismatch.sum()),
        "total_count": int(diff.size),
        "mismatch_rate": float(mismatch.mean()),
        "max_abs": int(np.max(np.abs(diff))) if diff.size else 0,
        "rmse": float(np.sqrt(np.mean(diff.astype(np.float64) ** 2))) if diff.size else 0.0,
        "sign_counts": {str(int(v)): int((diff[mismatch] == v).sum()) for v in np.unique(diff[mismatch])},
    }


def save_graph_nodes(graph_json: str, out_path: Path) -> list[dict[str, Any]]:
    graph = json.loads(graph_json)
    rows: list[dict[str, Any]] = []
    for idx, node in enumerate(graph.get("nodes", [])):
        attrs = node.get("attrs", {})
        rows.append(
            {
                "idx": idx,
                "name": node.get("name", ""),
                "debug_name": node.get("debug_name", ""),
                "op": node.get("op", ""),
                "func_name": attrs.get("func_name", ""),
                "num_outputs": attrs.get("num_outputs", ""),
                "flatten_data": attrs.get("flatten_data", ""),
                "inputs": json.dumps(node.get("inputs", []), separators=(",", ":")),
            }
        )
    with out_path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(
            f,
            fieldnames=[
                "idx",
                "name",
                "debug_name",
                "op",
                "func_name",
                "num_outputs",
                "flatten_data",
                "inputs",
            ],
        )
        writer.writeheader()
        writer.writerows(rows)
    return rows


def save_channel_stats(reference: np.ndarray, candidate: np.ndarray, out_path: Path) -> None:
    diff = candidate.astype(np.int16) - reference.astype(np.int16)
    mismatch = diff != 0
    rows = []
    for channel in range(diff.shape[1]):
        channel_mis = mismatch[:, channel]
        vals = diff[:, channel][channel_mis]
        rows.append(
            {
                "channel": channel,
                "mismatch_count": int(channel_mis.sum()),
                "plus1": int((vals == 1).sum()),
                "minus1": int((vals == -1).sum()),
                "min_fixed": int(reference[:, channel].min()),
                "max_fixed": int(reference[:, channel].max()),
                "min_replay": int(candidate[:, channel].min()),
                "max_replay": int(candidate[:, channel].max()),
            }
        )
    with out_path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--sdk-root", type=Path, default=Path("/nfs/opt/intellif/sdk/TyTVM_nnp3xx_v1.0.40"))
    parser.add_argument("--relay-json", type=Path, default=Path("artifacts/pure_int_percentile_0p9999/quantized.json"))
    parser.add_argument("--input", type=Path, default=Path("artifacts/pure_int_percentile_0p9999/0_input_uint8_1x1x160x240.npy"))
    parser.add_argument("--expected", type=Path, default=Path("artifacts/pure_int_percentile_0p9999/tvm_fixed_out_0.npy"))
    parser.add_argument(
        "--replay-block2",
        type=Path,
        default=Path(
            "run_debug_allow_mismatch/onnx_replay_resize_sigmoid_mul32_deq32_probe/pure/"
            "features/model_block_2_esa_Mul_2.npy"
        ),
    )
    parser.add_argument("--out-dir", type=Path, default=Path("run_debug_allow_mismatch/pure/block2_attention_context_probe"))
    parser.add_argument("--target", default="nnp310")
    args = parser.parse_args()

    sdk_root = args.sdk_root.resolve()
    out_dir = args.out_dir.resolve()
    out_dir.mkdir(parents=True, exist_ok=True)

    os.environ.setdefault("NNP", args.target)
    os.environ["PATH"] = str(sdk_root / "tytvm_build" / "bin") + os.pathsep + os.environ.get("PATH", "")
    install_deepeye_package_stub(sdk_root)
    patch_relay_target_update()

    import tvm
    from tvm import relay

    sys.modules.setdefault("mxnet", types.ModuleType("mxnet"))
    testing_pkg = types.ModuleType("deepeye.testing")
    testing_util = types.ModuleType("deepeye.testing.util")
    testing_util.AutoLFS = object
    sys.modules.setdefault("deepeye.testing", testing_pkg)
    sys.modules.setdefault("deepeye.testing.util", testing_util)
    from deepeye.relay_pass import rewrite_for_cpu

    func = load_relay_func(args.relay_json.resolve())
    cpu_func, cpu_params = rewrite_for_cpu(func, {}, sim_target=args.target)
    (out_dir / "cpu_rewrite_relay.txt").write_text(str(cpu_func), encoding="utf-8")

    graph_json, lib, params = relay.build(cpu_func, target="llvm", params=cpu_params)
    (out_dir / "graph.json").write_text(graph_json, encoding="utf-8")
    graph_rows = save_graph_nodes(graph_json, out_dir / "graph_nodes.csv")
    try:
        (out_dir / "llvm_source.ll").write_text(lib.get_source(), encoding="utf-8")
    except Exception as exc:
        (out_dir / "llvm_source_error.txt").write_text(repr(exc), encoding="utf-8")

    intrp = relay.create_executor("graph_debug", ctx=tvm.cpu(0), target="llvm")
    x = np.load(args.input.resolve())
    output, debug_tensors = intrp.evaluate(cpu_func)(x, **cpu_params)
    out_arr = output.asnumpy()
    expected = np.load(args.expected.resolve())
    if out_arr.dtype != expected.dtype:
        out_arr = np.clip(np.rint(out_arr), 0, 255).astype(expected.dtype)
    np.save(out_dir / "golden_run_on_cpu_output_0.npy", out_arr)
    (out_dir / "final_metrics.json").write_text(
        json.dumps(compare_arrays(expected, out_arr), indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )

    debug_items = list(debug_tensors.items()) if hasattr(debug_tensors, "items") else list(enumerate(debug_tensors))
    arrays = {}
    debug_rows = []
    for idx, (key, value) in enumerate(debug_items):
        arr = value.asnumpy() if hasattr(value, "asnumpy") else np.asarray(value)
        npz_key = f"{idx:03d}_{key}"
        arrays[npz_key] = arr
        debug_rows.append({"idx": idx, "key": npz_key, "name": str(key), "shape": "x".join(map(str, arr.shape)), "dtype": str(arr.dtype)})
    np.savez_compressed(out_dir / "debug_tensors.npz", **arrays)
    with (out_dir / "debug_index.csv").open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=list(debug_rows[0]))
        writer.writeheader()
        writer.writerows(debug_rows)

    block2_key = next((k for k in arrays if k.startswith("022_")), None)
    if block2_key is None:
        raise RuntimeError("missing debug tensor idx22")
    block2_fixed = arrays[block2_key]
    block2_replay = np.load(args.replay_block2.resolve())
    np.save(out_dir / "block2_fixed_debug_idx22.npy", block2_fixed)
    (out_dir / "block2_replay_vs_fixed_metrics.json").write_text(
        json.dumps(compare_arrays(block2_fixed, block2_replay), indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )
    save_channel_stats(block2_fixed, block2_replay, out_dir / "block2_channel_mismatch_stats.csv")

    block2_debug_name = str(debug_items[22][0])
    block2_func_name = block2_debug_name.removesuffix("_0")
    matching_graph_rows = [
        row
        for row in graph_rows
        if row["debug_name"] == block2_debug_name
        or row["name"] == block2_debug_name
        or row["func_name"] == block2_func_name
    ]
    summary = {
        "sdk_root": str(sdk_root),
        "relay_json": str(args.relay_json.resolve()),
        "input": str(args.input.resolve()),
        "target": args.target,
        "block2_debug_name": block2_debug_name,
        "matching_graph_rows": matching_graph_rows,
        "final_metrics": compare_arrays(expected, out_arr),
        "block2_metrics": compare_arrays(block2_fixed, block2_replay),
    }
    (out_dir / "summary.json").write_text(json.dumps(summary, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    print(json.dumps(summary, indent=2, sort_keys=True))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
