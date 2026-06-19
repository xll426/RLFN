#!/usr/bin/env python3
from __future__ import annotations

import argparse
import sys
from pathlib import Path

import torch

THIS_DIR = Path(__file__).resolve().parent
QAT_ROOT = THIS_DIR.parent
if str(QAT_ROOT) not in sys.path:
    sys.path.insert(0, str(QAT_ROOT))

from export_rlfn_qdq import load_qat_model  # noqa: E402
from single_image_sr_io import load_lr_y_input, parse_shape, save_output_bundle, write_json  # noqa: E402


@torch.no_grad()
def run_backend_qat(args: argparse.Namespace, x_u8) -> torch.Tensor:
    """Run the checkpoint through the same semantic path used for deployment.

    `backend_qat=True` is the important switch here. It binds fake-quant scales
    and the uint8 output tail so PyTorch follows the relay-first integer
    semantics as closely as the training model allows. This is the PTH output
    that should be compared with relay-first ONNX; a plain PyTorch forward is
    not the deployment reference.
    """

    torch.backends.mkldnn.enabled = False
    device = torch.device(args.device)
    model, meta = load_qat_model(
        args.checkpoint,
        args.teacher,
        device,
        float_final_conv=None,
        quantize_mask=None,
        leaky_keep_input_scale=None,
        backend_qat=True,
        backend_scale_bindings=True,
        backend_output_uint8=True,
    )
    model.eval()
    y = model(torch.from_numpy(x_u8.astype("float32")).to(device))
    return y.detach().cpu(), meta


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Run one LR Y image through a QAT PTH checkpoint with backend-QAT semantics.")
    parser.add_argument("--checkpoint", type=Path, required=True)
    parser.add_argument("--teacher", type=Path, default=Path("/mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth"))
    parser.add_argument("--image", type=Path, default=None, help="RGB image path; converted to Y uint8.")
    parser.add_argument("--input-npy", type=Path, default=None, help="Direct NCHW uint8 input npy.")
    parser.add_argument("--input-bin", type=Path, default=None, help="Direct NCHW uint8 input bin.")
    parser.add_argument("--input-shape", default="1,1,160,240")
    parser.add_argument("--out-dir", type=Path, required=True)
    parser.add_argument("--prefix", default="pth_backend_qat")
    parser.add_argument("--device", default="cpu")
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    input_shape = parse_shape(args.input_shape, (1, 1, 160, 240))
    # Prefer --input-npy/--input-bin for numeric comparisons so this PTH run and
    # relay-first ONNX consume the exact same uint8 tensor.
    x_u8, input_source = load_lr_y_input(
        image=args.image,
        input_npy=args.input_npy,
        input_bin=args.input_bin,
        input_shape=input_shape,
    )
    y, meta = run_backend_qat(args, x_u8)
    files = save_output_bundle(args.out_dir, args.prefix, y.numpy())
    summary = {
        "mode": "pytorch_backend_qat",
        "checkpoint": str(args.checkpoint),
        "teacher": str(args.teacher),
        "input_source": input_source,
        "input_shape": list(x_u8.shape),
        "output_shape": list(y.shape),
        "files": files,
        "checkpoint_meta": meta,
    }
    write_json(args.out_dir / f"{args.prefix}_summary.json", summary)
    print(f"[PTH] wrote {files['npy']}")
    print(f"[PTH] wrote {files['bin']}")
    print(f"[PTH] wrote {files['png']}")


if __name__ == "__main__":
    main()
