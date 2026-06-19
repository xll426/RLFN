from __future__ import annotations

from dataclasses import dataclass
from typing import Iterable
import weakref

import torch
import torch.nn as nn
import torch.nn.functional as F


def ste_replace(surrogate: torch.Tensor, exact: torch.Tensor) -> torch.Tensor:
    return surrogate + (exact.to(device=surrogate.device, dtype=surrogate.dtype) - surrogate).detach()


def round_clip(x: torch.Tensor, min_value: int | float, max_value: int | float) -> torch.Tensor:
    return torch.clamp(torch.round(x), float(min_value), float(max_value))


def round_clip_ste(x: torch.Tensor, min_value: int | float, max_value: int | float) -> torch.Tensor:
    return ste_replace(x, round_clip(x, min_value, max_value))


def _scalar_scale(scale: torch.Tensor, *, device: torch.device, dtype: torch.dtype = torch.float32) -> torch.Tensor:
    return torch.clamp(scale.to(device=device, dtype=dtype).reshape(-1)[0], min=1.0e-12)


def _channel_scale(scale: torch.Tensor, channels: int, *, device: torch.device, dtype: torch.dtype = torch.float32) -> torch.Tensor:
    scale = torch.clamp(scale.to(device=device, dtype=dtype).reshape(-1), min=1.0e-12)
    if scale.numel() == 1:
        return scale.expand(channels)
    if scale.numel() != channels:
        raise ValueError(f"expected scalar or {channels} channel scales, got {scale.numel()}")
    return scale


def choose_ms_torch(m_real: torch.Tensor, *, max_m: int = 32767, max_s: int = 31) -> tuple[torch.Tensor, torch.Tensor]:
    m = m_real.detach().to(dtype=torch.float64).reshape(-1)
    s_space = torch.arange(max_s + 1, dtype=torch.float64, device=m.device)
    pow2 = torch.pow(torch.tensor(2.0, dtype=torch.float64, device=m.device), s_space)
    scaled = m[:, None] * pow2[None, :]
    m_cand = torch.round(scaled)
    valid = torch.abs(m_cand) <= float(max_m)
    approx = m_cand / pow2[None, :]
    err = torch.abs(approx - m[:, None])
    err = torch.where(valid, err, torch.full_like(err, float("inf")))
    best = torch.argmin(err, dim=1)
    row = torch.arange(m.numel(), device=m.device)
    return m_cand[row, best], s_space[best]


def requant_by_scale_torch(
    q: torch.Tensor,
    real_multiplier: torch.Tensor | float,
    *,
    max_m: int = 32767,
    clip: bool = True,
    clip_min: int = -127,
    clip_max: int = 127,
) -> torch.Tensor:
    if not isinstance(real_multiplier, torch.Tensor):
        real_multiplier = torch.tensor(real_multiplier, dtype=torch.float64, device=q.device)
    mult, shift = choose_ms_torch(real_multiplier.to(device=q.device), max_m=max_m)
    view = [1] * q.ndim
    if mult.numel() > 1:
        view[1] = mult.numel()
    mult = mult.reshape(view)
    shift = shift.reshape(view)
    denom = torch.pow(torch.tensor(2.0, dtype=torch.float64, device=q.device), shift)
    y = torch.round(q.to(torch.float64) * mult / denom)
    if clip:
        y = torch.clamp(y, float(clip_min), float(clip_max))
    return y.to(torch.float32)


def quantize_s8_from_scale(x: torch.Tensor, scale: torch.Tensor, *, clip_min: int = -127) -> torch.Tensor:
    s = _scalar_scale(scale, device=x.device, dtype=torch.float64)
    return round_clip(x.to(torch.float64) / s, clip_min, 127).to(torch.float32)


