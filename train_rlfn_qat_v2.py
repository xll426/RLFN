#!/usr/bin/env python3
"""Train RLFN x4 Y-domain QAT with relay-first/backend semantics.

This entry point is intentionally more explicit than a generic QAT trainer
because the project has three different numerical references that must not be
mixed up:

* HR image: the normal SR supervision target.
* FP32 teacher: the previously trained x4 Y-domain model used for output and
  feature imitation.
* Relay/backend reference: the uint8-first deployment semantics used to keep
  PyTorch QAT aligned with relay-first ONNX and backend execution.

The default training recipe therefore combines HR loss, teacher output loss,
selected intermediate feature imitation, and an optional backend-reference loss.
Validation also reports evaluate_quant.py clean/dirty scores so best.pth can be
selected with the same composite metric used in the earlier mixed-precision
experiments.
"""
from __future__ import annotations

import argparse
import csv
import json
import random
import sys
import time
from pathlib import Path

import numpy as np
import torch
import torch.nn.functional as F
from torch.utils.data import DataLoader

THIS_DIR = Path(__file__).resolve().parent
RLFN_ROOT = THIS_DIR.parent
STD_ROOT = RLFN_ROOT / "rlfn_x4_standard"
TOOLS_DIR = THIS_DIR / "tools"
if str(THIS_DIR) not in sys.path:
    sys.path.insert(0, str(THIS_DIR))
if str(STD_ROOT) not in sys.path:
    sys.path.insert(0, str(STD_ROOT))
if str(RLFN_ROOT) not in sys.path:
    sys.path.insert(0, str(RLFN_ROOT))
if str(TOOLS_DIR) not in sys.path:
    sys.path.insert(0, str(TOOLS_DIR))

from quant_ops import (  # noqa: E402
    disable_observers_enable_quant,
    enable_observers,
    export_quantizer_scales,
    quant_module_report,
    refresh_weight_amax,
)
from backend_reference import (  # noqa: E402
    DEFAULT_PARAMS_JSON as DEFAULT_BACKEND_PARAMS_JSON,
    DEFAULT_PARAMS_NPZ as DEFAULT_BACKEND_PARAMS_NPZ,
    DEFAULT_SCALES as DEFAULT_BACKEND_SCALES,
    build_backend_reference,
)
from rlfn_qat_model import RLFNFeatureWrapper, RLFNSQAT  # noqa: E402
from rlfn_x4.dataset import PairedX4Dataset  # noqa: E402
from rlfn_x4.losses import build_loss  # noqa: E402
from rlfn_x4.metrics import psnr_y, tensor_y_to_np  # noqa: E402
from rlfn_x4.models import build_model, load_weights  # noqa: E402
from evaluate_quant import QualityThresholds, evaluate_pair  # noqa: E402


# Same engineering thresholds and patch layout as RLFNx4_yint_nox255/tools/evaluate_quant.py.
# Keeping the constants here makes training validation numerically comparable
# with the old systematic mixed-precision reports.
QUALITY_THRESHOLDS = QualityThresholds()
QUALITY_PATCH_SIZE = 32


def set_seed(seed: int) -> None:
    random.seed(seed)
    np.random.seed(seed)
    torch.manual_seed(seed)
    torch.cuda.manual_seed_all(seed)


