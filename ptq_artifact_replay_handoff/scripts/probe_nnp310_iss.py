#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
import os
from pathlib import Path

import numpy as np

from probe_nnp310_build_link import install_deepeye_package_stub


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


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--sdk-root",
        type=Path,
        default=Path("/nfs/opt/intellif/sdk/TyTVM_nnp3xx_v1.0.40"),
    )
    parser.add_argument(
        "--artifact-dir",
        type=Path,
        default=Path("run_debug_allow_mismatch/pure/nnp310_link_probe_v1040_inputonly_vumultiply_patched_np126"),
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
        "--work-dir",
        type=Path,
        default=Path("run_debug_allow_mismatch/pure/nnp310_iss_v1040_inputonly_vumultiply_patched_np126"),
    )
    parser.add_argument("--case-name", default="pure_int_v1040_vumultiply_patched")
    parser.add_argument("--target", default="nnp310")
    parser.add_argument(
        "--input-view-dtype",
        choices=["native", "int8"],
        default="native",
        help="Optionally reinterpret input bytes before passing them to ISS.",
    )
    args = parser.parse_args()

    sdk_root = args.sdk_root.resolve()
    artifact_dir = args.artifact_dir.resolve()
    work_dir = args.work_dir.resolve()
    input_path = args.input.resolve()
    expected_path = args.expected.resolve()
    work_dir.mkdir(parents=True, exist_ok=True)

    os.environ.setdefault("NNP", args.target)
    os.environ["PATH"] = str(sdk_root / "tytvm_build" / "bin") + os.pathsep + os.environ.get("PATH", "")
    install_deepeye_package_stub(sdk_root)

    from deepeye.iss_nnp3xx.iss import run_iss_wrapper

    x = np.load(input_path)
    if args.input_view_dtype == "int8":
        x = x.copy()
        x.dtype = "int8"
    expected = np.load(expected_path)
    out_shape = [tuple(expected.shape)]

    print(f"sdk_root={sdk_root}")
    print(f"artifact_dir={artifact_dir}")
    print(f"work_dir={work_dir}")
    print(
        f"input={input_path} shape={x.shape} dtype={x.dtype} "
        f"input_view_dtype={args.input_view_dtype}"
    )
    print(f"expected={expected_path} shape={expected.shape} dtype={expected.dtype}")

    out_list = run_iss_wrapper(
        [x],
        out_shape,
        out_dir=str(artifact_dir),
        work_dir=str(work_dir),
        case_name=args.case_name,
        target=args.target,
    )
    if not out_list:
        raise RuntimeError("ISS returned no outputs")

    actual = np.asarray(out_list[0]).reshape(expected.shape)
    if expected.dtype == np.uint8:
        actual = actual.astype(np.uint8, copy=False)

    out_path = work_dir / "iss_output_0.npy"
    np.save(out_path, actual)
    metrics = compare_arrays(actual, expected)
    metrics.update(
        {
            "artifact_dir": str(artifact_dir),
            "work_dir": str(work_dir),
            "input": str(input_path),
            "expected": str(expected_path),
            "output": str(out_path),
            "target": args.target,
            "input_view_dtype": args.input_view_dtype,
        }
    )
    metrics_path = work_dir / "iss_compare_metrics.json"
    metrics_path.write_text(json.dumps(metrics, indent=2, sort_keys=True) + "\n")
    print(json.dumps(metrics, indent=2, sort_keys=True))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
