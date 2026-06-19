#!/usr/bin/env python3
from __future__ import annotations

import json
from pathlib import Path

import numpy as np


DEFAULT_INPUT_SHAPE = (1, 1, 160, 240)
DEFAULT_OUTPUT_SHAPE = (1, 1, 640, 960)


def parse_shape(text: str | None, default: tuple[int, ...]) -> tuple[int, ...]:
    """Parse CLI shapes such as 1,1,160,240 or 1x1x160x240."""

    if not text:
        return default
    return tuple(int(part.strip()) for part in text.replace("x", ",").split(",") if part.strip())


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
    """Convert RGB to the Y channel used by this QAT pipeline.

    The training/export flow is Y-domain. This helper exists for quick visual
    checks with RGB files such as akiyo. For strict comparison against TyTVM or
    board dumps, prefer passing the saved `0_input_uint8_1x1xHxW.npy/bin`
    input so preprocessing differences cannot contaminate the result.
    """

    y = (
        0.299 * rgb[..., 0].astype(np.float32)
        + 0.587 * rgb[..., 1].astype(np.float32)
        + 0.114 * rgb[..., 2].astype(np.float32)
    )
    return np.rint(y).clip(0, 255).astype(np.uint8)


def as_nchw_u8(arr: np.ndarray, shape: tuple[int, ...] | None = None) -> np.ndarray:
    """Normalize user-provided image/tensor data to uint8 NCHW."""

    x = np.asarray(arr)
    if shape is not None and x.size == int(np.prod(shape)):
        x = x.reshape(shape)
    elif x.ndim == 2:
        x = x.reshape(1, 1, x.shape[0], x.shape[1])
    elif x.ndim == 3:
        x = x.reshape(1, *x.shape)
    if x.ndim != 4:
        raise ValueError(f"expected NCHW-compatible input, got shape {x.shape}")
    return np.rint(x).clip(0, 255).astype(np.uint8)


def load_lr_y_input(
    *,
    image: Path | None,
    input_npy: Path | None,
    input_bin: Path | None,
    input_shape: tuple[int, ...] = DEFAULT_INPUT_SHAPE,
) -> tuple[np.ndarray, str]:
    """Load exactly one LR Y input source.

    The one-image scripts support three entry points:
    - `--image` for quick RGB-to-Y checks.
    - `--input-npy` for reproducible numpy inputs saved by previous tools.
    - `--input-bin` for raw TyTVM/board-style uint8 dumps.
    Requiring exactly one source keeps summaries unambiguous.
    """

    sources = [value is not None for value in (image, input_npy, input_bin)]
    if sum(sources) != 1:
        raise ValueError("provide exactly one of --image, --input-npy, or --input-bin")
    if image is not None:
        return as_nchw_u8(rgb_to_y_u8(read_rgb(image))), str(image)
    if input_npy is not None:
        return as_nchw_u8(np.load(input_npy), input_shape), str(input_npy)
    assert input_bin is not None
    raw = np.fromfile(input_bin, dtype=np.uint8)
    return as_nchw_u8(raw, input_shape), str(input_bin)


def to_y_image(arr: np.ndarray) -> np.ndarray:
    y = np.asarray(arr)
    if y.ndim == 4:
        y = y[0, 0]
    elif y.ndim == 3:
        y = y[0]
    if y.ndim != 2:
        raise ValueError(f"expected image-like output, got shape {y.shape}")
    return np.rint(y).clip(0, 255).astype(np.uint8)


def save_y_png(path: Path, y: np.ndarray) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    yy = to_y_image(y)
    try:
        import cv2

        cv2.imwrite(str(path), yy)
    except ImportError:
        from PIL import Image

        Image.fromarray(yy, mode="L").save(path)


def save_output_bundle(out_dir: Path, prefix: str, y: np.ndarray) -> dict[str, str]:
    """Save one SR output in all formats needed for debugging.

    `.npy` preserves shape and dtype for Python tooling, `.bin` matches the
    deployment dump format, and `.png` is a quick visual sanity artifact.
    """

    out_dir.mkdir(parents=True, exist_ok=True)
    y_u8 = as_nchw_u8(y)
    npy_path = out_dir / f"{prefix}_sr_y.npy"
    bin_path = out_dir / f"{prefix}_sr_y.bin"
    png_path = out_dir / f"{prefix}_sr_y.png"
    np.save(npy_path, y_u8)
    y_u8.tofile(bin_path)
    save_y_png(png_path, y_u8)
    return {
        "npy": str(npy_path),
        "bin": str(bin_path),
        "png": str(png_path),
    }


def write_json(path: Path, data: dict) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, indent=2, ensure_ascii=False), encoding="utf-8")
