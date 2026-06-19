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
from fixed_qat.loss import output_mse_loss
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
    parser.add_argument("--epochs", type=int, default=1)
    parser.add_argument("--lr", type=float, default=1e-5)
    parser.add_argument("--batch-size", type=int, default=1)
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


def main() -> int:
    args = parse_args()
    device = torch.device(args.device)
    model = TrainableRelayFixedQAT.from_artifact(
        args.artifact_dir,
        quant_policy=args.quant_policy,
        train_bias=False if args.no_train_bias else None,
    ).to(device)
    if args.checkpoint is not None:
        model.load_trainable_checkpoint(args.checkpoint)
    dataset = build_dataset(args)
    loader = DataLoader(dataset, batch_size=args.batch_size, shuffle=True)
    optimizer = torch.optim.Adam(model.parameters(), lr=args.lr)

    history = []
    grad_report = None
    model.train()
    for epoch in range(args.epochs):
        for step, (x, target) in enumerate(loader):
            x = x.to(device)
            target = target.to(device) + float(args.target_offset)
            optimizer.zero_grad(set_to_none=True)
            pred = model(x, output_uint8=False)
            loss = output_mse_loss(pred, target)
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
            optimizer.step()
            history.append({"epoch": epoch, "step": step, "loss": float(loss.detach().cpu())})
            print(f"epoch={epoch} step={step} loss={history[-1]['loss']:.8f}")

    args.out_dir.mkdir(parents=True, exist_ok=True)
    checkpoint_path = args.out_dir / "checkpoint.pth"
    torch.save(
        {
            "model": model.state_dict(),
            "history": history,
            "activation_scales": {
                name: scale.astype(float).tolist() for name, scale in model.activation_scale_overrides.items()
            },
        },
        checkpoint_path,
    )
    model.export_quantized_onnx(args.out_dir / "relay_quantized_from_pytorch.onnx")
    write_json(
        args.out_dir / "train_report.json",
        {
            "artifact_dir": str(args.artifact_dir),
            "checkpoint": str(checkpoint_path),
            "steps": len(history),
            "last_loss": history[-1]["loss"] if history else None,
            "target_offset": args.target_offset,
            "first_backward_gradients": grad_report,
            "parameter_coupling": model.parameter_coupling_report(),
        },
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
