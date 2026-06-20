# Fixed Relay-QAT Loop

This directory is the clean, modular path for replaying and training the TyAssist
pure-int8 fixed Relay graph in PyTorch.

For the current model-QAT status, quality judgement, and next guarded ablation,
read `../模型qat.md` first. This PR checkout now carries the pure/mixed TyAssist
artifacts and the FP32 Y teacher checkpoint used by the default DF2K training
script; dataset folders remain external.

## Validation Scope

This is the refactored `fixed_qat` implementation. Older QAT, mixed-quant, and
stage1 training records are kept only as history and sensitivity references; do
not use those old results as proof that this package is currently correct.

The minimum no-refresh closed loop was rerun on the refactored code on
2026-06-20:

```text
python -m py_compile fixed_qat/*.py relay_fixed_qat.py
PyTorch fixed replay vs tvm_fixed_out_0.npy:
  exact=True, mismatch=0/614400, max_abs=0, rmse=0
exported Relay custom-op ONNX replay vs tvm_fixed_out_0.npy:
  exact=True, mismatch=0/614400, max_abs=0, rmse=0
```

Only the checks above should be treated as current validation unless you rerun
the corresponding command. Activation refresh, training smoke, and mixed-best
comparisons below are useful records, but they should be rerun before release or
before using them as acceptance evidence.

## Current Training Policy

The default training path is scale-aware coupled conv QAT.

- Trainable by default: master FP conv weights, per-channel conv weight scales,
  and FP conv bias.
- Derived during forward/export: int8 weight, int32 bias, requant multiplier,
  and requant shift.
- Activation/output scales can be refreshed through `activation_observer.py`.
  The observer records conv and non-conv activations in one report. The exporter
  rewrites conv requant groups, add branch/final requant groups, attention
  float scale groups, and activation metadata together.

The coupled export relation is:

```text
master weight, per-channel weight scale -> int8 weight
bias_fp, input scale, weight scale -> bias_int32
input scale, weight scale, output scale -> multiplier, shift
```

For activation refresh, keep these constraints explicit:

```text
conv output scale -> refresh conv multiplier/shift and downstream conv input scale
leaky/maxpool/resize/depth_to_space -> tied to input scale unless graph is rewritten
add -> refresh branch requants and final add requant
attention multiply -> refresh dequant scale and output inverse-scale constants
```

`--quant-policy frozen` is still available as an exact replay anchor and
ablation mode.

## File Layout

- `artifact.py`: TyAssist artifact paths, output compare helpers, and bundle saving.
- `relay_ops.py`: fixed Relay/TyAssist op semantics such as Winograd conv, int cast, round-right-shift, resize, and depth-to-space.
- `model.py`: `TrainableRelayFixedQAT`, implemented as a `ModuleList` of `RelayNodeModule` objects. Features are exposed by original Relay tensor names.
- `dataset.py`: small datasets for artifact smoke tests and `.npy` pair training.
- `loss.py`: output MSE and feature distillation by Relay tensor name.
- `train.py`: minimal trainable smoke/train entry.
- `activation_observer.py`: collects activation ranges and writes a calibration refresh plan.
- `inference_pytorchquant.py`: PyTorch fixed-QAT inference.
- `export_relay_onnx.py`: writes current rounded trainable parameters back into the Relay custom-op ONNX.
- `export_relay_artifact.py`: writes a TyAssist-style bundle with unchanged Relay graph semantics and updated constants in `quantized.onnx`, `quantized.json`, and `scale_record.json`.
- `tvm_json.py`: TVM DLTensor b64 serializer used to patch `quantized.json` constants without changing graph semantics.
- `inference_relay_onnx.py`: fixed-semantics replay for Relay custom-op ONNX.

## Important ONNX Boundary

`quantized.onnx` and `export_relay_onnx.py` outputs are TyAssist/Relay
custom-op ONNX graphs. They are intended for TyAssist or this replay path, not
vanilla `onnxruntime`.

If a standard ORT graph is needed, it should be a separate export target. The
custom Relay ops must be translated carefully, especially:

- `nn.contrib_conv2d_winograd1d_without_weight_transform`
- `round_right_shift`
- `image.resize2d` with TVM LLVM float32 operation order and int8 truncation
- attention sigmoid/multiply fixed float32 rules

## Closed-Loop Scripts

