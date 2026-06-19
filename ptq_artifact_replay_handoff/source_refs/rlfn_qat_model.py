from __future__ import annotations

import copy
from collections import OrderedDict
from pathlib import Path
from typing import Any

import torch
import torch.nn as nn
import torch.nn.functional as F

from quant_ops import (
    QuantAdd,
    QuantConv2d,
    QuantLeakyRelu,
    QuantMul,
    TensorFakeQuant,
    quantize_s8_from_scale,
    requant_by_scale_torch,
    resize_half_pixel_floor_q,
    round_clip,
    round_clip_ste,
    ste_replace,
)


def _copy_conv(
    conv: nn.Conv2d,
    *,
    quantize_input: bool = True,
    quantize_weight: bool = True,
    quantize_output: bool = True,
) -> QuantConv2d:
    return QuantConv2d(
        conv,
        quantize_input=quantize_input,
        quantize_weight=quantize_weight,
        quantize_output=quantize_output,
    )


class ESAQAT(nn.Module):
    def __init__(self, fp32_esa: nn.Module, *, quantize_mask: bool = False) -> None:
        super().__init__()
        self.conv1 = _copy_conv(fp32_esa.conv1)
        self.conv_f = _copy_conv(fp32_esa.conv_f)
        self.conv2 = _copy_conv(fp32_esa.conv2)
        self.conv3 = _copy_conv(fp32_esa.conv3)
        self.conv4 = _copy_conv(fp32_esa.conv4)
        self.add = QuantAdd()
        self.sigmoid = nn.Sigmoid()
        self.mul = QuantMul(quantize_feature=False, quantize_mask=quantize_mask, quantize_output=True)
        self.backend_qat = False
        self.backend_clip_min = -127

    def set_backend_qat(self, enabled: bool, *, clip_min: int = -127) -> None:
        self.backend_qat = bool(enabled)
        self.backend_clip_min = int(clip_min)
        self.conv1.set_backend_qat(enabled, clip_min=clip_min)
        self.conv_f.set_backend_qat(enabled, clip_min=clip_min)
        self.conv2.set_backend_qat(enabled, clip_min=clip_min)
        self.conv3.set_backend_qat(enabled, clip_min=clip_min)
        self.conv4.set_backend_qat(enabled, clip_min=clip_min)
        self.add.set_backend_qat(enabled, clip_min=clip_min)

    def bind_backend_scale_sources(self, input_source: TensorFakeQuant) -> None:
        self.conv1.bind_backend_input_q_scale_source(input_source)
        self.conv2.bind_backend_input_q_scale_source(self.conv1.output_quant)
        self.conv3.clear_backend_input_q_scale_source()
        self.conv_f.bind_backend_input_q_scale_source(self.conv1.output_quant)
        self.conv4.bind_backend_input_q_scale_source(self.add.output_quant)
        self.add.lhs_quant.bind_scale_source(self.conv3.output_quant)
        self.add.rhs_quant.bind_scale_source(self.conv_f.output_quant)
        self.mul.feature_quant.bind_scale_source(input_source)

    def output_quant_source(self) -> TensorFakeQuant:
        return self.mul.output_quant

    def _backend_pool_requant(self, c2: torch.Tensor) -> torch.Tensor:
        c2_scale = self.conv2.output_quant.scale()
        c2_q = quantize_s8_from_scale(c2, c2_scale, clip_min=self.backend_clip_min)
        pool_q = F.max_pool2d(c2_q, kernel_size=7, stride=3)
        pool_exact = pool_q * c2_scale.to(device=c2.device, dtype=pool_q.dtype)
        pool_surrogate = F.max_pool2d(c2, kernel_size=7, stride=3)
        pool = ste_replace(pool_surrogate, pool_exact)

        if self.conv3.input_quant.observer_enabled:
            # Calibration must let conv3.input_quant see the real pool range.
            # Requanting through its just-reset eps scale would collapse the
            # observer to ~0 and poison the later int32 bias scale.
            self.conv3.input_quant.clear_runtime_q()
            return pool

        conv3_scale = self.conv3.input_quant.scale()
        pool_q = quantize_s8_from_scale(pool, c2_scale, clip_min=self.backend_clip_min)
        req_q = requant_by_scale_torch(
            pool_q,
            c2_scale.to(device=pool.device, dtype=torch.float64) / conv3_scale.to(device=pool.device, dtype=torch.float64),
            max_m=32767,
            clip=True,
            clip_min=self.backend_clip_min,
            clip_max=127,
        )
        self.conv3.input_quant.set_runtime_q(req_q)
        req_exact = req_q * conv3_scale.to(device=pool.device, dtype=req_q.dtype)
        return ste_replace(pool, req_exact)

    def _backend_resize(self, c3: torch.Tensor, out_h: int, out_w: int) -> torch.Tensor:
        c3_scale = self.conv3.output_quant.scale()
        c3_q = quantize_s8_from_scale(c3, c3_scale, clip_min=self.backend_clip_min)
        resized_q = resize_half_pixel_floor_q(c3_q, out_h, out_w)
        resized_q = round_clip(resized_q, self.backend_clip_min, 127.0)
        self.conv3.output_quant.set_runtime_q(resized_q)
        resized_exact = resized_q * c3_scale.to(device=c3.device, dtype=resized_q.dtype)
        resized_surrogate = F.interpolate(c3, (out_h, out_w), mode="bilinear", align_corners=False)
        return ste_replace(resized_surrogate, resized_exact)

    def _backend_mul(self, feature: torch.Tensor, c4: torch.Tensor) -> torch.Tensor:
        feature_scale = self.mul.feature_quant.scale()
        c4_scale = self.conv4.output_quant.scale()
        out_scale = self.mul.output_quant.scale()
        feature_source = self.mul.feature_quant.scale_source()
        feature_runtime_q = feature_source.runtime_q() if feature_source is not None else None
        c4_runtime_q = self.conv4.output_quant.runtime_q()
        if feature_runtime_q is not None and tuple(feature_runtime_q.shape) == tuple(feature.shape):
            feature_q = feature_runtime_q.to(device=feature.device, dtype=torch.float32)
        else:
            feature_q = quantize_s8_from_scale(feature, feature_scale, clip_min=self.backend_clip_min)
        if c4_runtime_q is not None and tuple(c4_runtime_q.shape) == tuple(c4.shape):
            c4_q = c4_runtime_q.to(device=c4.device, dtype=torch.float32)
        else:
            c4_q = quantize_s8_from_scale(c4, c4_scale, clip_min=self.backend_clip_min)

        c4_scale_h = c4_scale.to(device=c4.device, dtype=torch.float16).to(torch.float32)
        feature_scale_h = feature_scale.to(device=feature.device, dtype=torch.float16).to(torch.float32)
        mask = (c4_q.to(torch.float32) * c4_scale_h).to(torch.float16).to(torch.float32)
        mask = torch.sigmoid(mask).to(torch.float16).to(torch.float32)
        feat = (feature_q.to(torch.float32) * feature_scale_h).to(torch.float16).to(torch.float32)
        exact_float = (feat * mask).to(torch.float16).to(torch.float32)
        out_q = round_clip(
            exact_float.to(torch.float64) / out_scale.to(device=feature.device, dtype=torch.float64),
            self.backend_clip_min,
            127.0,
        )
        self.mul.output_quant.set_runtime_q(out_q.to(torch.float32))
        exact = out_q.to(torch.float32) * out_scale.to(device=feature.device, dtype=torch.float32)
        surrogate = self.mul(feature, self.sigmoid(c4))
        return ste_replace(surrogate, exact)

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        feature_fp = x
        c1_ = self.conv1(x)
        c1 = self.conv2(c1_)
        if self.backend_qat:
            v_max = self._backend_pool_requant(c1)
        else:
            v_max = F.max_pool2d(c1, kernel_size=7, stride=3)
        c3 = self.conv3(v_max)
        if self.backend_qat:
            c3 = self._backend_resize(c3, x.size(2), x.size(3))
        else:
            c3 = F.interpolate(c3, (x.size(2), x.size(3)), mode="bilinear", align_corners=False)
        cf = self.conv_f(c1_)
        c4 = self.conv4(self.add(c3, cf))
        if self.backend_qat:
            return self._backend_mul(feature_fp, c4)
        mask = self.sigmoid(c4)
        return self.mul(feature_fp, mask)


