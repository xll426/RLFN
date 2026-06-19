# Stage1 No Backend Norm Feature Summary

## Current Position

This run has finished training and export verification.

| item | result |
|---|---|
| checkpoint | `/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_STAGE1_NOBACKEND_NORMFEAT/best.pth` |
| best epoch | 10 |
| main change | removed backend loss, kept `--backend-qat`, changed feature imitation to `rms_norm_mse` |
| backend loss | `0.0` |
| train validation `psnr_y` | `26.593234` |
| historical train validation `teacher_clean_score` | `39.820307` |
| relay-first DF2K first-image PSNR-Y | `27.748694` |
| backend replay vs relay-first ONNX | `rmse=0`, `mismatch=0%` |
| PyTorch backend-QAT vs relay-first ONNX | `rmse=0`, `mismatch=0%` |

The deployment/export path is exact. The quality did not improve over v2:
v2 relay-first ONNX was `27.868175 dB` on the same first DF2K valid image, so
this stage1 run is `0.119481 dB` lower. It is also still below the PTQ
references.

## Pipeline Used Here

This experiment follows the repository-level QAT relay-first flow:

```text
QAT training
  -> PTH checkpoint
  -> QDQ ONNX intermediate
  -> parser extracts int8 weights / int32 bias / scale / M-S requant params
  -> relay-first ONNX generated with backend semantics
  -> verify PTH backend-QAT output equals relay-first output
```

The QDQ ONNX in this folder is only an intermediate parameter carrier. It is
used because the parser needs a stable graph representation of trained weights,
Q/DQ scale, zero point, and Conv topology. It is not the deployment result and
is not used as a quality reference.

The final target is:

```text
/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_STAGE1_NOBACKEND_NORMFEAT/best.pth
  under PyTorch backend-QAT semantics

equals

analysis/stage1_nobackend_normfeat_best_epoch10/onnx_relay_first/rlfn_x4_qat_stage1_nobackend_normfeat_best_epoch10_relay_first.onnx
  under relay-first/backend semantics
```

For this checkpoint that condition is satisfied:

```text
backend replay vs relay-first ONNX:
  rmse=0
  mismatch=0%

PyTorch backend-QAT vs relay-first ONNX:
  rmse=0
  max_abs=0
  mismatch=0%
```

So the export/deployment consistency is solved for this run. The remaining
issue is SR quality versus v2/PTQ, not PTH-to-relay semantic mismatch.

## Single-Image Code Path

The one-image flow is now split into small scripts:

| script | purpose |
|---|---|
| `tools/export_qat_checkpoint_to_relay_first.sh` | export a QAT checkpoint to QDQ intermediate, parser params, and relay-first ONNX |
| `tools/infer_pytorch_backend_qat_one_image.py` | run one LR Y input through the PTH checkpoint with backend-QAT semantics |
| `tools/infer_relay_first_onnx_one_image.py` | run one LR Y input through the relay-first ONNX |
| `tools/compare_single_sr_outputs.py` | compare SR outputs against one FP/reference SR output with clean score metrics |

The old FP SR reference and the current best mixed-quant target from
`RLFNx4_yint_nox255` have been copied into this QAT experiment folder.

The copied FP reference:

```text
analysis/stage1_nobackend_normfeat_best_epoch10/fp_reference_kld300/
  0_input_uint8_1x1x160x240.npy
  0_input_uint8_1x1x160x240.bin
  tvm_float_out_0.npy
  tvm_float_out_0.bin
```

The copied mixed-best target:

```text
analysis/stage1_nobackend_normfeat_best_epoch10/mixed_best_reference_p09999_conv1_b1main_b3_6_tail/
  0_input_uint8_1x1x160x240.npy
  0_input_uint8_1x1x160x240.bin
  tvm_float_out_0.npy
  tvm_float_out_0.bin
  tvm_fixed_out_0.npy
  tvm_fixed_out_0.bin
```

`tvm_float_out_0.bin` is a `uint8` Y output with shape `[1,1,640,960]`.
`tvm_fixed_out_0.bin` in the mixed-best folder is the current best visual/metric
mixed-quant result. That mixed result is close to FP, but its board speed is
about `0.1 FPS`, so it is not acceptable as the final deployment target. It is
used here as the quality target that QAT should approach while keeping an INT8
deployable path.

The generated QAT outputs are:

```text
analysis/stage1_nobackend_normfeat_best_epoch10/one_image_pipeline/
  pth_backend_qat_sr_y.npy
  pth_backend_qat_sr_y.bin
  pth_backend_qat_sr_y.png
  relay_first_sr_y.npy
  relay_first_sr_y.bin
  relay_first_sr_y.png
```

PTH backend-QAT and relay-first exactness:

| compare | clean score | dirty loss | PSNR | RMSE | p99 | exact rate |
|---|---:|---:|---:|---:|---:|---:|
| relay-first vs PTH backend-QAT | 100.0000 | 0.000000 | 99.0000 | 0.000000 | 0.0000 | 100.0000% |

Current mixed-best and QAT outputs versus FP reference:

