#!/usr/bin/env python3
from __future__ import annotations

import argparse
import csv
import json
import math
import sys
from pathlib import Path
from typing import Any

import numpy as np
import torch

if __package__ in {None, ""}:
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from fixed_qat.artifact import DEFAULT_ARTIFACT_DIR, TyAssistArtifact, save_uint8_bundle, write_json
from fixed_qat.model import TrainableRelayFixedQAT

ROOT = Path(__file__).resolve().parents[1]
TOOLS_DIR = ROOT / "tools"
if str(TOOLS_DIR) not in sys.path:
    sys.path.insert(0, str(TOOLS_DIR))

from evaluate_quant import QualityThresholds, evaluate_pair  # noqa: E402

DEFAULT_MIXED_ARTIFACT_DIR = Path(
    "/mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_relay_first/analysis/ptq_artifact_replay_handoff/artifacts/"
    "mixed_p09999_conv1_b1main_b3_6_tail"
)


def parse_args() -> argparse.Namespace:
    p = argparse.ArgumentParser(description="One-image diagnostic against fixed float, pure PTQ, and mixed PTQ references.")
    p.add_argument("--artifact-dir", type=Path, default=DEFAULT_ARTIFACT_DIR, help="Pure-int PTQ artifact.")
    p.add_argument("--mixed-artifact-dir", type=Path, default=DEFAULT_MIXED_ARTIFACT_DIR)
    p.add_argument("--checkpoint", type=Path, default=None)
    p.add_argument("--quant-policy", choices=["scale_aware", "frozen"], default="scale_aware")
    p.add_argument("--out-dir", type=Path, default=Path("analysis/fixed_qat_df2k_train/fixed_ref_eval"))
    p.add_argument("--device", default="cuda" if torch.cuda.is_available() else "cpu")
    return p.parse_args()


def as_u8(x: np.ndarray) -> np.ndarray:
    return np.rint(np.asarray(x)).clip(0, 255).astype(np.uint8)


def pair_metrics(reference: np.ndarray, candidate: np.ndarray) -> dict[str, float | int | bool]:
    ref = as_u8(reference)
    cand = as_u8(candidate)
    if ref.shape != cand.shape:
        raise ValueError(f"shape mismatch: {ref.shape} vs {cand.shape}")
    diff = cand.astype(np.float32) - ref.astype(np.float32)
    abs_diff = np.abs(diff)
    mismatch = int(np.sum(ref != cand))
    return {
        "exact": mismatch == 0,
        "mismatch": mismatch,
        "numel": int(ref.size),
        "mismatch_rate": float(mismatch / ref.size) if ref.size else 0.0,
        "mae": float(np.mean(abs_diff)),
        "rmse": float(math.sqrt(float(np.mean(diff * diff)))),
        "p99_abs": float(np.percentile(abs_diff, 99.0)),
        "max_abs": float(np.max(abs_diff)),
        "uint8_exact_rate": float(np.mean(abs_diff == 0.0)),
        "uint8_within1_rate": float(np.mean(abs_diff <= 1.0)),
    }


def write_csv(rows: list[dict[str, Any]], path: Path) -> None:
    if not rows:
        return
    path.parent.mkdir(parents=True, exist_ok=True)
    keys: list[str] = []
    for row in rows:
        for key in row:
            if key not in keys:
                keys.append(key)
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=keys)
        writer.writeheader()
        writer.writerows(rows)


def write_ref_markdown(pair_rows: list[dict[str, Any]], clean_rows: list[dict[str, Any]], out_dir: Path) -> None:
    lines = [
        "# Fixed Reference Diagnostic",
        "",
        "This is a one-image diagnostic using the TyAssist artifact input. It is not the training validation set.",
        "",
        "## Pair Distances",
        "",
        "| reference | candidate | rmse | mae | p99 | max | exact_rate |",
        "|---|---|---:|---:|---:|---:|---:|",
    ]
    for row in pair_rows:
        lines.append(
            "| {reference} | {candidate} | {rmse:.6f} | {mae:.6f} | {p99_abs:.2f} | {max_abs:.2f} | {uint8_exact_rate:.6f} |".format(
                **row
            )
        )
    lines.extend(
        [
            "",
            "## Clean Eval Vs Fixed Float",
            "",
            "| candidate | decision | clean_score | dirty_loss | psnr | rmse | p99 | flat_std |",
            "|---|---|---:|---:|---:|---:|---:|---:|",
        ]
    )
    for row in clean_rows:
        lines.append(
            "| {candidate} | {decision} | {quant_clean_score:.2f} | {dirty_loss:.4f} | {psnr_db:.2f} | {rmse:.4f} | {p99_abs:.2f} | {flat_std:.3f} |".format(
                **row
            )
        )
    (out_dir / "fixed_ref_eval_summary.md").write_text("\n".join(lines) + "\n", encoding="utf-8")


