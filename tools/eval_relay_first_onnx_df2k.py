#!/usr/bin/env python3
from __future__ import annotations

import argparse
import csv
import json
import math
import time
from pathlib import Path

import numpy as np
import onnxruntime as ort


DEFAULT_ONNX = (
    Path(__file__).resolve().parents[1]
    / "onnx_relay_first"
    / "rlfn_x4_qat_v2_qdq_relay_first.onnx"
)
DEFAULT_LR_DIR = Path("/mnt/d/molchip_SR/datasets/DF2K_valid_LR_bicubic/X4")
DEFAULT_HR_DIR = Path("/mnt/d/molchip_SR/datasets/DF2K_valid_HR")


def read_rgb(path: Path) -> np.ndarray:
    try:
        import cv2

        bgr = cv2.imread(str(path), cv2.IMREAD_COLOR)
        if bgr is None:
            raise FileNotFoundError(path)
        return cv2.cvtColor(bgr, cv2.COLOR_BGR2RGB)
    except ImportError:
        from PIL import Image

        return np.asarray(Image.open(path).convert("RGB"))


def rgb_to_y_u8(rgb: np.ndarray) -> np.ndarray:
    y = (
        0.299 * rgb[..., 0].astype(np.float32)
        + 0.587 * rgb[..., 1].astype(np.float32)
        + 0.114 * rgb[..., 2].astype(np.float32)
    )
    return np.rint(y).clip(0, 255).astype(np.uint8)


def save_y_image(path: Path, y: np.ndarray) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    try:
        import cv2

        cv2.imwrite(str(path), y)
    except ImportError:
        from PIL import Image

        Image.fromarray(y, mode="L").save(path)


def psnr(pred: np.ndarray, target: np.ndarray) -> float:
    mse = np.mean((pred.astype(np.float64) - target.astype(np.float64)) ** 2)
    if mse <= 1.0e-12:
        return 99.0
    return 20.0 * math.log10(255.0 / math.sqrt(mse))


def crop_border(image: np.ndarray, border: int) -> np.ndarray:
    if border <= 0:
        return image
    if image.shape[0] <= 2 * border or image.shape[1] <= 2 * border:
        return image
    return image[border:-border, border:-border]


def lr_stem_to_hr_name(lr_path: Path, scale: int) -> str:
    suffix = f"x{scale}"
    stem = lr_path.stem
    if stem.endswith(suffix):
        stem = stem[: -len(suffix)]
    return f"{stem}{lr_path.suffix}"


def tile_starts(size: int, tile: int, overlap: int) -> list[int]:
    if size <= tile:
        return [0]
    stride = tile - overlap
    if stride <= 0:
        raise ValueError("--tile-overlap must be smaller than tile size")
    starts = list(range(0, max(size - tile, 0) + 1, stride))
    last = size - tile
    if starts[-1] != last:
        starts.append(last)
    return starts


def valid_interval(starts: list[int], index: int, tile: int, image_size: int) -> tuple[int, int]:
    start = starts[index]
    if index == 0:
        valid_start = 0
    else:
        prev_end = starts[index - 1] + tile
        valid_start = (start + prev_end) // 2

    if index == len(starts) - 1:
        valid_end = image_size
    else:
        next_start = starts[index + 1]
        valid_end = (next_start + start + tile) // 2

    valid_start = max(0, min(valid_start, image_size))
    valid_end = max(valid_start, min(valid_end, image_size))
    return valid_start, valid_end


def extract_tile(image: np.ndarray, top: int, left: int, tile_h: int, tile_w: int) -> np.ndarray:
    tile = image[top : top + tile_h, left : left + tile_w]
    pad_h = tile_h - tile.shape[0]
    pad_w = tile_w - tile.shape[1]
    if pad_h <= 0 and pad_w <= 0:
        return np.ascontiguousarray(tile)
    return np.pad(tile, ((0, max(0, pad_h)), (0, max(0, pad_w))), mode="edge")


def make_session(onnx_path: Path) -> ort.InferenceSession:
    opts = ort.SessionOptions()
    opts.graph_optimization_level = ort.GraphOptimizationLevel.ORT_DISABLE_ALL
    return ort.InferenceSession(str(onnx_path), sess_options=opts, providers=["CPUExecutionProvider"])


def run_one_tile(sess: ort.InferenceSession, tile_y: np.ndarray) -> np.ndarray:
    inp_meta = sess.get_inputs()[0]
    out_name = sess.get_outputs()[0].name
    inp = np.ascontiguousarray(tile_y[None, None, :, :])
    if "float" in inp_meta.type:
        inp = inp.astype(np.float32)
    else:
        inp = inp.astype(np.uint8)
    out = sess.run([out_name], {inp_meta.name: inp})[0]
    if out.ndim == 4:
        out = out[0, 0]
    elif out.ndim == 3:
        out = out[0]
    if out.dtype != np.uint8:
        out = np.rint(out).clip(0, 255).astype(np.uint8)
    return np.ascontiguousarray(out)


