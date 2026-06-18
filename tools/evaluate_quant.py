#!/usr/bin/env python3
"""Evaluate whether an INT8 SR output is visually "dirty" versus float output.

This script is intentionally focused on RLFN x4 Y-only quantization:

* The primary comparison is INT8/board/fixed Y output vs TVM float Y output.
* It accepts raw `.bin`, `.npy`, and text dumps from tyassist.
* The composite score is tied to MSE/SNR, but adds flat-region, tail-error,
  high-frequency, and patch-worst metrics because SR quantization artifacts are
  often visible as local dirty speckles even when cosine is high.

Default raw bin layout is [1, 1, 640, 960] uint8, matching this project.
"""

from __future__ import annotations

import argparse
import csv
import json
import math
from dataclasses import dataclass
from pathlib import Path
from typing import Any

import numpy as np


DEFAULT_ROOT = Path(__file__).resolve().parents[1]
DEFAULT_SHAPE = (1, 1, 640, 960)
EPS = 1.0e-12


@dataclass(frozen=True)
class QualityThresholds:
    """Engineering thresholds for INT8 vs FP32 Y-domain SR comparison."""

    clean_psnr: float = 43.0
    clean_rmse: float = 1.8
    clean_p99_abs: float = 5.0
    clean_flat_std: float = 1.5
    clean_bad2_rate: float = 0.08
    usable_psnr: float = 40.0
    usable_rmse: float = 2.5
    usable_p99_abs: float = 8.0
    usable_flat_std: float = 2.0
    usable_bad2_rate: float = 0.25


def parse_shape(text: str | None) -> tuple[int, ...] | None:
    if not text:
        return None
    return tuple(int(part.strip()) for part in text.replace("x", ",").split(",") if part.strip())


def load_array(path: Path, dtype: str, shape: tuple[int, ...] | None) -> np.ndarray:
    """Load a tyassist dump.

    `.bin` has no metadata, so dtype and shape must come from arguments. If the
    shape is omitted and the element count equals this project's output size,
    the RLFN default [1, 1, 640, 960] is used.
    """

    if not path.exists():
        raise FileNotFoundError(path)

    suffix = path.suffix.lower()
    if suffix == ".npy":
        arr = np.load(path)
    elif suffix == ".bin":
        arr = np.fromfile(path, dtype=np.dtype(dtype))
        target_shape = shape
        if target_shape is None and arr.size == int(np.prod(DEFAULT_SHAPE)):
            target_shape = DEFAULT_SHAPE
        if target_shape is not None:
            expected = int(np.prod(target_shape))
            if arr.size != expected:
                raise ValueError(f"{path} has {arr.size} elements, expected {expected} for shape {target_shape}")
            arr = arr.reshape(target_shape)
    else:
        arr = np.loadtxt(path)
        if shape is not None and arr.size == int(np.prod(shape)):
            arr = arr.reshape(shape)

    return as_nchw_y(arr)


def as_nchw_y(x: np.ndarray) -> np.ndarray:
    """Normalize image-like arrays to NCHW for mask and gradient code."""

    arr = np.asarray(x, dtype=np.float32)
    if arr.ndim == 4:
        return arr
    if arr.ndim == 3:
        return arr.reshape(1, *arr.shape)
    if arr.ndim == 2:
        return arr.reshape(1, 1, *arr.shape)
    return arr.reshape(1, 1, 1, -1)


def crop_like(a: np.ndarray, b: np.ndarray, crop_border: int) -> tuple[np.ndarray, np.ndarray]:
    """Crop two NCHW tensors to common shape and optional SR border."""

    aa = as_nchw_y(a)
    bb = as_nchw_y(b)
    slices = tuple(slice(0, min(aa.shape[i], bb.shape[i])) for i in range(4))
    aa = aa[slices]
    bb = bb[slices]
    if crop_border > 0 and aa.shape[-2] > 2 * crop_border and aa.shape[-1] > 2 * crop_border:
        aa = aa[..., crop_border:-crop_border, crop_border:-crop_border]
        bb = bb[..., crop_border:-crop_border, crop_border:-crop_border]
    return aa.astype(np.float32), bb.astype(np.float32)


def safe_db(power_num: float, power_den: float, max_when_zero: float = 99.0) -> float:
    if power_den <= EPS:
        return max_when_zero
    return float(10.0 * math.log10(max(power_num, EPS) / power_den))


