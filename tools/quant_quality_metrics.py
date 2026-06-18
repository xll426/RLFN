#!/usr/bin/env python3
from __future__ import annotations

import argparse
import csv
import json
import math
from pathlib import Path

import numpy as np


DEFAULT_ROOT = Path(__file__).resolve().parents[1]


def load_array(path: Path) -> np.ndarray:
    if not path.exists():
        raise FileNotFoundError(path)
    if path.suffix == ".npy":
        return np.load(path)
    return np.loadtxt(path)


def as_nchw_y(x: np.ndarray) -> np.ndarray:
    arr = np.asarray(x, dtype=np.float32)
    if arr.ndim == 4:
        return arr
    if arr.ndim == 3:
        return arr.reshape(1, *arr.shape)
    if arr.ndim == 2:
        return arr.reshape(1, 1, *arr.shape)
    return arr.reshape(1, 1, 1, -1)


def crop_like(a: np.ndarray, b: np.ndarray) -> tuple[np.ndarray, np.ndarray]:
    if a.shape == b.shape:
        return a, b
    ndim = min(a.ndim, b.ndim)
    slices = tuple(slice(0, min(a.shape[i], b.shape[i])) for i in range(ndim))
    return a[slices], b[slices]


def cosine_similarity(a: np.ndarray, b: np.ndarray) -> float:
    aa = a.reshape(-1).astype(np.float64)
    bb = b.reshape(-1).astype(np.float64)
    denom = np.linalg.norm(aa) * np.linalg.norm(bb)
    if denom == 0:
        return 1.0 if np.linalg.norm(aa - bb) == 0 else 0.0
    return float(np.dot(aa, bb) / denom)


def global_ssim(a: np.ndarray, b: np.ndarray, data_range: float = 255.0) -> float:
    aa = a.astype(np.float64).reshape(-1)
    bb = b.astype(np.float64).reshape(-1)
    c1 = (0.01 * data_range) ** 2
    c2 = (0.03 * data_range) ** 2
    mu_a = aa.mean()
    mu_b = bb.mean()
    var_a = aa.var()
    var_b = bb.var()
    cov = ((aa - mu_a) * (bb - mu_b)).mean()
    return float(((2 * mu_a * mu_b + c1) * (2 * cov + c2)) / ((mu_a**2 + mu_b**2 + c1) * (var_a + var_b + c2)))


def gradient_magnitude(x: np.ndarray) -> np.ndarray:
    y = as_nchw_y(x)
    gx = np.zeros_like(y, dtype=np.float32)
    gy = np.zeros_like(y, dtype=np.float32)
    gx[..., :, 1:] = np.abs(y[..., :, 1:] - y[..., :, :-1])
    gy[..., 1:, :] = np.abs(y[..., 1:, :] - y[..., :-1, :])
    return gx + gy


def total_variation_per_pixel(x: np.ndarray) -> float:
    y = as_nchw_y(x)
    tv = 0.0
    count = 0
    if y.shape[-1] > 1:
        tv += float(np.abs(y[..., :, 1:] - y[..., :, :-1]).sum())
        count += int(np.prod(y[..., :, 1:].shape))
    if y.shape[-2] > 1:
        tv += float(np.abs(y[..., 1:, :] - y[..., :-1, :]).sum())
        count += int(np.prod(y[..., 1:, :].shape))
    return tv / max(1, count)