| output | decision | clean score | dirty loss | PSNR | RMSE | p99 | flat_std | bad>2 | exact rate |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| mixed best | clean | 90.8193 | 0.385195 | 49.5180 | 0.852391 | 3.0000 | 0.572526 | 1.2912% | 63.9341% |
| PTH backend-QAT | dirty | 51.5281 | 2.652169 | 33.0912 | 5.649140 | 28.0000 | 2.386235 | 17.4772% | 26.1175% |
| relay-first | dirty | 51.5281 | 2.652169 | 33.0912 | 5.649140 | 28.0000 | 2.386235 | 17.4772% | 26.1175% |

Current QAT output versus the mixed-best target directly:

| output | decision | clean score | dirty loss | PSNR | RMSE | p99 | flat_std | bad>2 | exact rate |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| PTH backend-QAT | dirty | 51.2547 | 2.673451 | 33.1148 | 5.633806 | 28.0000 | 2.359457 | 18.1266% | 25.4494% |
| relay-first | dirty | 51.2547 | 2.673451 | 33.1148 | 5.633806 | 28.0000 | 2.359457 | 18.1266% | 25.4494% |

Interpretation: the deployment path is internally exact, because PTH backend-QAT
and relay-first are identical. The useful quality comparison is now against
`mixed best`: QAT is still far from the mixed-quant target that is close to FP,
even though that mixed target itself is too slow for final deployment.

## QAT Ablation Validation Table

The QAT-only ablation table is recorded separately:

```text
analysis/stage1_nobackend_normfeat_best_epoch10/qat_ablation_validation_summary.md
analysis/stage1_nobackend_normfeat_best_epoch10/qat_ablation_validation_summary.csv
```

This table excludes PTQ pure INT and mixed-best references because those are not
trainable QAT checkpoints. They are used only as external quality/speed targets.

| experiment | change | best epoch | PSNR-Y | historical HR clean | historical teacher clean | backend loss | conclusion |
|---|---|---:|---:|---:|---:|---:|---|
| `RLFN_X4_QAT_RELAY_FIRST` | backend distill `0.25`, raw feature `0.1`, init from FP32 | 1 | 26.292501 | 25.116690 | 34.361571 | 2.320432 | early short run, worse |
| `RLFN_X4_QAT_RELAY_FIRST_FT` | backend distill `1.0`, raw feature `0.1`, before final ESA export interpretation | 9 | 26.611118 | 26.309819 | 40.163736 | 1.865981 | high validation score but export caveat |
| `RLFN_X4_QAT_RELAY_FIRST_FT_v2` | ESA conv3 calibration collapse fixed | 9 | 26.689440 | 26.376949 | 40.000205 | 1.982804 | best confirmed QAT recipe |
| `RLFN_X4_QAT_RELAY_FIRST_FT_v3_no_feature` | feature loss disabled | 1 | 26.436001 | 25.494503 | 36.920664 | 1.950974 | bad ablation |
| `RLFN_X4_QAT_RELAY_FIRST_STAGE1_NOBACKEND_NORMFEAT` | backend loss removed; RMS-normalized feature | 10 | 26.593234 | 25.932879 | 39.820307 | 0.000000 | exact export but no validation gain |

## External References

PTQ pure INT and mixed-best are external references, not QAT training ablations:

| reference | role | why kept |
|---|---|---|
| PTQ pure INT reference | speed lower bound / pure INT deployability reference | old pure INT path can reach about the minimum acceptable FPS |
| mixed best reference | quality target | closest to FP visually/metric-wise, but about `0.1 FPS`, too slow for final deployment |

## Historical Training And Evaluation Table

| stage | artifact / experiment | main change | epoch | train PSNR-Y | historical HR clean | historical teacher clean | backend loss | relay-first DF2K first-image PSNR-Y | exactness | conclusion |
|---|---|---|---:|---:|---:|---:|---:|---:|---|---|
| initial relay-first FT | `RLFN_X4_QAT_RELAY_FIRST` | `backend_distill_weight=0.25`, raw feature `0.1` | best teacher 1 | 26.292501 | 25.116690 | 34.361571 | 2.320432 |  | not exported as final relay artifact | short early run only |
| relay-first FT epoch8 | `analysis/qat_relay_first_ft_best_epoch8` | backend loss `1.0`, raw feature `0.1`, before ESA conv3 calibration fix | checked 8 | 26.594347 |  | 39.495252 |  | 27.735459 | backend replay vs relay-first ONNX mismatch `0%` | export exact, but ESA conv3 input scales collapsed |
| relay-first FT v2 | `analysis/qat_relay_first_ft_v2_best_epoch9` | fixed ESA conv3 calibration collapse | best teacher 9 | 26.689440 | 26.376949 | 40.000205 | 1.982804 | 27.868175 | PyTorch backend-QAT vs relay-first ONNX mismatch `0%` | best QAT relay-first result so far |
| v3 no feature | `RLFN_X4_QAT_RELAY_FIRST_FT_v3_no_feature` | `feature_loss_weight=0.0` | last 5 | 26.205287 | 24.119279 | 34.307742 | 2.953530 |  | not exported as final relay artifact | clearly worse; fully removing feature loss is not the direction |
| stage1 no backend normfeat | `analysis/stage1_nobackend_normfeat_best_epoch10` | removed backend loss; `feature_loss_mode=rms_norm_mse`; feature weight `1.0` | best teacher 10 | 26.593234 | 25.932879 | 39.820307 | 0.000000 | 27.748694 | PyTorch backend-QAT vs relay-first ONNX mismatch `0%` | stable and exact, but lower than v2 |

