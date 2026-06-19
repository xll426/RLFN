#!/usr/bin/env python3
from __future__ import annotations

import argparse
import csv
import math
from pathlib import Path
from typing import Any

import numpy as np


def compare(reference: np.ndarray, candidate: np.ndarray) -> dict[str, Any]:
    ref = reference.astype(np.float32, copy=False)
    cand = candidate.astype(np.float32, copy=False)
    diff = cand - ref
    abs_diff = np.abs(diff)
    mismatch = reference != candidate
    return {
        "mismatch_count": int(mismatch.sum()),
        "mismatch_rate": float(mismatch.mean()),
        "max_abs": float(abs_diff.max()) if abs_diff.size else 0.0,
        "rmse": float(math.sqrt(float(np.mean(diff * diff)))) if diff.size else 0.0,
        "mean_diff": float(np.mean(diff)) if diff.size else 0.0,
    }


def read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as f:
        return list(csv.DictReader(f))


def choose_feature(
    *,
    debug_name: str,
    shape: str,
    dtype: str,
    features: list[dict[str, str]],
) -> dict[str, str] | None:
    same = [row for row in features if row["shape"] == shape and row["dtype"] == dtype]
    if not same:
        return None

    by_tensor = {row["tensor"]: row for row in same}
    for candidate in (debug_name, f"{debug_name}_"):
        if candidate in by_tensor:
            return by_tensor[candidate]

    # Graph debug names are sometimes attached to the pre-cast op span, while
    # the graph node output is the following cast. The ESA attention output is
    # the recurring case: /Mul has float output locally, /Mul_ has int8 output.
    if debug_name.endswith("/Mul"):
        candidate = f"{debug_name}_"
        if candidate in by_tensor:
            return by_tensor[candidate]

    prefix_matches = [row for row in same if row["tensor"].startswith(debug_name)]
    if len(prefix_matches) == 1:
        return prefix_matches[0]

    return None


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--debug-npz",
        type=Path,
        default=Path("run_debug_allow_mismatch/pure/tytvm_cpu_fixed_v1040/golden_run_on_cpu_debug_tensors.npz"),
    )
    parser.add_argument(
        "--debug-index",
        type=Path,
        default=Path("run_debug_allow_mismatch/pure/tytvm_cpu_fixed_v1040/golden_run_on_cpu_debug_index.csv"),
    )
    parser.add_argument(
        "--graph-nodes",
        type=Path,
        default=Path("run_debug_allow_mismatch/pure/block2_attention_context_probe/graph_nodes.csv"),
    )
    parser.add_argument("--replay-dir", type=Path, required=True)
    parser.add_argument("--out", type=Path)
    args = parser.parse_args()

    replay_dir = args.replay_dir.resolve()
    out_path = args.out or (replay_dir / "fixed_debug_vs_replay_mapped.csv")
    debug_index = read_csv(args.debug_index.resolve())
    graph_nodes = read_csv(args.graph_nodes.resolve())
    features = read_csv(replay_dir / "feature_index.csv")
    tvm_rows = [row for row in graph_nodes if row["op"] == "tvm_op"]
    debug_npz = np.load(args.debug_npz.resolve())

    rows: list[dict[str, Any]] = []
    for debug_idx, debug_row in enumerate(debug_index):
        fixed = debug_npz[debug_row["key"]]
        graph_row = tvm_rows[debug_idx] if debug_idx < len(tvm_rows) else {}
        graph_debug_name = graph_row.get("debug_name", "")
        feature_row = choose_feature(
            debug_name=graph_debug_name,
            shape=debug_row["shape"],
            dtype=debug_row["dtype"],
            features=features,
        )
        if feature_row is None:
            rows.append(
                {
                    "debug_idx": debug_idx,
                    "debug_name": debug_row["name"],
                    "graph_debug_name": graph_debug_name,
                    "shape": debug_row["shape"],
                    "dtype": debug_row["dtype"],
                    "local_tensor": "",
                    "local_file": "",
                    "mismatch_count": "",
                    "mismatch_rate": "",
                    "max_abs": "",
                    "rmse": "",
                    "mean_diff": "",
                    "note": "no shape/dtype/name match",
                }
            )
            continue
        candidate = np.load(replay_dir / feature_row["file"])
        metrics = compare(fixed, candidate)
        rows.append(
            {
                "debug_idx": debug_idx,
                "debug_name": debug_row["name"],
                "graph_debug_name": graph_debug_name,
                "shape": debug_row["shape"],
                "dtype": debug_row["dtype"],
                "local_tensor": feature_row["tensor"],
                "local_file": feature_row["file"],
                **metrics,
                "note": "",
            }
        )

    with out_path.open("w", newline="", encoding="utf-8") as f:
        fieldnames = [
            "debug_idx",
            "debug_name",
            "graph_debug_name",
            "shape",
            "dtype",
            "local_tensor",
            "local_file",
            "mismatch_count",
            "mismatch_rate",
            "max_abs",
            "rmse",
            "mean_diff",
            "note",
        ]
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)
    print(f"wrote {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
