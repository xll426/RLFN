# Source Map

## PTQ Artifact Replay Candidate

```text
scripts/dump_quantized_onnx_golden.py
```

Purpose: directly interpret TyAssist visual `quantized.onnx` and compare final
output with `tvm_fixed_out_0.npy`.

Current status: can execute node order but is not numerically exact.

Most suspicious code paths:

```text
round_right_shift
nn.contrib_conv2d_winograd1d_without_weight_transform
clip/cast ordering
float16 cast / sigmoid / mul island
resize_half_pixel_floor
```

## Existing QAT Relay-first Reference

```text
source_refs/backend_spec_replay.py
source_refs/generate_relay_first_qdq_onnx.py
source_refs/compare_qdq_relay_replay.py
source_refs/qat_mixed_param_parser.py
source_refs/rlfn_x4_build_relay_qat.py
```

Purpose: QAT checkpoint parameter path:

```text
QAT checkpoint -> QDQ/scales -> parser params -> relay-first ONNX
```

Known exactness: PyTorch backend-QAT equals relay-first ONNX for QAT
parameters.

Important limitation: this has not yet been proven by injecting PTQ artifact
parameters and matching `tvm_fixed_out_0.npy`.

## Model/QAT Source

```text
source_refs/quant_ops.py
source_refs/rlfn_qat_model.py
source_refs/compare_pytorch_relay_first.py
```

Use these only after PTQ artifact replay acceptance is clear. They are relevant
for translating the proven PTQ semantic flow back into QAT training behavior.

## Existing Reports

```text
reports/GOLDEN_DUMP_STATUS.md
reports/FEATURE_DUMPABILITY.md
reports/PTQ_MIXED_VS_PURE_SUMMARY.md
reports/output_metrics.csv
reports/node_status.csv
reports/ptq_scale_checkpoint_compare_summary.md
```

These record current failure state and PTQ pure/mixed structural analysis.