def resize_half_pixel_floor_q(q: torch.Tensor, out_h: int, out_w: int) -> torch.Tensor:
    in_h = int(q.shape[2])
    in_w = int(q.shape[3])
    device = q.device
    yy = (torch.arange(out_h, dtype=torch.float32, device=device) + 0.5) * float(in_h / out_h) - 0.5
    xx = (torch.arange(out_w, dtype=torch.float32, device=device) + 0.5) * float(in_w / out_w) - 0.5
    y0_raw = torch.floor(yy)
    x0_raw = torch.floor(xx)
    wy = (yy - y0_raw).view(1, 1, out_h, 1)
    wx = (xx - x0_raw).view(1, 1, 1, out_w)
    y0 = torch.clamp(y0_raw.to(torch.long), 0, in_h - 1)
    x0 = torch.clamp(x0_raw.to(torch.long), 0, in_w - 1)
    y1 = torch.clamp(y0_raw.to(torch.long) + 1, 0, in_h - 1)
    x1 = torch.clamp(x0_raw.to(torch.long) + 1, 0, in_w - 1)
    xf = q.to(torch.float32)
    v00 = torch.index_select(torch.index_select(xf, 2, y0), 3, x0)
    v01 = torch.index_select(torch.index_select(xf, 2, y0), 3, x1)
    v10 = torch.index_select(torch.index_select(xf, 2, y1), 3, x0)
    v11 = torch.index_select(torch.index_select(xf, 2, y1), 3, x1)
    top = v00 * (1.0 - wx) + v01 * wx
    bottom = v10 * (1.0 - wx) + v11 * wx
    return top * (1.0 - wy) + bottom * wy


class FakeQuantDequantFn(torch.autograd.Function):
    @staticmethod
    def forward(
        ctx,
        x: torch.Tensor,
        scale: torch.Tensor,
        zero_point: torch.Tensor,
        qmin: int,
        qmax: int,
        axis: int,
    ) -> torch.Tensor:
        scale = torch.clamp(scale.to(device=x.device, dtype=x.dtype), min=1.0e-12)
        zero_point = zero_point.to(device=x.device)
        if axis >= 0:
            view_shape = [1] * x.ndim
            view_shape[axis] = scale.numel()
            q_scale = scale.reshape(view_shape)
            q_zero = zero_point.reshape(view_shape).to(dtype=x.dtype)
        else:
            q_scale = scale
            q_zero = zero_point.to(dtype=x.dtype)
        q = torch.round(x / q_scale + q_zero).clamp(qmin, qmax)
        y = (q - q_zero) * q_scale
        return x + (y - x).detach()

    @staticmethod
    def backward(ctx, grad_output: torch.Tensor):
        return grad_output, None, None, None, None, None

    @staticmethod
    def symbolic(g, x, scale, zero_point, qmin, qmax, axis):
        if axis >= 0:
            q = g.op("QuantizeLinear", x, scale, zero_point, axis_i=axis)
            return g.op("DequantizeLinear", q, scale, zero_point, axis_i=axis)
        q = g.op("QuantizeLinear", x, scale, zero_point)
        return g.op("DequantizeLinear", q, scale, zero_point)


