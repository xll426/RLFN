# Commands

Run all commands from repository root:

```bash
cd /mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_relay_first
```

## Strict Acceptance Check

This must pass before any features are accepted:

```bash
analysis/ptq_artifact_replay_handoff/scripts/run_strict_acceptance.sh
```

Expected success condition:

```text
pure: exact mismatch=0.000000% max_abs=0 rmse=0
mixed: exact mismatch=0.000000% max_abs=0 rmse=0
```

Current behavior: fails on pure.

## Debug Mismatch Dump

This is allowed only for interpreter debugging:

```bash
analysis/ptq_artifact_replay_handoff/scripts/run_debug_allow_mismatch.sh
```

Do not use these features as golden unless the final output becomes exact.

## PTQ Scale Injection Probe

This checks whether simply mapping PTQ `scale_record.json` into the current QAT
quantizer layout reproduces PTQ output. It currently does not.

```bash
python analysis/ptq_mixed_vs_pure_int/tools/export_ptq_scale_checkpoint_compare.py \
  --checkpoint /mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth \
  --teacher /mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth \
  --scale-record analysis/ptq_mixed_vs_pure_int/pure_int_percentile_0p9999/scale_record.json \
  --input-npy analysis/ptq_mixed_vs_pure_int/pure_int_percentile_0p9999/0_input_uint8_1x1x160x240.npy \
  --ptq-output analysis/ptq_mixed_vs_pure_int/pure_int_percentile_0p9999/tvm_fixed_out_0.npy \
  --out-dir analysis/ptq_mixed_vs_pure_int/ptq_scale_checkpoint_compare_pure_fp32 \
  --allow-vector-collapse
```

Current result:

```text
exact_rate=3.054362%
mismatch=96.945638%
rmse=23.501205
```

## Existing QAT Reference Exactness Check

This rechecks that the QAT parameter path is internally exact:

```bash
python tools/compare_pytorch_relay_first.py \
  --onnx analysis/qat_relay_first_ft_v2_best_epoch9/onnx_relay_first/rlfn_x4_qat_relay_first_ft_v2_best_epoch9_relay_first.onnx \
  --params-json analysis/qat_relay_first_ft_v2_best_epoch9/params/conv_params.json \
  --params-npz analysis/qat_relay_first_ft_v2_best_epoch9/params/conv_params.npz \
  --scales analysis/qat_relay_first_ft_v2_best_epoch9/onnx/rlfn_x4_qat_v2_quant_scales.json \
  --checkpoint /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_FT_v2/best.pth \
  --teacher /mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth \
  --meta analysis/qat_relay_first_ft_v2_best_epoch9/onnx/rlfn_x4_qat_v2_export_meta.json \
  --backend-qat \
  --out-json analysis/qat_relay_first_ft_v2_best_epoch9/pytorch_relay_first_backend_qat_compare_rerun_20260619.json
```

Known result:

```text
rmse=0
max=0
mismatch=0%
```