The QAT-only CSV version is `qat_ablation_validation_summary.csv`.

## Akiyo Single-Image Artifacts

The config image was copied from:

```text
/mnt/d/molchip_SR/repos/RLFN/RLFNx4_yint_nox255/akiyo_cif_240x160_frame0_rgb.png
```

to:

```text
inputs/akiyo_cif_240x160_frame0_rgb.png
```

Single-image outputs are saved under:

```text
analysis/stage1_nobackend_normfeat_best_epoch10/akiyo_inference
```

| output | file |
|---|---|
| PTH backend-QAT SR Y | `akiyo_inference/pth_backend_qat_sr_y.png` |
| relay-first SR Y | `akiyo_inference/relay_first_sr_y.png` |
| copied input Y | `akiyo_inference/input_y.png` |
| optional HR Y reference from old folder | `akiyo_inference/hr_reference_y.png` |

## Akiyo Pairwise Differences

| compare | MAE | RMSE | max abs | p99 abs | exact rate | PSNR between outputs |
|---|---:|---:|---:|---:|---:|---:|
| PTH backend-QAT vs relay-first | 0.000000 | 0.000000 | 0 | 0 | 100.0000% | 99.000000 |

This is the important deployment conclusion: PTH backend-QAT and relay-first are
identical on `akiyo`.

Using the existing
`RLFNx4_yint_nox255/akiyo_cif_960x640_raw_20f_frame0_y_u8.bin` as an auxiliary
Y reference gives:

| output | RMSE vs reference | PSNR-Y vs reference |
|---|---:|---:|
| PTH backend-QAT | 61.194145 | 12.396606 |
| relay-first | 61.194145 | 12.396606 |

This auxiliary reference is useful for visual sanity only. The main comparable
quality number remains the DF2K tiled validation table above, because that is
the same protocol used by the previous PTQ/QAT summaries.

## Files Produced

| type | path |
|---|---|
| QDQ ONNX intermediate | `analysis/stage1_nobackend_normfeat_best_epoch10/onnx/rlfn_x4_qat_v2_qdq.onnx` |
| quant scales | `analysis/stage1_nobackend_normfeat_best_epoch10/onnx/rlfn_x4_qat_v2_quant_scales.json` |
| QLinear ONNX | `analysis/stage1_nobackend_normfeat_best_epoch10/onnx/rlfn_x4_qat_v2_qlinear_extended.onnx` |
| relay params JSON | `analysis/stage1_nobackend_normfeat_best_epoch10/params/conv_params.json` |
| relay params NPZ | `analysis/stage1_nobackend_normfeat_best_epoch10/params/conv_params.npz` |
| relay-first ONNX | `analysis/stage1_nobackend_normfeat_best_epoch10/onnx_relay_first/rlfn_x4_qat_stage1_nobackend_normfeat_best_epoch10_relay_first.onnx` |
| relay-first report | `analysis/stage1_nobackend_normfeat_best_epoch10/onnx_relay_first/rlfn_x4_qat_v2_qdq_relay_first.report.json` |
| PyTorch vs relay-first report | `analysis/stage1_nobackend_normfeat_best_epoch10/pytorch_relay_first_backend_qat_compare.json` |
| DF2K first-image eval | `analysis/stage1_nobackend_normfeat_best_epoch10/eval_df2k_relay_first_onnx_max1/summary.json` |
| akiyo inference summary | `analysis/stage1_nobackend_normfeat_best_epoch10/akiyo_inference/summary.json` |

## Logical Summary

1. The earlier blocker was not the relay export path. Once the PyTorch
   backend-QAT semantics and relay-first ONNX are generated from the same
   params/scales, they can match exactly.
2. The v2 fix solved the fatal ESA `conv3.input_quant` calibration collapse.
   The stage1 run keeps those ESA ranges healthy as well:
   `block_1..block_6.esa.conv3.input_quant` amax are roughly
   `22.84, 26.73, 18.77, 62.24, 34.57, 60.20`.
3. Removing backend loss and switching feature loss to RMS-normalized MSE did
   not recover quality. It avoids the static backend target, but the final
   relay-first DF2K first-image PSNR is lower than v2.
4. Fully removing feature loss was worse, so the useful search space is likely
   a lighter normalized feature term or staged schedule, not `feature=0`.
5. The remaining gap is now primarily a training recipe issue, not an export
   consistency issue. The best checked QAT relay-first result is still v2
   (`27.868175 dB`), while the PTQ references are `28.576597 dB` and
   `28.994193 dB` on the same single-image tiled protocol.