def infer_tiled(
    sess: ort.InferenceSession,
    lr_y: np.ndarray,
    *,
    scale: int,
    tile_h: int,
    tile_w: int,
    overlap: int,
) -> tuple[np.ndarray, int]:
    lr_h, lr_w = lr_y.shape
    sr_y = np.zeros((lr_h * scale, lr_w * scale), dtype=np.uint8)
    y_starts = tile_starts(lr_h, tile_h, overlap)
    x_starts = tile_starts(lr_w, tile_w, overlap)
    tile_count = 0

    for iy, top in enumerate(y_starts):
        abs_y0, abs_y1 = valid_interval(y_starts, iy, tile_h, lr_h)
        crop_y0 = abs_y0 - top
        crop_y1 = abs_y1 - top
        for ix, left in enumerate(x_starts):
            abs_x0, abs_x1 = valid_interval(x_starts, ix, tile_w, lr_w)
            crop_x0 = abs_x0 - left
            crop_x1 = abs_x1 - left

            tile = extract_tile(lr_y, top, left, tile_h, tile_w)
            out = run_one_tile(sess, tile)
            expected = (tile_h * scale, tile_w * scale)
            if out.shape != expected:
                raise RuntimeError(f"unexpected ONNX output shape {out.shape}; expected {expected}")

            sr_y[abs_y0 * scale : abs_y1 * scale, abs_x0 * scale : abs_x1 * scale] = out[
                crop_y0 * scale : crop_y1 * scale,
                crop_x0 * scale : crop_x1 * scale,
            ]
            tile_count += 1

    return sr_y, tile_count


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Evaluate fixed-input Relay-first ONNX on DF2K valid PSNR-Y.")
    parser.add_argument("--onnx", type=Path, default=DEFAULT_ONNX)
    parser.add_argument("--lr-dir", type=Path, default=DEFAULT_LR_DIR)
    parser.add_argument("--hr-dir", type=Path, default=DEFAULT_HR_DIR)
    parser.add_argument("--out-dir", type=Path, default=Path("analysis/eval_relay_first_onnx_df2k"))
    parser.add_argument("--scale", type=int, default=4)
    parser.add_argument("--tile-h", type=int, default=160)
    parser.add_argument("--tile-w", type=int, default=240)
    parser.add_argument("--tile-overlap", type=int, default=32)
    parser.add_argument("--crop-border", type=int, default=None)
    parser.add_argument("--max-images", type=int, default=0)
    parser.add_argument("--save-sr-y", action="store_true")
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    crop = args.scale if args.crop_border is None else args.crop_border
    args.out_dir.mkdir(parents=True, exist_ok=True)
    sess = make_session(args.onnx)

    lr_paths = sorted(args.lr_dir.glob("*.png"))
    if args.max_images > 0:
        lr_paths = lr_paths[: args.max_images]
    rows: list[dict[str, object]] = []
    started = time.time()

    for index, lr_path in enumerate(lr_paths, start=1):
        hr_path = args.hr_dir / lr_stem_to_hr_name(lr_path, args.scale)
        if not hr_path.exists():
            raise FileNotFoundError(hr_path)

        lr_y = rgb_to_y_u8(read_rgb(lr_path))
        hr_y = rgb_to_y_u8(read_rgb(hr_path))
        sr_y, tiles = infer_tiled(
            sess,
            lr_y,
            scale=args.scale,
            tile_h=args.tile_h,
            tile_w=args.tile_w,
            overlap=args.tile_overlap,
        )
        h = min(sr_y.shape[0], hr_y.shape[0])
        w = min(sr_y.shape[1], hr_y.shape[1])
        sr_crop = crop_border(sr_y[:h, :w], crop)
        hr_crop = crop_border(hr_y[:h, :w], crop)
        score = psnr(sr_crop, hr_crop)
        rows.append(
            {
                "image": lr_path.name,
                "hr_image": hr_path.name,
                "psnr_y": score,
                "lr_h": int(lr_y.shape[0]),
                "lr_w": int(lr_y.shape[1]),
                "sr_h": int(sr_y.shape[0]),
                "sr_w": int(sr_y.shape[1]),
                "hr_h": int(hr_y.shape[0]),
                "hr_w": int(hr_y.shape[1]),
                "tiles": tiles,
            }
        )
        if args.save_sr_y:
            save_y_image(args.out_dir / "sr_y" / lr_stem_to_hr_name(lr_path, args.scale), sr_y)
        print(f"[{index:03d}/{len(lr_paths):03d}] {lr_path.name} PSNR_Y={score:.4f} tiles={tiles}")

    per_image = args.out_dir / "per_image_metrics.csv"
    with per_image.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(rows[0].keys()))
        writer.writeheader()
        writer.writerows(rows)

    summary = {
        "onnx": str(args.onnx),
        "lr_dir": str(args.lr_dir),
        "hr_dir": str(args.hr_dir),
        "num_images": len(rows),
        "avg_psnr_y": float(np.mean([float(row["psnr_y"]) for row in rows])),
        "crop_border": crop,
        "scale": args.scale,
        "tile_h": args.tile_h,
        "tile_w": args.tile_w,
        "tile_overlap": args.tile_overlap,
        "seconds": time.time() - started,
        "per_image_metrics": str(per_image),
        "note": "Relay-first ONNX fixed uint8 path; fixed 160x240 model is evaluated by overlap tiling.",
    }
    (args.out_dir / "summary.json").write_text(json.dumps(summary, indent=2), encoding="utf-8")
    (args.out_dir / "summary.md").write_text(
        "\n".join(
            [
                "# Relay-first ONNX DF2K Evaluation",
                "",
                f"ONNX: `{summary['onnx']}`",
                f"Images: {summary['num_images']}",
                f"Average PSNR-Y: {summary['avg_psnr_y']:.6f} dB",
                f"Crop border: {summary['crop_border']}",
                f"Tile: {summary['tile_h']}x{summary['tile_w']} overlap {summary['tile_overlap']}",
                "",
            ]
        ),
        encoding="utf-8",
    )
    print(f"avg_psnr_y: {summary['avg_psnr_y']:.6f}")
    print(f"per_image_metrics: {per_image}")
    print(f"summary: {args.out_dir / 'summary.json'}")


if __name__ == "__main__":
    main()
