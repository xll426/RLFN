#!/usr/bin/env python3
"""Evaluate a QAT checkpoint with the same clean/dirty metric used in training.

This script is meant for checkpoint comparison after training. It reports two
views of the same model output:

* HR view: QAT output vs validation HR, for final SR image quality.
* Teacher view: QAT output vs FP32 teacher, for quantization/backend degradation.

The metric implementation is imported from tools/evaluate_quant.py, which was
copied from the earlier RLFNx4_yint_nox255 experiments so checkpoint evaluation,
training validation, and historical mixed-precision reports use the same scoring
definition.
"""
from __future__ import annotations

import argparse
import csv
import json
import sys
from pathlib import Path

import numpy as np
import torch
import torch.nn.functional as F
from torch.utils.data import DataLoader

THIS_DIR = Path(__file__).resolve().parent
QAT_ROOT = THIS_DIR.parent
RLFN_ROOT = QAT_ROOT.parent
STD_ROOT = RLFN_ROOT / "rlfn_x4_standard"
for path in (QAT_ROOT, THIS_DIR, STD_ROOT, RLFN_ROOT):
    if str(path) not in sys.path:
        sys.path.insert(0, str(path))

from export_rlfn_qdq import load_qat_model  # noqa: E402
from evaluate_quant import QualityThresholds, evaluate_pair  # noqa: E402
from rlfn_qat_model import RLFNFeatureWrapper  # noqa: E402
from rlfn_x4.dataset import PairedX4Dataset  # noqa: E402
from rlfn_x4.metrics import psnr_y, tensor_y_to_np  # noqa: E402
from rlfn_x4.models import build_model, load_weights  # noqa: E402


DEFAULT_CHECKPOINT = Path("/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST/best.pth")
DEFAULT_TEACHER = Path("/mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth")
QUALITY_THRESHOLDS = QualityThresholds()
QUALITY_PATCH_SIZE = 32


def load_checkpoint_or_pretrained(model: torch.nn.Module, path: Path, device: torch.device) -> None:
    """Load a plain FP32 Y checkpoint or a training checkpoint with `model`."""

    checkpoint = torch.load(path, map_location=device, weights_only=False)
    if isinstance(checkpoint, dict) and "model" in checkpoint:
        model.load_state_dict(checkpoint["model"], strict=True)
    else:
        load_weights(model, "y", path, scale=4)


def load_teacher(path: Path, device: torch.device) -> RLFNFeatureWrapper:
    """Build the frozen FP32 reference used for teacher-view metrics."""

    base = build_model("y").to(device)
    load_checkpoint_or_pretrained(base, path, device)
    model = RLFNFeatureWrapper(base).to(device)
    model.eval()
    for param in model.parameters():
        param.requires_grad_(False)
    return model


def prefixed(prefix: str, metrics: dict[str, float]) -> dict[str, float]:
    """Prefix metric names so HR and teacher comparisons can share one CSV."""

    return {f"{prefix}_{key}": float(value) for key, value in metrics.items()}


def evaluate_quant_pair(reference: np.ndarray, quantized: np.ndarray, crop_border: int) -> dict[str, float]:
    """Use the same composite score as RLFNx4_yint_nox255/tools/evaluate_quant.py.

    The returned dictionary keeps evaluate_quant.py's original names, including
    `dirty_loss` and `quant_clean_score`. Training logs rename the latter to
    `clean_score`, but this standalone report preserves the original field for
    easier comparison with historical evaluate_quant reports.
    """

    metrics = evaluate_pair(
        reference,
        quantized,
        data_range=255.0,
        crop_border=crop_border,
        patch=QUALITY_PATCH_SIZE,
        thresholds=QUALITY_THRESHOLDS,
    )
    return {key: float(value) for key, value in metrics.items() if not isinstance(value, str)}


def mean_numeric(rows: list[dict[str, object]], key: str) -> float:
    values = [float(row[key]) for row in rows if key in row and row[key] != ""]
    return float(np.mean(values)) if values else 0.0


def write_csv(rows: list[dict[str, object]], path: Path) -> None:
    if not rows:
        return
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(rows[0].keys()))
        writer.writeheader()
        writer.writerows(rows)


def write_summary_markdown(summary: dict[str, object], path: Path) -> None:
    lines = [
        "# QAT Checkpoint Quality Summary",
        "",
        f"Checkpoint: `{summary['checkpoint']}`",
        f"Teacher: `{summary['teacher']}`",
        f"Images: {summary['images']}",
        "",
        "| metric | value |",
        "|---|---:|",
    ]
    for key in (
        "psnr_y",
        "teacher_l1",
        "hr_quant_clean_score",
        "hr_dirty_loss",
        "hr_psnr_db",
        "hr_rmse",
        "hr_p99_abs",
        "hr_bad_abs_gt2_rate",
        "hr_flat_std",
        "hr_flat_bad_gt1_rate",
        "hr_hfen_norm",
        "hr_patch_rmse_p95",
        "teacher_quant_clean_score",
        "teacher_dirty_loss",
        "teacher_psnr_db",
        "teacher_rmse",
        "teacher_p99_abs",
        "teacher_bad_abs_gt2_rate",
        "teacher_flat_std",
        "teacher_flat_bad_gt1_rate",
        "teacher_hfen_norm",
        "teacher_patch_rmse_p95",
        "teacher_uint8_exact_rate",
    ):
        value = summary.get(key, "")
        if isinstance(value, float):
            lines.append(f"| `{key}` | {value:.8g} |")
        else:
            lines.append(f"| `{key}` | {value} |")
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Evaluate RLFN x4 QAT checkpoint with PSNR and evaluate_quant clean/dirty score.")
    parser.add_argument("--checkpoint", type=Path, default=DEFAULT_CHECKPOINT)
    parser.add_argument("--teacher", type=Path, default=DEFAULT_TEACHER)
    parser.add_argument("--hr-dir", type=Path, default=Path("/mnt/d/molchip_SR/datasets/DF2K_valid_HR"))
    parser.add_argument("--lr-dir", type=Path, default=Path("/mnt/d/molchip_SR/datasets/DF2K_valid_LR_bicubic/X4"))
    parser.add_argument("--out-dir", type=Path, default=QAT_ROOT / "analysis/eval_qat_checkpoint")
    parser.add_argument("--max-images", type=int, default=0)
    parser.add_argument("--lr-crop-size", type=int, default=0)
    parser.add_argument("--backend-qat", action="store_true", help="Evaluate with trainable relay-first/backend forward semantics.")
    parser.add_argument("--backend-output-uint8", dest="backend_output_uint8", action="store_true", default=None)
    parser.add_argument("--no-backend-output-uint8", dest="backend_output_uint8", action="store_false")
    parser.add_argument("--device", default="cuda" if torch.cuda.is_available() else "cpu")
    return parser.parse_args()


