from __future__ import annotations

from pathlib import Path

import torch
import torch.nn as nn
import torch.nn.functional as F


LUMA = torch.tensor([0.299, 0.587, 0.114], dtype=torch.float32)


def _make_pair(value: int | tuple[int, int]) -> tuple[int, int]:
    if isinstance(value, int):
        return (value, value)
    return value


def conv_layer(in_channels: int, out_channels: int, kernel_size: int | tuple[int, int], bias: bool = True) -> nn.Conv2d:
    kernel_size = _make_pair(kernel_size)
    padding = ((kernel_size[0] - 1) // 2, (kernel_size[1] - 1) // 2)
    return nn.Conv2d(in_channels, out_channels, kernel_size, padding=padding, bias=bias)


def activation(act_type: str, inplace: bool = True, neg_slope: float = 0.05, n_prelu: int = 1) -> nn.Module:
    act_type = act_type.lower()
    if act_type == "relu":
        return nn.ReLU(inplace)
    if act_type == "lrelu":
        return nn.LeakyReLU(neg_slope, inplace)
    if act_type == "prelu":
        return nn.PReLU(num_parameters=n_prelu, init=neg_slope)
    raise NotImplementedError(f"activation layer {act_type!r} is not found")


def pixelshuffle_block(in_channels: int, out_channels: int, upscale_factor: int = 2, kernel_size: int = 3) -> nn.Sequential:
    conv = conv_layer(in_channels, out_channels * (upscale_factor**2), kernel_size)
    return nn.Sequential(conv, nn.PixelShuffle(upscale_factor))


class ESA(nn.Module):
    def __init__(self, esa_channels: int, n_feats: int, conv: type[nn.Conv2d]) -> None:
        super().__init__()
        f = esa_channels
        self.conv1 = conv(n_feats, f, kernel_size=1)
        self.conv_f = conv(f, f, kernel_size=1)
        self.conv2 = conv(f, f, kernel_size=3, stride=2, padding=0)
        self.conv3 = conv(f, f, kernel_size=3, padding=1)
        self.conv4 = conv(f, n_feats, kernel_size=1)
        self.sigmoid = nn.Sigmoid()
        self.relu = nn.ReLU(inplace=True)

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        c1_ = self.conv1(x)
        c1 = self.conv2(c1_)
        v_max = F.max_pool2d(c1, kernel_size=7, stride=3)
        c3 = self.conv3(v_max)
        c3 = F.interpolate(c3, (x.size(2), x.size(3)), mode="bilinear", align_corners=False)
        cf = self.conv_f(c1_)
        c4 = self.conv4(c3 + cf)
        return x * self.sigmoid(c4)


class RLFB(nn.Module):
    def __init__(self, in_channels: int, mid_channels: int | None = None, out_channels: int | None = None, esa_channels: int = 16) -> None:
        super().__init__()
        mid_channels = in_channels if mid_channels is None else mid_channels
        out_channels = in_channels if out_channels is None else out_channels
        self.c1_r = conv_layer(in_channels, mid_channels, 3)
        self.c2_r = conv_layer(mid_channels, mid_channels, 3)
        self.c3_r = conv_layer(mid_channels, in_channels, 3)
        self.c5 = conv_layer(in_channels, out_channels, 1)
        self.esa = ESA(esa_channels, out_channels, nn.Conv2d)
        self.act = activation("lrelu", neg_slope=0.05)

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        out = self.act(self.c1_r(x))
        out = self.act(self.c2_r(out))
        out = self.act(self.c3_r(out))
        return self.esa(self.c5(out + x))


class RLFN_S(nn.Module):
    def __init__(self, in_channels: int = 1, out_channels: int = 1, feature_channels: int = 48, upscale: int = 4) -> None:
        super().__init__()
        self.conv_1 = conv_layer(in_channels, feature_channels, kernel_size=3)
        self.block_1 = RLFB(feature_channels)
        self.block_2 = RLFB(feature_channels)
        self.block_3 = RLFB(feature_channels)
        self.block_4 = RLFB(feature_channels)
        self.block_5 = RLFB(feature_channels)
        self.block_6 = RLFB(feature_channels)
        self.conv_2 = conv_layer(feature_channels, feature_channels, kernel_size=3)
        self.upsampler = pixelshuffle_block(feature_channels, out_channels, upscale_factor=upscale)

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        out_feature = self.conv_1(x)
        out_b1 = self.block_1(out_feature)
        out_b2 = self.block_2(out_b1)
        out_b3 = self.block_3(out_b2)
        out_b4 = self.block_4(out_b3)
        out_b5 = self.block_5(out_b4)
        out_b6 = self.block_6(out_b5)
        out_low_resolution = self.conv_2(out_b6) + out_feature
        return self.upsampler(out_low_resolution)


def _checkpoint_state(path: Path) -> dict[str, torch.Tensor]:
    obj = torch.load(path, map_location="cpu", weights_only=False)
    if isinstance(obj, dict):
        for key in ("model", "state_dict", "params"):
            if key in obj and isinstance(obj[key], dict):
                return obj[key]
        if all(isinstance(value, torch.Tensor) for value in obj.values()):
            return obj
    raise TypeError(f"unsupported checkpoint format: {path}")


def _rgb_state_to_y_state(rgb_state: dict[str, torch.Tensor], y_template: dict[str, torch.Tensor], scale: int = 4) -> dict[str, torch.Tensor]:
    y_state: dict[str, torch.Tensor] = {}
    for key, y_value in y_template.items():
        rgb_value = rgb_state[key]
        if key == "conv_1.weight":
            y_state[key] = (rgb_value * LUMA.view(1, 3, 1, 1)).sum(dim=1, keepdim=True)
        elif key == "upsampler.0.weight":
            sub = scale * scale
            rgb_grouped = rgb_value.view(3, sub, *rgb_value.shape[1:])
            y_state[key] = (rgb_grouped * LUMA.view(3, 1, 1, 1, 1)).sum(dim=0)
        elif key == "upsampler.0.bias":
            sub = scale * scale
            rgb_grouped = rgb_value.view(3, sub)
            y_state[key] = (rgb_grouped * LUMA.view(3, 1)).sum(dim=0)
        else:
            if tuple(rgb_value.shape) != tuple(y_value.shape):
                raise ValueError(f"shape mismatch for {key}: RGB {tuple(rgb_value.shape)} vs Y {tuple(y_value.shape)}")
            y_state[key] = rgb_value
    return y_state


def _load_y_state(model: nn.Module, state: dict[str, torch.Tensor]) -> None:
    conv1_weight = state.get("conv_1.weight")
    if conv1_weight is not None and conv1_weight.ndim == 4 and conv1_weight.shape[1] == 3:
        state = _rgb_state_to_y_state(state, model.state_dict())
    model.load_state_dict(state, strict=True)


def load_fp_y_teacher(checkpoint: Path, device: torch.device) -> torch.nn.Module:
    """Load the FP32 x4 Y teacher without depending on sibling repositories."""

    model = RLFN_S(in_channels=1, out_channels=1, feature_channels=48, upscale=4).to(device)
    state = _checkpoint_state(checkpoint)
    _load_y_state(model, state)
    model.eval()
    for parameter in model.parameters():
        parameter.requires_grad_(False)
    return model