def image_metrics(gt: np.ndarray, pred: np.ndarray) -> dict[str, float]:
    gt, pred = crop_like(gt.astype(np.float32), pred.astype(np.float32))
    diff = pred - gt
    abs_diff = np.abs(diff)
    mse = float(np.mean(diff * diff))
    rmse = math.sqrt(mse)
    mae = float(np.mean(abs_diff))
    gt_range = float(max(1.0, gt.max() - gt.min()))
    gt_l2 = float(np.linalg.norm(gt.reshape(-1).astype(np.float64)))
    err_l2 = float(np.linalg.norm(diff.reshape(-1).astype(np.float64)))
    psnr = 99.0 if mse == 0.0 else float(20.0 * math.log10(255.0 / rmse))

    gt_u8 = np.clip(np.rint(gt), 0, 255).astype(np.int16)
    pred_u8 = np.clip(np.rint(pred), 0, 255).astype(np.int16)
    u8_abs = np.abs(pred_u8 - gt_u8).astype(np.float32)

    grad = gradient_magnitude(gt)
    flat_thr = float(np.percentile(grad, 50.0))
    edge_thr = float(np.percentile(grad, 75.0))
    flat = grad <= flat_thr
    edge = grad >= edge_thr
    abs_img = as_nchw_y(abs_diff)
    dirty_flat_bad1 = float(np.mean(abs_img[flat] > 1.0)) if np.any(flat) else 0.0
    edge_bad2 = float(np.mean(abs_img[edge] > 2.0)) if np.any(edge) else 0.0
    err_tv = total_variation_per_pixel(diff)
    gt_tv = total_variation_per_pixel(gt)

    bad1 = float(np.mean(abs_diff > 1.0))
    bad2 = float(np.mean(abs_diff > 2.0))
    p99 = float(np.percentile(abs_diff, 99.0))
    # Lower is better. It intentionally weights tail errors and flat-region
    # speckles because those are more useful than cosine for SR "dirty" output.
    rank_loss = rmse + 0.25 * p99 + 10.0 * bad2 + 20.0 * dirty_flat_bad1 + 0.05 * err_tv

    return {
        "rank_loss_score": float(rank_loss),
        "psnr_db": psnr,
        "global_ssim": global_ssim(gt, pred),
        "cosine_similarity": cosine_similarity(gt, pred),
        "rmse": float(rmse),
        "mae": mae,
        "mean_signed_error": float(np.mean(diff)),
        "max_abs": float(abs_diff.max()),
        "p50_abs": float(np.percentile(abs_diff, 50.0)),
        "p90_abs": float(np.percentile(abs_diff, 90.0)),
        "p95_abs": float(np.percentile(abs_diff, 95.0)),
        "p99_abs": p99,
        "rel_l2": float(err_l2 / max(gt_l2, 1.0e-12)),
        "nrmse_gt_range": float(rmse / gt_range),
        "bad_abs_gt_0p5_rate": float(np.mean(abs_diff > 0.5)),
        "bad_abs_gt_1_rate": bad1,
        "bad_abs_gt_2_rate": bad2,
        "bad_abs_gt_4_rate": float(np.mean(abs_diff > 4.0)),
        "bad_abs_gt_8_rate": float(np.mean(abs_diff > 8.0)),
        "uint8_exact_rate": float(np.mean(u8_abs == 0)),
        "uint8_within1_rate": float(np.mean(u8_abs <= 1)),
        "uint8_bad_gt2_rate": float(np.mean(u8_abs > 2)),
        "dirty_flat_bad1_rate": dirty_flat_bad1,
        "edge_bad2_rate": edge_bad2,
        "error_tv_per_pixel": float(err_tv),
        "gt_tv_per_pixel": float(gt_tv),
        "error_tv_ratio": float(err_tv / max(gt_tv, 1.0e-12)),
        "numel": float(gt.size),
    }


def discover_result_dirs(root: Path) -> list[Path]:
    return sorted(p for p in root.glob("outputs*/nnp310/result") if p.is_dir())


def row_for_result_dir(result_dir: Path, args: argparse.Namespace) -> dict[str, object]:
    gt_path = args.gt if args.gt is not None else result_dir / args.float_name
    pred_path = result_dir / args.quant_name
    gt = load_array(gt_path)
    pred = load_array(pred_path)
    metrics = image_metrics(gt, pred)
    return {
        "experiment": result_dir.parents[1].name,
        "result_dir": str(result_dir),
        "gt_path": str(gt_path),
        "pred_path": str(pred_path),
        **metrics,
    }