class TensorFakeQuant(nn.Module):
    """Per-tensor activation fake quant with max-abs/min-max observer."""

    def __init__(self, *, unsigned: bool = False, eps: float = 1.0e-6) -> None:
        super().__init__()
        self.unsigned = unsigned
        self.eps = eps
        self.enabled = True
        self.observer_enabled = False
        self.register_buffer("amax", torch.tensor(1.0, dtype=torch.float32))
        zp_dtype = torch.uint8 if unsigned else torch.int8
        self.register_buffer("zero_point", torch.tensor(0, dtype=zp_dtype))
        self.register_buffer("export_scale", torch.tensor(1.0, dtype=torch.float32))
        # Default-off ScaleTune hook. Existing checkpoints do not contain this
        # parameter, so loaders allow it to be missing and keep the initial zero
        # delta. When a ScaleTune checkpoint is saved, the learned delta becomes
        # part of the normal state_dict and export_quantizer_scales() sees the
        # adjusted scale without changing the relay/parser format.
        self.log_scale_delta = nn.Parameter(torch.zeros((), dtype=torch.float32), requires_grad=False)
        self.use_export_scale = False
        self.scale_delta_folded = False
        object.__setattr__(self, "_scale_source_ref", None)
        object.__setattr__(self, "_runtime_q", None)

    @property
    def qmin(self) -> int:
        return 0 if self.unsigned else -127

    @property
    def qmax(self) -> int:
        return 255 if self.unsigned else 127

    def enable_observer(self) -> None:
        self.observer_enabled = True

    def disable_observer(self) -> None:
        self.observer_enabled = False

    def enable_fake_quant(self) -> None:
        self.enabled = True

    def disable_fake_quant(self) -> None:
        self.enabled = False

    def reset_observer(self) -> None:
        self.amax.fill_(self.eps)
        self.clear_runtime_q()

    def bind_scale_source(self, source: "TensorFakeQuant") -> None:
        object.__setattr__(self, "_scale_source_ref", weakref.ref(source))

    def clear_scale_source(self) -> None:
        object.__setattr__(self, "_scale_source_ref", None)

    def scale_source(self) -> "TensorFakeQuant | None":
        ref = getattr(self, "_scale_source_ref", None)
        return ref() if ref is not None else None

    def set_runtime_q(self, q: torch.Tensor) -> None:
        object.__setattr__(self, "_runtime_q", q.detach())

    def clear_runtime_q(self) -> None:
        object.__setattr__(self, "_runtime_q", None)

    def runtime_q(self) -> torch.Tensor | None:
        q = getattr(self, "_runtime_q", None)
        return q if isinstance(q, torch.Tensor) else None

    def _observe(self, x: torch.Tensor) -> None:
        with torch.no_grad():
            if self.unsigned:
                current = torch.clamp(x.detach().max(), min=self.eps)
            else:
                current = torch.clamp(x.detach().abs().max(), min=self.eps)
            self.amax.copy_(torch.maximum(self.amax, current.to(self.amax)))

    def scale(self) -> torch.Tensor:
        source = self.scale_source()
        if source is not None:
            return source.scale()
        if self.use_export_scale:
            base = torch.clamp(self.export_scale, min=self.eps)
            if self.scale_delta_folded:
                return base
        else:
            denom = float(self.qmax if self.unsigned else 127)
            base = torch.clamp(self.amax, min=self.eps) / denom
        delta = torch.clamp(self.log_scale_delta.to(device=base.device, dtype=base.dtype), -1.5, 1.5)
        return torch.clamp(base * torch.exp(delta), min=self.eps)

    def learnable_fake_quant(self, x: torch.Tensor) -> torch.Tensor:
        """Fake-quant path that lets the scalar scale receive gradients.

        FakeQuantDequantFn intentionally ignores scale gradients, which is good
        for ordinary QAT but makes ScaleTune impossible. This path keeps the
        same round/clip forward value while using an STE expression that
        preserves a practical gradient for log_scale_delta.
        """

        scale = torch.clamp(self.scale().to(device=x.device, dtype=x.dtype), min=self.eps)
        zero = self.zero_point.to(device=x.device, dtype=x.dtype)
        q_float = x / scale + zero
        q_exact = torch.clamp(torch.round(q_float), self.qmin, self.qmax)
        q_ste = q_float + (q_exact - q_float).detach()
        return (q_ste - zero) * scale

    def freeze_export_scale(self) -> None:
        with torch.no_grad():
            self.export_scale.copy_(self.scale().detach().to(self.export_scale))
            self.log_scale_delta.zero_()
            self.scale_delta_folded = True
        self.use_export_scale = True

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        if self.observer_enabled and self.scale_source() is None:
            self._observe(x)
        if not self.enabled:
            return x
        if self.log_scale_delta.requires_grad and self.scale_source() is None:
            return self.learnable_fake_quant(x)
        return FakeQuantDequantFn.apply(x, self.scale(), self.zero_point, self.qmin, self.qmax, -1)


class ChannelWeightFakeQuant(nn.Module):
    """Per-output-channel symmetric int8 weight fake quant, axis=0."""

    def __init__(self, out_channels: int, *, eps: float = 1.0e-6) -> None:
        super().__init__()
        self.eps = eps
        self.enabled = True
        self.register_buffer("amax", torch.ones(out_channels, dtype=torch.float32))
        self.register_buffer("zero_point", torch.zeros(out_channels, dtype=torch.int8))
        self.register_buffer("export_scale", torch.ones(out_channels, dtype=torch.float32))
        self.use_export_scale = False

    def refresh(self, weight: torch.Tensor) -> None:
        with torch.no_grad():
            current = weight.detach().abs().flatten(1).max(dim=1).values.clamp(min=self.eps)
            self.amax.copy_(current.to(self.amax))

    def scale(self) -> torch.Tensor:
        if self.use_export_scale:
            return torch.clamp(self.export_scale, min=self.eps)
        return torch.clamp(self.amax, min=self.eps) / 127.0

    def freeze_export_scale(self) -> None:
        with torch.no_grad():
            self.export_scale.copy_((torch.clamp(self.amax, min=self.eps) / 127.0).to(self.export_scale))
        self.use_export_scale = True

    def forward(self, weight: torch.Tensor) -> torch.Tensor:
        if not self.enabled:
            return weight
        return FakeQuantDequantFn.apply(weight, self.scale(), self.zero_point, -127, 127, 0)


