#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

import onnx
import torch
import torch.nn as nn

THIS_DIR = Path(__file__).resolve().parent
RLFN_ROOT = THIS_DIR.parent
STD_ROOT = RLFN_ROOT / "rlfn_x4_standard"
if str(THIS_DIR) not in sys.path:
    sys.path.insert(0, str(THIS_DIR))
if str(STD_ROOT) not in sys.path:
    sys.path.insert(0, str(STD_ROOT))
if str(RLFN_ROOT) not in sys.path:
    sys.path.insert(0, str(RLFN_ROOT))

from quant_ops import (  # noqa: E402
    disable_observers_enable_quant,
    export_quantizer_scales,
    freeze_quantizer_scales_for_export,
    refresh_weight_amax,
    set_fake_quant_enabled,
)
from rlfn_qat_model import RLFNSQAT, qat_state_dict_for_fp32  # noqa: E402
from rlfn_x4.models import build_model, load_weights  # noqa: E402


class OutputWrapper(nn.Module):
    def __init__(self, model: nn.Module, *, output_uint8: bool) -> None:
        super().__init__()
        self.model = model
        self.output_uint8 = output_uint8

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        y = self.model(x)
        if not self.output_uint8:
            return y
        y = torch.clamp(y, 0.0, 255.0)
        return torch.round(y).to(torch.uint8)


def checkpoint_args(checkpoint: dict) -> dict:
    args = checkpoint.get("args", {}) if isinstance(checkpoint, dict) else {}
    return args if isinstance(args, dict) else {}


def bool_arg(args: dict, key: str, default: bool = False) -> bool:
    value = args.get(key, default)
    if isinstance(value, bool):
        return value
    if isinstance(value, str):
        return value.lower() in {"1", "true", "yes", "on"}
    return bool(value)


def load_checkpoint_or_pretrained(model: nn.Module, path: Path, device: torch.device) -> None:
    checkpoint = torch.load(path, map_location=device, weights_only=False)
    if isinstance(checkpoint, dict) and "model" in checkpoint:
        model.load_state_dict(checkpoint["model"], strict=True)
    else:
        load_weights(model, "y", path, scale=4)


def checkpoint_has_qat_state(path: Path, device: torch.device) -> bool:
    if not path.exists():
        return False
    checkpoint = torch.load(path, map_location=device, weights_only=False)
    state = checkpoint["model"] if isinstance(checkpoint, dict) and "model" in checkpoint else checkpoint
    return isinstance(state, dict) and any(
        ".input_quant." in key or ".weight_quant." in key or ".output_quant." in key
        for key in state
    )


def load_qat_model(
    checkpoint_path: Path,
    teacher_path: Path,
    device: torch.device,
    *,
    float_final_conv: bool | None,
    quantize_mask: bool | None,
    leaky_keep_input_scale: bool | None,
    backend_qat: bool = False,
    backend_scale_bindings: bool | None = None,
    backend_output_uint8: bool | None = None,
    backend_clip_min: int | None = None,
) -> tuple[RLFNSQAT, dict]:
    checkpoint = torch.load(checkpoint_path, map_location=device, weights_only=False)
    args = checkpoint_args(checkpoint)
    if float_final_conv is None:
        float_final_conv = bool_arg(args, "float_final_conv", False)
    if quantize_mask is None:
        quantize_mask = bool_arg(args, "quantize_mask", False)
    if leaky_keep_input_scale is None:
        leaky_keep_input_scale = bool_arg(args, "leaky_keep_input_scale", True)
    if backend_scale_bindings is None:
        backend_scale_bindings = bool_arg(args, "backend_qat", False)
    if backend_output_uint8 is None:
        backend_output_uint8 = bool_arg(args, "backend_output_uint8", False)
    if backend_clip_min is None:
        backend_clip_min = int(args.get("backend_clip_min", -127))

    base = build_model("y").to(device)
    init_path = Path(args.get("student_init") or args.get("init") or teacher_path)
    if not init_path.exists():
        init_path = teacher_path
    if checkpoint_has_qat_state(init_path, device):
        init_path = teacher_path
    load_checkpoint_or_pretrained(base, init_path, device)

    model = RLFNSQAT(
        base,
        quantize_final_conv=not float_final_conv,
        quantize_mask=quantize_mask,
        leaky_keep_input_scale=leaky_keep_input_scale,
        backend_qat=backend_qat,
        backend_scale_bindings=backend_scale_bindings,
        backend_output_uint8=backend_output_uint8,
        backend_clip_min=backend_clip_min,
    ).to(device)
    state = checkpoint["model"] if isinstance(checkpoint, dict) and "model" in checkpoint else checkpoint
    missing, unexpected = model.load_state_dict(state, strict=False)
    bad_missing = [key for key in missing if not key.endswith(".export_scale")]
    if bad_missing or unexpected:
        raise RuntimeError(f"checkpoint mismatch: missing={bad_missing[:20]} unexpected={unexpected[:20]}")
    model.eval()
    disable_observers_enable_quant(model)
    set_fake_quant_enabled(model, True)
    refresh_weight_amax(model)
    freeze_quantizer_scales_for_export(model)
    meta = {
        "checkpoint": str(checkpoint_path),
        "teacher": str(teacher_path),
        "float_final_conv": float_final_conv,
        "quantize_mask": quantize_mask,
        "leaky_keep_input_scale": leaky_keep_input_scale,
        "backend_qat": backend_qat,
        "backend_scale_bindings": backend_scale_bindings,
        "backend_output_uint8": backend_output_uint8,
        "backend_clip_min": backend_clip_min,
        "checkpoint_args": args,
    }
    return model, meta


