#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
import math
from pathlib import Path

import numpy as np
import torch
from torch.utils.data import DataLoader

if __package__ in {None, ""}:
    import sys

    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from fixed_qat.artifact import DEFAULT_ARTIFACT_DIR, write_json
from fixed_qat.dataset import NpyPairDataset
from fixed_qat.fp_teacher import load_fp_y_teacher
from fixed_qat.model import TrainableRelayFixedQAT


def parse_args() -> argparse.Namespace:
    p = argparse.ArgumentParser(description="Evaluate fixed_qat checkpoint on prepared Y-domain .npy pairs.")
    p.add_argument("--artifact-dir", type=Path, default=DEFAULT_ARTIFACT_DIR)
    p.add_argument("--input-dir", type=Path, required=True)
    p.add_argument("--target-dir", type=Path, required=True)
    p.add_argument("--checkpoint", type=Path, default=None)
    p.add_argument("--teacher-checkpoint", type=Path, default=None, help="Optional FP32 Y teacher for validation drift metrics.")
    p.add_argument("--out-json", type=Path, default=Path("outputs/fixed_qat_eval/val_report.json"))
    p.add_argument("--quant-policy", choices=["scale_aware", "frozen"], default="scale_aware")
    p.add_argument("--batch-size", type=int, default=1)
    p.add_argument("--max-samples", type=int, default=0)
    p.add_argument("--device", default="cuda" if torch.cuda.is_available() else "cpu")
    return p.parse_args()


def load_fp_teacher(checkpoint: Path, device: torch.device) -> torch.nn.Module:
    return load_fp_y_teacher(checkpoint, device)


def batch_quality(reference: torch.Tensor, candidate: torch.Tensor) -> dict[str, float]:
    diff = candidate.to(torch.float32) - reference.to(device=candidate.device, dtype=torch.float32)
    abs_diff = diff.abs()
    mse = float((diff * diff).mean().detach().cpu())
    rmse = math.sqrt(mse)
    flat = abs_diff.flatten()
    p99 = float(torch.quantile(flat, 0.99).detach().cpu()) if flat.numel() else 0.0
    u8_abs = (candidate.round().clamp(0, 255).to(torch.int16) - reference.round().clamp(0, 255).to(torch.int16)).abs()
    return {
        "mae": float(abs_diff.mean().detach().cpu()),
        "rmse": rmse,
        "psnr_y": 20.0 * math.log10(255.0 / rmse) if rmse > 0 else float("inf"),
        "max_abs": float(abs_diff.max().detach().cpu()) if abs_diff.numel() else 0.0,
        "p99_abs": p99,
        "bad_abs_gt2_rate": float((abs_diff > 2.0).float().mean().detach().cpu()),
        "uint8_exact_rate": float((u8_abs == 0).float().mean().detach().cpu()),
        "uint8_within1_rate": float((u8_abs <= 1).float().mean().detach().cpu()),
    }


def mean_rows(rows: list[dict[str, float]], prefix: str) -> dict[str, float]:
    if not rows:
        return {}
    keys = sorted(rows[0])
    return {f"{prefix}_{key}": float(np.mean([row[key] for row in rows])) for key in keys}


def main() -> int:
    args = parse_args()
    device = torch.device(args.device)
    dataset = NpyPairDataset(args.input_dir, args.target_dir)
    loader = DataLoader(dataset, batch_size=args.batch_size, shuffle=False)
    model = TrainableRelayFixedQAT.from_artifact(args.artifact_dir, quant_policy=args.quant_policy).to(device)
    if args.checkpoint is not None:
        model.load_trainable_checkpoint(args.checkpoint)
    model.eval()
    teacher = load_fp_teacher(args.teacher_checkpoint, device) if args.teacher_checkpoint is not None else None

    total = 0
    sample_count = 0
    sum_abs = 0.0
    sum_sq = 0.0
    exact = 0
    within1 = 0
    max_abs = 0.0
    hr_rows: list[dict[str, float]] = []
    teacher_rows: list[dict[str, float]] = []
    with torch.no_grad():
        for batch_index, (x, target) in enumerate(loader):
            if args.max_samples > 0 and sample_count >= args.max_samples:
                break
            x = x.to(device)
            target = target.to(device)
            pred = model(x, output_uint8=True).float()
            diff = pred - target.float()
            abs_diff = diff.abs()
            hr_rows.append(batch_quality(target.float(), pred))
            if teacher is not None:
                teacher_pred = teacher(x).clamp(0.0, 255.0)
                teacher_rows.append(batch_quality(teacher_pred, pred))
            total += int(diff.numel())
            sum_abs += float(abs_diff.sum().detach().cpu())
            sum_sq += float((diff * diff).sum().detach().cpu())
            max_abs = max(max_abs, float(abs_diff.max().detach().cpu()))
            exact += int((abs_diff == 0).sum().detach().cpu())
            within1 += int((abs_diff <= 1).sum().detach().cpu())
            sample_count += int(diff.shape[0])
            if args.max_samples > 0 and sample_count >= args.max_samples:
                break

    rmse = math.sqrt(sum_sq / total) if total else 0.0
    report = {
        "artifact_dir": str(args.artifact_dir),
        "checkpoint": str(args.checkpoint) if args.checkpoint else None,
        "input_dir": str(args.input_dir),
        "target_dir": str(args.target_dir),
        "num_samples": sample_count,
        "num_values": total,
        "mae": sum_abs / total if total else 0.0,
        "rmse": rmse,
        "psnr_y": 20.0 * math.log10(255.0 / rmse) if rmse > 0 else float("inf"),
        "max_abs": max_abs,
        "uint8_exact_rate": exact / total if total else 0.0,
        "uint8_within1_rate": within1 / total if total else 0.0,
    }
    report.update(mean_rows(hr_rows, "hr"))
    report.update(mean_rows(teacher_rows, "teacher"))
    write_json(args.out_json, report)
    print(json.dumps(report, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