class RLFBQAT(nn.Module):
    def __init__(
        self,
        fp32_block: nn.Module,
        *,
        quantize_mask: bool = False,
        leaky_keep_input_scale: bool = True,
    ) -> None:
        super().__init__()
        self.c1_r = _copy_conv(fp32_block.c1_r)
        self.c2_r = _copy_conv(fp32_block.c2_r)
        self.c3_r = _copy_conv(fp32_block.c3_r)
        self.act = QuantLeakyRelu(
            0.05,
            input_scale_quant=self.c1_r.output_quant if leaky_keep_input_scale else None,
        )
        self.act_1 = QuantLeakyRelu(
            0.05,
            input_scale_quant=self.c2_r.output_quant if leaky_keep_input_scale else None,
        )
        self.act_2 = QuantLeakyRelu(
            0.05,
            input_scale_quant=self.c3_r.output_quant if leaky_keep_input_scale else None,
        )
        self.add = QuantAdd()
        self.c5 = _copy_conv(fp32_block.c5)
        self.esa = ESAQAT(fp32_block.esa, quantize_mask=quantize_mask)

    def set_backend_qat(self, enabled: bool, *, clip_min: int = -127) -> None:
        self.c1_r.set_backend_qat(enabled, clip_min=clip_min)
        self.c2_r.set_backend_qat(enabled, clip_min=clip_min)
        self.c3_r.set_backend_qat(enabled, clip_min=clip_min)
        self.act.set_backend_qat(enabled, clip_min=clip_min)
        self.act_1.set_backend_qat(enabled, clip_min=clip_min)
        self.act_2.set_backend_qat(enabled, clip_min=clip_min)
        self.add.set_backend_qat(enabled, clip_min=clip_min)
        self.c5.set_backend_qat(enabled, clip_min=clip_min)
        self.esa.set_backend_qat(enabled, clip_min=clip_min)

    def bind_backend_scale_sources(self, input_source: TensorFakeQuant) -> None:
        self.c1_r.bind_backend_input_q_scale_source(input_source)
        self.c2_r.bind_backend_input_q_scale_source(self.act.output_quant)
        self.c3_r.bind_backend_input_q_scale_source(self.act_1.output_quant)
        self.add.lhs_quant.bind_scale_source(self.act_2.output_quant)
        self.add.rhs_quant.bind_scale_source(input_source)
        self.c5.bind_backend_input_q_scale_source(self.add.output_quant)
        self.esa.bind_backend_scale_sources(self.c5.output_quant)

    def output_quant_source(self) -> TensorFakeQuant:
        return self.esa.output_quant_source()

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        out = self.act(self.c1_r(x))
        out = self.act_1(self.c2_r(out))
        out = self.act_2(self.c3_r(out))
        out = self.add(out, x)
        return self.esa(self.c5(out))


