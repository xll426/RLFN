#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
import random
from pathlib import Path

import numpy as np
from PIL import Image


IMG_EXTS = {".png", ".jpg", ".jpeg", ".bmp", ".tif", ".tiff"}


def image_paths(path: Path) -> list[Path]:
    return sorted(p for p in path.iterdir() if p.is_file() and p.suffix.lower() in IMG_EXTS)


def lr_name(hr_name: str, scale: int) -> str:
    p = Path(hr_name)
    return f"{p.stem}x{scale}{p.suffix}"


def read_rgb(path: Path) -> np.ndarray:
    with Image.open(path) as image:
        return np.asarray(image.convert("RGB"), dtype=np.uint8)


def rgb_to_y(rgb: np.ndarray) -> np.ndarray:
    rgb_f = rgb.astype(np.float32)
    return 0.299 * rgb_f[..., 0] + 0.587 * rgb_f[..., 1] + 0.114 * rgb_f[..., 2]


def chw_npy(y: np.ndarray, *, dtype: str) -> np.ndarray:
    if dtype == "uint8":
        arr = np.rint(y).clip(0, 255).astype(np.uint8)
    elif dtype == "float32":
        arr = y.astype(np.float32)
    else:
        raise ValueError(f"unsupported dtype: {dtype}")
    return np.ascontiguousarray(arr[None, None, :, :])


def crop_pair(
    lr: np.ndarray,
    hr: np.ndarray,
    *,
    lr_h: int,
    lr_w: int,
    scale: int,
    rng: random.Random,
    mode: str,
) -> tuple[np.ndarray, np.ndarray]:
    max_lr_h = min(lr.shape[0], hr.shape[0] // scale)
    max_lr_w = min(lr.shape[1], hr.shape[1] // scale)
    max_lr_h -= max_lr_h % 2
    max_lr_w -= max_lr_w % 2
    if max_lr_h < lr_h or max_lr_w < lr_w:
        raise ValueError(f"image too small for LR crop {lr_h}x{lr_w}: got {max_lr_h}x{max_lr_w}")

    if mode == "center":
        top = (max_lr_h - lr_h) // 2
        left = (max_lr_w - lr_w) // 2
    elif mode == "random":
        top = rng.randint(0, max_lr_h - lr_h)
        left = rng.randint(0, max_lr_w - lr_w)
    else:
        raise ValueError(f"unsupported crop mode: {mode}")
    top -= top % 2
    left -= left % 2

    lr_crop = lr[top : top + lr_h, left : left + lr_w, :]
    hr_crop = hr[top * scale : (top + lr_h) * scale, left * scale : (left + lr_w) * scale, :]
    return lr_crop, hr_crop


def parse_args() -> argparse.Namespace:
    p = argparse.ArgumentParser(
        description=(
            "Prepare fixed_qat .npy LR/SR pairs from the same DF2K image folders "
            "used by the previous FP/QAT training pipeline."
        )
    )
    p.add_argument("--hr-dir", type=Path, required=True)
    p.add_argument("--lr-dir", type=Path, required=True)
    p.add_argument("--out-input-dir", type=Path, required=True)
    p.add_argument("--out-target-dir", type=Path, required=True)
    p.add_argument("--scale", type=int, default=4)
    p.add_argument("--lr-height", type=int, default=160)
    p.add_argument("--lr-width", type=int, default=240)
    p.add_argument("--max-images", type=int, default=0, help="0 means all matched HR images.")
    p.add_argument("--samples-per-image", type=int, default=1)
    p.add_argument("--crop-mode", choices=["random", "center"], default="random")
    p.add_argument("--seed", type=int, default=123)
    p.add_argument("--target-dtype", choices=["float32", "uint8"], default="float32")
    return p.parse_args()


def main() -> int:
    args = parse_args()
    rng = random.Random(args.seed)
    args.out_input_dir.mkdir(parents=True, exist_ok=True)
    args.out_target_dir.mkdir(parents=True, exist_ok=True)

    hr_paths = image_paths(args.hr_dir)
    if args.max_images > 0:
        hr_paths = hr_paths[: args.max_images]
    if not hr_paths:
        raise RuntimeError(f"no images found in {args.hr_dir}")

    rows: list[dict[str, object]] = []
    missing: list[str] = []
    skipped: list[str] = []
    written = 0
    for image_index, hr_path in enumerate(hr_paths, start=1):
        lr_path = args.lr_dir / lr_name(hr_path.name, args.scale)
        if not lr_path.exists():
            missing.append(str(lr_path))
            continue
        lr = read_rgb(lr_path)
        hr = read_rgb(hr_path)
        for sample_index in range(args.samples_per_image):
            try:
                lr_crop, hr_crop = crop_pair(
                    lr,
                    hr,
                    lr_h=args.lr_height,
                    lr_w=args.lr_width,
                    scale=args.scale,
                    rng=rng,
                    mode=args.crop_mode,
                )
            except ValueError as exc:
                skipped.append(f"{hr_path.name}: {exc}")
                break
            stem = f"{hr_path.stem}_s{sample_index:02d}"
            input_path = args.out_input_dir / f"{stem}.npy"
            target_path = args.out_target_dir / f"{stem}.npy"
            np.save(input_path, chw_npy(rgb_to_y(lr_crop), dtype="uint8"))
            np.save(target_path, chw_npy(rgb_to_y(hr_crop), dtype=args.target_dtype))
            rows.append(
                {
                    "input": str(input_path),
                    "target": str(target_path),
                    "hr_source": str(hr_path),
                    "lr_source": str(lr_path),
                    "sample_index": sample_index,
                }
            )
            written += 1
        if image_index == 1 or image_index % 50 == 0 or image_index == len(hr_paths):
            print(
                f"processed_images={image_index}/{len(hr_paths)} written_pairs={written}",
                flush=True,
            )

    manifest = {
        "hr_dir": str(args.hr_dir),
        "lr_dir": str(args.lr_dir),
        "out_input_dir": str(args.out_input_dir),
        "out_target_dir": str(args.out_target_dir),
        "scale": args.scale,
        "lr_shape": [1, 1, args.lr_height, args.lr_width],
        "target_shape": [1, 1, args.lr_height * args.scale, args.lr_width * args.scale],
        "target_dtype": args.target_dtype,
        "crop_mode": args.crop_mode,
        "seed": args.seed,
        "samples_per_image": args.samples_per_image,
        "written_pairs": written,
        "missing_lr_count": len(missing),
        "skipped_count": len(skipped),
        "pairs": rows[:100],
        "missing_lr_first": missing[:20],
        "skipped_first": skipped[:20],
    }
    manifest_path = args.out_input_dir.parent / "prepare_manifest.json"
    manifest_path.write_text(json.dumps(manifest, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"wrote {written} pairs")
    print(f"manifest: {manifest_path}")
    if missing:
        print(f"missing LR pairs: {len(missing)} first={missing[0]}")
    if skipped:
        print(f"skipped too-small/unusable pairs: {len(skipped)} first={skipped[0]}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
