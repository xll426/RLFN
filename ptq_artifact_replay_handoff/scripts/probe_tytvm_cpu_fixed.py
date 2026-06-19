#!/usr/bin/env python3
from __future__ import annotations

import argparse
import csv
import json
import os
import sys
import types
from pathlib import Path

import numpy as np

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


def compare_arrays(actual: np.ndarray, expected: np.ndarray) -> dict:
    actual_i = actual.astype(np.int32, copy=False)
    expected_i = expected.astype(np.int32, copy=False)
    diff = actual_i - expected_i
    mismatch = diff != 0
    return {
        "shape": list(actual.shape),
        "dtype": str(actual.dtype),
        "expected_dtype": str(expected.dtype),
        "mismatch_count": int(mismatch.sum()),
        "total_count": int(diff.size),
        "mismatch_rate": float(mismatch.mean()),
        "max_abs": int(np.max(np.abs(diff))) if diff.size else 0,
        "mean_abs": float(np.mean(np.abs(diff))) if diff.size else 0.0,
        "rmse": float(np.sqrt(np.mean(diff.astype(np.float64) ** 2))) if diff.size else 0.0,
        "p99_abs": float(np.percentile(np.abs(diff), 99)) if diff.size else 0.0,
    }


def save_result(out_dir: Path, name: str, output: np.ndarray, expected: np.ndarray) -> dict:
    out_path = out_dir / f"{name}_output_0.npy"
    np.save(out_path, output)
    metrics = compare_arrays(output, expected)
    metrics["output"] = str(out_path)
    metrics_path = out_dir / f"{name}_compare_metrics.json"
    metrics_path.write_text(json.dumps(metrics, indent=2, sort_keys=True) + "\n")
    return metrics


def save_debug_tensors(out_dir: Path, prefix: str, debug_tensors) -> None:
    rows = []
    arrays = {}
    if hasattr(debug_tensors, "items"):
        iterator = list(debug_tensors.items())
    else:
        iterator = list(enumerate(debug_tensors))

    for idx, (key, value) in enumerate(iterator):
        arr = value.asnumpy() if hasattr(value, "asnumpy") else np.asarray(value)
        safe_key = "".join(c if c.isalnum() or c in "._-" else "_" for c in str(key))
        npz_key = f"{idx:03d}_{safe_key}"
        arrays[npz_key] = arr
        rows.append(
            {
                "idx": idx,
                "key": npz_key,
                "name": str(key),
                "shape": "x".join(str(v) for v in arr.shape),
                "dtype": str(arr.dtype),
                "min": float(np.min(arr)) if arr.size else 0.0,
                "max": float(np.max(arr)) if arr.size else 0.0,
                "mean": float(np.mean(arr)) if arr.size else 0.0,
                "std": float(np.std(arr)) if arr.size else 0.0,
            }
        )

    if arrays:
        np.savez_compressed(out_dir / f"{prefix}_debug_tensors.npz", **arrays)
        with (out_dir / f"{prefix}_debug_index.csv").open("w", newline="") as f:
            writer = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
            writer.writeheader()
            writer.writerows(rows)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--sdk-root",
        type=Path,
        default=Path("/nfs/opt/intellif/sdk/TyTVM_nnp3xx_v1.0.40"),
    )
    parser.add_argument(
        "--relay-json",
        type=Path,
        default=Path("artifacts/pure_int_percentile_0p9999/quantized.json"),
    )
    parser.add_argument(
        "--input",
        type=Path,
        default=Path("artifacts/pure_int_percentile_0p9999/0_input_uint8_1x1x160x240.npy"),
    )
    parser.add_argument(
        "--expected",
        type=Path,
        default=Path("artifacts/pure_int_percentile_0p9999/tvm_fixed_out_0.npy"),
    )
    parser.add_argument(
        "--out-dir",
        type=Path,
        default=Path("run_debug_allow_mismatch/pure/tytvm_cpu_fixed_v1040"),
    )
    parser.add_argument("--target", default="nnp310")
    args = parser.parse_args()

    sdk_root = args.sdk_root.resolve()
    relay_json = args.relay_json.resolve()
    input_path = args.input.resolve()
    expected_path = args.expected.resolve()
    out_dir = args.out_dir.resolve()
    out_dir.mkdir(parents=True, exist_ok=True)

    os.environ.setdefault("NNP", args.target)
    os.environ["PATH"] = str(sdk_root / "tytvm_build" / "bin") + os.pathsep + os.environ.get("PATH", "")
    install_deepeye_package_stub(sdk_root)
    patch_relay_target_update()

    func = load_relay_func(relay_json)
    x = np.load(input_path)
    expected = np.load(expected_path)

    print(f"sdk_root={sdk_root}")
    print(f"relay_json={relay_json}")
    print(f"input={input_path} shape={x.shape} dtype={x.dtype}")
    print(f"expected={expected_path} shape={expected.shape} dtype={expected.dtype}")
    print(f"out_dir={out_dir}")
    print(f"target={args.target}")

    results = {}

    try:
        from deepeye.run import eval_relay

        eval_out = eval_relay(func, {}, {"input": x}, nnp_dev=args.target, ret_list=True)
        eval_arr = np.asarray(eval_out[0])
        if eval_arr.dtype != expected.dtype:
            eval_arr = np.clip(np.rint(eval_arr), 0, 255).astype(expected.dtype)
        results["eval_relay"] = save_result(out_dir, "eval_relay", eval_arr, expected)
    except Exception as exc:  # Keep probing the golden path even if this helper is stale.
        results["eval_relay_error"] = repr(exc)

    sys.modules.setdefault("mxnet", types.ModuleType("mxnet"))
    testing_pkg = types.ModuleType("deepeye.testing")
    testing_util = types.ModuleType("deepeye.testing.util")
    testing_util.AutoLFS = object
    sys.modules.setdefault("deepeye.testing", testing_pkg)
    sys.modules.setdefault("deepeye.testing.util", testing_util)
    from deepeye.golden import run_on_cpu

    cpu_outs, cpu_debugs = run_on_cpu(func, {}, [[x]], 1, sim_target=args.target)
    cpu_arr = cpu_outs[0].asnumpy()
    if cpu_arr.dtype != expected.dtype:
        cpu_arr = np.clip(np.rint(cpu_arr), 0, 255).astype(expected.dtype)
    results["golden_run_on_cpu"] = save_result(out_dir, "golden_run_on_cpu", cpu_arr, expected)
    save_debug_tensors(out_dir, "golden_run_on_cpu", cpu_debugs[0])

    summary = {
        "sdk_root": str(sdk_root),
        "relay_json": str(relay_json),
        "input": str(input_path),
        "expected": str(expected_path),
        "target": args.target,
        "results": results,
    }
    (out_dir / "summary.json").write_text(json.dumps(summary, indent=2, sort_keys=True) + "\n")
    print(json.dumps(summary, indent=2, sort_keys=True))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