class QuantConv2d(nn.Conv2d):
    def __init__(
        self,
        conv: nn.Conv2d,
        *,
        quantize_input: bool = True,
        quantize_weight: bool = True,
        quantize_output: bool = True,
    ) -> None:
        super().__init__(
            conv.in_channels,
            conv.out_channels,
            conv.kernel_size,
            conv.stride,
            conv.padding,
            conv.dilation,
            conv.groups,
            conv.bias is not None,
            conv.padding_mode,
        )
        self.weight.data.copy_(conv.weight.data)
        if conv.bias is not None and self.bias is not None:
            self.bias.data.copy_(conv.bias.data)
        self.input_quant = TensorFakeQuant(unsigned=False)
        self.weight_quant = ChannelWeightFakeQuant(conv.out_channels)
        self.output_quant = TensorFakeQuant(unsigned=False)
        self.quantize_input = quantize_input
        self.quantize_weight = quantize_weight
        self.quantize_output = quantize_output
        self.backend_integer_forward = False
        self.backend_uint8_direct_input = False
        self.backend_clip_min = -127
        object.__setattr__(self, "_backend_input_q_scale_ref", None)
        self.weight_quant.refresh(self.weight)

    def set_backend_qat(
        self,
        enabled: bool,
        *,
        uint8_direct_input: bool = False,
        clip_min: int = -127,
    ) -> None:
        self.backend_integer_forward = bool(enabled)
        self.backend_uint8_direct_input = bool(uint8_direct_input)
        self.backend_clip_min = int(clip_min)

    def bind_backend_input_q_scale_source(self, source: TensorFakeQuant) -> None:
        object.__setattr__(self, "_backend_input_q_scale_ref", weakref.ref(source))

    def clear_backend_input_q_scale_source(self) -> None:
        object.__setattr__(self, "_backend_input_q_scale_ref", None)

    def backend_input_q_scale_source(self) -> TensorFakeQuant | None:
        ref = getattr(self, "_backend_input_q_scale_ref", None)
        return ref() if ref is not None else None

    def _surrogate_input(self, x: torch.Tensor) -> torch.Tensor:
        if self.backend_integer_forward and self.backend_uint8_direct_input:
            return round_clip_ste(x, 0.0, 255.0)
        if self.quantize_input:
            return self.input_quant(x)
        return x

    def _backend_exact_forward(self, x: torch.Tensor) -> torch.Tensor:
        if not (self.quantize_weight and self.quantize_output):
            raise RuntimeError("backend integer Conv requires quantized weight and output")

        if self.backend_uint8_direct_input:
            q_scale = torch.ones((), dtype=torch.float32, device=x.device)
            requant_x_scale = q_scale
            x_q = round_clip(x.to(torch.float64), 0.0, 255.0).to(torch.float32).contiguous()
        else:
            q_scale_source = self.backend_input_q_scale_source()
            q_scale = q_scale_source.scale() if q_scale_source is not None else self.input_quant.scale()
            requant_x_scale = self.input_quant.scale()
            runtime_q = q_scale_source.runtime_q() if q_scale_source is not None else self.input_quant.runtime_q()
            if runtime_q is not None and tuple(runtime_q.shape) == tuple(x.shape):
                x_q = runtime_q.to(device=x.device, dtype=torch.float32).contiguous()
            else:
                x_q = quantize_s8_from_scale(x, q_scale, clip_min=self.backend_clip_min).contiguous()

        out_channels = int(self.weight.shape[0])
        w_scale = _channel_scale(self.weight_quant.scale(), out_channels, device=x.device, dtype=torch.float64)
        y_scale = _scalar_scale(self.output_quant.scale(), device=x.device, dtype=torch.float64)
        requant_x = _scalar_scale(requant_x_scale, device=x.device, dtype=torch.float64)

        w_q = round_clip(
            self.weight.to(torch.float64) / w_scale.view(-1, 1, 1, 1),
            -127.0,
            127.0,
        ).to(torch.float32).contiguous()
        if isinstance(self.padding, tuple) and len(self.padding) == 2:
            if any(self.padding):
                x_conv = F.pad(x_q, (self.padding[1], self.padding[1], self.padding[0], self.padding[0]))
            else:
                x_conv = x_q
            padding = (0, 0)
        elif isinstance(self.padding, str):
            x_conv = x_q
            padding = self.padding
        elif self.padding:
            pad = int(self.padding)
            x_conv = F.pad(x_q, (pad, pad, pad, pad))
            padding = 0
        else:
            x_conv = x_q
            padding = self.padding
        acc = F.conv2d(x_conv, w_q, None, self.stride, padding, self.dilation, self.groups).to(torch.float64)
        if self.bias is None:
            bias_q = torch.zeros((out_channels,), dtype=torch.float64, device=x.device)
        else:
            bias_q = torch.round(self.bias.to(torch.float64) / (requant_x * w_scale))
        acc = acc + bias_q.view(1, -1, 1, 1)
        real_multiplier = (
            requant_x.to(torch.float32) * w_scale.to(torch.float32) / y_scale.to(torch.float32)
        ).to(torch.float64)
        y_q = requant_by_scale_torch(
            acc,
            real_multiplier,
            max_m=32767,
            clip=True,
            clip_min=self.backend_clip_min,
            clip_max=127,
        )
        self.output_quant.set_runtime_q(y_q)
        return y_q.to(torch.float64) * y_scale

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        x_raw = x
        x = self._surrogate_input(x)
        weight = self.weight_quant(self.weight) if self.quantize_weight else self.weight
        y = F.conv2d(x, weight, self.bias, self.stride, self.padding, self.dilation, self.groups)
        if self.quantize_output:
            y = self.output_quant(y)
        if self.backend_integer_forward and self.quantize_weight and self.quantize_output:
            exact = self._backend_exact_forward(x_raw)
            y = ste_replace(y, exact)
        return y