def write_csv(rows: list[dict[str, object]], path: Path) -> None:
    if not rows:
        return
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        writer.writeheader()
        writer.writerows(rows)


def write_markdown(rows: list[dict[str, object]], path: Path) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    lines = [
        "# Quant Quality Metrics",
        "",
        "Lower `rank_loss_score` is better. It combines RMSE, p99 tail error, bad-pixel rate, and flat-region speckle rate.",
        "",
        "| rank | experiment | score | PSNR | SSIM | RMSE | p99 | >2 rate | flat >1 | u8 exact | cosine |",
        "|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|",
    ]
    for idx, row in enumerate(rows, start=1):
        lines.append(
            "| {rank} | {experiment} | {score:.4f} | {psnr:.3f} | {ssim:.6f} | {rmse:.4f} | {p99:.3f} | {bad2:.4%} | {flat:.4%} | {u8:.4%} | {cos:.9f} |".format(
                rank=idx,
                experiment=row["experiment"],
                score=float(row["rank_loss_score"]),
                psnr=float(row["psnr_db"]),
                ssim=float(row["global_ssim"]),
                rmse=float(row["rmse"]),
                p99=float(row["p99_abs"]),
                bad2=float(row["bad_abs_gt_2_rate"]),
                flat=float(row["dirty_flat_bad1_rate"]),
                u8=float(row["uint8_exact_rate"]),
                cos=float(row["cosine_similarity"]),
            )
        )
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def parse_args() -> argparse.Namespace:
    p = argparse.ArgumentParser(description="Evaluate quantized RLFN outputs against float outputs outside relay.")
    p.add_argument("--root", type=Path, default=DEFAULT_ROOT, help="Directory containing outputs*/nnp310/result.")
    p.add_argument("--result-dir", type=Path, action="append", default=[], help="Specific result dir. Can be repeated.")
    p.add_argument("--gt", type=Path, default=None, help="Optional fixed float GT .npy/.txt. Default: each result dir's float output.")
    p.add_argument("--float-name", default="tvm_float_out_0.npy")
    p.add_argument("--quant-name", default="tvm_fixed_out_0.npy")
    p.add_argument("--out-dir", type=Path, default=DEFAULT_ROOT / "analysis")
    p.add_argument("--prefix", default="quant_quality_metrics")
    return p.parse_args()


def main() -> None:
    args = parse_args()
    result_dirs = args.result_dir if args.result_dir else discover_result_dirs(args.root)
    rows = []
    for result_dir in result_dirs:
        pred_path = result_dir / args.quant_name
        gt_path = args.gt if args.gt is not None else result_dir / args.float_name
        if not pred_path.exists() or not gt_path.exists():
            continue
        rows.append(row_for_result_dir(result_dir, args))
    rows.sort(key=lambda r: float(r["rank_loss_score"]))
    args.out_dir.mkdir(parents=True, exist_ok=True)
    write_csv(rows, args.out_dir / f"{args.prefix}.csv")
    write_markdown(rows, args.out_dir / f"{args.prefix}.md")
    (args.out_dir / f"{args.prefix}.json").write_text(json.dumps(rows, indent=2), encoding="utf-8")
    if rows:
        best = rows[0]
        print(
            "best={experiment} score={score:.4f} psnr={psnr:.3f} rmse={rmse:.4f} p99={p99:.3f}".format(
                experiment=best["experiment"],
                score=float(best["rank_loss_score"]),
                psnr=float(best["psnr_db"]),
                rmse=float(best["rmse"]),
                p99=float(best["p99_abs"]),
            )
        )
    print(f"wrote {len(rows)} rows to {args.out_dir / (args.prefix + '.md')}")


if __name__ == "__main__":
    main()
