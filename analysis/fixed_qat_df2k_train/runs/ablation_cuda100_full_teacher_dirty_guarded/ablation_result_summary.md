# ablation_cuda100_full_teacher_dirty_guarded Result

Date: 2026-06-20

## Run

```text
TAG=ablation_cuda100_full_teacher_dirty_guarded
DEVICE=cuda
TRAIN_LAST_CONV_GROUPS=0
MAX_STEPS=100
CHECKPOINT_EVERY=25
BATCH_SIZE=1
ACCUM_STEPS=2
VAL_MAX_SAMPLES=10
RUN_FIXED_REF_EVAL=1
RUN_EXPORT=0
```

Train report:

```text
optimizer_steps = 100
micro_steps = 200
trainable_params = 595808 / 595808
first_backward finite/nonzero gradients = 595808 / 595520
checkpoint = train/checkpoint.pth
```

## Important Validation Fix

`fixed_qat/evaluate_npy_pairs.py` previously compared `--max-samples` against
the accumulated pixel count (`num_values`) instead of sample count. Therefore
older reports with `VAL_MAX_SAMPLES=10` and `num_values=614400` are one-image
reports, not 10-sample validation reports.

The corrected reports are:

```text
val_report_initial_10samples.json
val_report_qat100_10samples.json
val_report_mixed_ptq_10samples.json
val_report_10samples_summary.csv
```

## 10-Sample Val Comparison

All rows use the same first 10 prepared Y-domain validation samples.

| candidate | policy | samples | psnr_y | rmse | mae | teacher_rmse | teacher_p99 | teacher_mae | exact | within1 | conclusion |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| pure PTQ initial | scale_aware | 10 | 25.462702 | 13.595810 | 7.902349 | 3.281398 | 10.428711 | 2.397169 | 8.1140% | 22.8148% | baseline |
| QAT 100-step | scale_aware | 10 | 25.461126 | 13.598277 | 7.904563 | 3.289009 | 10.462280 | 2.402854 | 8.1084% | 22.7839% | worse |
| mixed PTQ | frozen replay | 10 | 25.701484 | 13.227141 | 7.301786 | 1.005538 | 3.463380 | 0.631972 | 12.1172% | 30.7465% | best external reference |

Delta QAT100 vs pure initial:

```text
psnr_y        -0.001576 dB
rmse          +0.002467
mae           +0.002215
teacher_rmse  +0.007611
teacher_p99   +0.033569
teacher_mae   +0.005684
```

This fails the planned continue criteria. It does not improve validation PSNR,
teacher RMSE, teacher p99, or teacher MAE.

## Mixed PTQ Note

The mixed PTQ artifact is not the same scale-aware pure-int conv pattern used by
the QAT model. Loading it with `--quant-policy scale_aware` fails during conv
group extraction:

```text
ValueError: unexpected conv quant pattern at ONNX node 2
```

For validation/reference comparison, mixed PTQ can be run as frozen artifact
replay:

```bash
python fixed_qat/evaluate_npy_pairs.py \
  --artifact-dir ptq_artifact_replay_handoff/artifacts/mixed_p09999_conv1_b1main_b3_6_tail \
  --quant-policy frozen \
  --max-samples 10 \
  ...
```

## Fixed-Reference One-Image Diagnostic

This uses the TyAssist artifact input and compares pure PTQ, mixed PTQ, and the
QAT checkpoint against the fixed-float reference.

Pair distances:

| reference | candidate | rmse | mae | p99 | max | exact |
|---|---|---:|---:|---:|---:|---:|
| pure PTQ | mixed PTQ | 2.678527 | 1.839028 | 9 | 67 | 19.6613% |
| pure PTQ | QAT 100-step | 2.084324 | 1.345422 | 7 | 31 | 48.4886% |
| mixed PTQ | QAT 100-step | 2.695320 | 1.845091 | 9 | 69 | 19.6680% |

Clean/dirty vs fixed-float:

| candidate | decision | clean_score | dirty_loss | psnr | rmse | p99 | flat_std |
|---|---|---:|---:|---:|---:|---:|---:|
| mixed PTQ | clean | 90.819 | 0.3852 | 49.518 | 0.8524 | 3 | 0.5725 |
| pure PTQ | dirty | 63.183 | 1.8366 | 39.730 | 2.6306 | 9 | 1.8283 |
| QAT 100-step | dirty | 63.038 | 1.8457 | 39.679 | 2.6461 | 9 | 1.8291 |

QAT100 is slightly worse than pure PTQ on this diagnostic:

```text
clean_score -0.145
dirty_loss  +0.0092
rmse        +0.0154
```

It also does not move toward mixed PTQ: `mixed_ptq -> qat100 rmse=2.695320`,
which is worse than `mixed_ptq -> pure_ptq rmse=2.678527`.

## Decision

`ablation_cuda100_full_teacher_dirty_guarded` is worse than the pure initial
baseline and far from mixed PTQ. Drop this objective as a full-epoch candidate.

Do not extend this run to a multi-hour epoch. The next useful direction should
change the objective or structure, not just add more steps to this recipe.
