from __future__ import annotations

import re
from typing import Any

import onnx
import torch
import torch.nn.functional as F


def attrs_of(node: onnx.NodeProto) -> dict[str, Any]:
    attrs: dict[str, Any] = {}
    for attr in node.attribute:
        if attr.type == onnx.AttributeProto.INT:
            attrs[attr.name] = int(attr.i)
        elif attr.type == onnx.AttributeProto.INTS:
            attrs[attr.name] = [int(v) for v in attr.ints]
        elif attr.type == onnx.AttributeProto.FLOAT:
            attrs[attr.name] = float(attr.f)
        elif attr.type == onnx.AttributeProto.STRING:
            attrs[attr.name] = attr.s.decode("utf-8")
    return attrs


def safe_key(name: str) -> str:
    out = re.sub(r"[^0-9A-Za-z_]+", "_", name).strip("_")
    return out or "tensor"


def ste_replace(surrogate: torch.Tensor, exact: torch.Tensor) -> torch.Tensor:
    """Use exact forward values while keeping surrogate gradients."""

    exact = exact.to(device=surrogate.device, dtype=surrogate.dtype)
    return surrogate + (exact - surrogate).detach()


def round_ste(x: torch.Tensor) -> torch.Tensor:
    return ste_replace(x, torch.round(x))


def round_clip_ste(x: torch.Tensor, min_value: float, max_value: float) -> torch.Tensor:
    return ste_replace(x, torch.clamp(torch.round(x), min_value, max_value))


def trunc_ste(x: torch.Tensor) -> torch.Tensor:
    xf = x.to(torch.float64)
    return ste_replace(xf, torch.trunc(xf))


def trunc_clip_ste(x: torch.Tensor, min_value: float, max_value: float) -> torch.Tensor:
    xf = x.to(torch.float64)
    return ste_replace(xf, torch.clamp(torch.trunc(xf), min_value, max_value))


def half_ste(x: torch.Tensor) -> torch.Tensor:
    return ste_replace(x, x.to(torch.float16).to(torch.float32))


def np_dtype_name(dtype: str | None) -> str:
    return {
        "float16": "float16",
        "float32": "float32",
        "float": "float32",
        "int8": "int8",
        "uint8": "uint8",
        "int16": "int16",
        "int24": "int32",
        "int32": "int32",
        "int64": "int64",
        "": "",
        None: "",
    }.get(dtype, "")


def cast_for_out_dtype_torch(x: torch.Tensor, dtype_name: str | None) -> torch.Tensor:
    """Match Relay `astype` semantics.

    This is intentionally truncation for integer casts.  Rounding belongs to
    explicit `round` / `round_right_shift` nodes.  This distinction is needed
    for ESA resize, where TOPI resize returns float math and then casts back to
    int8 with truncation.
    """

    dtype = np_dtype_name(dtype_name)
    if not dtype:
        return x
    if dtype == "float16":
        return half_ste(x)
    if dtype == "float32":
        return x.to(torch.float32)
    if dtype == "int8":
        return trunc_clip_ste(x, -128.0, 127.0)
    if dtype == "uint8":
        return trunc_clip_ste(x, 0.0, 255.0)
    if dtype in {"int16", "int32", "int64"}:
        return trunc_ste(x)
    return x


def binary_out_dtype(attrs: dict[str, Any]) -> str | None:
    dtype_name = attrs.get("out_dtype") or attrs.get("dtype")
    return np_dtype_name(dtype_name) or None


def torch_conv2d_nchw(x: torch.Tensor, w: torch.Tensor, attrs: dict[str, Any]) -> torch.Tensor:
    padding_attr = attrs.get("padding", attrs.get("pads", [0, 0]))
    if len(padding_attr) == 2:
        pads = (int(padding_attr[0]), int(padding_attr[1]), int(padding_attr[0]), int(padding_attr[1]))
    elif len(padding_attr) == 4:
        pads = tuple(int(v) for v in padding_attr)
    else:
        pads = (0, 0, 0, 0)
    strides = tuple(int(v) for v in attrs.get("strides", [1, 1]))
    dilations = tuple(int(v) for v in attrs.get("dilation", attrs.get("dilations", [1, 1])))
    groups = int(attrs.get("groups", attrs.get("group", 1)))
    xt = x.to(torch.float32)
    wt = w.to(torch.float32)
    if any(pads):
        xt = F.pad(xt, (pads[1], pads[3], pads[0], pads[2]))
    return F.conv2d(xt, wt, None, stride=strides, padding=0, dilation=dilations, groups=groups)