class QuantLeakyRelu(nn.Module):
    def __init__(
        self,
        negative_slope: float = 0.05,
        *,
        quantize_output: bool = True,
        input_scale_quant: TensorFakeQuant | None = None,
    ) -> None:
        super().__init__()
        self.negative_slope = negative_slope
        self.output_quant = TensorFakeQuant(unsigned=False)
        self.quantize_output = quantize_output
        self.backend_integer_forward = False
        self.backend_clip_min = -127
        if input_scale_quant is not None:
            self.output_quant.bind_scale_source(input_scale_quant)

    def set_backend_qat(self, enabled: bool, *, clip_min: int = -127) -> None:
        self.backend_integer_forward = bool(enabled)
        self.backend_clip_min = int(clip_min)

    def _backend_exact_forward(self, x: torch.Tensor) -> torch.Tensor:
        scale = _scalar_scale(self.output_quant.scale(), device=x.device, dtype=torch.float64)
        source = self.output_quant.scale_source()
        runtime_q = source.runtime_q() if source is not None else None
        if runtime_q is not None and tuple(runtime_q.shape) == tuple(x.shape):
            q = runtime_q.to(device=x.device, dtype=torch.float64)
        else:
            q = round_clip(x.to(torch.float64) / scale, self.backend_clip_min, 127.0)
        alpha_q11 = int(round(self.negative_slope * float(1 << 11)))
        neg = torch.round(q * float(alpha_q11) / float(1 << 11))
        yq = torch.where(q >= 0, q, neg)
        yq = torch.clamp(yq, float(self.backend_clip_min), 127.0)
        self.output_quant.set_runtime_q(yq.to(torch.float32))
        return yq * scale

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        y = F.leaky_relu(x, negative_slope=self.negative_slope, inplace=False)
        if self.quantize_output:
            y = self.output_quant(y)
        if self.backend_integer_forward and self.quantize_output:
            y = ste_replace(y, self._backend_exact_forward(x))
        return y