@torch.no_grad()
def main() -> None:
    args = parse_args()
    if args.backend_output_uint8 is None:
        args.backend_output_uint8 = args.backend_qat
    device = torch.device(args.device)

    model, meta = load_qat_model(
        args.checkpoint,
        args.teacher,
        device,
        float_final_conv=None,
        quantize_mask=None,
        leaky_keep_input_scale=None,
        backend_qat=args.backend_qat,
        backend_scale_bindings=args.backend_qat,
        backend_output_uint8=args.backend_output_uint8,
    )
    teacher = load_teacher(args.teacher, device)
    dataset = PairedX4Dataset(
        args.hr_dir,
        args.lr_dir,
        "y",
        augment=False,
        max_images=args.max_images,
        lr_crop_size=args.lr_crop_size,
    )
    loader = DataLoader(dataset, batch_size=1, shuffle=False, num_workers=0)

    rows: list[dict[str, object]] = []
    for lr_y, hr_y, name in loader:
        lr_y = lr_y.to(device)
        hr_y = hr_y.to(device)
        pred = model(lr_y).clamp(0, 255)
        teacher_pred = teacher(lr_y).clamp(0, 255)

        pred_np = tensor_y_to_np(pred)
        hr_np = tensor_y_to_np(hr_y)
        teacher_np = tensor_y_to_np(teacher_pred)
        # HR quality follows normal SR validation and crops the x4 border.
        # Teacher quality measures quantization/backend degradation between two
        # model outputs with identical geometry, so no border crop is applied.
        hr_metrics = evaluate_quant_pair(hr_np, pred_np, crop_border=4)
        teacher_metrics = evaluate_quant_pair(teacher_np, pred_np, crop_border=0)
        rows.append(
            {
                "name": name[0] if isinstance(name, (list, tuple)) else str(name),
                "psnr_y": psnr_y(pred_np, hr_np, crop=4),
                "teacher_l1": float(F.l1_loss(pred, teacher_pred).item()),
                **prefixed("hr", hr_metrics),
                **prefixed("teacher", teacher_metrics),
            }
        )

    summary: dict[str, object] = {
        "checkpoint": str(args.checkpoint),
        "teacher": str(args.teacher),
        "hr_dir": str(args.hr_dir),
        "lr_dir": str(args.lr_dir),
        "images": len(rows),
        "backend_qat": bool(args.backend_qat),
        "backend_output_uint8": bool(args.backend_output_uint8),
        "checkpoint_meta": meta,
    }
    for key in (
        "psnr_y",
        "teacher_l1",
        "hr_quant_clean_score",
        "hr_dirty_loss",
        "hr_psnr_db",
        "hr_rmse",
        "hr_p99_abs",
        "hr_bad_abs_gt2_rate",
        "hr_flat_std",
        "hr_flat_bad_gt1_rate",
        "hr_hfen_norm",
        "hr_patch_rmse_p95",
        "teacher_quant_clean_score",
        "teacher_dirty_loss",
        "teacher_psnr_db",
        "teacher_rmse",
        "teacher_p99_abs",
        "teacher_bad_abs_gt2_rate",
        "teacher_flat_std",
        "teacher_flat_bad_gt1_rate",
        "teacher_hfen_norm",
        "teacher_patch_rmse_p95",
        "teacher_uint8_exact_rate",
    ):
        summary[key] = mean_numeric(rows, key)

    args.out_dir.mkdir(parents=True, exist_ok=True)
    write_csv(rows, args.out_dir / "per_image_metrics.csv")
    (args.out_dir / "summary.json").write_text(json.dumps(summary, indent=2, default=str), encoding="utf-8")
    write_summary_markdown(summary, args.out_dir / "summary.md")
    print(
        "images={images} psnr_y={psnr:.4f} hr_clean={hr_clean:.4f} hr_dirty={hr_dirty:.6f} "
        "teacher_clean={teacher_clean:.4f} teacher_dirty={teacher_dirty:.6f}".format(
            images=len(rows),
            psnr=float(summary["psnr_y"]),
            hr_clean=float(summary["hr_quant_clean_score"]),
            hr_dirty=float(summary["hr_dirty_loss"]),
            teacher_clean=float(summary["teacher_quant_clean_score"]),
            teacher_dirty=float(summary["teacher_dirty_loss"]),
        )
    )
    print(f"wrote {args.out_dir}")


if __name__ == "__main__":
    main()