def torch_winograd1d_conv_nchw(x: torch.Tensor, u: torch.Tensor, attrs: dict[str, Any]) -> torch.Tensor:
    """Execute TyTVM's stored F(2,3) 1D Winograd conv reference."""

    strides = tuple(int(v) for v in attrs.get("strides", [1, 1]))
    dilation = tuple(int(v) for v in attrs.get("dilation", attrs.get("dilations", [1, 1])))
    groups = int(attrs.get("groups", attrs.get("group", 1)))
    padding_attr = attrs.get("padding", [0, 0])
    if strides != (1, 1) or dilation != (1, 1) or groups != 1:
        raise NotImplementedError("fallback inverse Winograd path is not implemented in trainable replay")
    if len(padding_attr) == 2:
        pad_h, pad_w = int(padding_attr[0]), int(padding_attr[1])
    elif len(padding_attr) == 4:
        pad_h, pad_w = int(padding_attr[0]), int(padding_attr[1])
    else:
        pad_h, pad_w = 0, 0
    if pad_h != 1 or pad_w != 1 or x.shape[-1] % 2 != 0:
        raise NotImplementedError("unsupported Winograd1D padding/width in trainable replay")

    xf = x.to(torch.float32)
    uf = u.to(torch.float32)
    xp = F.pad(xf, (pad_w, pad_w, pad_h, pad_h))
    n, _ic, out_h, out_w = x.shape
    oc = uf.shape[0]
    tiles = out_w // 2
    m = [torch.zeros((n, oc, out_h, tiles), dtype=torch.float32, device=x.device) for _ in range(4)]
    for kh in range(3):
        rows = slice(kh, kh + out_h)
        d0 = xp[:, :, rows, 0:out_w:2]
        d1 = xp[:, :, rows, 1 : out_w + 1 : 2]
        d2 = xp[:, :, rows, 2 : out_w + 2 : 2]
        d3 = xp[:, :, rows, 3 : out_w + 3 : 2]
        vals = (d0 - d2, d1 + d2, -d1 + d2, d1 - d3)
        for t in range(4):
            m[t] = m[t] + torch.einsum("niht,oi->noht", vals[t], uf[:, :, kh, t])
    y = torch.empty((n, oc, out_h, out_w), dtype=torch.float32, device=x.device)
    y[:, :, :, 0::2] = m[0] + m[1] + m[2]
    y[:, :, :, 1::2] = m[1] - m[2] - m[3]
    return y


def torch_max_pool2d(x: torch.Tensor, attrs: dict[str, Any]) -> torch.Tensor:
    pool = tuple(int(v) for v in attrs.get("pool_size", [1, 1]))
    strides = tuple(int(v) for v in attrs.get("strides", pool))
    padding = attrs.get("padding", [0, 0, 0, 0])
    pad = (int(padding[0]), int(padding[1])) if len(padding) != 0 else (0, 0)
    return F.max_pool2d(
        x.to(torch.float32),
        kernel_size=pool,
        stride=strides,
        padding=pad,
        ceil_mode=bool(attrs.get("ceil_mode", 0)),
    )


def torch_resize_half_pixel_floor(x: torch.Tensor, size: list[int]) -> torch.Tensor:
    """TOPI half-pixel bilinear resize with TyTVM LLVM float32 order.

    The algebra looks equivalent to PyTorch bilinear interpolation, but the
    scalar float32 operation order changes a small number of int8 truncation
    results.  This exact order is why the PyTorch replay can match fixed out.
    """

    out_h, out_w = int(size[0]), int(size[1])
    _n, _c, in_h, in_w = x.shape
    device = x.device
    y_scale = torch.tensor(float(in_h) / float(out_h), dtype=torch.float32, device=device)
    x_scale = torch.tensor(float(in_w) / float(out_w), dtype=torch.float32, device=device)
    y_offset = (y_scale * torch.tensor(0.5, dtype=torch.float32, device=device)) - torch.tensor(
        0.5, dtype=torch.float32, device=device
    )
    x_offset = (x_scale * torch.tensor(0.5, dtype=torch.float32, device=device)) - torch.tensor(
        0.5, dtype=torch.float32, device=device
    )
    y_one_minus_offset = torch.tensor(1.0, dtype=torch.float32, device=device) - y_offset
    x_one_minus_offset = torch.tensor(1.0, dtype=torch.float32, device=device) - x_offset

    y_out = torch.arange(out_h, dtype=torch.float32, device=device)
    x_out = torch.arange(out_w, dtype=torch.float32, device=device)
    y_mul = y_out * y_scale
    x_mul = x_out * x_scale
    yy = y_mul + y_offset
    xx = x_mul + x_offset
    y_floor_raw = torch.floor(yy)
    x_floor_raw = torch.floor(xx)
    y_ceil_raw = torch.ceil(yy)
    x_ceil_raw = torch.ceil(xx)

    wy = (y_mul - y_floor_raw.to(torch.float32)) + y_offset
    wx = (x_mul - x_floor_raw.to(torch.float32)) + x_offset
    one_minus_y = (y_floor_raw.to(torch.float32) - y_mul) + y_one_minus_offset
    one_minus_x = (x_floor_raw.to(torch.float32) - x_mul) + x_one_minus_offset

    y_floor = torch.clamp(y_floor_raw.to(torch.long), 0, in_h - 1)
    x_floor = torch.clamp(x_floor_raw.to(torch.long), 0, in_w - 1)
    y_ceil = torch.clamp(y_ceil_raw.to(torch.long), 0, in_h - 1)
    x_ceil = torch.clamp(x_ceil_raw.to(torch.long), 0, in_w - 1)
    xf = x.to(torch.float32)
    ceil_ceil = torch.index_select(torch.index_select(xf, 2, y_ceil), 3, x_ceil)
    ceil_floor = torch.index_select(torch.index_select(xf, 2, y_ceil), 3, x_floor)
    floor_ceil = torch.index_select(torch.index_select(xf, 2, y_floor), 3, x_ceil)
    floor_floor = torch.index_select(torch.index_select(xf, 2, y_floor), 3, x_floor)
    wx4 = wx.reshape(1, 1, 1, out_w)
    one_x4 = one_minus_x.reshape(1, 1, 1, out_w)
    wy4 = wy.reshape(1, 1, out_h, 1)
    one_y4 = one_minus_y.reshape(1, 1, out_h, 1)
    top = (ceil_floor * one_x4) + (ceil_ceil * wx4)
    bottom = (floor_floor * one_x4) + (floor_ceil * wx4)
    return (bottom * one_y4) + (top * wy4)


def depth_to_space_crd(x: torch.Tensor, block: int) -> torch.Tensor:
    n, c, h, w = x.shape
    out_c = c // (block * block)
    y = x.reshape(n, block, block, out_c, h, w)
    y = y.permute(0, 3, 4, 1, 5, 2)
    return y.reshape(n, out_c, h * block, w * block)
