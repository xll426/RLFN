# QAT Relay-first best epoch 8 verification

This folder verifies the current QAT checkpoint without TyAssist PTQ:

```text
checkpoint: /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_FT/best.pth
checkpoint epoch: 8
checkpoint iteration: 6896
```

## Pipeline

The verified path is:

```text
QAT checkpoint weights/scales
-> exported QDQ/scales
-> parser conv_params
-> Relay-first ONNX using backend numeric semantics
-> backend reference replay exact check
-> DF2K tiled PSNR-Y with Relay-first ONNX
```

This is not a TyAssist PTQ calibration run. The old TyAssist `float_list` mixed
PTQ setting is not used here.

## Artifacts

```text
onnx/rlfn_x4_qat_v2_qdq.onnx
onnx/rlfn_x4_qat_v2_quant_scales.json
params/conv_params.json
params/conv_params.npz
onnx_relay_first/rlfn_x4_qat_relay_first_ft_best_epoch8_relay_first.onnx
onnx_relay_first/rlfn_x4_qat_v2_qdq_relay_first.report.json
verify_relay_first_consistency.json
verify_relay_first_consistency.md
eval_df2k_relay_first_onnx_max1/summary.json
```

## Exactness

Relay-first ONNX against backend replay:

```text
rmse=0
p99=0
max=0
mismatch=0.000000%
```

The ordinary exported QDQ ONNX is not equivalent to backend numerics:

```text
source QDQ rounded uint8 vs Relay-first uint8 mismatch=98.730306%
rmse=107.568985
p99=236
```

So downstream evaluation should use the Relay-first ONNX or an artifact produced
from the same backend semantics, not the ordinary QDQ ONNX.

## PSNR comparison

Same first DF2K valid image, tiled 160x240, overlap 32, crop border 4:

| model | path | PSNR-Y |
|---|---|---:|
| current QAT Relay-first ONNX | `analysis/qat_relay_first_ft_best_epoch8/onnx_relay_first/rlfn_x4_qat_relay_first_ft_best_epoch8_relay_first.onnx` | 27.735459 |
| current QAT PyTorch backend-qat checkpoint, whole image | `/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_FT/best.pth` | 27.752669 |
| previous pure INT PTQ percentile_0.9999 fixed JSON | `/mnt/d/molchip_SR/repos/RLFN/RLFNx4_yint_nox255/outputs_percentile_0p9999_300/nnp310/result/quantized.json` | 28.576597 |

On this comparable single-image tiled check, the current QAT Relay-first ONNX is
about 0.84 dB below the previous pure INT PTQ result.

Training validation log for the epoch 8 best checkpoint uses a different crop
validation protocol (`val_max_images=20`, `val_lr_crop_size=160`):

```text
psnr_y=26.594347
teacher_clean_score=39.495252
teacher_eval_psnr_db=31.403062
```

## Scale warning

The current checkpoint still exports 13 tiny scales (`~1e-6`):

```text
conv_1.input_quant
block_1..block_6 esa.conv3.input_quant
block_1..block_6 esa.mul.mask_quant
```

`qat_mixed_param_parser.py` emits a bias cast warning while converting these
scales. The Relay-first ONNX is exact against the current backend replay, but
these tiny scales are a likely reason the current QAT result is still weak.

## Commands

```bash
python export_rlfn_qdq.py \
  --checkpoint /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_FT/best.pth \
  --teacher /mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth \
  --out-dir analysis/qat_relay_first_ft_best_epoch8/onnx \
  --height 160 \
  --width 240 \
  --int8-final-conv

python optimize_qdq_to_qlinear.py \
  --input analysis/qat_relay_first_ft_best_epoch8/onnx/rlfn_x4_qat_v2_qdq.onnx \
  --output analysis/qat_relay_first_ft_best_epoch8/onnx/rlfn_x4_qat_v2_qlinear_extended.onnx \
  --level extended \
  --report analysis/qat_relay_first_ft_best_epoch8/onnx/rlfn_x4_qat_v2_qlinear_extended.report.json

python make_relay/qat_mixed_param_parser.py \
  --qdq analysis/qat_relay_first_ft_best_epoch8/onnx/rlfn_x4_qat_v2_qdq.onnx \
  --qlinear analysis/qat_relay_first_ft_best_epoch8/onnx/rlfn_x4_qat_v2_qlinear_extended.onnx \
  --scales analysis/qat_relay_first_ft_best_epoch8/onnx/rlfn_x4_qat_v2_quant_scales.json \
  --out-json analysis/qat_relay_first_ft_best_epoch8/params/conv_params.json \
  --out-npz analysis/qat_relay_first_ft_best_epoch8/params/conv_params.npz

python make_relay/generate_relay_first_qdq_onnx.py \
  --source-qdq analysis/qat_relay_first_ft_best_epoch8/onnx/rlfn_x4_qat_v2_qdq.onnx \
  --params-json analysis/qat_relay_first_ft_best_epoch8/params/conv_params.json \
  --params-npz analysis/qat_relay_first_ft_best_epoch8/params/conv_params.npz \
  --scales analysis/qat_relay_first_ft_best_epoch8/onnx/rlfn_x4_qat_v2_quant_scales.json \
  --out-dir analysis/qat_relay_first_ft_best_epoch8/onnx_relay_first \
  --out-name rlfn_x4_qat_relay_first_ft_best_epoch8_relay_first.onnx

python tools/compare_pytorch_relay_first.py \
  --onnx analysis/qat_relay_first_ft_best_epoch8/onnx_relay_first/rlfn_x4_qat_relay_first_ft_best_epoch8_relay_first.onnx \
  --params-json analysis/qat_relay_first_ft_best_epoch8/params/conv_params.json \
  --params-npz analysis/qat_relay_first_ft_best_epoch8/params/conv_params.npz \
  --scales analysis/qat_relay_first_ft_best_epoch8/onnx/rlfn_x4_qat_v2_quant_scales.json \
  --skip-qat \
  --out-json analysis/qat_relay_first_ft_best_epoch8/verify_relay_first_consistency.json

python tools/eval_relay_first_onnx_df2k.py \
  --onnx analysis/qat_relay_first_ft_best_epoch8/onnx_relay_first/rlfn_x4_qat_relay_first_ft_best_epoch8_relay_first.onnx \
  --out-dir analysis/qat_relay_first_ft_best_epoch8/eval_df2k_relay_first_onnx_max1 \
  --max-images 1
```

For full DF2K valid, remove `--max-images 1`.
