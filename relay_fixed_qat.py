"""Compatibility imports for the modular fixed-QAT implementation.

New code should import from `fixed_qat.*` directly.  This shim keeps older
one-off probes working while avoiding a second copy of the Relay semantics.
"""

from fixed_qat.model import TrainableRelayFixedQAT
from fixed_qat.relay_ops import (
    attrs_of,
    binary_out_dtype,
    cast_for_out_dtype_torch,
    depth_to_space_crd,
    half_ste,
    round_clip_ste,
    round_ste,
    safe_key,
    ste_replace,
    torch_conv2d_nchw,
    torch_max_pool2d,
    torch_resize_half_pixel_floor,
    torch_winograd1d_conv_nchw,
)

__all__ = [
    "TrainableRelayFixedQAT",
    "attrs_of",
    "binary_out_dtype",
    "cast_for_out_dtype_torch",
    "depth_to_space_crd",
    "half_ste",
    "round_clip_ste",
    "round_ste",
    "safe_key",
    "ste_replace",
    "torch_conv2d_nchw",
    "torch_max_pool2d",
    "torch_resize_half_pixel_floor",
    "torch_winograd1d_conv_nchw",
]