class QuantAdd(nn.Module):
    """Explicit QAT boundary for residual/add nodes.

    Relay side must requant both inputs to a controlled add scale before the
    int32 add. Training side mirrors that by placing a fake quant on each input
    and another one on the add output.
    """

    def __init__(self, *, quantize_inputs: bool = True, quantize_output: bool = True) -> None:
        super().__init__()
        self.lhs_quant = TensorFakeQuant(unsigned=False)
        self.rhs_quant = TensorFakeQuant(unsigned=False)
        self.output_quant = TensorFakeQuant(unsigned=False)
        self.quantize_inputs = quantize_inputs
        self.quantize_output = quantize_output
        self.backend_integer_forward = False
        self.backend_clip_min = -127

    def set_backend_qat(self, enabled: bool, *, clip_min: int = -127) -> None:
        self.backend_integer_forward = bool(enabled)
        self.backend_clip_min = int(clip_min)

    def _backend_exact_forward(self, lhs: torch.Tensor, rhs: torch.Tensor) -> torch.Tensor:
        lhs_scale = _scalar_scale(self.lhs_quant.scale(), device=lhs.device, dtype=torch.float64)
        rhs_scale = _scalar_scale(self.rhs_quant.scale(), device=lhs.device, dtype=torch.float64)
        out_scale = _scalar_scale(self.output_quant.scale(), device=lhs.device, dtype=torch.float64)
        mid_scale = torch.maximum(lhs_scale, rhs_scale)
        lhs_source = self.lhs_quant.scale_source()
        rhs_source = self.rhs_quant.scale_source()
        lhs_runtime_q = lhs_source.runtime_q() if lhs_source is not None else self.lhs_quant.runtime_q()
        rhs_runtime_q = rhs_source.runtime_q() if rhs_source is not None else self.rhs_quant.runtime_q()
        if lhs_runtime_q is not None and tuple(lhs_runtime_q.shape) == tuple(lhs.shape):
            lhs_q = lhs_runtime_q.to(device=lhs.device, dtype=torch.float64)
        else:
            lhs_q = round_clip(lhs.to(torch.float64) / lhs_scale, self.backend_clip_min, 127.0)
        if rhs_runtime_q is not None and tuple(rhs_runtime_q.shape) == tuple(rhs.shape):
            rhs_q = rhs_runtime_q.to(device=rhs.device, dtype=torch.float64)
        else:
            rhs_q = round_clip(rhs.to(torch.float64) / rhs_scale, self.backend_clip_min, 127.0)
        lhs_mid = requant_by_scale_torch(
            lhs_q,
            lhs_scale / mid_scale,
            max_m=127,
            clip=True,
            clip_min=self.backend_clip_min,
            clip_max=127,
        )
        rhs_mid = requant_by_scale_torch(
            rhs_q,
            rhs_scale / mid_scale,
            max_m=127,
            clip=True,
            clip_min=self.backend_clip_min,
            clip_max=127,
        )
        raw = lhs_mid.to(torch.float64) + rhs_mid.to(torch.float64)
        yq = requant_by_scale_torch(
            raw,
            mid_scale / out_scale,
            max_m=32767,
            clip=True,
            clip_min=self.backend_clip_min,
            clip_max=127,
        )
        self.output_quant.set_runtime_q(yq)
        return yq.to(torch.float64) * out_scale

    def forward(self, lhs: torch.Tensor, rhs: torch.Tensor) -> torch.Tensor:
        lhs_raw, rhs_raw = lhs, rhs
        if self.quantize_inputs:
            lhs = self.lhs_quant(lhs)
            rhs = self.rhs_quant(rhs)
        y = lhs + rhs
        if self.quantize_output:
            y = self.output_quant(y)
        if self.backend_integer_forward and self.quantize_output:
            y = ste_replace(y, self._backend_exact_forward(lhs_raw, rhs_raw))
        return y


class QuantMul(nn.Module):
    """Explicit QAT boundary for ESA feature * sigmoid mask.

    v2.0 keeps the sigmoid/mul island in floating point, then requants the
    product for the next int8 conv. The mask fake quant is off by default.
    """

    def __init__(self, *, quantize_feature: bool = False, quantize_mask: bool = False, quantize_output: bool = True) -> None:
        super().__init__()
        self.feature_quant = TensorFakeQuant(unsigned=False)
        self.mask_quant = TensorFakeQuant(unsigned=True)
        self.output_quant = TensorFakeQuant(unsigned=False)
        self.quantize_feature = quantize_feature
        self.quantize_mask = quantize_mask
        self.quantize_output = quantize_output

    def forward(self, feature: torch.Tensor, mask: torch.Tensor) -> torch.Tensor:
        if self.quantize_feature:
            feature = self.feature_quant(feature)
        if self.quantize_mask:
            mask = self.mask_quant(mask)
        y = feature * mask
        if self.quantize_output:
            y = self.output_quant(y)
        return y


@dataclass
class QuantModuleReport:
    activation_quantizers: int
    weight_quantizers: int
    quant_convs: int
    quant_adds: int
    quant_muls: int
    quant_activations: int