All commands below should be run from the repository root:

```bash
cd /mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_relay_first_pr1
```

### 1. Baseline PyTorch Fixed Replay

This loads the TyAssist artifact constants from `quantized.onnx` /
`scale_record.json`, runs the modular PyTorch fixed replay, and compares against
the board-equivalent fixed output:

```bash
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/inference_pytorchquant.py \
  --out-dir outputs/fixed_qat_inference/pytorch_baseline
```

Expected unchanged baseline result:

```text
mismatch=0/614400 vs artifacts/pure_int_percentile_0p9999/tvm_fixed_out_0.npy
```

### 2. Train or Smoke-Train the Fixed Graph

Smoke training uses the single artifact input/fixed-output pair. `--target-offset`
is debug-only and is useful for checking that gradients are alive from the exact
initialization:

```bash
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/train.py \
  --epochs 1 \
  --lr 1e-6 \
  --target-offset 1 \
  --out-dir outputs/fixed_qat_train_smoke
```

For real RLFN super-resolution QAT, prepare `.npy` pairs:

- input: LR Y-domain tensor, shape compatible with the Relay graph input
  `[N, 1, 160, 240]`
- target: SR Y-domain tensor, shape compatible with the graph output
  `[N, 1, 640, 960]`

Then run:

```bash
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/train.py \
  --input-dir <lr_y_npy_dir> \
  --target-dir <target_sr_y_npy_dir> \
  --epochs <num_epochs> \
  --lr <lr> \
  --out-dir outputs/fixed_qat_train_rlfn
```

Current `train.py` is intentionally minimal: it proves that the fixed Relay graph
is trainable and exportable. For production SR quality training, extend the loss
stack as described in "Recommended SR QAT Loss".

CPU note: full fixed-Relay QAT over the 160x240 input / 640x960 output can
exceed CPU memory during autograd. Use `--train-last-conv-groups 1` only for
smoke/debug runs on CPU. This freezes all parameters except the last coupled
conv weight, weight scale, and bias group, so it proves forward/backward,
teacher/dirty losses, optimizer, checkpoint, and export mechanics without
pretending to be full quality training. CUDA/full training should leave this at
the default `0`.

For formal QAT, use a CUDA-visible shell/environment and keep the train scope
full:

```bash
DEVICE=cuda TRAIN_LAST_CONV_GROUPS=0 bash tools/train_fixed_qat_df2k.sh
```

Do not use the CPU last-conv-group fallback as a quality result. It is only a
memory-safe smoke path for proving train/export mechanics.

### 3. Refresh Activation Scales

Report-only observer:

```bash
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/activation_observer.py \
  --out-dir outputs/fixed_qat_activation_observer_report
```

Deployable refresh path:

```bash
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/activation_observer.py \
  --input-dir <calib_lr_y_npy_dir> \
  --apply-mode all-observed \
  --out-dir outputs/fixed_qat_activation_observer_apply
```

Important: after `all-observed`, the refreshed model should be compared against
its exported Relay replay, not against the old `tvm_fixed_out_0.npy`. Scale
refresh intentionally changes the artifact numerics.

### 4. Export a TyAssist-Style Artifact

This writes updated constants back into a TyAssist-style bundle while keeping the
same Relay custom-op graph semantics:

```bash
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/export_relay_artifact.py \
  --checkpoint outputs/fixed_qat_train_rlfn/checkpoint.pth \
  --out-dir outputs/fixed_qat_artifact_export
```

Main outputs:

```text
quantized.onnx
quantized.json
scale_record.json
artifact_manifest.json
```

The exporter rewrites coupled values together:

```text
conv/add/attention weights or constants
weight scales
bias_int32
requant multiplier/shift
scale_record metadata
quantized.json TVM b64 constants
```

### 5. Verify Exported Relay-ONNX Replay

```bash
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/inference_relay_onnx.py \
  --onnx outputs/fixed_qat_artifact_export/quantized.onnx \
  --out-dir outputs/fixed_qat_inference/relay_export_verify
```

For an unchanged baseline export, compare to `tvm_fixed_out_0.npy` and expect
bit-exact output. For a trained or recalibrated checkpoint, compare the exported
Relay replay against the PyTorch checkpoint output and expect bit-exact output.

### 6. Export Only Relay Custom-Op ONNX