class RLFNSQAT(nn.Module):
    """Explicit RLFN-S x4 Y QAT graph.

    Module names intentionally mirror the original RLFN where weights exist:
    `conv_1`, `block_i.c*_r`, `block_i.esa.conv*`, `conv_2`,
    `upsampler.0`. QAT-only boundaries use stable names such as
    `block_i.add`, `block_i.esa.add`, and `block_i.esa.mul`.
    """

    def __init__(
        self,
        fp32_model: nn.Module,
        *,
        quantize_final_conv: bool = True,
        quantize_mask: bool = False,
        leaky_keep_input_scale: bool = True,
        backend_qat: bool = False,
        backend_scale_bindings: bool = False,
        backend_output_uint8: bool = False,
        backend_clip_min: int = -127,
    ) -> None:
        super().__init__()
        self.conv_1 = _copy_conv(fp32_model.conv_1)
        self.block_1 = RLFBQAT(fp32_model.block_1, quantize_mask=quantize_mask, leaky_keep_input_scale=leaky_keep_input_scale)
        self.block_2 = RLFBQAT(fp32_model.block_2, quantize_mask=quantize_mask, leaky_keep_input_scale=leaky_keep_input_scale)
        self.block_3 = RLFBQAT(fp32_model.block_3, quantize_mask=quantize_mask, leaky_keep_input_scale=leaky_keep_input_scale)
        self.block_4 = RLFBQAT(fp32_model.block_4, quantize_mask=quantize_mask, leaky_keep_input_scale=leaky_keep_input_scale)
        self.block_5 = RLFBQAT(fp32_model.block_5, quantize_mask=quantize_mask, leaky_keep_input_scale=leaky_keep_input_scale)
        self.block_6 = RLFBQAT(fp32_model.block_6, quantize_mask=quantize_mask, leaky_keep_input_scale=leaky_keep_input_scale)
        self.conv_2 = _copy_conv(fp32_model.conv_2)
        self.add = QuantAdd()

        if not isinstance(fp32_model.upsampler, nn.Sequential) or len(fp32_model.upsampler) != 2:
            raise TypeError("expected fp32_model.upsampler to be Conv2d + PixelShuffle")
        self.upsampler = nn.Sequential(
            _copy_conv(
                fp32_model.upsampler[0],
                quantize_input=quantize_final_conv,
                quantize_weight=quantize_final_conv,
                quantize_output=quantize_final_conv,
            ),
            copy.deepcopy(fp32_model.upsampler[1]),
        )
        self.quantize_final_conv = quantize_final_conv
        self.leaky_keep_input_scale = leaky_keep_input_scale
        self.backend_qat = bool(backend_qat)
        self.backend_output_uint8 = bool(backend_output_uint8)
        self.backend_clip_min = int(backend_clip_min)
        if backend_qat or backend_scale_bindings:
            self.bind_backend_scale_sources()
        self.set_backend_qat(backend_qat, output_uint8=backend_output_uint8, clip_min=backend_clip_min)

    def bind_backend_scale_sources(self) -> None:
        source = self.conv_1.output_quant
        for block in (self.block_1, self.block_2, self.block_3, self.block_4, self.block_5, self.block_6):
            block.bind_backend_scale_sources(source)
            source = block.output_quant_source()
        self.conv_2.bind_backend_input_q_scale_source(source)
        self.add.lhs_quant.bind_scale_source(self.conv_2.output_quant)
        self.add.rhs_quant.bind_scale_source(self.conv_1.output_quant)
        if isinstance(self.upsampler[0], QuantConv2d):
            self.upsampler[0].bind_backend_input_q_scale_source(self.add.output_quant)

    def set_backend_qat(
        self,
        enabled: bool,
        *,
        output_uint8: bool | None = None,
        clip_min: int = -127,
    ) -> None:
        self.backend_qat = bool(enabled)
        self.backend_clip_min = int(clip_min)
        if output_uint8 is not None:
            self.backend_output_uint8 = bool(output_uint8)
        self.conv_1.set_backend_qat(enabled, uint8_direct_input=True, clip_min=clip_min)
        for block in (self.block_1, self.block_2, self.block_3, self.block_4, self.block_5, self.block_6):
            block.set_backend_qat(enabled, clip_min=clip_min)
        self.conv_2.set_backend_qat(enabled, clip_min=clip_min)
        self.add.set_backend_qat(enabled, clip_min=clip_min)
        if isinstance(self.upsampler[0], QuantConv2d):
            self.upsampler[0].set_backend_qat(enabled, clip_min=clip_min)

    def forward(self, x: torch.Tensor, *, return_features: bool = False):
        features: OrderedDict[str, torch.Tensor] = OrderedDict()
        out_feature = self.conv_1(x)
        features["conv_1"] = out_feature

        out_b1 = self.block_1(out_feature)
        features["block_1"] = out_b1
        out_b2 = self.block_2(out_b1)
        features["block_2"] = out_b2
        out_b3 = self.block_3(out_b2)
        features["block_3"] = out_b3
        out_b4 = self.block_4(out_b3)
        features["block_4"] = out_b4
        out_b5 = self.block_5(out_b4)
        features["block_5"] = out_b5
        out_b6 = self.block_6(out_b5)
        features["block_6"] = out_b6

        conv_2 = self.conv_2(out_b6)
        features["conv_2"] = conv_2
        out_low_resolution = self.add(conv_2, out_feature)
        features["pre_upsampler"] = out_low_resolution
        output = self.upsampler(out_low_resolution)
        features["upsampler"] = output
        if self.backend_qat and self.backend_output_uint8:
            output = round_clip_ste(output, 0.0, 255.0)
        if return_features:
            return output, features
        return output