def cosine_similarity(a: np.ndarray, b: np.ndarray) -> float:
    aa = a.reshape(-1).astype(np.float64)
    bb = b.reshape(-1).astype(np.float64)
    denom = float(np.linalg.norm(aa) * np.linalg.norm(bb))
    if denom <= EPS:
        return 1.0 if float(np.linalg.norm(aa - bb)) <= EPS else 0.0
    return float(np.dot(aa, bb) / denom)


def global_ssim(a: np.ndarray, b: np.ndarray, data_range: float) -> float:
    """Global SSIM without external dependencies.

    This is not a replacement for windowed SR benchmark SSIM, but it is stable
    for ranking quantization damage against the same float output.
    """

    aa = a.reshape(-1).astype(np.float64)
    bb = b.reshape(-1).astype(np.float64)
    c1 = (0.01 * data_range) ** 2
    c2 = (0.03 * data_range) ** 2
    mu_a = float(aa.mean())
    mu_b = float(bb.mean())
    var_a = float(aa.var())
    var_b = float(bb.var())
    cov = float(((aa - mu_a) * (bb - mu_b)).mean())
    return float(((2.0 * mu_a * mu_b + c1) * (2.0 * cov + c2)) / ((mu_a**2 + mu_b**2 + c1) * (var_a + var_b + c2)))


def sobel_magnitude(x: np.ndarray) -> np.ndarray:
    """Sobel edge magnitude for Y images, implemented with slicing only."""

    y = as_nchw_y(x)
    p = np.pad(y, ((0, 0), (0, 0), (1, 1), (1, 1)), mode="edge")
    gx = (
        -p[..., :-2, :-2]
        - 2.0 * p[..., 1:-1, :-2]
        - p[..., 2:, :-2]
        + p[..., :-2, 2:]
        + 2.0 * p[..., 1:-1, 2:]
        + p[..., 2:, 2:]
    )
    gy = (
        -p[..., :-2, :-2]
        - 2.0 * p[..., :-2, 1:-1]
        - p[..., :-2, 2:]
        + p[..., 2:, :-2]
        + 2.0 * p[..., 2:, 1:-1]
        + p[..., 2:, 2:]
    )
    return np.sqrt(gx * gx + gy * gy).astype(np.float32)


def laplacian(x: np.ndarray) -> np.ndarray:
    y = as_nchw_y(x)
    p = np.pad(y, ((0, 0), (0, 0), (1, 1), (1, 1)), mode="edge")
    return (4.0 * p[..., 1:-1, 1:-1] - p[..., :-2, 1:-1] - p[..., 2:, 1:-1] - p[..., 1:-1, :-2] - p[..., 1:-1, 2:]).astype(np.float32)


def masked_stats(values: np.ndarray, mask: np.ndarray, prefix: str) -> dict[str, float]:
    selected = values[mask] if np.any(mask) else values.reshape(-1)
    return {
        f"{prefix}_mae": float(np.mean(np.abs(selected))),
        f"{prefix}_rmse": float(math.sqrt(float(np.mean(selected * selected)))),
        f"{prefix}_std": float(np.std(selected)),
        f"{prefix}_p95_abs": float(np.percentile(np.abs(selected), 95.0)),
        f"{prefix}_p99_abs": float(np.percentile(np.abs(selected), 99.0)),
        f"{prefix}_bad_gt1_rate": float(np.mean(np.abs(selected) > 1.0)),
        f"{prefix}_bad_gt2_rate": float(np.mean(np.abs(selected) > 2.0)),
    }


