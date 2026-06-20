# Fixed QAT DF2K Training Script Record

Date: 2026-06-20

This record covers the training entry added for the refactored `fixed_qat/`
path. Prepared fixed-size Y-domain `.npy` pairs are used directly by training;
RGB-to-Y conversion happens only in the optional data preparation script.

The detailed model-QAT judgement and next guarded ablation are recorded in
`../../模型qat.md`.

## Files

- `tools/prepare_fixed_qat_npy_pairs.py`
- `tools/train_fixed_qat_df2k.sh`
- `fixed_qat/evaluate_npy_pairs.py`
- `fixed_qat/evaluate_fixed_refs.py`
- `fixed_qat/fp_teacher.py`

This checkout now includes:

```text
checkpoints/RLFN_X4_STD_Y_best.pth
ptq_artifact_replay_handoff/artifacts/pure_int_percentile_0p9999/
ptq_artifact_replay_handoff/artifacts/mixed_p09999_conv1_b1main_b3_6_tail/
analysis/fixed_qat_df2k_train/runs/quick50_acc4_charb/
```

Older ablation results from `../RLFNx4_qat_relay_first` are not acceptance
evidence for this checkout because the old self-built relay/replay path was not
fully proven to match the original TyAssist PTQ fixed relay path. Current
decisions should use only the fixed-QAT replay, validation, and fixed-reference
records in this directory.

## Default Data

```text
train HR: /mnt/d/molchip_SR/datasets/DF2K_train_HR
train LR: /mnt/d/molchip_SR/datasets/DF2K_train_LR_bicubic/X4
valid HR: /mnt/d/molchip_SR/datasets/DF2K_valid_HR
valid LR: /mnt/d/molchip_SR/datasets/DF2K_valid_LR_bicubic/X4
```

The generated fixed-QAT pair shape is:

```text
input : [1, 1, 160, 240], uint8 Y
target: [1, 1, 640, 960], uint8 Y
```

Current prepared dataset:

```text
/mnt/d/molchip_SR/experiments/RLFN_X4_FIXED_QAT_DF2K/data_160x240/train_crop
  input:  12800 uint8 Y npy files
  target: 12800 uint8 Y npy files

/mnt/d/molchip_SR/experiments/RLFN_X4_FIXED_QAT_DF2K/data_160x240/val_crop
  input:  100 uint8 Y npy files
  target: 100 uint8 Y npy files
```

## Run

```bash
cd /mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_relay_first_pr1
bash tools/train_fixed_qat_df2k.sh
```

The recorded `quick50_acc4_charb` run used these quick direction-check settings:

```text
MAX_STEPS=50
CHECKPOINT_EVERY=25
BATCH_SIZE=1
ACCUM_STEPS=4
effective batch size = 4
LOSS=charbonnier
MSE_WEIGHT=0.02
VAL_MAX_SAMPLES=10
RUN_EXPORT=0
```

The current script default has since moved to a shorter teacher/dirty-loss smoke:

```text
TAG=quick_dirty_teacher
MAX_STEPS=10
CHECKPOINT_EVERY=5
BATCH_SIZE=1
ACCUM_STEPS=2
effective batch size = 2
LOSS=charbonnier
MSE_WEIGHT=0.02
DISTILL_WEIGHT=0.10
FLAT_WEIGHT=0.02
P99_WEIGHT=0.005
HF_WEIGHT=0.005
VAL_MAX_SAMPLES=10
RUN_EXPORT=0
RUN_FIXED_REF_EVAL=1
```

If `DEVICE` is not set, the script now picks `cuda` only when
`torch.cuda.is_available()` is true. On CPU it automatically sets
`TRAIN_LAST_CONV_GROUPS=1` for memory-safe smoke training. This is not full QAT:
it freezes all but the last coupled conv group to avoid full-graph autograd
memory on CPU. Set `TRAIN_LAST_CONV_GROUPS=0` on a CUDA-visible environment for
full-scope quality training.

In this Codex command sandbox, CUDA was initially hidden even though `base`
contains CUDA Torch. Running outside the sandbox confirmed RTX 3090 visibility
and `torch.cuda.is_available() == True`. A full-scope smoke was then run with
`DEVICE=cuda TRAIN_LAST_CONV_GROUPS=0`.

The bounded run is deliberate. Full fixed Relay replay over 12800 crops is too
slow for first-pass QAT decisions. Use the quick loop to compare
`val_report_initial.json` and `val_report.json`; only run full epochs or export
when the short run improves validation metrics.

Useful overrides:

```bash
MAX_STEPS=100 ACCUM_STEPS=4 VAL_MAX_SAMPLES=20 LR=1e-6 \
OUT_ROOT=/mnt/d/molchip_SR/experiments/RLFN_X4_FIXED_QAT_DF2K/run1 \
bash tools/train_fixed_qat_df2k.sh
```

Full export check, after a short run looks useful:

