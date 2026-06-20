# Fixed QAT DF2K Training Script Summary

| experiment | status | conclusion |
|---|---|---|
| fixed_qat_df2k_script | quick bounded script prepared, full slow run stopped; later found old `VAL_MAX_SAMPLES` reports were one-image because of a sample-count bug | historical / retest with corrected evaluator |
| quick50_acc4_charb | completed 50 optimizer steps, effective batch 4; old val table is one-image, not 10-crop | historical / inconclusive |
| smoke_cpu1_teacher_dirty | current teacher/dirty-loss script path attempted on CPU; initial fixed replay and val passed, train step killed with exit 137 | blocked / retest on CUDA |
| smoke_cpu1_lastconv_teacher_dirty | CPU-safe teacher/dirty-loss smoke completed 1 optimizer step with only the last coupled conv group trainable | smoke passed / full quality retest on CUDA |
| smoke_cuda1_full_teacher_dirty | CUDA full-scope teacher/dirty-loss smoke completed 1 optimizer step with all coupled conv groups trainable | full-scope smoke passed / longer CUDA retest |
| ablation_cuda100_full_teacher_dirty_guarded | completed CUDA 100-step guarded probe, all coupled conv groups trainable, corrected 10-sample validation and fixed-ref diagnostic recorded | worse / drop |

This is not a completed quality ablation. It only adds the runnable training
entry for the refactored fixed Relay-QAT path using the old FP training data
folders.

The completed `quick50_acc4_charb` run used `MAX_STEPS=50`, `BATCH_SIZE=1`,
`ACCUM_STEPS=4`, `LOSS=charbonnier`, `MSE_WEIGHT=0.02`,
`VAL_MAX_SAMPLES=10`, and `RUN_EXPORT=0`. The current script default has moved
to a shorter teacher/dirty-loss smoke (`MAX_STEPS=10`, `ACCUM_STEPS=2`,
`DISTILL_WEIGHT=0.10`, `FLAT_WEIGHT=0.02`, `P99_WEIGHT=0.005`,
`HF_WEIGHT=0.005`). Compare `val_report_initial.json` against
`val_report.json` before committing to longer runs.

Important correction on 2026-06-20: `fixed_qat/evaluate_npy_pairs.py` compared
`--max-samples` against accumulated pixel count instead of sample count. Reports
with `VAL_MAX_SAMPLES=10` and `num_values=614400` are one-image reports, not
10-crop validation reports. The evaluator now records `num_samples` separately.
Use `*_10samples.json` reports for corrected 10-sample decisions.

On CPU, the current script automatically switches to `TRAIN_LAST_CONV_GROUPS=1`
unless that variable is set explicitly. This avoids full fixed-Relay autograd
memory for smoke tests. Full quality runs should use CUDA with
`TRAIN_LAST_CONV_GROUPS=0`.

The Codex command sandbox initially hid CUDA, but the `base` environment itself
has CUDA Torch and RTX 3090 access outside the sandbox. Formal QAT should use:

```bash
DEVICE=cuda TRAIN_LAST_CONV_GROUPS=0 bash tools/train_fixed_qat_df2k.sh
```

## quick50_acc4_charb Result

Run directory:

```text
/mnt/d/molchip_SR/experiments/RLFN_X4_FIXED_QAT_DF2K/quick50_acc4_charb
```

Historical first Y-domain val crop. This was previously described as 10 crops,
but `num_values=614400` shows it was one 640x960 output image:

| metric | initial | after quick50 |
|---|---:|---:|
| rmse | 6.700070 | 6.682454 |
| psnr_y | 31.609217 | 31.632084 |
| mae | 4.387388 | 4.376195 |
| max_abs | 108 | 110 |
| uint8_exact_rate | 0.096292 | 0.096118 |
| uint8_within1_rate | 0.279548 | 0.280249 |

Same artifact input comparison against PTQ references:

| reference | candidate | rmse | mae | p99_abs | max_abs | conclusion |
|---|---|---:|---:|---:|---:|---|
| pure PTQ | QAT quick50 | 2.036608 | 1.316115 | 6 | 37 | moved away from pure, expected after training |
| mixed PTQ | QAT quick50 | 2.695909 | 1.841061 | 9 | 69 | not closer to mixed than initial pure replay |
| pure PTQ | mixed PTQ | 2.678527 | 1.839028 | 9 | 67 | mixed target distance baseline |