def load_plain_from_qat(qat_model: RLFNSQAT, device: torch.device) -> nn.Module:
    plain = build_model("y").to(device)
    plain_state = qat_state_dict_for_fp32(qat_model)
    missing, unexpected = plain.load_state_dict(plain_state, strict=False)
    unexpected = [key for key in unexpected if "quant" not in key]
    if missing:
        raise RuntimeError(f"missing plain model keys: {missing[:20]}")
    if unexpected:
        raise RuntimeError(f"unexpected non-quant keys: {unexpected[:20]}")
    return plain.eval()


def count_ops(path: Path) -> dict[str, int]:
    model = onnx.load(str(path))
    counts: dict[str, int] = {}
    for node in model.graph.node:
        counts[node.op_type] = counts.get(node.op_type, 0) + 1
    return dict(sorted(counts.items()))


def export_model(model: nn.Module, out_path: Path, *, height: int, width: int, opset: int, output_uint8: bool, do_constant_folding: bool) -> dict[str, int]:
    out_path.parent.mkdir(parents=True, exist_ok=True)
    wrapped = OutputWrapper(model, output_uint8=output_uint8).cpu().eval()
    dummy = torch.rand(1, 1, height, width, dtype=torch.float32) * 255.0
    torch.onnx.export(
        wrapped,
        dummy,
        str(out_path),
        opset_version=opset,
        input_names=["input"],
        output_names=["output"],
        do_constant_folding=do_constant_folding,
    )
    onnx.checker.check_model(onnx.load(str(out_path)))
    return count_ops(out_path)


def main() -> None:
    parser = argparse.ArgumentParser(description="Export RLFN QAT v2 checkpoint to QDQ ONNX.")
    parser.add_argument("--checkpoint", type=Path, default=Path("/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST/best.pth"))
    parser.add_argument("--teacher", type=Path, default=Path("/mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth"))
    parser.add_argument("--out-dir", type=Path, default=Path("/mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_relay_first/onnx"))
    parser.add_argument("--height", type=int, default=160)
    parser.add_argument("--width", type=int, default=240)
    parser.add_argument("--opset", type=int, default=13)
    parser.add_argument("--output-uint8", action="store_true", help="Append clip/round/cast uint8 tail.")
    parser.add_argument("--float-final-conv", action="store_true", default=None)
    parser.add_argument("--int8-final-conv", dest="float_final_conv", action="store_false")
    parser.add_argument("--quantize-mask", action="store_true", default=None)
    parser.add_argument("--no-quantize-mask", dest="quantize_mask", action="store_false")
    parser.add_argument("--leaky-keep-input-scale", action="store_true", default=None)
    parser.add_argument("--no-leaky-keep-input-scale", dest="leaky_keep_input_scale", action="store_false")
    parser.add_argument("--backend-scale-bindings", action="store_true", default=None)
    parser.add_argument("--no-backend-scale-bindings", dest="backend_scale_bindings", action="store_false")
    parser.add_argument("--export-plain", action="store_true", help="Also export a plain FP32-weight ONNX from the QAT checkpoint.")
    args = parser.parse_args()

    device = torch.device("cpu")
    qat_model, meta = load_qat_model(
        args.checkpoint,
        args.teacher,
        device,
        float_final_conv=args.float_final_conv,
        quantize_mask=args.quantize_mask,
        leaky_keep_input_scale=args.leaky_keep_input_scale,
        backend_qat=False,
        backend_scale_bindings=args.backend_scale_bindings,
    )
    args.out_dir.mkdir(parents=True, exist_ok=True)

    qdq_path = args.out_dir / "rlfn_x4_qat_v2_qdq.onnx"
    qdq_counts = export_model(
        qat_model,
        qdq_path,
        height=args.height,
        width=args.width,
        opset=args.opset,
        output_uint8=args.output_uint8,
        do_constant_folding=False,
    )
    scales_path = args.out_dir / "rlfn_x4_qat_v2_quant_scales.json"
    scales_path.write_text(json.dumps(export_quantizer_scales(qat_model), indent=2), encoding="utf-8")

    meta.update(
        {
            "height": args.height,
            "width": args.width,
            "opset": args.opset,
            "output_uint8": args.output_uint8,
            "qdq_path": str(qdq_path),
            "qdq_counts": qdq_counts,
            "quant_scales": str(scales_path),
        }
    )

    if args.export_plain:
        plain_path = args.out_dir / "rlfn_x4_qat_v2_plain.onnx"
        plain_counts = export_model(
            load_plain_from_qat(qat_model, device),
            plain_path,
            height=args.height,
            width=args.width,
            opset=args.opset,
            output_uint8=args.output_uint8,
            do_constant_folding=True,
        )
        meta["plain_path"] = str(plain_path)
        meta["plain_counts"] = plain_counts

    meta_path = args.out_dir / "rlfn_x4_qat_v2_export_meta.json"
    meta_path.write_text(json.dumps(meta, indent=2, default=str), encoding="utf-8")
    print(f"[Export] qdq={qdq_path}")
    print(f"[Export] qdq ops={qdq_counts}")
    print(f"[Export] scales={scales_path}")
    print(f"[Export] meta={meta_path}")


if __name__ == "__main__":
    main()
