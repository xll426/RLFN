# Current Status

## What Is Already Verified

The QAT parameter path is internally bit-exact:

```text
QAT checkpoint
-> QDQ/scales export
-> parser params
-> relay-first ONNX
-> PyTorch backend-QAT compare
```

Recent checked report:

```text
analysis/qat_relay_first_ft_v2_best_epoch9/pytorch_relay_first_backend_qat_compare_rerun_20260619.md
```

Result:

```text
backend_ref vs ONNX output_uint8:
  rmse=0
  max=0
  mismatch=0%

QAT PyTorch rounded uint8 vs relay-first ONNX:
  rmse=0
  max=0
  mismatch=0%
```

## What Is Not Verified

The PTQ artifact parameter replay is not bit-exact yet.

Current strict acceptance fails:

```bash
analysis/ptq_artifact_replay_handoff/scripts/run_strict_acceptance.sh
```

Failure:

```text
pure is not exact vs tvm_fixed_out_0.npy:
  mismatch_rate=99.098145%
  max_abs=255
  rmse=106.84919279058687
```

Debug mismatch run:

```bash
analysis/ptq_artifact_replay_handoff/scripts/run_debug_allow_mismatch.sh
```

Results:

```text
pure:  mismatch=99.098145%, max_abs=255, rmse=106.849, features=586
mixed: mismatch=76.454264%, max_abs=110, rmse=6.60068, features=269
```

## Current Interpretation

The reference semantic direction is correct, but the PTQ artifact replay proof
is incomplete.

Do not use local PTQ replay feature dumps for QAT decisions until final output
matches `tvm_fixed_out_0.npy` exactly.