Conclusion: quick50 proves the fixed graph is trainable and gives a tiny val
RMSE/PSNR improvement, but it does not yet move the output toward the mixed PTQ
reference on the diagnostic image. Longer runs should not be started until the
training objective includes the intended FP/mixed target or feature distillation.

Clean/dirty evaluation against the same `tvm_float_out_0.npy` reference:

| candidate | decision | clean_score | dirty_loss | psnr | rmse | p99_abs | flat_std |
|---|---|---:|---:|---:|---:|---:|---:|
| mixed PTQ | clean | 90.82 | 0.3852 | 49.52 | 0.8524 | 3 | 0.573 |
| pure PTQ / initial QAT | dirty | 63.18 | 1.8366 | 39.73 | 2.6306 | 9 | 1.828 |
| QAT quick50 | dirty | 63.06 | 1.8442 | 39.67 | 2.6501 | 9 | 1.828 |

This confirms the quick50 run does not improve the visible quantization dirt
metric; it is slightly worse than the pure PTQ/initial replay on the diagnostic
image.

## smoke_cpu1_teacher_dirty Attempt

Run directory:

```text
analysis/fixed_qat_df2k_train/runs/smoke_cpu1_teacher_dirty
```

Command:

```bash
TAG=smoke_cpu1_teacher_dirty DEVICE=cpu MAX_STEPS=1 ACCUM_STEPS=1 VAL_MAX_SAMPLES=1 RUN_FIXED_REF_EVAL=0 RUN_EXPORT=0 bash tools/train_fixed_qat_df2k.sh
```

The initial PyTorch fixed replay still matched the TyAssist fixed output exactly:

```text
exact=True, mismatch=0/614400, max_abs=0, rmse=0
```

The initial validation report on the script's capped validation path was:

| metric | initial |
|---|---:|
| psnr_y | 31.609217 |
| rmse | 6.700070 |
| mae | 4.387388 |
| teacher_psnr_y | 38.845094 |
| teacher_rmse | 2.912631 |

The run did not reach a post-training validation report. `fixed_qat/train.py`
was killed during the first CPU optimizer step with exit code 137. This is a
runtime-resource block, not evidence that the teacher/dirty-loss QAT objective
helps. Retest on a CUDA-visible environment before using this path for quality
decisions.

## smoke_cpu1_lastconv_teacher_dirty Result

Run directory:

```text
analysis/fixed_qat_df2k_train/runs/smoke_cpu1_lastconv_teacher_dirty
```

Command:

```bash
TAG=smoke_cpu1_lastconv_teacher_dirty MAX_STEPS=1 ACCUM_STEPS=1 VAL_MAX_SAMPLES=1 RUN_FIXED_REF_EVAL=0 RUN_EXPORT=0 bash tools/train_fixed_qat_df2k.sh
```

The script auto-detected `DEVICE=cpu` and selected `TRAIN_LAST_CONV_GROUPS=1`.
This left 3 trainable tensors (`tensor_836`, `tensor_838`, and
`tensor_836:weight_scale`) with 9248 trainable parameters out of 595808 total.
The first backward pass reported all 9248 gradients finite and nonzero.

Validation subset, 1 fixed Y-domain val crop:

| metric | initial | after 1 step |
|---|---:|---:|
| psnr_y | 31.609217 | 31.609255 |
| rmse | 6.700070 | 6.700041 |
| mae | 4.387388 | 4.387362 |
| teacher_rmse | 2.912631 | 2.912628 |
| teacher_p99_abs | 8.609619 | 8.609070 |
| teacher_mae | 2.199763 | 2.199747 |

Export exactness on the artifact input:

```text
trained PyTorch fixed replay vs exported Relay custom-op ONNX:
  exact=True, mismatch=0/614400, max_abs=0, rmse=0
```

Conclusion: the CPU smoke blocker is fixed. This verifies train-loop mechanics
and export consistency for a scoped smoke run. It is not a quality ablation
result for full QAT, because only the last coupled conv group was trainable and
only one optimizer step was run.

## smoke_cuda1_full_teacher_dirty Result

