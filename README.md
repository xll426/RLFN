# RLFN x4 Fixed-QAT Repro Package

This repository snapshot is for the current `RLFNx4_qat_relay_first_pr1`
fixed-QAT investigation.

It is **not** a proof that the older relay-first QAT experiments were valid.
Those older experiments did not fully prove alignment with the original TyAssist
PTQ fixed Relay output, so they must not be used as the current acceptance
evidence.

## Current Status

Current fixed-QAT path:

```text
TyAssist pure-int PTQ artifact
-> PyTorch fixed-QAT replay / training
-> exported Relay custom-op ONNX replay
```

Verified current facts:

| item | result |
|---|---|
| pure PTQ artifact replay | exact vs `tvm_fixed_out_0.npy`, `mismatch=0/614400`, `rmse=0` |
| CPU full training | not viable, first full step can be killed by memory |
| CPU last-conv smoke | passes, but only proves mechanics |
| CUDA full-scope smoke | passes with all 595808 trainable parameters |
| CUDA 100-step guarded QAT | worse than pure initial, drop this recipe |
| mixed PTQ | usable as frozen replay reference, not as `scale_aware` QAT pattern |

Latest QAT conclusion:

```text
ablation_cuda100_full_teacher_dirty_guarded = worse / drop
```

Corrected 10-sample validation:

| candidate | policy | samples | psnr_y | rmse | mae | teacher_rmse | teacher_p99 | teacher_mae | conclusion |
|---|---|---:|---:|---:|---:|---:|---:|---:|---|
| pure PTQ initial | scale_aware | 10 | 25.462702 | 13.595810 | 7.902349 | 3.281398 | 10.428711 | 2.397169 | baseline |
| QAT 100-step | scale_aware | 10 | 25.461126 | 13.598277 | 7.904563 | 3.289009 | 10.462280 | 2.402854 | worse |
| mixed PTQ | frozen replay | 10 | 25.701484 | 13.227141 | 7.301786 | 1.005538 | 3.463380 | 0.631972 | external PTQ reference |

Fixed-reference one-image diagnostic:

| candidate | decision | clean_score | dirty_loss | psnr | rmse | p99 | flat_std |
|---|---|---:|---:|---:|---:|---:|---:|
| mixed PTQ | clean | 90.819 | 0.3852 | 49.518 | 0.8524 | 3 | 0.5725 |
| pure PTQ | dirty | 63.183 | 1.8366 | 39.730 | 2.6306 | 9 | 1.8283 |
| QAT 100-step | dirty | 63.038 | 1.8457 | 39.679 | 2.6461 | 9 | 1.8291 |

Do not extend the current teacher/dirty-loss recipe to a full epoch. It did not
pull the model toward mixed PTQ or fixed-float quality.

## What Is Included

Important code:

```text
fixed_qat/model.py                    trainable fixed Relay/TyAssist graph
fixed_qat/train.py                    QAT training entry
fixed_qat/loss.py                     HR, teacher, and dirty-loss terms
fixed_qat/fp_teacher.py               local FP32 Y teacher definition/loader
fixed_qat/evaluate_npy_pairs.py       prepared validation pair evaluation
fixed_qat/evaluate_fixed_refs.py      one-image pure/mixed/QAT/fixed-float comparison
tools/prepare_fixed_qat_npy_pairs.py  DF2K image to Y-domain npy pairs
tools/train_fixed_qat_df2k.sh         train/eval wrapper
```

Bundled reproducibility inputs:

```text
checkpoints/RLFN_X4_STD_Y_best.pth
ptq_artifact_replay_handoff/artifacts/pure_int_percentile_0p9999/
ptq_artifact_replay_handoff/artifacts/mixed_p09999_conv1_b1main_b3_6_tail/
```

Bundled result records:

```text
analysis/fixed_qat_df2k_train/
analysis/fixed_qat_df2k_train/runs/ablation_cuda100_full_teacher_dirty_guarded/
analysis/fixed_qat_df2k_train/runs/ablation_cuda100_full_teacher_dirty_guarded/ablation_result_summary.md
模型qat.md
```

