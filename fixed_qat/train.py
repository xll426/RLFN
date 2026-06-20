#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
from pathlib import Path

import torch
from torch.utils.data import DataLoader

if __package__ in {None, ""}:
    import sys

    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from fixed_qat.artifact import DEFAULT_ARTIFACT_DIR, write_json
from fixed_qat.dataset import ArtifactFixedPairDataset, NpyPairDataset
from fixed_qat.fp_teacher import load_fp_y_teacher
from fixed_qat.loss import (
    dirty_regularization_loss,
    output_charbonnier_loss,
    output_mse_loss,
    output_reconstruction_loss,
)
from fixed_qat.model import TrainableRelayFixedQAT


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Train/smoke-train the modular fixed Relay-QAT PyTorch model.")
    parser.add_argument("--artifact-dir", type=Path, default=DEFAULT_ARTIFACT_DIR)
    parser.add_argument("--input-dir", type=Path, default=None, help="Optional directory of LR input .npy files.")
    parser.add_argument("--target-dir", type=Path, default=None, help="Optional directory of SR target .npy files.")
    parser.add_argument("--checkpoint", type=Path, default=None)
    parser.add_argument("--out-dir", type=Path, default=Path("outputs/fixed_qat_train"))
    parser.add_argument("--quant-policy", choices=["scale_aware", "frozen"], default="scale_aware")
    parser.add_argument("--no-train-bias", action="store_true", help="Freeze FP master bias in scale-aware mode.")
    parser.add_argument(
        "--train-last-conv-groups",
        type=int,
        default=0,
        help=(
            "CPU-smoke/debug mode: freeze all parameters except the last N coupled conv groups. "
            "0 trains the full fixed graph."
        ),
    )
    parser.add_argument("--epochs", type=int, default=1)
    parser.add_argument("--max-steps", type=int, default=0, help="Stop after this many optimizer steps across all epochs. 0 means full epochs.")
    parser.add_argument("--checkpoint-every", type=int, default=0, help="Save checkpoint_step_*.pth every N optimizer steps. 0 disables step checkpoints.")
    parser.add_argument("--log-every", type=int, default=1)
    parser.add_argument("--lr", type=float, default=1e-5)
    parser.add_argument("--batch-size", type=int, default=1)
    parser.add_argument(
        "--accum-steps",
        type=int,
        default=1,
        help="Gradient accumulation steps. Effective batch = batch-size * accum-steps without increasing activation memory.",
    )
    parser.add_argument("--loss", choices=["mse", "l1", "charbonnier"], default="charbonnier")
    parser.add_argument("--mse-weight", type=float, default=0.0, help="Optional auxiliary MSE weight added to L1/Charbonnier.")
    parser.add_argument("--charbonnier-eps", type=float, default=1.0e-3)
    parser.add_argument(
        "--teacher-checkpoint",
        type=Path,
        default=None,
        help="Optional FP32 Y-model checkpoint. If provided, distill/dirty penalties are computed on each training crop, not the artifact diagnostic image.",
    )
    parser.add_argument("--distill-weight", type=float, default=0.0, help="Output Charbonnier loss weight against the FP32 teacher.")
    parser.add_argument("--flat-weight", type=float, default=0.0, help="Flat-region dirty penalty weight.")
    parser.add_argument("--p99-weight", type=float, default=0.0, help="Worst-tail/p99 proxy penalty weight.")
    parser.add_argument("--hf-weight", type=float, default=0.0, help="High-frequency residual penalty weight.")
    parser.add_argument(
        "--dirty-target",
        choices=["auto", "hr", "teacher"],
        default="auto",
        help="Reference for flat/p99/HF penalties. auto uses teacher when loaded, otherwise HR.",
    )
    parser.add_argument(
        "--target-offset",
        type=float,
        default=0.0,
        help="Debug-only offset added to targets to prove nonzero gradients from the exact initialization.",
    )
    parser.add_argument("--device", default="cuda" if torch.cuda.is_available() else "cpu")
    return parser.parse_args()


def build_dataset(args: argparse.Namespace):
    if args.input_dir is not None or args.target_dir is not None:
        if args.input_dir is None or args.target_dir is None:
            raise ValueError("--input-dir and --target-dir must be provided together")
        return NpyPairDataset(args.input_dir, args.target_dir)
    return ArtifactFixedPairDataset(args.artifact_dir)


def load_fp_teacher(checkpoint: Path, device: torch.device) -> torch.nn.Module:
    return load_fp_y_teacher(checkpoint, device)


