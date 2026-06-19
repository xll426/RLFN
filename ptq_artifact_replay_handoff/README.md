# PTQ Artifact Replay Handoff

Date: 2026-06-19

This folder is the handoff package for verifying whether the local QAT
relay-first reference truly matches TyAssist PTQ Relay artifact semantics.

## Core Goal

The required acceptance test is:

```text
PTQ artifact parameters + local relay-first replay
==
TyAssist PTQ tvm_fixed_out_0.npy
```

This must pass before any dumped intermediate feature can be called golden.

The QAT relay-first reference has already been verified for the QAT parameter
path:

```text
QAT checkpoint -> QDQ/scales -> parser params -> relay-first ONNX
PyTorch backend-QAT output_uint8 == relay-first ONNX output_uint8
```

But the stricter PTQ-artifact replay acceptance has not passed yet.

## Folder Layout

```text
artifacts/
  pure_int_percentile_0p9999/             copied pure PTQ artifact
  mixed_p09999_conv1_b1main_b3_6_tail/    copied mixed PTQ artifact
    quantized.json / quantized.onnx
    scale_record.json
    0_input_uint8_1x1x160x240.npy
    tvm_fixed_out_0.npy

input_image/
  copied one-image input material used by this PTQ/QAT analysis

reports/
  existing status reports and PTQ/QAT comparison summaries

replay_attempts/
  strict_failed/        exact-gated replay failure report
  allow_mismatch/       report.json, compare_summary.csv, output_uint8.npy,
                        tvm_fixed_out_0.npy, feature_index.csv
                        These are debug outputs, not golden features.

scripts/
  runnable/current helper scripts

source_refs/
  QAT relay-first source files and related implementation references

README.md
acceptance_criteria.md
artifact_manifest.csv
commands.md
current_status.md
material_checklist.md
next_codex_task.md
source_map.md
```

## Current Status

Current local PTQ visual ONNX replay is not exact:

| case | mismatch | rmse | max_abs |
| --- | ---: | ---: | ---: |
| pure | 99.098145% | 106.849 | 255 |
| mixed | 76.454264% | 6.60068 | 110 |

Therefore:

```text
Do not use generated feature dumps as golden.
Do not claim PTQ artifact replay is solved.
Do not use local PTQ intermediate features for QAT decisions yet.
```

This handoff folder is self-contained by copy for the required materials above;
it intentionally does not use symlinks.

## Working Definition

The intended QAT target is:

```text
PTQ Relay / board semantic flow + QAT-learned weight and scale parameters
```

The QAT should not reproduce the bad pure percentile PTQ result. It should
learn weights/scales that run under the same board/PTQ Relay semantic flow and
get closer to mixed PTQ or FP output.