Training and validation datasets are not bundled. Defaults:

```text
train HR: /mnt/d/molchip_SR/datasets/DF2K_train_HR
train LR: /mnt/d/molchip_SR/datasets/DF2K_train_LR_bicubic/X4
valid HR: /mnt/d/molchip_SR/datasets/DF2K_valid_HR
valid LR: /mnt/d/molchip_SR/datasets/DF2K_valid_LR_bicubic/X4
prepared npy: /mnt/d/molchip_SR/experiments/RLFN_X4_FIXED_QAT_DF2K/data_160x240
```

Override these paths with `TRAIN_HR_DIR`, `TRAIN_LR_DIR`, `VAL_HR_DIR`,
`VAL_LR_DIR`, or `DATA_ROOT`.

## Reproduce Checks

Static checks:

```bash
python -m py_compile fixed_qat/*.py relay_fixed_qat.py tools/prepare_fixed_qat_npy_pairs.py
bash -n tools/train_fixed_qat_df2k.sh
```

Pure PTQ exact replay:

```bash
python fixed_qat/inference_pytorchquant.py \
  --artifact-dir ptq_artifact_replay_handoff/artifacts/pure_int_percentile_0p9999 \
  --out-dir outputs/pure_initial_replay
```

Expected:

```text
exact=True, mismatch=0/614400, rmse=0
```

Corrected 10-sample validation:

```bash
python fixed_qat/evaluate_npy_pairs.py \
  --artifact-dir ptq_artifact_replay_handoff/artifacts/pure_int_percentile_0p9999 \
  --input-dir /mnt/d/molchip_SR/experiments/RLFN_X4_FIXED_QAT_DF2K/data_160x240/val_crop/input \
  --target-dir /mnt/d/molchip_SR/experiments/RLFN_X4_FIXED_QAT_DF2K/data_160x240/val_crop/target \
  --max-samples 10 \
  --device cuda \
  --quant-policy scale_aware \
  --teacher-checkpoint checkpoints/RLFN_X4_STD_Y_best.pth \
  --out-json outputs/val_initial_10samples.json
```

Fixed-reference one-image diagnostic:

```bash
python fixed_qat/evaluate_fixed_refs.py \
  --artifact-dir ptq_artifact_replay_handoff/artifacts/pure_int_percentile_0p9999 \
  --mixed-artifact-dir ptq_artifact_replay_handoff/artifacts/mixed_p09999_conv1_b1main_b3_6_tail \
  --checkpoint analysis/fixed_qat_df2k_train/runs/ablation_cuda100_full_teacher_dirty_guarded/train/checkpoint.pth \
  --out-dir outputs/fixed_ref_eval \
  --device cuda \
  --quant-policy scale_aware
```

## QAT Parameter Update Rule

The active QAT policy is `scale_aware` in `fixed_qat/model.py`.

Trainable values:

```text
master FP conv weight
per-channel log weight scale
FP bias
```

Derived during forward/export:

```text
master FP weight / weight_scale -> int8 weight code
FP bias / (input_scale * weight_scale) -> int32 bias
input_scale * weight_scale / output_scale -> requant multiplier / shift
```

This keeps weight, bias, scale, multiplier, and shift coupled. The current code
does not train activation scales by default.

## CPU/CUDA Notes

Full CPU training is memory-heavy and can be killed at the first optimizer step.
`TRAIN_LAST_CONV_GROUPS=1` is only a smoke/debug fallback.

Formal QAT tests should use CUDA:

```bash
DEVICE=cuda TRAIN_LAST_CONV_GROUPS=0 bash tools/train_fixed_qat_df2k.sh
```

## Historical Caveat

Older experiment notes may still exist in git history or analysis folders. They
are not current acceptance evidence because the old self-built replay path was
not proven to match original TyAssist PTQ fixed Relay output. Current decisions
should use only the `fixed_qat/` replay, validation, and records listed above.