Use this when only the custom-op ONNX is needed, without rewriting a full
TyAssist-style directory:

```bash
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/export_relay_onnx.py \
  --checkpoint outputs/fixed_qat_train_rlfn/checkpoint.pth \
  --out-onnx outputs/fixed_qat_export/relay_quantized_from_pytorch.onnx
```

## Can This Train the Current RLFN SR Model?

Yes, but with a precise scope: this directory is a backend-aligned QAT/fine-tune
path for the already-exported TyAssist pure-int8 RLFN Relay artifact. It is the
right starting point when the goal is:

- initialize from `quantized.onnx` / `quantized.json` / `scale_record.json`
- train through the same fixed Relay/TyAssist semantics used by the board path
- export updated parameters back into the same artifact format
- keep PyTorch replay and exported Relay replay bit-exact with each other

It is not a clean FP32-from-scratch RLFN architecture trainer. The modules are
organized around Relay nodes and TyAssist fixed rules because the first goal is
artifact correctness and exportability.

For current RLFN SR optimization, use this as the QAT fine-tuning backend after
PTQ/export, not as the only high-level research model definition.

## Recommended SR QAT Loss

The current `train.py` default loss is output MSE. That is enough for smoke tests
and semantic verification, but it is not the best production SR training loss.

Recommended production loss stack:

- reconstruction loss on Y output: prefer L1 or Charbonnier over plain MSE for
  SR edges and textures
- optional small MSE term: useful for stabilizing exact uint8-space regression
- feature distillation: use `return_features=True` and Relay tensor names for
  selected intermediate features
- teacher distillation: compare against FP32 RLFN output or a high-quality fixed
  oracle when available
- optional gradient/edge loss: small weight only, to avoid over-sharpening

Practical starting recipe:

```text
loss = 1.0 * charbonnier(output_y, target_y)
     + 0.05 * mse(output_y, target_y)
     + 0.1 * feature_distill(selected_sensitive_features)
```

Keep the training target in the same Y-domain and value range as the artifact
output. Do not optimize only against one fixed dump image; use a validation set
and track PSNR/SSIM or the project-specific SR metric.

Activation-scale refresh should be a calibration step, not an optimizer step.
Run training for a phase, refresh activation scales on a calibration set, export,
verify PyTorch-vs-Relay exactness, then continue if the validation metric improves.

## Mixed-Quant Sensitive Layer Protection

The previous mixed-best experiment should be treated as a sensitivity map, not as
the final deployment target. The pure-int8 target still matters for speed.

Sensitive regions found earlier:

```text
conv1  : feature-basis entrance; early error is amplified by all later blocks
b1main : early main branch; affects early feature regrouping
b3_6   : late propagation path; errors are harder to repair downstream
tail   : pre-depth_to_space reconstruction; coarse scale can become spatial noise
```

These layers should be protected during QAT, but "protected" does not mean they
must stay mixed/fp16 in the deploy graph. Recommended protection:

- lower learning rate or delayed unfreeze for `conv1` and `tail`
- stronger feature distillation around `b1main`, `b3_6`, and tail input/output
- monitor activation saturation and scale jumps in these regions
- avoid aggressive activation-scale refresh for sensitive tensors unless the
  validation metric confirms improvement
- keep all related coupled constants synchronized during export

The add groups, attention multiply groups, and leaky negative path are already
handled as coupled fixed-quant groups in this implementation. Leaky output scale
is tied to input scale unless the Relay graph is rewritten, because the positive
path has no independent requant.

## Acceptance Checklist

Before calling a trained artifact valid:

- unchanged baseline PyTorch fixed replay is bit-exact vs `tvm_fixed_out_0.npy`
- after checkpoint export, PyTorch checkpoint output and exported Relay replay
  are bit-exact
- `quantized.json` TVM b64 constants match `quantized.onnx` initializers
- activation observer report and applied scale map are saved when scales refresh
- SR validation quality improves or at least does not regress on a real set

## Verified Commands

This section contains both current commands and historical command records.
Before release, rerun the command that corresponds to the feature you are relying
on and update the result line.

```bash
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/inference_pytorchquant.py \
  --out-dir outputs/fixed_qat_inference/pytorchquant_initial
```

Current refactored result rerun on 2026-06-20: exact vs `tvm_fixed_out_0.npy`,
`mismatch=0/614400`, `max_abs=0`, `rmse=0`.

