#!/usr/bin/env python3
from __future__ import annotations

import argparse
import csv
import json
import sys
from pathlib import Path

import numpy as np

THIS_DIR = Path(__file__).resolve().parent
if str(THIS_DIR) not in sys.path:
    sys.path.insert(0, str(THIS_DIR))

from evaluate_quant import QualityThresholds, evaluate_pair, load_array, parse_shape  # noqa: E402


DEFAULT_SHAPE = (1, 1, 640, 960)


def parse_candidate(text: str) -> tuple[str, Path]:
    if "=" not in text:
        path = Path(text)
        return path.stem, path
    name, path = text.split("=", 1)
    return name.strip(), Path(path.strip())


def compact_metrics(row: dict[str, object]) -> dict[str, object]:
    """Keep the fields that are useful for one-image decision making."""

    keep = [
        "name",
        "reference_path",
        "candidate_path",
        "decision",
        "quant_clean_score",
        "dirty_loss",
        "psnr_db",
        "snr_db",
        "rmse",
        "mae",
        "max_abs",
        "p95_abs",
        "p99_abs",
        "bad_abs_gt2_rate",
        "flat_std",
        "flat_bad_gt1_rate",
        "hfen_norm",
        "patch_rmse_p95",
        "global_ssim",
        "uint8_exact_rate",
        "uint8_within1_rate",
    ]
    return {key: row[key] for key in keep if key in row}


def write_csv(rows: list[dict[str, object]], path: Path) -> None:
    if not rows:
        return
    fieldnames: list[str] = []
    for row in rows:
        for key in row:
            if key not in fieldnames:
                fieldnames.append(key)
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)


def write_markdown(rows: list[dict[str, object]], path: Path) -> None:
    """Write a small human-readable table next to the full CSV/JSON reports."""

    lines = [
        "# Single SR Output Compare",
        "",
        "| output | decision | clean score | dirty loss | PSNR | SNR | RMSE | p99 | flat_std | bad>2 | u8 exact |",
        "|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|",
    ]
    for row in rows:
        lines.append(
            "| {name} | {decision} | {clean:.4f} | {dirty:.6f} | {psnr:.4f} | {snr:.4f} | {rmse:.6f} | {p99:.4f} | {flat:.6f} | {bad2:.4%} | {exact:.4%} |".format(
                name=row["name"],
                decision=row["decision"],
                clean=float(row["quant_clean_score"]),
                dirty=float(row["dirty_loss"]),
                psnr=float(row["psnr_db"]),
                snr=float(row["snr_db"]),
                rmse=float(row["rmse"]),
                p99=float(row["p99_abs"]),
                flat=float(row["flat_std"]),
                bad2=float(row["bad_abs_gt2_rate"]),
                exact=float(row["uint8_exact_rate"]),
            )
        )
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Compare one or more SR Y outputs against one FP/reference SR output.")
    parser.add_argument("--reference", type=Path, required=True, help="FP/reference SR output .bin/.npy/.txt.")
    parser.add_argument("--candidate", action="append", required=True, help="Candidate output, either name=path or path. Repeatable.")
    parser.add_argument("--reference-dtype", default="uint8")
    parser.add_argument("--candidate-dtype", default="uint8")
    parser.add_argument("--shape", type=parse_shape, default=DEFAULT_SHAPE)
    parser.add_argument("--data-range", type=float, default=255.0)
    parser.add_argument("--crop-border", type=int, default=0)
    parser.add_argument("--patch", type=int, default=32)
    parser.add_argument("--out-dir", type=Path, required=True)
    parser.add_argument("--prefix", default="single_sr_compare")
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    thresholds = QualityThresholds()
    # This script is intentionally offline-only. It still uses the historical
    # clean_score/dirty_loss evaluator because single-image artifact review is
    # exactly where that composite diagnostic is useful. The training script no
    # longer logs or optimizes these fields.
    reference = load_array(args.reference, args.reference_dtype, args.shape)
    rows: list[dict[str, object]] = []
    for name, path in [parse_candidate(item) for item in args.candidate]:
        candidate = load_array(path, args.candidate_dtype, args.shape)
        metrics = evaluate_pair(
            reference,
            candidate,
            data_range=args.data_range,
            crop_border=args.crop_border,
            patch=args.patch,
            thresholds=thresholds,
        )
        rows.append(
            {
                "name": name,
                "reference_path": str(args.reference),
                "candidate_path": str(path),
                **metrics,
            }
        )
    # Lower dirty_loss is the same ordering as higher clean_score, but sorting
    # by the loss term keeps the worst artifact contributors easier to inspect
    # in the full JSON/CSV output.
    rows.sort(key=lambda row: float(row["dirty_loss"]))
    args.out_dir.mkdir(parents=True, exist_ok=True)
    write_csv(rows, args.out_dir / f"{args.prefix}.csv")
    write_markdown(rows, args.out_dir / f"{args.prefix}.md")
    (args.out_dir / f"{args.prefix}.json").write_text(json.dumps(rows, indent=2, ensure_ascii=False), encoding="utf-8")
    compact = [compact_metrics(row) for row in rows]
    (args.out_dir / f"{args.prefix}_compact.json").write_text(json.dumps(compact, indent=2, ensure_ascii=False), encoding="utf-8")
    for row in compact:
        print(
            "{name}: decision={decision} clean={quant_clean_score:.4f} dirty={dirty_loss:.6f} psnr={psnr_db:.4f} rmse={rmse:.6f} p99={p99_abs:.4f}".format(
                **row
            )
        )


if __name__ == "__main__":
    main()