class RLFNFeatureWrapper(nn.Module):
    def __init__(self, fp32_model: nn.Module) -> None:
        super().__init__()
        self.model = fp32_model

    def forward(self, x: torch.Tensor, *, return_features: bool = False):
        features: OrderedDict[str, torch.Tensor] = OrderedDict()
        out_feature = self.model.conv_1(x)
        features["conv_1"] = out_feature
        out_b1 = self.model.block_1(out_feature)
        features["block_1"] = out_b1
        out_b2 = self.model.block_2(out_b1)
        features["block_2"] = out_b2
        out_b3 = self.model.block_3(out_b2)
        features["block_3"] = out_b3
        out_b4 = self.model.block_4(out_b3)
        features["block_4"] = out_b4
        out_b5 = self.model.block_5(out_b4)
        features["block_5"] = out_b5
        out_b6 = self.model.block_6(out_b5)
        features["block_6"] = out_b6
        conv_2 = self.model.conv_2(out_b6)
        features["conv_2"] = conv_2
        out_low_resolution = conv_2 + out_feature
        features["pre_upsampler"] = out_low_resolution
        output = self.model.upsampler(out_low_resolution)
        features["upsampler"] = output
        if return_features:
            return output, features
        return output


def qat_state_dict_for_fp32(qat_model: nn.Module) -> dict[str, torch.Tensor]:
    """Extract only Conv2d-compatible weight/bias tensors."""
    state = {}
    for name, tensor in qat_model.state_dict().items():
        if name.endswith(".weight") or name.endswith(".bias"):
            if "weight_quant" in name or "input_quant" in name or "output_quant" in name:
                continue
            if "lhs_quant" in name or "rhs_quant" in name or "feature_quant" in name or "mask_quant" in name:
                continue
            state[name] = tensor.detach().cpu()
    return state


def load_qat_checkpoint(model: nn.Module, path: Path, device: torch.device) -> dict[str, Any]:
    checkpoint = torch.load(path, map_location=device, weights_only=False)
    state = checkpoint["model"] if isinstance(checkpoint, dict) and "model" in checkpoint else checkpoint
    missing, unexpected = model.load_state_dict(state, strict=False)
    bad_missing = [
        key
        for key in missing
        if not key.endswith(".export_scale") and not key.endswith(".log_scale_delta")
    ]
    if bad_missing or unexpected:
        raise RuntimeError(f"QAT checkpoint mismatch: missing={bad_missing[:20]} unexpected={unexpected[:20]}")
    return checkpoint if isinstance(checkpoint, dict) else {"model": state}