def append_csv(path: Path, row: dict[str, object]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    exists = path.exists()
    with path.open("a", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=list(row.keys()))
        if not exists:
            writer.writeheader()
        writer.writerow(row)


def load_checkpoint_or_pretrained(model: torch.nn.Module, path: Path, device: torch.device) -> None:
    """Load either a local training checkpoint or the old plain Y-domain weight file.

    Formal QAT starts from /mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth,
    which is a previously trained x4 Y-domain FP32 model. Continued QAT may use
    a checkpoint containing a `model` state dict. Supporting both formats keeps
    the command line explicit while avoiding separate loader scripts.
    """

    checkpoint = torch.load(path, map_location=device, weights_only=False)
    if isinstance(checkpoint, dict) and "model" in checkpoint:
        model.load_state_dict(checkpoint["model"], strict=True)
    else:
        load_weights(model, "y", path, scale=4)


def load_teacher(path: Path, device: torch.device) -> RLFNFeatureWrapper:
    """Build a frozen FP32 teacher with feature outputs.

    The wrapper exposes the same block-level feature names as the QAT student,
    so output imitation and feature imitation can share one forward pass.
    """

    base = build_model("y").to(device)
    load_checkpoint_or_pretrained(base, path, device)
    model = RLFNFeatureWrapper(base).to(device)
    model.eval()
    for p in model.parameters():
        p.requires_grad_(False)
    return model


def build_student(path: Path, device: torch.device, args) -> RLFNSQAT:
    """Create the trainable QAT student from either FP32 init or QAT state.

    If the init file already contains quantizer state, the RLFNSQAT graph is
    constructed first and then loaded with strict checking for real parameters.
    If the init file is a plain FP32 Y model, weights are loaded into the base
    network before wrapping it with explicit QAT modules.
    """

    checkpoint = torch.load(path, map_location=device, weights_only=False)
    state = checkpoint["model"] if isinstance(checkpoint, dict) and "model" in checkpoint else checkpoint
    # QAT checkpoints contain fake-quantizer buffers. Plain FP32 checkpoints do
    # not, so this check decides which load path is valid.
    is_qat_state = isinstance(state, dict) and any(
        ".input_quant." in key or ".weight_quant." in key or ".output_quant." in key
        for key in state
    )

    base = build_model("y").to(device)
    if not is_qat_state:
        load_checkpoint_or_pretrained(base, path, device)

    student = RLFNSQAT(
        base,
        quantize_final_conv=not args.float_final_conv,
        quantize_mask=args.quantize_mask,
        leaky_keep_input_scale=args.leaky_keep_input_scale,
        backend_qat=args.backend_qat,
        backend_scale_bindings=args.backend_qat,
        backend_output_uint8=args.backend_output_uint8,
        backend_clip_min=args.backend_clip_min,
    ).to(device)
    if is_qat_state:
        # export_scale buffers are derived/export-only metadata. Missing those
        # is acceptable, but missing trainable weights or quantizer state is not.
        missing, unexpected = student.load_state_dict(state, strict=False)
        bad_missing = [key for key in missing if not key.endswith(".export_scale")]
        if bad_missing or unexpected:
            raise RuntimeError(f"QAT checkpoint mismatch: missing={bad_missing[:20]} unexpected={unexpected[:20]}")
    return student


def build_loaders(args) -> tuple[DataLoader, DataLoader, DataLoader]:
    """Build train, calibration, and validation loaders with separate roles."""

    # Training uses patches and augmentation to update weights.
    train_set = PairedX4Dataset(
        args.train_hr_dir,
        args.train_lr_dir,
        "y",
        hr_patch_size=args.hr_patch_size,
        repeat=args.repeat,
        augment=not args.no_augment,
    )
    # Calibration reuses training data but is only used to collect observer
    # ranges before fake quant is enabled.
    calib_set = PairedX4Dataset(
        args.train_hr_dir,
        args.train_lr_dir,
        "y",
        hr_patch_size=args.hr_patch_size,
        repeat=1,
        augment=not args.no_augment,
        max_images=args.calib_max_images,
    )
    # Validation is deterministic. Optional LR crop keeps smoke tests cheap
    # while full validation can still run on the whole DF2K valid set.
    val_set = PairedX4Dataset(
        args.val_hr_dir,
        args.val_lr_dir,
        "y",
        augment=False,
        max_images=args.val_max_images,
        lr_crop_size=args.val_lr_crop_size,
    )
    pin = torch.cuda.is_available()
    train_loader = DataLoader(train_set, batch_size=args.batch_size, shuffle=True, num_workers=args.num_workers, pin_memory=pin, drop_last=True)
    calib_loader = DataLoader(calib_set, batch_size=args.batch_size, shuffle=False, num_workers=args.num_workers, pin_memory=pin, drop_last=False)
    val_loader = DataLoader(val_set, batch_size=1, shuffle=False, num_workers=0 if args.num_workers == 0 else 1, pin_memory=pin)
    return train_loader, calib_loader, val_loader


@torch.no_grad()
def calibrate_activations(model: torch.nn.Module, loader: DataLoader, device: torch.device, num_batches: int) -> None:
    """Collect activation ranges once, then freeze observers for QAT.

    Weight ranges are refreshed separately because quantized convolution uses
    current weights every training step. Activation observers should not keep
    drifting during optimization, otherwise train/eval/export scales can move in
    ways that make relay-first ONNX comparison hard to interpret.
    """

    enable_observers(model, reset=True)
    model.eval()
    for index, batch in enumerate(loader):
        if index >= num_batches:
            break
        lr_y, _, _ = batch
        model(lr_y.to(device, non_blocking=True))
    disable_observers_enable_quant(model)
    refresh_weight_amax(model)


def check_esa_conv3_input_ranges(scales: dict[str, dict[str, object]], *, min_amax: float) -> list[tuple[str, float, float]]:
    """Return calibrated ESA conv3 input ranges and fail on collapsed observers."""

    rows: list[tuple[str, float, float]] = []
    bad: list[tuple[str, float, float]] = []
    for name in sorted(scales):
        if not name.endswith(".esa.conv3.input_quant"):
            continue
        entry = scales[name]
        amax_values = entry.get("amax", [])
        scale_values = entry.get("scale", [])
        if not amax_values or not scale_values:
            continue
        amax = float(max(amax_values))
        scale = float(max(scale_values))
        rows.append((name, amax, scale))
        if amax < min_amax:
            bad.append((name, amax, scale))

    if rows:
        print("[Calib] ESA conv3 input ranges:")
        for name, amax, scale in rows:
            print(f"  {name}: amax={amax:.9g} scale={scale:.12g}")
    if bad:
        details = "\n".join(f"  {name}: amax={amax:.9g} scale={scale:.12g}" for name, amax, scale in bad)
        raise RuntimeError(
            "ESA conv3 input calibration collapsed below "
            f"{min_amax:g}. This usually means backend-QAT pool requant used an "
            "unobserved conv3.input_quant scale during calibration:\n"
            f"{details}"
        )
    return rows


def feature_distill_loss(student_features, teacher_features, names: list[str]) -> torch.Tensor:
    """Average MSE over selected feature names.

    The default list is intentionally not "all layers". It follows the previous
    mixed-precision analysis: conv_1 as source/skip anchor, block_1 as early
    source path, block3-6 as propagation path, then conv_2/pre_upsampler as tail
    input. Missing names are ignored so experiments can try smaller lists.
    """

    losses = []
    for name in names:
        if name in student_features and name in teacher_features:
            losses.append(F.mse_loss(student_features[name], teacher_features[name]))
    if not losses:
        device = next(iter(student_features.values())).device
        return torch.zeros((), device=device)
    return sum(losses) / len(losses)


def mean_metric(rows: list[dict[str, float]], key: str) -> float:
    if not rows:
        return 0.0
    return float(np.mean([float(row[key]) for row in rows]))


def evaluate_quant_pair(reference: np.ndarray, quantized: np.ndarray, crop_border: int) -> dict[str, float]:
    """Return numeric fields from tools/evaluate_quant.py for training validation.

    `dirty_loss` is the composite artifact loss used by the earlier systematic
    mixed-precision analysis; lower is better. `clean_score` is the same ranking
    mapped to a readable 0..100 score; higher is better.

    During training this wrapper normalizes the field names used by
    evaluate_quant.py. The standalone evaluator keeps the original
    `quant_clean_score` name, while the trainer uses `clean_score` so
    `hr_clean_score` and `teacher_clean_score` read naturally in train_log.csv.
    """

    metrics = evaluate_pair(
        reference,
        quantized,
        data_range=255.0,
        crop_border=crop_border,
        patch=QUALITY_PATCH_SIZE,
        thresholds=QUALITY_THRESHOLDS,
    )
    return {
        "dirty_loss": float(metrics["dirty_loss"]),
        "clean_score": float(metrics["quant_clean_score"]),
        "eval_psnr_db": float(metrics["psnr_db"]),
        "rmse": float(metrics["rmse"]),
        "p99_abs": float(metrics["p99_abs"]),
        "bad_abs_gt2_rate": float(metrics["bad_abs_gt2_rate"]),
        "flat_std": float(metrics["flat_std"]),
        "flat_bad_gt1_rate": float(metrics["flat_bad_gt1_rate"]),
        "hfen_norm": float(metrics["hfen_norm"]),
        "patch_rmse_p95": float(metrics["patch_rmse_p95"]),
        "global_ssim": float(metrics["global_ssim"]),
        "uint8_exact_rate": float(metrics["uint8_exact_rate"]),
    }


def get_backend_reference_model(cache: dict[tuple[int, int, str], torch.nn.Module], lr_y: torch.Tensor, args, device: torch.device) -> torch.nn.Module:
    """Build/cache the relay-first backend reference for the current LR size.

    The backend replay graph is shape-specific because ESA pooling/resize and
    pixel-shuffle output sizes depend on input H/W. Caching avoids rebuilding it
    for every batch when patch sizes repeat.
    """

    height, width = int(lr_y.shape[-2]), int(lr_y.shape[-1])
    key = (height, width, str(device))
    model = cache.get(key)
    if model is not None:
        return model
    bundle = build_backend_reference(
        params_json=args.backend_params_json,
        params_npz=args.backend_params_npz,
        scales_path=args.backend_scales,
        height=height,
        width=width,
        clip_min=args.backend_clip_min,
        return_keys=[],
    )
    model = bundle.model.to(device).eval()
    for param in model.parameters():
        param.requires_grad_(False)
    cache[key] = model
    return model


@torch.no_grad()
def backend_reference_target(cache: dict[tuple[int, int, str], torch.nn.Module], lr_y: torch.Tensor, args, device: torch.device) -> torch.Tensor:
    """Return the uint8-first backend target used by backend_distill_weight."""

    model = get_backend_reference_model(cache, lr_y, args, device)
    output = model(lr_y)[0]
    return output.to(dtype=torch.float32)


@torch.no_grad()
def validate(model: torch.nn.Module, teacher: torch.nn.Module, loader: DataLoader, device: torch.device, scale: int = 4) -> dict[str, float]:
    """Validate both SR quality and quantization cleanliness.

    `hr_*` compares QAT output to HR and answers "is the SR result good?"
    `teacher_*` compares QAT output to the FP32 teacher and answers "how much
    quant/backend degradation did QAT introduce?" For QAT model selection the
    teacher clean score is usually the sharper signal, while HR PSNR/clean score
    remain useful guardrails against overfitting to the teacher.
    """

    model.eval()
    teacher.eval()
    psnr_scores = []
    teacher_l1_scores = []
    hr_quality = []
    teacher_quality = []
    for lr_y, hr_y, _ in loader:
        lr_y = lr_y.to(device, non_blocking=True)
        hr_y = hr_y.to(device, non_blocking=True)
        pred = model(lr_y).clamp(0, 255)
        teacher_pred = teacher(lr_y).clamp(0, 255)
        pred_np = tensor_y_to_np(pred)
        hr_np = tensor_y_to_np(hr_y)
        teacher_np = tensor_y_to_np(teacher_pred)
        psnr_scores.append(psnr_y(pred_np, hr_np, crop=scale))
        teacher_l1_scores.append(F.l1_loss(pred, teacher_pred).item())
        # HR comparison uses the SR border crop, matching the normal PSNR
        # convention. Teacher comparison uses no crop because teacher_pred and
        # pred are produced by the same model topology and should align pixel by
        # pixel, including borders.
        hr_quality.append(evaluate_quant_pair(hr_np, pred_np, crop_border=scale))
        teacher_quality.append(evaluate_quant_pair(teacher_np, pred_np, crop_border=0))
    model.train()
    return {
        "psnr_y": float(np.mean(psnr_scores)) if psnr_scores else 0.0,
        "teacher_l1": float(np.mean(teacher_l1_scores)) if teacher_l1_scores else 0.0,
        "hr_dirty_loss": mean_metric(hr_quality, "dirty_loss"),
        "hr_clean_score": mean_metric(hr_quality, "clean_score"),
        "hr_eval_psnr_db": mean_metric(hr_quality, "eval_psnr_db"),
        "hr_rmse": mean_metric(hr_quality, "rmse"),
        "hr_p99_abs": mean_metric(hr_quality, "p99_abs"),
        "hr_bad_abs_gt2_rate": mean_metric(hr_quality, "bad_abs_gt2_rate"),
        "hr_flat_std": mean_metric(hr_quality, "flat_std"),
        "hr_flat_bad_gt1_rate": mean_metric(hr_quality, "flat_bad_gt1_rate"),
        "hr_hfen_norm": mean_metric(hr_quality, "hfen_norm"),
        "hr_patch_rmse_p95": mean_metric(hr_quality, "patch_rmse_p95"),
        "hr_global_ssim": mean_metric(hr_quality, "global_ssim"),
        "hr_uint8_exact_rate": mean_metric(hr_quality, "uint8_exact_rate"),
        "teacher_dirty_loss": mean_metric(teacher_quality, "dirty_loss"),
        "teacher_clean_score": mean_metric(teacher_quality, "clean_score"),
        "teacher_eval_psnr_db": mean_metric(teacher_quality, "eval_psnr_db"),
        "teacher_rmse": mean_metric(teacher_quality, "rmse"),
        "teacher_p99_abs": mean_metric(teacher_quality, "p99_abs"),
        "teacher_bad_abs_gt2_rate": mean_metric(teacher_quality, "bad_abs_gt2_rate"),
        "teacher_flat_std": mean_metric(teacher_quality, "flat_std"),
        "teacher_flat_bad_gt1_rate": mean_metric(teacher_quality, "flat_bad_gt1_rate"),
        "teacher_hfen_norm": mean_metric(teacher_quality, "hfen_norm"),
        "teacher_patch_rmse_p95": mean_metric(teacher_quality, "patch_rmse_p95"),
        "teacher_global_ssim": mean_metric(teacher_quality, "global_ssim"),
        "teacher_uint8_exact_rate": mean_metric(teacher_quality, "uint8_exact_rate"),
    }


def metric_higher_is_better(metric_name: str) -> bool:
    """Direction table for best.pth selection.

    clean_score is a score and should be maximized. dirty_loss and teacher_l1
    are losses and should be minimized. Keeping the direction explicit prevents
    accidentally treating evaluate_quant.py's dirty_loss as a score.
    """

    return metric_name in {
        "psnr_y",
        "hr_clean_score",
        "hr_global_ssim",
        "teacher_clean_score",
        "teacher_uint8_exact_rate",
    }


def initial_best_value(metric_name: str) -> float:
    return -float("inf") if metric_higher_is_better(metric_name) else float("inf")


def is_better_metric(value: float, best: float, metric_name: str) -> bool:
    if metric_higher_is_better(metric_name):
        return value > best
    return value < best


def save_checkpoint(
    path: Path,
    model: torch.nn.Module,
    optimizer: torch.optim.Optimizer,
    epoch: int,
    iteration: int,
    best_metric_value: float,
    args,
    val: dict[str, float] | None = None,
) -> None:
    """Save train state plus the quantization scales needed for export.

    best_metric/best_validation are stored inside the checkpoint so later export
    or analysis can tell which validation criterion produced the selected model.
    The sidecar .quant_scales.json is written every time because relay/backend
    parameter parsing needs the exact QAT scales associated with the checkpoint.
    """

    path.parent.mkdir(parents=True, exist_ok=True)
    refresh_weight_amax(model)
    val = val or {}
    torch.save(
        {
            "epoch": epoch,
            "iteration": iteration,
            "best_metric": args.best_metric,
            "best_metric_value": best_metric_value,
            "best_psnr_y": float(val.get("psnr_y", 0.0)),
            "best_validation": val,
            "mode": "y",
            "model_type": "RLFNSQAT",
            "model": model.state_dict(),
            "optimizer": optimizer.state_dict(),
            "args": {k: str(v) if isinstance(v, Path) else v for k, v in vars(args).items()},
        },
        path,
    )
    scales_path = path.with_suffix(".quant_scales.json")
    scales_path.write_text(json.dumps(export_quantizer_scales(model), indent=2), encoding="utf-8")


def parse_args():
    p = argparse.ArgumentParser(description="RLFN x4 Y relay-first backend-aware QAT training.")
    p.add_argument("--train-hr-dir", type=Path, default=Path("/mnt/d/molchip_SR/datasets/DF2K_train_HR"))
    p.add_argument("--train-lr-dir", type=Path, default=Path("/mnt/d/molchip_SR/datasets/DF2K_train_LR_bicubic/X4"))
    p.add_argument("--val-hr-dir", type=Path, default=Path("/mnt/d/molchip_SR/datasets/DF2K_valid_HR"))
    p.add_argument("--val-lr-dir", type=Path, default=Path("/mnt/d/molchip_SR/datasets/DF2K_valid_LR_bicubic/X4"))
    p.add_argument("--teacher", type=Path, default=Path("/mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth"))
    p.add_argument("--init", type=Path, default=None, help="Optional student init checkpoint. Defaults to --teacher.")
    p.add_argument("--save-dir", type=Path, default=Path("/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST"))
    p.add_argument("--epochs", type=int, default=10)
    p.add_argument("--batch-size", type=int, default=4)
    p.add_argument("--num-workers", type=int, default=2)
    p.add_argument("--hr-patch-size", type=int, default=640)
    p.add_argument("--repeat", type=int, default=1)
    p.add_argument("--lr", type=float, default=1.0e-5)
    p.add_argument("--lr-step", type=int, default=50000)
    p.add_argument("--loss", choices=["l1", "mse"], default="l1")
    p.add_argument("--task-loss-weight", type=float, default=1.0)
    p.add_argument("--distill-loss-weight", type=float, default=1.0)
    p.add_argument("--feature-loss-weight", type=float, default=0.1)
    p.add_argument(
        "--feature-loss-names",
        default="conv_1,block_1,block_3,block_4,block_5,block_6,conv_2,pre_upsampler",
        help=(
            "Comma separated feature names for teacher imitation. Default follows the prior mixed-precision "
            "analysis: conv_1 source/skip anchor, block_1 main source, block3-6 propagation, and tail inputs."
        ),
    )
    p.add_argument(
        "--backend-distill-weight",
        type=float,
        default=0.0,
        help="Optional L1 loss from QAT PyTorch output to the relay-first/backend uint8 reference target.",
    )
    p.add_argument("--backend-params-json", type=Path, default=DEFAULT_BACKEND_PARAMS_JSON)
    p.add_argument("--backend-params-npz", type=Path, default=DEFAULT_BACKEND_PARAMS_NPZ)
    p.add_argument("--backend-scales", type=Path, default=DEFAULT_BACKEND_SCALES)
    p.add_argument("--backend-clip-min", type=int, default=-127, choices=(-128, -127))
    p.add_argument(
        "--backend-qat",
        action="store_true",
        help="Use trainable STE modules whose forward path follows relay-first/backend integer semantics.",
    )
    p.add_argument(
        "--backend-output-uint8",
        dest="backend_output_uint8",
        action="store_true",
        default=None,
        help="Append a trainable round/clip uint8 deployment tail. Defaults to on with --backend-qat.",
    )
    p.add_argument("--no-backend-output-uint8", dest="backend_output_uint8", action="store_false")
    p.add_argument("--calib-batches", type=int, default=64)
    p.add_argument("--calib-max-images", type=int, default=0)
    p.add_argument(
        "--min-esa-conv3-input-amax",
        type=float,
        default=1.0e-3,
        help="Fail calibration if any block_i.esa.conv3.input_quant observer collapses below this amax.",
    )
    p.add_argument("--val-every", type=int, default=1)
    p.add_argument("--save-every", type=int, default=5)
    p.add_argument("--val-max-images", type=int, default=20)
    p.add_argument("--val-lr-crop-size", type=int, default=160)
    p.add_argument(
        "--best-metric",
        choices=[
            "psnr_y",
            "hr_dirty_loss",
            "hr_clean_score",
            "hr_global_ssim",
            "teacher_dirty_loss",
            "teacher_clean_score",
            "teacher_l1",
            "teacher_uint8_exact_rate",
        ],
        default="psnr_y",
        help=(
            "Validation metric used to select best.pth. "
            "dirty_loss/teacher_l1 are minimized; psnr/clean_score/ssim/exact_rate are maximized."
        ),
    )
    p.add_argument("--max-steps", type=int, default=0)
    p.add_argument("--float-final-conv", action="store_true", help="Leave upsampler.0 output fake quant disabled for v2.0 stability.")
    p.add_argument("--quantize-mask", action="store_true", help="Also fake-quant sigmoid mask as uint8. Off by default.")
    p.add_argument(
        "--no-leaky-keep-input-scale",
        dest="leaky_keep_input_scale",
        action="store_false",
        help="Use independent QAT output scales for QuantLeakyRelu instead of the backend-friendly keep-input-scale policy.",
    )
    p.set_defaults(leaky_keep_input_scale=True)
    p.add_argument("--no-augment", action="store_true")
    p.add_argument("--seed", type=int, default=123)
    args = p.parse_args()
    if args.backend_output_uint8 is None:
        args.backend_output_uint8 = args.backend_qat
    return args


def main() -> None:
    args = parse_args()
    set_seed(args.seed)
    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
    torch.backends.cudnn.benchmark = torch.cuda.is_available()
    args.save_dir.mkdir(parents=True, exist_ok=True)

    # If --init is omitted, the student starts from the same FP32 Y-domain
    # checkpoint as the teacher. Formal QAT should keep --teacher and --init
    # explicit in the command so the initialization source is visible in logs.
    init_path = args.init if args.init is not None else args.teacher
    teacher = load_teacher(args.teacher, device)
    student = build_student(init_path, device, args)
    report = quant_module_report(student)

    train_loader, calib_loader, val_loader = build_loaders(args)
    feature_names = [name.strip() for name in args.feature_loss_names.split(",") if name.strip()]
    # Persist the resolved configuration before training. This captures the
    # exact feature list, backend flags, and init checkpoint used for the run.
    config = vars(args).copy()
    config.update(
        {
            "device": str(device),
            "student_init": str(init_path),
            "train_loader_batches": len(train_loader),
            "calib_loader_batches": len(calib_loader),
            "val_loader_batches": len(val_loader),
            "quant_report": report.__dict__,
            "feature_names": feature_names,
        }
    )
    (args.save_dir / "config.json").write_text(json.dumps({k: str(v) for k, v in config.items()}, indent=2), encoding="utf-8")
    print(json.dumps({k: str(v) for k, v in config.items()}, indent=2))

    print(f"[Calib] collecting activation ranges for {args.calib_batches} batches")
    calibrate_activations(student, calib_loader, device, args.calib_batches)
    calibrated_scales = export_quantizer_scales(student)
    check_esa_conv3_input_ranges(calibrated_scales, min_amax=args.min_esa_conv3_input_amax)
    (args.save_dir / "calibrated_quant_scales.json").write_text(json.dumps(calibrated_scales, indent=2), encoding="utf-8")

    # Loss stack:
    #   task_loss    : QAT output vs HR, preserves SR fidelity.
    #   distill_loss : QAT output vs FP32 teacher, preserves the trained model.
    #   feat_loss    : selected intermediate features vs FP32 teacher.
    #   backend_loss : QAT output vs relay-first/backend replay output.
    #
    # The backend loss is optional because it is a hard deployment target. When
    # starting from FP32, use a smaller weight first; when fine-tuning an already
    # aligned QAT checkpoint, it can be increased to squeeze residual mismatch.
    optimizer = torch.optim.Adam(student.parameters(), lr=args.lr, betas=(0.9, 0.999), eps=1e-8)
    task_criterion = build_loss(args.loss)
    distill_criterion = torch.nn.L1Loss()
    backend_reference_cache: dict[tuple[int, int, str], torch.nn.Module] = {}
    best = initial_best_value(args.best_metric)
    iteration = 0
    stop = False

    for epoch in range(1, args.epochs + 1):
        student.train()
        t0 = time.time()
        total = {"loss": 0.0, "task": 0.0, "distill": 0.0, "feature": 0.0, "backend": 0.0}
        step = 0
        for step, batch in enumerate(train_loader, start=1):
            iteration += 1
            lr_now = args.lr * (0.5 ** (iteration // args.lr_step))
            for group in optimizer.param_groups:
                group["lr"] = lr_now

            lr_y, hr_y, _ = batch
            lr_y = lr_y.to(device, non_blocking=True)
            hr_y = hr_y.to(device, non_blocking=True)

            # Weight quantization uses current weights. Refreshing amax before
            # forward keeps STE fake-quant and backend integer replay in sync
            # after optimizer updates.
            refresh_weight_amax(student)
            pred, student_features = student(lr_y, return_features=True)
            with torch.no_grad():
                teacher_pred, teacher_features = teacher(lr_y, return_features=True)

            # HR supervision keeps the output useful as an SR model even when
            # teacher/backend losses dominate a particular batch.
            task_loss = task_criterion(pred, hr_y)
            # Teacher output imitation measures how close the quantized student
            # remains to the FP32 Y model in image space.
            distill_loss = distill_criterion(pred, teacher_pred)
            # Feature imitation constrains only the selected structural paths
            # from the old analysis instead of forcing all blocks to match.
            feat_loss = feature_distill_loss(student_features, teacher_features, feature_names)
            backend_loss = torch.zeros((), device=device)
            if args.backend_distill_weight > 0.0:
                # Backend replay is the relay-first uint8 reference. It is used
                # as a target only when requested because it is slower and more
                # deployment-specific than the FP32 teacher.
                backend_target = backend_reference_target(backend_reference_cache, lr_y, args, device)
                backend_loss = distill_criterion(pred, backend_target)
            loss = (
                args.task_loss_weight * task_loss
                + args.distill_loss_weight * distill_loss
                + args.feature_loss_weight * feat_loss
                + args.backend_distill_weight * backend_loss
            )

            optimizer.zero_grad(set_to_none=True)
            loss.backward()
            optimizer.step()

            total["loss"] += float(loss.item())
            total["task"] += float(task_loss.item())
            total["distill"] += float(distill_loss.item())
            total["feature"] += float(feat_loss.item())
            total["backend"] += float(backend_loss.item())
            if step == 1 or step % 50 == 0:
                print(
                    f"[Epoch {epoch:04d}] step={step:05d}/{len(train_loader):05d} iter={iteration:08d} "
                    f"lr={lr_now:.3e} loss={loss.item():.6f} task={task_loss.item():.6f} "
                    f"distill={distill_loss.item():.6f} feature={feat_loss.item():.6f} "
                    f"backend={backend_loss.item():.6f}"
                )
            if args.max_steps > 0 and iteration >= args.max_steps:
                stop = True
                break

        val = {"psnr_y": "", "teacher_l1": ""}
        if epoch % args.val_every == 0 or stop:
            val = validate(student, teacher, val_loader, device)
            print(
                f"[Val] epoch={epoch:04d} Y_PSNR={val['psnr_y']:.4f} "
                f"teacher_l1={val['teacher_l1']:.6f} "
                f"hr_clean={val['hr_clean_score']:.4f} hr_dirty={val['hr_dirty_loss']:.6f} "
                f"teacher_clean={val['teacher_clean_score']:.4f} teacher_dirty={val['teacher_dirty_loss']:.6f} "
                f"best_metric={args.best_metric}:{float(val[args.best_metric]):.6f}"
            )
            metric_value = float(val[args.best_metric])
            # best.pth follows the requested metric direction. For example,
            # teacher_clean_score is maximized, while teacher_dirty_loss is
            # minimized. The full validation dictionary is saved with best.pth.
            if is_better_metric(metric_value, best, args.best_metric):
                best = metric_value
                save_checkpoint(args.save_dir / "best.pth", student, optimizer, epoch, iteration, best, args, val)

        denom = max(1, step)
        # CSV logs include both the individual loss terms and the evaluate_quant
        # summaries. This makes it possible to compare "trained better" and
        # "became cleaner by deployment metrics" after a run finishes.
        append_csv(
            args.save_dir / "train_log.csv",
            {
                "epoch": epoch,
                "iteration": iteration,
                "loss": total["loss"] / denom,
                "task_loss": total["task"] / denom,
                "distill_loss": total["distill"] / denom,
                "feature_loss": total["feature"] / denom,
                "backend_loss": total["backend"] / denom,
                "psnr_y": val["psnr_y"],
                "teacher_l1": val["teacher_l1"],
                "hr_dirty_loss": val.get("hr_dirty_loss", ""),
                "hr_clean_score": val.get("hr_clean_score", ""),
                "hr_eval_psnr_db": val.get("hr_eval_psnr_db", ""),
                "hr_rmse": val.get("hr_rmse", ""),
                "hr_p99_abs": val.get("hr_p99_abs", ""),
                "hr_bad_abs_gt2_rate": val.get("hr_bad_abs_gt2_rate", ""),
                "hr_flat_std": val.get("hr_flat_std", ""),
                "hr_flat_bad_gt1_rate": val.get("hr_flat_bad_gt1_rate", ""),
                "hr_hfen_norm": val.get("hr_hfen_norm", ""),
                "hr_patch_rmse_p95": val.get("hr_patch_rmse_p95", ""),
                "hr_global_ssim": val.get("hr_global_ssim", ""),
                "hr_uint8_exact_rate": val.get("hr_uint8_exact_rate", ""),
                "teacher_dirty_loss": val.get("teacher_dirty_loss", ""),
                "teacher_clean_score": val.get("teacher_clean_score", ""),
                "teacher_eval_psnr_db": val.get("teacher_eval_psnr_db", ""),
                "teacher_rmse": val.get("teacher_rmse", ""),
                "teacher_p99_abs": val.get("teacher_p99_abs", ""),
                "teacher_bad_abs_gt2_rate": val.get("teacher_bad_abs_gt2_rate", ""),
                "teacher_flat_std": val.get("teacher_flat_std", ""),
                "teacher_flat_bad_gt1_rate": val.get("teacher_flat_bad_gt1_rate", ""),
                "teacher_hfen_norm": val.get("teacher_hfen_norm", ""),
                "teacher_patch_rmse_p95": val.get("teacher_patch_rmse_p95", ""),
                "teacher_global_ssim": val.get("teacher_global_ssim", ""),
                "teacher_uint8_exact_rate": val.get("teacher_uint8_exact_rate", ""),
                "best_metric": args.best_metric,
                "best_metric_value": best,
                "seconds": time.time() - t0,
            },
        )
        if epoch % args.save_every == 0 or stop:
            save_checkpoint(args.save_dir / "last.pth", student, optimizer, epoch, iteration, best, args, val if val["psnr_y"] != "" else None)
        if stop:
            break

    save_checkpoint(args.save_dir / "last.pth", student, optimizer, epoch, iteration, best, args, val if val["psnr_y"] != "" else None)
    print(f"[Done] best {args.best_metric}={best:.6f}")


if __name__ == "__main__":
    main()