def main() -> int:
    args = parse_args()
    args.out_dir.mkdir(parents=True, exist_ok=True)

    pure_artifact = TyAssistArtifact(args.artifact_dir)
    pure_artifact.validate()
    mixed_artifact = TyAssistArtifact(args.mixed_artifact_dir)
    mixed_artifact.validate()

    x_np = pure_artifact.load_input()
    pure_fixed = pure_artifact.load_fixed_output()
    mixed_fixed = mixed_artifact.load_fixed_output()
    float_ref = np.load(pure_artifact.artifact_dir / "tvm_float_out_0.npy")

    model = TrainableRelayFixedQAT.from_artifact(args.artifact_dir, quant_policy=args.quant_policy).to(args.device)
    if args.checkpoint is not None:
        model.load_trainable_checkpoint(args.checkpoint)
    model.eval()
    with torch.no_grad():
        qat_out = model(torch.from_numpy(x_np.astype(np.float32)).to(args.device), output_uint8=True).cpu().numpy()

    saved = {
        "pure_ptq": save_uint8_bundle(args.out_dir / "images", "pure_ptq_tvm_fixed", pure_fixed),
        "mixed_ptq": save_uint8_bundle(args.out_dir / "images", "mixed_ptq_tvm_fixed", mixed_fixed),
        "qat": save_uint8_bundle(args.out_dir / "images", "qat_output", qat_out),
        "fixed_float": save_uint8_bundle(args.out_dir / "images", "fixed_float_reference", float_ref),
    }

    candidates = {
        "pure_ptq": pure_fixed,
        "mixed_ptq": mixed_fixed,
        "qat": qat_out,
    }
    references = {
        "pure_ptq": pure_fixed,
        "mixed_ptq": mixed_fixed,
    }
    pair_rows: list[dict[str, Any]] = []
    for reference_name, reference in references.items():
        for candidate_name, candidate in candidates.items():
            if reference_name == candidate_name:
                continue
            pair_rows.append(
                {
                    "reference": reference_name,
                    "candidate": candidate_name,
                    **pair_metrics(reference, candidate),
                }
            )

    thresholds = QualityThresholds()
    clean_rows: list[dict[str, Any]] = []
    for candidate_name, candidate in candidates.items():
        metrics = evaluate_pair(
            float_ref,
            candidate,
            data_range=255.0,
            crop_border=0,
            patch=32,
            thresholds=thresholds,
        )
        clean_rows.append({"candidate": candidate_name, **metrics})
    clean_rows.sort(key=lambda row: float(row["dirty_loss"]))

    write_csv(pair_rows, args.out_dir / "ptq_ref_compare_summary.csv")
    write_csv(clean_rows, args.out_dir / "clean_eval_summary.csv")
    write_ref_markdown(pair_rows, clean_rows, args.out_dir)
    write_json(
        args.out_dir / "fixed_ref_eval_summary.json",
        {
            "artifact_dir": str(args.artifact_dir),
            "mixed_artifact_dir": str(args.mixed_artifact_dir),
            "checkpoint": str(args.checkpoint) if args.checkpoint else None,
            "input": str(pure_artifact.default_input_npy),
            "float_reference": str(pure_artifact.artifact_dir / "tvm_float_out_0.npy"),
            "saved": saved,
            "pair_rows": pair_rows,
            "clean_rows": clean_rows,
        },
    )

    best = clean_rows[0]
    print(
        "best_clean={candidate} decision={decision} clean_score={score:.2f} dirty_loss={dirty:.4f} "
        "psnr={psnr:.2f} rmse={rmse:.4f}".format(
            candidate=best["candidate"],
            decision=best["decision"],
            score=float(best["quant_clean_score"]),
            dirty=float(best["dirty_loss"]),
            psnr=float(best["psnr_db"]),
            rmse=float(best["rmse"]),
        )
    )
    print(f"wrote: {args.out_dir / 'fixed_ref_eval_summary.md'}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