Run directory:

```text
analysis/fixed_qat_df2k_train/runs/smoke_cuda1_full_teacher_dirty
```

Command:

```bash
TAG=smoke_cuda1_full_teacher_dirty DEVICE=cuda TRAIN_LAST_CONV_GROUPS=0 MAX_STEPS=1 ACCUM_STEPS=1 VAL_MAX_SAMPLES=1 RUN_FIXED_REF_EVAL=0 RUN_EXPORT=0 bash tools/train_fixed_qat_df2k.sh
```

This is the relevant full-scope smoke for QAT mechanics. It trained all 171
trainable tensors, 595808 trainable parameters. The first backward pass reported
595808 finite gradients and 595184 nonzero gradients.

Validation subset, 1 fixed Y-domain val crop:

| metric | initial | after 1 step |
|---|---:|---:|
| psnr_y | 31.609217 | 31.621221 |
| rmse | 6.700070 | 6.690816 |
| mae | 4.387388 | 4.378288 |
| teacher_rmse | 2.912422 | 2.901657 |
| teacher_p99_abs | 8.606644 | 8.611717 |
| teacher_mae | 2.199478 | 2.188289 |

Export exactness on the artifact input:

```text
trained PyTorch fixed replay vs exported Relay custom-op ONNX:
  exact=True, mismatch=0/614400, max_abs=0, rmse=0
```

Conclusion: full-scope CUDA training mechanics are validated. This still is not
a completed quality ablation because it is one optimizer step on one validation
crop. Longer CUDA runs should be used for quality decisions.

## ablation_cuda100_full_teacher_dirty_guarded Result

Run directory:

```text
analysis/fixed_qat_df2k_train/runs/ablation_cuda100_full_teacher_dirty_guarded
```

Command:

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

Corrected 10-sample val comparison:

| candidate | policy | samples | psnr_y | rmse | mae | teacher_rmse | teacher_p99 | teacher_mae | exact | within1 | conclusion |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| pure PTQ initial | scale_aware | 10 | 25.462702 | 13.595810 | 7.902349 | 3.281398 | 10.428711 | 2.397169 | 8.1140% | 22.8148% | baseline |
| QAT 100-step | scale_aware | 10 | 25.461126 | 13.598277 | 7.904563 | 3.289009 | 10.462280 | 2.402854 | 8.1084% | 22.7839% | worse |
| mixed PTQ | frozen replay | 10 | 25.701484 | 13.227141 | 7.301786 | 1.005538 | 3.463380 | 0.631972 | 12.1172% | 30.7465% | external reference best |

The mixed PTQ artifact cannot be parsed as the same `scale_aware` QAT conv
pattern (`unexpected conv quant pattern at ONNX node 2`), but it does run as
`--quant-policy frozen` and is the correct external PTQ quality reference.

Fixed-reference one-image diagnostic:

| candidate | decision | clean_score | dirty_loss | psnr | rmse | p99 | flat_std |
|---|---|---:|---:|---:|---:|---:|---:|
| mixed PTQ | clean | 90.819 | 0.3852 | 49.518 | 0.8524 | 3 | 0.5725 |
| pure PTQ | dirty | 63.183 | 1.8366 | 39.730 | 2.6306 | 9 | 1.8283 |
| QAT 100-step | dirty | 63.038 | 1.8457 | 39.679 | 2.6461 | 9 | 1.8291 |

The planned keep criteria were:

```text
psnr_y improves by at least 0.02 dB vs initial
teacher_rmse drops by at least 0.02 vs initial
dirty_loss is not worse than pure/initial on the diagnostic artifact input
mixed-reference rmse drops below the initial pure-vs-mixed baseline 2.678527
PTH fixed replay vs exported Relay custom-op ONNX remains exact when exported
```

This run failed the first four criteria before export was needed. QAT100 is
slightly worse than pure initial on corrected 10-sample validation and slightly
worse than pure PTQ on the clean/dirty diagnostic. It also does not move toward
mixed PTQ: `mixed_ptq -> qat100 rmse=2.695320`, worse than
`mixed_ptq -> pure_ptq rmse=2.678527`.

Decision: drop this recipe as a full-epoch candidate. Do not extend it to a
multi-hour run without changing the objective or model structure.