```bash
RUN_EXPORT=1 MAX_STEPS=100 ACCUM_STEPS=4 VAL_MAX_SAMPLES=20 \
bash tools/train_fixed_qat_df2k.sh
```

## Status

Script prepared. A full-epoch run was stopped because full fixed Relay replay is
too slow for quick validation and the MSE-only objective gave poor feedback.
The script now defaults to a bounded quick run with gradient accumulation,
Charbonnier + small MSE, and validation before/after training. Quality is still
`inconclusive` until the quick validation metrics are recorded.

Additional check on 2026-06-20: the current teacher/dirty-loss script path was
attempted as `smoke_cpu1_teacher_dirty` with `DEVICE=cpu MAX_STEPS=1`.
Initial fixed replay remained exact and initial validation was recorded, but the
first optimizer step was killed with exit code 137. This path still needs a
CUDA-visible retest before it can be treated as validated.

Follow-up fix on 2026-06-20: `smoke_cpu1_lastconv_teacher_dirty` ran successfully
on CPU with `TRAIN_LAST_CONV_GROUPS=1`. It completed one optimizer step,
generated a checkpoint and post-training validation, and verified the trained
PyTorch fixed replay vs exported Relay custom-op ONNX exactly
(`mismatch=0/614400`, `rmse=0`). This resolves the CPU smoke blocker; it does
not replace full CUDA quality validation.

CUDA follow-up on 2026-06-20: `smoke_cuda1_full_teacher_dirty` ran successfully
with `TRAIN_LAST_CONV_GROUPS=0`, so all 595808 trainable parameters were active.
It completed one optimizer step and verified trained PyTorch fixed replay vs
exported Relay custom-op ONNX exactly (`mismatch=0/614400`, `rmse=0`). This is a
full-scope training smoke, but still only a 1-step quality signal.

Packaging check on 2026-06-20: the local checkout artifact path was tested
directly:

```bash
python fixed_qat/inference_pytorchquant.py \
  --artifact-dir ptq_artifact_replay_handoff/artifacts/pure_int_percentile_0p9999 \
  --out-dir /tmp/rlfn_pr1_local_artifact_replay
```

It matched `tvm_fixed_out_0.npy` exactly (`mismatch=0/614400`, `rmse=0`). The
local teacher checkpoint `checkpoints/RLFN_X4_STD_Y_best.pth` also loaded through
`fixed_qat/fp_teacher.py` and produced the expected 1-crop initial validation
metrics (`psnr_y=31.6092165`, `teacher_rmse=2.9126312`).

Guarded ablation result on 2026-06-20:

```bash
TAG=ablation_cuda100_full_teacher_dirty_guarded \
DEVICE=cuda \
TRAIN_LAST_CONV_GROUPS=0 \
MAX_STEPS=100 \
CHECKPOINT_EVERY=25 \
LOG_EVERY=10 \
BATCH_SIZE=1 \
ACCUM_STEPS=2 \
VAL_MAX_SAMPLES=10 \
RUN_FIXED_REF_EVAL=1 \
RUN_EXPORT=0 \
bash tools/train_fixed_qat_df2k.sh
```

This completed 100 CUDA optimizer steps with all 595808 parameters trainable.
During follow-up analysis, `fixed_qat/evaluate_npy_pairs.py` was fixed because
`--max-samples` was incorrectly compared against pixel count instead of sample
count. The corrected 10-sample reports are:

```text
analysis/fixed_qat_df2k_train/runs/ablation_cuda100_full_teacher_dirty_guarded/val_report_initial_10samples.json
analysis/fixed_qat_df2k_train/runs/ablation_cuda100_full_teacher_dirty_guarded/val_report_qat100_10samples.json
analysis/fixed_qat_df2k_train/runs/ablation_cuda100_full_teacher_dirty_guarded/val_report_mixed_ptq_10samples.json
analysis/fixed_qat_df2k_train/runs/ablation_cuda100_full_teacher_dirty_guarded/ablation_result_summary.md
```

Corrected 10-sample validation:

| candidate | policy | psnr_y | teacher_rmse | teacher_p99 | teacher_mae | conclusion |
|---|---|---:|---:|---:|---:|---|
| pure PTQ initial | scale_aware | 25.462702 | 3.281398 | 10.428711 | 2.397169 | baseline |
| QAT 100-step | scale_aware | 25.461126 | 3.289009 | 10.462280 | 2.402854 | worse |
| mixed PTQ | frozen replay | 25.701484 | 1.005538 | 3.463380 | 0.631972 | external reference best |

The mixed PTQ artifact cannot be used with the `scale_aware` QAT parser because
its conv pattern differs from the pure-int artifact, but it runs as frozen replay
for validation/reference comparison.

Decision: `ablation_cuda100_full_teacher_dirty_guarded` is worse than pure
initial and does not move toward mixed PTQ. Drop this recipe; do not extend it
to a full epoch without changing the objective or model structure.