def iter_activation_quantizers(model: nn.Module) -> Iterable[TensorFakeQuant]:
    for module in model.modules():
        if isinstance(module, TensorFakeQuant):
            yield module


def iter_effective_activation_quantizers(model: nn.Module) -> Iterable[TensorFakeQuant]:
    """Yield activation quantizers whose own scale is actually consumed.

    Relay-first training binds many Leaky/Add/ESA quantizers to an upstream
    scale source. Those bound modules should not get independent ScaleTune
    parameters because their local scale() delegates to the source.
    """

    for module in iter_activation_quantizers(model):
        if module.scale_source() is None:
            yield module


def iter_weight_quantizers(model: nn.Module) -> Iterable[ChannelWeightFakeQuant]:
    for module in model.modules():
        if isinstance(module, ChannelWeightFakeQuant):
            yield module


def enable_observers(model: nn.Module, *, reset: bool = False) -> None:
    for module in iter_activation_quantizers(model):
        if reset:
            module.reset_observer()
        module.enable_observer()
        module.disable_fake_quant()


def disable_observers_enable_quant(model: nn.Module) -> None:
    for module in iter_activation_quantizers(model):
        module.disable_observer()
        module.enable_fake_quant()


def set_fake_quant_enabled(model: nn.Module, enabled: bool) -> None:
    for module in list(iter_activation_quantizers(model)) + list(iter_weight_quantizers(model)):
        module.enabled = enabled


def refresh_weight_amax(model: nn.Module) -> None:
    for module in model.modules():
        if isinstance(module, QuantConv2d):
            module.weight_quant.refresh(module.weight)


def freeze_quantizer_scales_for_export(model: nn.Module) -> None:
    for module in list(iter_activation_quantizers(model)) + list(iter_weight_quantizers(model)):
        module.freeze_export_scale()


def set_activation_scale_learning(model: nn.Module, enabled: bool) -> list[str]:
    """Enable/disable gradients on effective activation scale deltas."""

    names: list[str] = []
    for name, module in model.named_modules():
        if isinstance(module, TensorFakeQuant):
            module.log_scale_delta.requires_grad_(False)
            if enabled and module.scale_source() is None:
                module.log_scale_delta.requires_grad_(True)
                names.append(name)
    return names


def activation_scale_regularization(model: nn.Module) -> torch.Tensor:
    """Mean squared log-scale delta for ScaleTune regularization."""

    losses = [
        module.log_scale_delta.pow(2)
        for module in iter_effective_activation_quantizers(model)
        if module.log_scale_delta.requires_grad
    ]
    if not losses:
        device = next(model.parameters()).device
        return torch.zeros((), device=device)
    return torch.stack([loss.reshape(()) for loss in losses]).mean()


def quant_module_report(model: nn.Module) -> QuantModuleReport:
    return QuantModuleReport(
        activation_quantizers=sum(1 for _ in iter_activation_quantizers(model)),
        weight_quantizers=sum(1 for _ in iter_weight_quantizers(model)),
        quant_convs=sum(1 for m in model.modules() if isinstance(m, QuantConv2d)),
        quant_adds=sum(1 for m in model.modules() if isinstance(m, QuantAdd)),
        quant_muls=sum(1 for m in model.modules() if isinstance(m, QuantMul)),
        quant_activations=sum(1 for m in model.modules() if isinstance(m, QuantLeakyRelu)),
    )


def export_quantizer_scales(model: nn.Module) -> dict[str, dict[str, object]]:
    scales: dict[str, dict[str, object]] = {}
    for name, module in model.named_modules():
        if isinstance(module, TensorFakeQuant):
            scale = module.scale().detach().cpu()
            scales[name] = {
                "type": "activation",
                "unsigned": module.unsigned,
                "scale_shape": list(scale.shape),
                "scale": scale.reshape(-1).tolist(),
                "amax": module.amax.detach().cpu().reshape(-1).tolist(),
            }
        elif isinstance(module, ChannelWeightFakeQuant):
            scale = module.scale().detach().cpu()
            scales[name] = {
                "type": "weight",
                "axis": 0,
                "scale_shape": list(scale.shape),
                "scale": scale.reshape(-1).tolist(),
                "amax": module.amax.detach().cpu().reshape(-1).tolist(),
            }
    return scales
