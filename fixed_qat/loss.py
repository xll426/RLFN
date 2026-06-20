from __future__ import annotations

import torch
import torch.nn.functional as F


def output_mse_loss(pred: torch.Tensor, target: torch.Tensor) -> torch.Tensor:
    """Output loss in SR uint8 space."""

    return F.mse_loss(pred.to(torch.float32), target.to(device=pred.device, dtype=torch.float32))


def output_l1_loss(pred: torch.Tensor, target: torch.Tensor) -> torch.Tensor:
    """Output L1 loss in SR uint8 space."""

    return F.l1_loss(pred.to(torch.float32), target.to(device=pred.device, dtype=torch.float32))


def output_charbonnier_loss(pred: torch.Tensor, target: torch.Tensor, eps: float = 1.0e-3) -> torch.Tensor:
    """Charbonnier loss in SR uint8 space.

    This behaves like L1 for normal image errors while keeping a smooth gradient
    near zero. It is usually a better first SR objective than MSE-only.
    """

    diff = pred.to(torch.float32) - target.to(device=pred.device, dtype=torch.float32)
    return torch.mean(torch.sqrt(diff * diff + float(eps) * float(eps)))


def output_reconstruction_loss(
    pred: torch.Tensor,
    target: torch.Tensor,
    *,
    loss_type: str,
    mse_weight: float = 0.0,
    charbonnier_eps: float = 1.0e-3,
) -> torch.Tensor:
    if loss_type == "mse":
        base = output_mse_loss(pred, target)
    elif loss_type == "l1":
        base = output_l1_loss(pred, target)
    elif loss_type == "charbonnier":
        base = output_charbonnier_loss(pred, target, eps=charbonnier_eps)
    else:
        raise ValueError(f"unsupported reconstruction loss: {loss_type}")
    if mse_weight > 0:
        base = base + float(mse_weight) * output_mse_loss(pred, target)
    return base


def sobel_magnitude_torch(x: torch.Tensor) -> torch.Tensor:
    """Sobel edge magnitude for NCHW Y tensors."""

    y = x.to(torch.float32)
    p = F.pad(y, (1, 1, 1, 1), mode="replicate")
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
    return torch.sqrt(gx * gx + gy * gy + 1.0e-12)


def laplacian_torch(x: torch.Tensor) -> torch.Tensor:
    y = x.to(torch.float32)
    p = F.pad(y, (1, 1, 1, 1), mode="replicate")
    return 4.0 * p[..., 1:-1, 1:-1] - p[..., :-2, 1:-1] - p[..., 2:, 1:-1] - p[..., 1:-1, :-2] - p[..., 1:-1, 2:]


def flat_region_dirty_loss(
    pred: torch.Tensor,
    target: torch.Tensor,
    *,
    flat_quantile: float = 0.50,
    charbonnier_eps: float = 1.0e-3,
) -> torch.Tensor:
    """Penalize visible error in low-gradient regions of the reference."""

    ref = target.to(device=pred.device, dtype=torch.float32)
    diff = pred.to(torch.float32) - ref
    with torch.no_grad():
        grad = sobel_magnitude_torch(ref)
        threshold = torch.quantile(grad.flatten(), float(flat_quantile))
        mask = grad <= threshold
    selected = diff[mask.expand_as(diff)]
    if selected.numel() == 0:
        selected = diff.flatten()
    charbonnier = torch.mean(torch.sqrt(selected * selected + float(charbonnier_eps) * float(charbonnier_eps)))
    return charbonnier + selected.std(unbiased=False)


def p99_tail_loss(pred: torch.Tensor, target: torch.Tensor, *, tail_fraction: float = 0.01) -> torch.Tensor:
    """Mean absolute error over the worst tail, used as a differentiable p99 proxy."""

    diff = (pred.to(torch.float32) - target.to(device=pred.device, dtype=torch.float32)).abs().flatten()
    if diff.numel() == 0:
        return pred.new_zeros(())
    k = max(1, int(diff.numel() * float(tail_fraction)))
    return torch.topk(diff, k=k, largest=True).values.mean()


def high_frequency_error_loss(pred: torch.Tensor, target: torch.Tensor) -> torch.Tensor:
    diff = pred.to(torch.float32) - target.to(device=pred.device, dtype=torch.float32)
    return laplacian_torch(diff).abs().mean()


def dirty_regularization_loss(
    pred: torch.Tensor,
    target: torch.Tensor,
    *,
    flat_weight: float = 0.0,
    p99_weight: float = 0.0,
    hf_weight: float = 0.0,
    charbonnier_eps: float = 1.0e-3,
) -> tuple[torch.Tensor, dict[str, torch.Tensor]]:
    """Training-side approximation of evaluate_quant dirty terms.

    These terms are computed on the current training crop. They are not tied to
    the one artifact diagnostic image.
    """

    total = pred.new_zeros(())
    components = {
        "flat_dirty_loss": pred.new_zeros(()),
        "p99_tail_loss": pred.new_zeros(()),
        "hf_loss": pred.new_zeros(()),
    }
    if flat_weight > 0:
        components["flat_dirty_loss"] = flat_region_dirty_loss(pred, target, charbonnier_eps=charbonnier_eps)
        total = total + float(flat_weight) * components["flat_dirty_loss"]
    if p99_weight > 0:
        components["p99_tail_loss"] = p99_tail_loss(pred, target)
        total = total + float(p99_weight) * components["p99_tail_loss"]
    if hf_weight > 0:
        components["hf_loss"] = high_frequency_error_loss(pred, target)
        total = total + float(hf_weight) * components["hf_loss"]
    return total, components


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
