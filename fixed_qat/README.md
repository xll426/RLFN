# fixed_qat

This directory contains the current fixed Relay-QAT implementation used by
`RLFNx4_qat_relay_first_pr1`.

For the experiment decision, read `../README.md` and `../模型qat.md` first.
Older relay-first/QAT notes are not acceptance evidence for this package because
they were not fully proven against the original TyAssist PTQ fixed output.

## Current Scope

Current path:

```text
TyAssist pure-int PTQ artifact
-> TrainableRelayFixedQAT PyTorch replay/training
-> exported Relay custom-op ONNX replay
```

Current verified baseline:

```text
pure artifact PyTorch replay vs tvm_fixed_out_0.npy:
  exact=True, mismatch=0/614400, rmse=0
```

Current QAT result:

```text
ablation_cuda100_full_teacher_dirty_guarded = worse / drop
```

Do not continue the current teacher/dirty-loss recipe to a full epoch.

## Important Files

```text
model.py                    TrainableRelayFixedQAT and coupled quant parameters
train.py                    QAT training entry
loss.py                     HR, teacher, and dirty regularization losses
fp_teacher.py               local RLFN-S Y teacher loader
evaluate_npy_pairs.py       prepared Y-domain validation pair evaluation
evaluate_fixed_refs.py      one-image pure/mixed/QAT/fixed-float diagnostic
inference_pytorchquant.py   exact replay against TyAssist fixed output
export_relay_artifact.py    TyAssist-style artifact export
export_relay_onnx.py        Relay custom-op ONNX export
```

## Quant Policy

The active QAT mode is `scale_aware`.

Trainable values:

```text
master FP conv weight
per-channel log weight scale
FP bias
```

Derived values:

```text
int8 weight
int32 bias
requant multiplier
requant shift
```

This preserves the coupled relation required by the fixed Relay/TyAssist graph.
Activation scales are not trained by default.

`--quant-policy frozen` is used for exact artifact replay and for mixed PTQ
reference replay. The mixed PTQ artifact is not the same `scale_aware` pure-int
conv pattern.

## Core Commands

Static check:

```bash
python -m py_compile fixed_qat/*.py relay_fixed_qat.py tools/prepare_fixed_qat_npy_pairs.py
```

Pure PTQ exact replay:

```bash
python fixed_qat/inference_pytorchquant.py \
  --artifact-dir ptq_artifact_replay_handoff/artifacts/pure_int_percentile_0p9999 \
  --out-dir outputs/pure_initial_replay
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

Fixed-reference diagnostic:

```bash
python fixed_qat/evaluate_fixed_refs.py \
  --artifact-dir ptq_artifact_replay_handoff/artifacts/pure_int_percentile_0p9999 \
  --mixed-artifact-dir ptq_artifact_replay_handoff/artifacts/mixed_p09999_conv1_b1main_b3_6_tail \
  --checkpoint analysis/fixed_qat_df2k_train/runs/ablation_cuda100_full_teacher_dirty_guarded/train/checkpoint.pth \
  --out-dir outputs/fixed_ref_eval \
  --device cuda \
  --quant-policy scale_aware
```

## CPU/CUDA

Full CPU training can be killed by memory pressure. `--train-last-conv-groups`
is a CPU smoke/debug fallback only. Use CUDA for quality experiments:

```bash
DEVICE=cuda TRAIN_LAST_CONV_GROUPS=0 bash tools/train_fixed_qat_df2k.sh
```
