from __future__ import annotations

import torch
import torch.nn.functional as F


def output_mse_loss(pred: torch.Tensor, target: torch.Tensor) -> torch.Tensor:
    """Output loss in SR uint8 space."""

    return F.mse_loss(pred.to(torch.float32), target.to(device=pred.device, dtype=torch.float32))


def feature_distill_loss(
    student_features: dict[str, torch.Tensor],
    teacher_features: dict[str, torch.Tensor],
    feature_names: list[str],
    *,
    weight: float = 1.0,
) -> torch.Tensor:
    """MSE distillation on selected Relay tensor names.

    Features are addressed by original Relay-ONNX tensor names, for example
    `/model/block_2/esa/Mul`.  This keeps the distillation target stable even
    if Python module names are rearranged.
    """

    if not feature_names:
        first = next(iter(student_features.values()))
        return first.new_zeros(())
    losses = []
    for name in feature_names:
        if name not in student_features:
            raise KeyError(f"student feature not found: {name}")
        if name not in teacher_features:
            raise KeyError(f"teacher feature not found: {name}")
        losses.append(F.mse_loss(student_features[name].to(torch.float32), teacher_features[name].to(torch.float32)))
    return torch.stack(losses).mean() * float(weight)