def restrict_trainable_conv_groups(model: TrainableRelayFixedQAT, last_groups: int) -> list[str]:
    """Freeze all parameters except the last N coupled conv groups.

    Full fixed-Relay QAT over 160x240 -> 640x960 is memory-heavy on CPU. This
    mode is only a smoke/debug path that proves the training loop can run a real
    backward/optimizer step without building autograd for the whole graph.
    """

    count = int(last_groups)
    if count <= 0:
        return []
    if model.quant_policy != "scale_aware" or not model.quant_groups:
        raise ValueError("--train-last-conv-groups requires --quant-policy scale_aware")
    selected_groups = model.quant_groups[-count:]
    for parameter in model.parameters():
        parameter.requires_grad_(False)
    selected_names: list[str] = []
    for group in selected_groups:
        for tensor_name in (group.weight_name, group.bias_name):
            param_name = model.param_name_by_tensor.get(tensor_name) or model.bias_fp_name_by_tensor.get(tensor_name)
            if param_name is None:
                continue
            parameter = getattr(model, param_name)
            if isinstance(parameter, torch.nn.Parameter):
                parameter.requires_grad_(True)
                selected_names.append(tensor_name)
        scale_param_name = model.scale_param_name_by_weight.get(group.weight_name)
        if scale_param_name is not None:
            getattr(model, scale_param_name).requires_grad_(True)
            selected_names.append(f"{group.weight_name}:weight_scale")
    return selected_names


def trainable_parameter_report(model: torch.nn.Module) -> dict[str, int]:
    trainable = 0
    total = 0
    tensors = 0
    trainable_tensors = 0
    for parameter in model.parameters():
        total += parameter.numel()
        tensors += 1
        if parameter.requires_grad:
            trainable += parameter.numel()
            trainable_tensors += 1
    return {
        "trainable_parameters": int(trainable),
        "total_parameters": int(total),
        "trainable_tensors": int(trainable_tensors),
        "total_tensors": int(tensors),
    }