def patch_values(x: np.ndarray, patch: int, reducer: str) -> np.ndarray:
    """Return per-patch RMSE/MAE-like values for worst-local-error detection."""

    y = as_nchw_y(x)
    h = (y.shape[-2] // patch) * patch
    w = (y.shape[-1] // patch) * patch
    if h == 0 or w == 0:
        flat = y.reshape(-1)
        if reducer == "rmse":
            return np.array([math.sqrt(float(np.mean(flat * flat)))], dtype=np.float32)
        return np.array([float(np.mean(np.abs(flat)))], dtype=np.float32)
    z = y[..., :h, :w].reshape(y.shape[0], y.shape[1], h // patch, patch, w // patch, patch)
    if reducer == "rmse":
        vals = np.sqrt(np.mean(z * z, axis=(3, 5)))
    else:
        vals = np.mean(np.abs(z), axis=(3, 5))
    return vals.reshape(-1).astype(np.float32)


def quant_clean_decision(m: dict[str, float], thresholds: QualityThresholds) -> str:
    clean = (
        m["psnr_db"] >= thresholds.clean_psnr
        and m["rmse"] <= thresholds.clean_rmse
        and m["p99_abs"] <= thresholds.clean_p99_abs
        and m["flat_std"] <= thresholds.clean_flat_std
        and m["bad_abs_gt2_rate"] <= thresholds.clean_bad2_rate
    )
    if clean:
        return "clean"
    usable = (
        m["psnr_db"] >= thresholds.usable_psnr
        and m["rmse"] <= thresholds.usable_rmse
        and m["p99_abs"] <= thresholds.usable_p99_abs
        and m["flat_std"] <= thresholds.usable_flat_std
        and m["bad_abs_gt2_rate"] <= thresholds.usable_bad2_rate
    )
    return "usable" if usable else "dirty"


def evaluate_pair(
    reference: np.ndarray,
    quantized: np.ndarray,
    *,
    data_range: float,
    crop_border: int,
    patch: int,
    thresholds: QualityThresholds,
) -> dict[str, float | str]:
    """Compute scalar fidelity and dirty-artifact metrics.

    The composite dirty loss deliberately keeps RMSE as the largest term so a
    method with worse MSE/SNR normally cannot rank better unless its error is
    substantially less dirty in flat/tail/high-frequency regions.
    """

    ref, q = crop_like(reference, quantized, crop_border)
    diff = q - ref
    abs_diff = np.abs(diff)
    mse = float(np.mean(diff * diff))
    rmse = float(math.sqrt(mse))
    mae = float(np.mean(abs_diff))
    ref_power = float(np.mean(ref.astype(np.float64) * ref.astype(np.float64)))
    psnr = 99.0 if mse <= EPS else float(20.0 * math.log10(data_range / max(rmse, EPS)))
    snr = safe_db(ref_power, mse)

    ref_grad = sobel_magnitude(ref)
    q_grad = sobel_magnitude(q)
    grad_diff = q_grad - ref_grad
    flat_thr = float(np.percentile(ref_grad, 50.0))
    edge_thr = float(np.percentile(ref_grad, 75.0))
    flat_mask = ref_grad <= flat_thr
    edge_mask = ref_grad >= edge_thr
    texture_mask = np.logical_and(ref_grad > flat_thr, ref_grad < edge_thr)

    lap_diff = laplacian(diff)
    lap_ref = laplacian(ref)
    hf_mse = float(np.mean(lap_diff * lap_diff))
    hfen_rmse = float(math.sqrt(hf_mse))
    hfen_norm = float(hfen_rmse / max(math.sqrt(float(np.mean(lap_ref * lap_ref))), EPS))
    hf_error_ratio = float(hf_mse / max(mse, EPS))
    grad_rmse = float(math.sqrt(float(np.mean(grad_diff * grad_diff))))

    patch_rmse = patch_values(diff, patch, "rmse")
    patch_mae = patch_values(diff, patch, "mae")

    u8_ref = np.clip(np.rint(ref), 0, 255).astype(np.int16)
    u8_q = np.clip(np.rint(q), 0, 255).astype(np.int16)
    u8_abs = np.abs(u8_q - u8_ref).astype(np.float32)

    metrics: dict[str, float | str] = {
        "mse": mse,
        "rmse": rmse,
        "mae": mae,
        "psnr_db": psnr,
        "snr_db": snr,
        "cosine_similarity": cosine_similarity(ref, q),
        "global_ssim": global_ssim(ref, q, data_range),
        "mean_signed_error": float(np.mean(diff)),
        "abs_mean_signed_error": float(abs(float(np.mean(diff)))),
        "max_abs": float(np.max(abs_diff)),
        "p50_abs": float(np.percentile(abs_diff, 50.0)),
        "p90_abs": float(np.percentile(abs_diff, 90.0)),
        "p95_abs": float(np.percentile(abs_diff, 95.0)),
        "p99_abs": float(np.percentile(abs_diff, 99.0)),
        "p999_abs": float(np.percentile(abs_diff, 99.9)),
        "bad_abs_gt0p5_rate": float(np.mean(abs_diff > 0.5)),
        "bad_abs_gt1_rate": float(np.mean(abs_diff > 1.0)),
        "bad_abs_gt2_rate": float(np.mean(abs_diff > 2.0)),
        "bad_abs_gt4_rate": float(np.mean(abs_diff > 4.0)),
        "bad_abs_gt8_rate": float(np.mean(abs_diff > 8.0)),
        "uint8_exact_rate": float(np.mean(u8_abs == 0.0)),
        "uint8_within1_rate": float(np.mean(u8_abs <= 1.0)),
        "uint8_bad_gt2_rate": float(np.mean(u8_abs > 2.0)),
        "flat_gradient_threshold": flat_thr,
        "edge_gradient_threshold": edge_thr,
        "hfen_rmse": hfen_rmse,
        "hfen_norm": hfen_norm,
        "hf_error_ratio": hf_error_ratio,
        "gradient_rmse": grad_rmse,
        "patch_size": float(patch),
        "patch_rmse_p95": float(np.percentile(patch_rmse, 95.0)),
        "patch_rmse_max": float(np.max(patch_rmse)),
        "patch_mae_p95": float(np.percentile(patch_mae, 95.0)),
        "patch_mae_max": float(np.max(patch_mae)),
        "numel": float(ref.size),
    }
    metrics.update(masked_stats(diff, flat_mask, "flat"))
    metrics.update(masked_stats(diff, texture_mask, "texture"))
    metrics.update(masked_stats(diff, edge_mask, "edge"))

    # Normalized loss terms. The denominators are engineering acceptance lines
    # for Y-domain INT8-vs-FP32 SR, not universal IQA constants.
    rmse_loss = rmse / thresholds.usable_rmse
    p99_loss = float(metrics["p99_abs"]) / thresholds.usable_p99_abs
    p999_loss = float(metrics["p999_abs"]) / 12.0
    bad2_loss = float(metrics["bad_abs_gt2_rate"]) / thresholds.clean_bad2_rate
    flat_std_loss = float(metrics["flat_std"]) / thresholds.usable_flat_std
    flat_bad1_loss = float(metrics["flat_bad_gt1_rate"]) / 0.12
    hfen_loss = hfen_norm / 0.20
    patch_loss = float(metrics["patch_rmse_p95"]) / 3.5
    bias_loss = float(metrics["abs_mean_signed_error"]) / 1.0

    dirty_loss = (
        0.24 * rmse_loss
        + 0.13 * p99_loss
        + 0.06 * p999_loss
        + 0.15 * bad2_loss
        + 0.14 * flat_std_loss
        + 0.12 * flat_bad1_loss
        + 0.08 * hfen_loss
        + 0.05 * patch_loss
        + 0.03 * bias_loss
    )
    # Map the unbounded dirty loss to a 0-100 score. The exponential keeps the
    # ranking unchanged while making "clean" results land in a readable range.
    clean_score = 100.0 * math.exp(-0.25 * dirty_loss)
    metrics.update(
        {
            "dirty_loss": float(dirty_loss),
            "quant_clean_score": float(clean_score),
            "rmse_loss_term": float(rmse_loss),
            "p99_loss_term": float(p99_loss),
            "bad2_loss_term": float(bad2_loss),
            "flat_std_loss_term": float(flat_std_loss),
            "flat_bad1_loss_term": float(flat_bad1_loss),
            "hfen_loss_term": float(hfen_loss),
        }
    )
    metrics["decision"] = quant_clean_decision(metrics, thresholds)
    return metrics


def discover_result_dirs(root: Path) -> list[Path]:
    return sorted(path for path in root.glob("outputs*/nnp310/result") if path.is_dir())


def experiment_name_from_result_dir(path: Path) -> str:
    try:
        return path.parents[1].name
    except IndexError:
        return path.name


def evaluate_result_dir(result_dir: Path, args: argparse.Namespace, thresholds: QualityThresholds) -> dict[str, Any] | None:
    ref_path = result_dir / args.float_name
    quant_path = result_dir / args.quant_name
    if not ref_path.exists() or not quant_path.exists():
        return None
    ref = load_array(ref_path, args.dtype, args.shape)
    quant = load_array(quant_path, args.dtype, args.shape)
    row = evaluate_pair(ref, quant, data_range=args.data_range, crop_border=args.crop_border, patch=args.patch, thresholds=thresholds)
    return {
        "experiment": experiment_name_from_result_dir(result_dir),
        "result_dir": str(result_dir),
        "reference_path": str(ref_path),
        "quant_path": str(quant_path),
        **row,
    }


def rankdata(values: list[float], reverse: bool = False) -> list[float]:
    """Average ranks for Spearman correlation, without scipy."""

    order = sorted(range(len(values)), key=lambda i: values[i], reverse=reverse)
    ranks = [0.0] * len(values)
    i = 0
    while i < len(order):
        j = i + 1
        while j < len(order) and values[order[j]] == values[order[i]]:
            j += 1
        avg_rank = (i + 1 + j) / 2.0
        for k in range(i, j):
            ranks[order[k]] = avg_rank
        i = j
    return ranks


def pearson(a: list[float], b: list[float]) -> float:
    aa = np.asarray(a, dtype=np.float64)
    bb = np.asarray(b, dtype=np.float64)
    da = aa - aa.mean()
    db = bb - bb.mean()
    denom = float(np.sqrt(np.sum(da * da) * np.sum(db * db)))
    if denom <= EPS:
        return 0.0
    return float(np.sum(da * db) / denom)


def ranking_validation(rows: list[dict[str, Any]]) -> dict[str, float]:
    if len(rows) < 2:
        return {
            "spearman_dirty_loss_vs_mse": 0.0,
            "spearman_clean_score_vs_snr": 0.0,
            "spearman_clean_score_vs_psnr": 0.0,
        }
    dirty_rank = rankdata([float(r["dirty_loss"]) for r in rows])
    mse_rank = rankdata([float(r["mse"]) for r in rows])
    clean_rank = rankdata([float(r["quant_clean_score"]) for r in rows], reverse=True)
    snr_rank = rankdata([float(r["snr_db"]) for r in rows], reverse=True)
    psnr_rank = rankdata([float(r["psnr_db"]) for r in rows], reverse=True)
    return {
        "spearman_dirty_loss_vs_mse": pearson(dirty_rank, mse_rank),
        "spearman_clean_score_vs_snr": pearson(clean_rank, snr_rank),
        "spearman_clean_score_vs_psnr": pearson(clean_rank, psnr_rank),
    }


def write_csv(rows: list[dict[str, Any]], path: Path) -> None:
    if not rows:
        return
    path.parent.mkdir(parents=True, exist_ok=True)
    fieldnames: list[str] = []
    for row in rows:
        for key in row:
            if key not in fieldnames:
                fieldnames.append(key)
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)


def fmt_pct(x: float) -> str:
    return f"{100.0 * x:.2f}%"


def write_markdown(rows: list[dict[str, Any]], validation: dict[str, float], path: Path) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    lines = [
        "# Evaluate Quant Results",
        "",
        "`quant_clean_score` 越高越好，`dirty_loss` 越低越好。排序优先使用 `dirty_loss`。",
        "",
        "## Ranking Validation",
        "",
        "| check | value | expectation |",
        "|---|---:|---|",
        f"| dirty_loss vs MSE Spearman | {validation['spearman_dirty_loss_vs_mse']:.4f} | 接近 1 表示 MSE 差的方案综合指标也差 |",
        f"| clean_score vs SNR Spearman | {validation['spearman_clean_score_vs_snr']:.4f} | 接近 1 表示 SNR 好的方案综合指标也好 |",
        f"| clean_score vs PSNR Spearman | {validation['spearman_clean_score_vs_psnr']:.4f} | 接近 1 表示 PSNR 好的方案综合指标也好 |",
        "",
        "## Summary",
        "",
        "| rank | experiment | decision | clean | dirty | PSNR | SNR | RMSE | MSE | p99 | flat_std | flat>1 | HFENn | patch95 | >2 | u8_exact |",
        "|---:|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|",
    ]
    for idx, row in enumerate(rows, start=1):
        lines.append(
            "| {rank} | {exp} | {decision} | {clean:.2f} | {dirty:.4f} | {psnr:.2f} | {snr:.2f} | {rmse:.4f} | {mse:.4f} | {p99:.2f} | {flat_std:.3f} | {flat_bad1} | {hfen:.3f} | {patch95:.3f} | {bad2} | {u8} |".format(
                rank=idx,
                exp=row["experiment"],
                decision=row["decision"],
                clean=float(row["quant_clean_score"]),
                dirty=float(row["dirty_loss"]),
                psnr=float(row["psnr_db"]),
                snr=float(row["snr_db"]),
                rmse=float(row["rmse"]),
                mse=float(row["mse"]),
                p99=float(row["p99_abs"]),
                flat_std=float(row["flat_std"]),
                flat_bad1=fmt_pct(float(row["flat_bad_gt1_rate"])),
                hfen=float(row["hfen_norm"]),
                patch95=float(row["patch_rmse_p95"]),
                bad2=fmt_pct(float(row["bad_abs_gt2_rate"])),
                u8=fmt_pct(float(row["uint8_exact_rate"])),
            )
        )
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def parse_args() -> argparse.Namespace:
    p = argparse.ArgumentParser(description="Evaluate INT8/fixed SR Y output against float Y output.")
    p.add_argument("quant", nargs="?", type=Path, help="Quantized/fixed output path, e.g. tvm_fixed_out_0.bin.")
    p.add_argument("reference", nargs="?", type=Path, help="Float reference output path, e.g. tvm_float_out_0.bin.")
    p.add_argument("--root", type=Path, default=DEFAULT_ROOT, help="Project root containing outputs*/nnp310/result.")
    p.add_argument("--result-dir", action="append", type=Path, default=[], help="Evaluate one result dir. Can be repeated.")
    p.add_argument("--float-name", default="tvm_float_out_0.bin", help="Reference file name inside result dirs.")
    p.add_argument("--quant-name", default="tvm_fixed_out_0.bin", help="Quantized file name inside result dirs.")
    p.add_argument("--dtype", default="uint8", help="Raw .bin dtype. Default is uint8 for this project's synced output.")
    p.add_argument("--shape", type=parse_shape, default=DEFAULT_SHAPE, help="Raw .bin shape, e.g. 1,1,640,960. Use empty string to disable reshape.")
    p.add_argument("--data-range", type=float, default=255.0, help="Y range for PSNR/SSIM.")
    p.add_argument("--crop-border", type=int, default=0, help="Optional SR border crop before metrics.")
    p.add_argument("--patch", type=int, default=32, help="Patch size for local worst-case metrics.")
    p.add_argument("--out-dir", type=Path, default=DEFAULT_ROOT / "analysis")
    p.add_argument("--prefix", default="evaluate_quant")
    return p.parse_args()


def main() -> None:
    args = parse_args()
    thresholds = QualityThresholds()
    rows: list[dict[str, Any]] = []

    if args.quant and args.reference:
        ref = load_array(args.reference, args.dtype, args.shape)
        quant = load_array(args.quant, args.dtype, args.shape)
        row = evaluate_pair(ref, quant, data_range=args.data_range, crop_border=args.crop_border, patch=args.patch, thresholds=thresholds)
        rows.append(
            {
                "experiment": args.quant.parent.parent.parent.name if len(args.quant.parents) >= 3 else args.quant.stem,
                "result_dir": str(args.quant.parent),
                "reference_path": str(args.reference),
                "quant_path": str(args.quant),
                **row,
            }
        )
    else:
        result_dirs = args.result_dir if args.result_dir else discover_result_dirs(args.root)
        for result_dir in result_dirs:
            row = evaluate_result_dir(result_dir, args, thresholds)
            if row is not None:
                rows.append(row)

    rows.sort(key=lambda r: float(r["dirty_loss"]))
    validation = ranking_validation(rows)
    args.out_dir.mkdir(parents=True, exist_ok=True)
    write_csv(rows, args.out_dir / f"{args.prefix}.csv")
    write_markdown(rows, validation, args.out_dir / f"{args.prefix}.md")
    (args.out_dir / f"{args.prefix}.json").write_text(json.dumps(rows, indent=2, ensure_ascii=False), encoding="utf-8")
    (args.out_dir / f"{args.prefix}_validation.json").write_text(json.dumps(validation, indent=2, ensure_ascii=False), encoding="utf-8")

    if rows:
        best = rows[0]
        print(
            "best={experiment} decision={decision} clean_score={clean:.2f} dirty_loss={dirty:.4f} "
            "psnr={psnr:.2f} snr={snr:.2f} rmse={rmse:.4f} p99={p99:.2f} flat_std={flat_std:.3f}".format(
                experiment=best["experiment"],
                decision=best["decision"],
                clean=float(best["quant_clean_score"]),
                dirty=float(best["dirty_loss"]),
                psnr=float(best["psnr_db"]),
                snr=float(best["snr_db"]),
                rmse=float(best["rmse"]),
                p99=float(best["p99_abs"]),
                flat_std=float(best["flat_std"]),
            )
        )
        print(
            "validation dirty_vs_mse={:.4f} clean_vs_snr={:.4f} clean_vs_psnr={:.4f}".format(
                validation["spearman_dirty_loss_vs_mse"],
                validation["spearman_clean_score_vs_snr"],
                validation["spearman_clean_score_vs_psnr"],
            )
        )
    print(f"wrote {len(rows)} rows to {args.out_dir / (args.prefix + '.md')}")


if __name__ == "__main__":
    main()
