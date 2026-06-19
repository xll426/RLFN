# QAT Relay-first FT v2 best epoch 9 check

This folder verifies the v2 QAT checkpoint:

```text
checkpoint: /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_FT_v2/best.pth
checkpoint epoch: 9
checkpoint iteration: 7758
best metric: teacher_clean_score=40.00020495473724
train validation psnr_y=26.689440473181826
```

## Scale health

The previous ESA calibration collapse is fixed for the real backend-sensitive
scales:

```text
block_1.esa.conv3.input_quant scale=0.17837733  amax=22.6539211
block_2.esa.conv3.input_quant scale=0.210875317 amax=26.7811661
block_3.esa.conv3.input_quant scale=0.147868142 amax=18.7792549
block_4.esa.conv3.input_quant scale=0.488796979 amax=62.0772171
block_5.esa.conv3.input_quant scale=0.276730537 amax=35.1447792
block_6.esa.conv3.input_quant scale=0.473980606 amax=60.1955376
```

The remaining tiny activation scales are:

```text
conv_1.input_quant
block_1..block_6.esa.mul.mask_quant
```

These are not the same failure mode: `conv_1` uses uint8-direct input in the
relay/backend path, and ESA mask quantization is disabled.

The parser still prints a cast warning because the ordinary QDQ `conv_1`
input scale is tiny. The uint8-direct conv1 params are normal, and the ESA
conv3 bias params no longer hit int32 boundaries:

```text
conv_1.uint8_direct_bias_int32 min=-14194 max=1548
block_1_esa_conv3.bias_int32  min=-12602 max=5417
block_2_esa_conv3.bias_int32  min=-3521  max=4171
block_3_esa_conv3.bias_int32  min=-4979  max=5774
block_4_esa_conv3.bias_int32  min=-1447  max=1733
block_5_esa_conv3.bias_int32  min=-4764  max=4948
block_6_esa_conv3.bias_int32  min=-5776  max=2863
```

## Relay consistency

Generated relay-first ONNX:

```text
analysis/qat_relay_first_ft_v2_best_epoch9/onnx_relay_first/rlfn_x4_qat_relay_first_ft_v2_best_epoch9_relay_first.onnx
```

Consistency:

```text
backend_ref vs ONNX output_uint8:
  rmse=0
  p99=0
  max=0
  mismatch=0.000000%

QAT PyTorch backend-qat rounded uint8 vs relay-first ONNX:
  rmse=0
  p99=0
  max=0
  mismatch=0.000000%
```

The ordinary QDQ export is still not a backend result:

```text
source QDQ rounded uint8 vs relay_first uint8 mismatch=98.579590%
```

## Single-image DF2K valid comparison

Same first DF2K valid image, tiled 160x240, overlap 32, crop border 4:

| model | path | PSNR-Y |
|---|---|---:|
| v2 QAT relay-first ONNX | `analysis/qat_relay_first_ft_v2_best_epoch9/onnx_relay_first/rlfn_x4_qat_relay_first_ft_v2_best_epoch9_relay_first.onnx` | 27.868175 |
| old QAT relay-first ONNX epoch8 | `analysis/qat_relay_first_ft_best_epoch8/onnx_relay_first/rlfn_x4_qat_relay_first_ft_best_epoch8_relay_first.onnx` | 27.735459 |
| pure INT PTQ percentile_0.9999 fixed JSON | `/mnt/d/molchip_SR/repos/RLFN/RLFNx4_yint_nox255/outputs_percentile_0p9999_300/nnp310/result/quantized.json` | 28.576597 |

So v2 QAT improved over the previous broken QAT by about `+0.13 dB`, but is
still about `-0.71 dB` below the requested PTQ baseline on this single-image
check.

The PTQ `quantized.onnx` contains TyTVM custom ops and cannot be run directly
with ONNX Runtime. The PTQ number above comes from its recorded TyTVM fixed
simulation:

```text
/mnt/d/molchip_SR/repos/RLFN/RLFNx4_yint_nox255/eval_df2k_quant_pure_int_percentile_0p9999_300/per_image_metrics.csv
```

## Current conclusion

Current v2 QAT no longer has the previous fatal ESA `conv3.input_quant` scale
collapse, and the relay artifact is numerically consistent with PyTorch
backend-QAT. It is still not better than the requested PTQ baseline in SR
quality.

The remaining likely issue is training objective/recipe, not export or relay
conversion:

```text
epoch 9 average losses:
task_loss    ~= 8.68
distill_loss ~= 4.26
feature_loss ~= 380.51 raw, 38.05 after weight 0.1
backend_loss ~= 1.98
```

The unnormalized feature MSE dominates the total loss after weighting. The
backend distill target is also built from the static
`make_relay/out_qat_params_leaky_keep` and `onnx_leaky_keep` artifacts, not
from the current student parameters.

Recommended next experiments:

```text
1. Reduce or normalize feature loss:
   --feature-loss-weight 0.02 or 0.01, or normalize each feature MSE by teacher
   feature RMS/variance.

2. Run an ablation with feature loss disabled:
   --feature-loss-weight 0.0
   This checks whether the feature term is preventing the backend-QAT model
   from adapting to integer semantics.

3. Lower backend_distill_weight at the start, or remove the static backend
   target during early epochs:
   Use HR + teacher output + light/normalized feature first, then add backend
   loss after quality stabilizes.

4. Select/check best by actual HR quality as well as teacher_clean_score:
   teacher_clean_score can improve while HR single-image PSNR still trails PTQ.
```