```bash
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/export_relay_onnx.py \
  --out-onnx outputs/fixed_qat_export/relay_quantized_from_pytorch.onnx

ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/inference_relay_onnx.py \
  --onnx outputs/fixed_qat_export/relay_quantized_from_pytorch.onnx \
  --out-dir outputs/fixed_qat_inference/relay_onnx_exported_initial
```

Result: exported Relay-ONNX replay exact vs `tvm_fixed_out_0.npy`,
`mismatch=0/614400`, `max_abs=0`, `rmse=0`. Rerun on 2026-06-20 with
`outputs/fixed_qat_export/relay_quantized_from_pytorch_current.onnx`.

To export a TyAssist-style directory with `quantized.json`, `scale_record.json`,
and updated `quantized.onnx`:

```bash
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/export_relay_artifact.py \
  --checkpoint outputs/fixed_qat_train_smoke_coupled/checkpoint.pth \
  --out-dir outputs/fixed_qat_artifact_export
```

The semantic contract is unchanged graph/op behavior. The scale-aware exporter
updates the coupled conv group together: int8 weight, int32 bias, requant
multiplier, requant shift, weight scale metadata, and TVM b64 constants in
`quantized.json`.

To observe activation scales without changing the model:

```bash
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/activation_observer.py \
  --out-dir outputs/fixed_qat_activation_observer_report_only
```

Result on the artifact input:

- observed int8 activation points: `107`
- skipped records: `8` (`6` sigmoid float outputs, final clip, empty record)
- policy split: `57` conv producer scales, `31` tied non-conv scales,
  `13` add requant scales, `6` attention multiply scales

The report files are:

```text
activation_observer_report.json
activation_scales.json
activation_scales_apply.json
```

`--apply-mode all-observed` is the deployable refresh path. It applies observed
scales for conv/add/attention points, while leaky/maxpool/resize/depth_to_space
follow their input scale because the graph has no independent requant there:

```bash
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/activation_observer.py \
  --apply-mode all-observed \
  --out-dir outputs/fixed_qat_activation_observer_apply_all_v3

ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/export_relay_artifact.py \
  --checkpoint outputs/fixed_qat_activation_observer_apply_all_v3/checkpoint_with_activation_scales.pth \
  --out-dir outputs/fixed_qat_artifact_export_activation_all_v3
```

This verifies the constant writeback path: PyTorch checkpoint vs exported Relay
replay is exact, and `quantized.json` b64 constants still match ONNX
initializers (`mismatches=0 / 383`). It is not expected to match the original
`tvm_fixed_out_0.npy`, because calibration scales have intentionally changed.

Historical recorded result for the all-observed refresh. Rerun before treating
this as current validation:

- PyTorch checkpoint vs exported Relay replay: exact, `mismatch=0`.
- Both refreshed outputs vs original fixed reference: `mismatch=513936/614400`,
  `max_abs=66`, `rmse=5.62795`; this is expected for a recalibrated artifact.

Historical trained-smoke artifact record. Rerun before treating this as current
validation:

```bash
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/train.py \
  --epochs 1 --lr 1e-6 --target-offset 1 \
  --out-dir outputs/fixed_qat_train_scale_aware_smoke

ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/export_relay_artifact.py \
  --checkpoint outputs/fixed_qat_train_scale_aware_smoke/checkpoint.pth \
  --out-dir outputs/fixed_qat_artifact_export_scale_aware_trained_v5
```

Result:

- PyTorch checkpoint vs exported Relay replay: exact, `mismatch=0`.
- `quantized.json` b64 constants vs `quantized.onnx` initializers: `mismatches=0 / 383`.

```bash
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/train.py \
  --epochs 1 --lr 1e-6 --target-offset 1 \
  --out-dir outputs/fixed_qat_train_smoke_offset
```

Result: backward works. First backward had `592864 / 593872` nonzero gradients.

After the coupling guard, the default smoke trains only weight-code tensors; use
the generated `train_report.json` to inspect the exact trainable count.

## Feature Distillation

Use `return_features=True`:

```python
output, features = model(x, output_uint8=False, return_features=True)
block2_attention = features["/model/block_2/esa/Mul"]
```

The keys are Relay-ONNX tensor names, so feature targets stay stable even when
Python module names are refactored.