def main() -> int:
    args = parse_args()
    device = torch.device(args.device)
    args.out_dir.mkdir(parents=True, exist_ok=True)
    model = TrainableRelayFixedQAT.from_artifact(
        args.artifact_dir,
        quant_policy=args.quant_policy,
        train_bias=False if args.no_train_bias else None,
    ).to(device)
    if args.checkpoint is not None:
        model.load_trainable_checkpoint(args.checkpoint)
    selected_trainable_tensors = restrict_trainable_conv_groups(model, args.train_last_conv_groups)
    teacher = None
    needs_teacher = args.distill_weight > 0.0 or (args.dirty_target == "teacher" and (args.flat_weight > 0.0 or args.p99_weight > 0.0 or args.hf_weight > 0.0))
    if needs_teacher and args.teacher_checkpoint is None:
        raise ValueError("--teacher-checkpoint is required when distill-weight > 0 or dirty-target=teacher")
    if args.teacher_checkpoint is not None:
        teacher = load_fp_teacher(args.teacher_checkpoint, device)
    dataset = build_dataset(args)
    loader = DataLoader(dataset, batch_size=args.batch_size, shuffle=True)
    trainable_parameters = [parameter for parameter in model.parameters() if parameter.requires_grad]
    if not trainable_parameters:
        raise RuntimeError("no trainable parameters remain after applying train scope")
    optimizer = torch.optim.Adam(trainable_parameters, lr=args.lr)
    accum_steps = max(1, int(args.accum_steps))

    history = []
    grad_report = None
    model.train()

    def save_trainable_checkpoint(path: Path) -> None:
        torch.save(
            {
                "model": model.state_dict(),
                "history": history,
                "activation_scales": {
                    name: scale.astype(float).tolist() for name, scale in model.activation_scale_overrides.items()
                },
            },
            path,
        )

    global_step = 0
    micro_step = 0
    stopped_early = False
    optimizer.zero_grad(set_to_none=True)
    for epoch in range(args.epochs):
        for step, (x, target) in enumerate(loader):
            if args.max_steps > 0 and global_step >= args.max_steps:
                stopped_early = True
                break
            x = x.to(device)
            target = target.to(device) + float(args.target_offset)
            pred = model(x, output_uint8=False)
            teacher_pred = None
            if teacher is not None:
                with torch.no_grad():
                    teacher_pred = teacher(x).clamp(0.0, 255.0)
            mse_loss = output_mse_loss(pred, target)
            hr_loss = output_reconstruction_loss(
                pred,
                target,
                loss_type=args.loss,
                mse_weight=args.mse_weight,
                charbonnier_eps=args.charbonnier_eps,
            )
            distill_loss = pred.new_zeros(())
            if args.distill_weight > 0.0:
                if teacher_pred is None:
                    raise RuntimeError("teacher output missing while distill-weight > 0")
                distill_loss = output_charbonnier_loss(pred, teacher_pred, eps=args.charbonnier_eps)
            if args.dirty_target == "teacher":
                dirty_target = teacher_pred
            elif args.dirty_target == "hr":
                dirty_target = target
            else:
                dirty_target = teacher_pred if teacher_pred is not None else target
            if dirty_target is None:
                raise RuntimeError("dirty target is missing")
            dirty_loss, dirty_components = dirty_regularization_loss(
                pred,
                dirty_target,
                flat_weight=args.flat_weight,
                p99_weight=args.p99_weight,
                hf_weight=args.hf_weight,
                charbonnier_eps=args.charbonnier_eps,
            )
            raw_loss = hr_loss + float(args.distill_weight) * distill_loss + dirty_loss
            loss = raw_loss / float(accum_steps)
            loss.backward()
            if grad_report is None:
                total = finite = nonzero = 0
                for parameter in model.parameters():
                    if parameter.grad is None:
                        continue
                    total += parameter.numel()
                    finite += int(torch.isfinite(parameter.grad).sum().detach().cpu())
                    nonzero += int((parameter.grad != 0).sum().detach().cpu())
                grad_report = {"total": total, "finite": finite, "nonzero": nonzero}
            micro_step += 1
            row = {
                "epoch": epoch,
                "step": step,
                "micro_step": micro_step,
                "optimizer_step": global_step,
                "loss": float(raw_loss.detach().cpu()),
                "hr_loss": float(hr_loss.detach().cpu()),
                "mse_loss": float(mse_loss.detach().cpu()),
                "distill_loss": float(distill_loss.detach().cpu()),
                "dirty_loss": float(dirty_loss.detach().cpu()),
                "flat_dirty_loss": float(dirty_components["flat_dirty_loss"].detach().cpu()),
                "p99_tail_loss": float(dirty_components["p99_tail_loss"].detach().cpu()),
                "hf_loss": float(dirty_components["hf_loss"].detach().cpu()),
                "rmse": float(torch.sqrt(mse_loss.detach()).cpu()),
            }
            history.append(row)
            should_step = micro_step % accum_steps == 0
            if should_step:
                optimizer.step()
                optimizer.zero_grad(set_to_none=True)
                global_step += 1
                row["optimizer_step"] = global_step
            if args.log_every <= 1 or micro_step % args.log_every == 0 or should_step:
                print(
                    f"epoch={epoch} step={step} micro_step={micro_step} opt_step={global_step} "
                    f"loss={row['loss']:.8f} hr={row['hr_loss']:.8f} distill={row['distill_loss']:.8f} "
                    f"dirty={row['dirty_loss']:.8f} mse={row['mse_loss']:.8f} rmse={row['rmse']:.6f}",
                    flush=True,
                )
            if should_step and args.checkpoint_every > 0 and global_step % args.checkpoint_every == 0:
                save_trainable_checkpoint(args.out_dir / f"checkpoint_step_{global_step:08d}.pth")
            if args.max_steps > 0 and global_step >= args.max_steps:
                stopped_early = True
                break
        if micro_step % accum_steps != 0 and (args.max_steps == 0 or global_step < args.max_steps):
            optimizer.step()
            optimizer.zero_grad(set_to_none=True)
            global_step += 1
        save_trainable_checkpoint(args.out_dir / f"checkpoint_epoch_{epoch + 1:04d}.pth")
        if stopped_early:
            break

    checkpoint_path = args.out_dir / "checkpoint.pth"
    save_trainable_checkpoint(checkpoint_path)
    model.export_quantized_onnx(args.out_dir / "relay_quantized_from_pytorch.onnx")
    write_json(
        args.out_dir / "train_report.json",
        {
            "artifact_dir": str(args.artifact_dir),
            "checkpoint": str(checkpoint_path),
            "micro_steps": len(history),
            "optimizer_steps": global_step,
            "last_loss": history[-1]["loss"] if history else None,
            "last_mse_loss": history[-1]["mse_loss"] if history else None,
            "last_rmse": history[-1]["rmse"] if history else None,
            "loss": args.loss,
            "mse_weight": args.mse_weight,
            "charbonnier_eps": args.charbonnier_eps,
            "teacher_checkpoint": str(args.teacher_checkpoint) if args.teacher_checkpoint else None,
            "distill_weight": args.distill_weight,
            "flat_weight": args.flat_weight,
            "p99_weight": args.p99_weight,
            "hf_weight": args.hf_weight,
                "dirty_target": args.dirty_target,
                "train_last_conv_groups": args.train_last_conv_groups,
                "selected_trainable_tensors": selected_trainable_tensors,
                "trainable_parameter_report": trainable_parameter_report(model),
                "max_steps": args.max_steps,
            "batch_size": args.batch_size,
            "accum_steps": accum_steps,
            "effective_batch_size": args.batch_size * accum_steps,
            "stopped_early": stopped_early,
            "target_offset": args.target_offset,
            "first_backward_gradients": grad_report,
            "parameter_coupling": model.parameter_coupling_report(),
        },
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
