# QAT Current Status

## 2026-06-18 Relay-first ONNX Is Now the PyTorch-Side Golden

Working order is now fixed as:

```text
1. Treat relay-first ONNX as the deployment golden.
2. Encode the 8 backend semantic rewrites in the PyTorch-side reference.
3. Compare PyTorch reference/current QAT output against that ONNX.
4. Use the same reference as an optional QAT finetune/distill target.
5. Re-export/re-validate after finetune.
```

New PyTorch-side backend reference entry point:

```text
backend_reference.py
```

New comparison tool:

```bash
python tools/compare_pytorch_relay_first.py
```

Generated reports:

```text
analysis/pytorch_relay_first_compare.json
analysis/pytorch_relay_first_compare.md
analysis/pytorch_relay_first_debug_compare.json
analysis/pytorch_relay_first_debug_compare.md
```

Validation against the single-output relay-first ONNX:

```text
golden:
  onnx_relay_first/rlfn_x4_qat_v2_qdq_relay_first.onnx

backend PyTorch reference vs relay-first ONNX output_uint8:
  rmse=0
  p99=0
  max=0
  mismatch=0.000000%

current QAT PyTorch rounded uint8 vs relay-first ONNX output_uint8:
  rmse=5.9276052
  p99=29
  max=117
  mismatch=65.241699%
```

Debug-output validation:

```bash
python tools/compare_pytorch_relay_first.py \
  --use-debug-onnx \
  --skip-qat \
  --out-json analysis/pytorch_relay_first_debug_compare.json
```

Result:

```text
analysis/backend_relay_first/relay_first_reference.onnx:
  compared outputs: 168
  nonzero rows: 0
```

Training hook added but default-off:

```bash
python train_rlfn_qat_v2.py \
  --init /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_V2_Y_LEAKY_KEEP/best.pth \
  --save-dir /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_V2_Y_RELAY_FIRST_FT \
  --backend-distill-weight 1.0
```

This uses the relay-first/backend PyTorch reference to produce a uint8 target
for the current LR input shape. Existing training behavior is unchanged when
`--backend-distill-weight` is left at the default `0.0`.

Smoke validation:

```bash
python train_rlfn_qat_v2.py \
  --init /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_V2_Y_LEAKY_KEEP/best.pth \
  --save-dir /tmp/RLFN_X4_QAT_V2_BACKEND_SMOKE_INIT \
  --epochs 1 \
  --max-steps 1 \
  --batch-size 1 \
  --num-workers 0 \
  --hr-patch-size 64 \
  --calib-batches 1 \
  --calib-max-images 2 \
  --val-max-images 1 \
  --val-lr-crop-size 16 \
  --backend-distill-weight 1.0
```

Result:

```text
PASS
backend_loss=6.309595
export_rlfn_qdq.py PASS
compare_relay_first_qdq.py PASS, 161 comparisons
```

The 1-step smoke is only a path validation; it is not expected to improve the
golden mismatch because it re-calibrates and updates for one batch only.

## 2026-06-18 Backend-QAT PyTorch Training Graph

Added a trainable PyTorch mode that keeps the existing QDQ fakequant modules as
the gradient surrogate, but makes the forward path follow the relay-first/backend
contract:

```text
--backend-qat
```

Implemented semantics:

```text
1. conv_1 consumes uint8 pixels directly.
2. Conv forward uses int-domain q/w, int32 bias, parser-compatible M/S requant.
3. LeakyReLU uses native Q11 keep-scale.
4. Add uses Relay mid-scale branch requant + post requant.
5. ESA uses pool requant, integer half-pixel/floor resize, fp16 sigmoid/mul island.
6. Output tail uses trainable round/clip uint8.
```

Important implementation detail: dynamic Conv M/S is derived after float32 scale
multiply/divide, matching the parser/NPZ tie-break behavior. Using float64 first
caused sparse off-by-one drift that accumulated after later blocks.

Validation command:

```bash
python tools/compare_pytorch_relay_first.py \
  --backend-qat \
  --out-json analysis/pytorch_relay_first_backend_qat_compare.json
```

Result:

```text
backend PyTorch reference vs relay-first ONNX output_uint8:
  rmse=0
  p99=0
  max=0
  mismatch=0.000000%

backend-qat PyTorch rounded uint8 vs relay-first ONNX output_uint8:
  rmse=0.070837162
  p99=0
  max=5
  mismatch=0.077148%
```

For comparison, default QDQ fakequant PyTorch remains unchanged:

```text
default QAT PyTorch rounded uint8 vs relay-first ONNX output_uint8:
  rmse=5.9276052
  p99=29
  max=117
  mismatch=65.241699%
```

Trainability/export smoke:

```bash
python train_rlfn_qat_v2.py \
  --init /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_V2_Y_LEAKY_KEEP/best.pth \
  --save-dir /tmp/RLFN_X4_QAT_V2_BACKEND_QAT_SMOKE \
  --epochs 1 \
  --max-steps 1 \
  --batch-size 1 \
  --num-workers 0 \
  --hr-patch-size 64 \
  --calib-batches 1 \
  --calib-max-images 2 \
  --val-max-images 1 \
  --val-lr-crop-size 16 \
  --backend-qat \
  --backend-distill-weight 1.0
```

Result:

```text
PASS
loss=33.961292
backend_loss=9.294678
Y_PSNR=28.8944
export_rlfn_qdq.py PASS
```

## 2026-06-17 Update

Detailed investigation log:

```text
analysis/2026-06-17_alignment_log.md
```

## 2026-06-17 Relay-first Backend Spec/Replay Export

Implemented a Relay-first backend export path:

```bash
python make_relay/backend_spec_replay.py --onnx-debug-outputs
```

Generated artifacts:

```text
analysis/backend_relay_first/backend_spec.json
analysis/backend_relay_first/backend_intermediates.npz
analysis/backend_relay_first/backend_intermediates.csv
analysis/backend_relay_first/backend_intermediates.json
analysis/backend_relay_first/backend_replay_output_float.npy
analysis/backend_relay_first/backend_replay_output_uint8.npy
analysis/backend_relay_first/relay_first_reference.onnx
analysis/backend_relay_first/relay_first_reference_report.json
analysis/backend_relay_first/relay_visual_from_netbin_path.onnx
analysis/backend_relay_first/relay_visual_report.json
```

The default spec follows the last netbin-producing Relay path:

```text
input uint8 direct
conv_1 uint8-direct bias/M/S
native Q11 LeakyReLU keep input scale
Relay PTQ-style add with mid_scale=max(lhs_scale,rhs_scale)
ESA fp16 sigmoid/mul island
uint8 output
clip_min=-127, clip_max=127 to match the saved netbin-producing Relay text
```

Two replay fixes were made while building this:

```text
1. Relay native Q11 LeakyReLU replay now keeps the positive branch unchanged:
   q >= 0 ? q : round(q * 102 / 2048)
   The old Python replay divided positive values by 2048 and collapsed them to 0.

2. ESA resize replay now uses an explicit half_pixel/floor bilinear formula,
   matching the Relay resize2d attributes instead of relying on PyTorch
   F.interpolate. The relay-first ONNX uses the same explicit formula.
```

Validation result:

```text
relay_first_reference.onnx vs backend_intermediates.npz:
  compared outputs: 168
  nonzero tensors: 0

relay_first_reference.onnx final output_uint8 vs backend replay:
  mismatch=0.000000%
  max=0, mean=0, rmse=0, p99=0
```

Important scope note: `relay_first_reference.onnx` is an executable standard-ONNX
reference for the Relay/backend numerics. `backend_spec.json` still records where
the real netbin Relay uses TyTVM Winograd1D; the ONNX reference expresses the
integer conv path with standard Conv + fixed-point M/S requant so ORT can run it.

## 2026-06-17 Relay-first vs QDQ ONNX Boundary Compare

Compared:

```text
gold: analysis/backend_relay_first/relay_first_reference.onnx
test: onnx_leaky_keep/rlfn_x4_qat_v2_qdq.onnx
```

Command:

```bash
python make_relay/compare_relay_first_qdq.py
```

Generated:

```text
analysis/relay_first_vs_qdq/relay_first_vs_qdq.md
analysis/relay_first_vs_qdq/relay_first_vs_qdq.csv
analysis/relay_first_vs_qdq/relay_first_vs_qdq.json
```

The comparison produced 161 mapped boundary checks and no missing tensors.

Boundaries that need to change for a QDQ ONNX to follow the Relay/backend
numeric path:

```text
1. input_uint8_direct
   Remove conv_1 input QDQ for backend path; conv_1 consumes uint8 directly.

2. conv1_uint8_direct_ms / integer_conv_ms
   Replace float Conv + QDQ with int-domain Conv + int32 bias + fixed M/S
   requant + clip. conv_1 must use the uint8-direct bias/M/S.

3. q11_leaky_keep_scale
   Replace float LeakyRelu + QDQ with native Q11 LeakyReLU keep-scale:
   q >= 0 ? q : round(q * 102 / 2048).

4. relay_mid_scale_add
   Replace QDQ branch quant + float Add with Relay mid_scale add:
   branch requant to max(lhs_scale,rhs_scale), clip, int add, post requant.

5. esa_pool_integer_domain / esa_pool_requant_to_conv3_scale
   Pool int-domain q values, keep scale, then explicitly requant pool output
   to ESA conv3 input scale.

6. integer_half_pixel_floor_resize
   Resize int-domain q with Relay half_pixel/floor formula, then round/clip.

7. esa_fp16_sigmoid_mul
   Cast ESA sigmoid/mul island through fp16 before output requant.

8. output_uint8_tail
   Append deployment tail: round, clip [0,255], cast uint8.
```

Worst boundary-action deltas from the generated report:

```text
input_uint8_direct               rmse=0.583518 p99=0.968504 max=1
conv1_uint8_direct_ms            rmse=0.264446 p99=1.10656  max=1.10657
integer_conv_ms                  rmse=89.7054  p99=344.955  max=710.607  (block_1.c3_r, propagated)
q11_leaky_keep_scale             rmse=30.2713  p99=117.285  max=296.661
relay_mid_scale_add              rmse=30.3764  p99=120.603  max=297.095
esa_pool_integer_domain          rmse=4.31938  p99=10.5852  max=15.1626
esa_pool_requant_to_conv3_scale  rmse=4.32105  p99=10.5775  max=15.1558
integer_half_pixel_floor_resize  rmse=3.87902  p99=11.7335  max=22.815
esa_fp16_sigmoid_mul             rmse=1.41429  p99=5.65991  max=23.6687
output_uint8_tail                rmse=5.92653  p99=28.6452  max=105.032
```

Interpretation: the very large `integer_conv_ms` rows are not a single Conv bug;
they are mostly propagation after the earlier Leaky/Add boundary mismatch. The
structural change list above is the actionable ONNX rewrite checklist.

## 2026-06-17 Relay-first Rewritten QDQ ONNX

Generated a clean single-output ONNX that applies the 8 boundary rewrites above
and follows the Relay/backend numeric path:

```bash
python make_relay/generate_relay_first_qdq_onnx.py
```

Generated:

```text
onnx_relay_first/rlfn_x4_qat_v2_qdq_relay_first.onnx
onnx_relay_first/rlfn_x4_qat_v2_qdq_relay_first.report.json
onnx_relay_first/rlfn_x4_qat_v2_qdq_relay_first.output_uint8.npy
```

ONNX checker passes. The graph signature is backend-facing:

```text
input:        uint8  NCHW 1x1x160x240
output_uint8: uint8  NCHW 1x1x640x960
```

Validation:

```text
relay_first_rewritten ONNX vs backend replay uint8:
  mismatch=0.000000%
  max=0, mean=0, rmse=0, p99=0

source QDQ rounded uint8 vs relay_first_rewritten uint8:
  mismatch=65.118001%
  max=105, mean=2.901997, rmse=5.926084, p99=29
```

Scope note: this is a clean executable standard-ONNX realization of the Relay
numeric contract, generated from the same params/scales as the netbin-producing
path. It is not an in-place mutation of every original QDQ node; the report
records the source QDQ model and the eight semantic rewrites applied.

## 2026-06-17 Follow-up: QLinear Leaky Build + Tail Bisection

Tried the real TyTVM/Docker build with QLinearLeakyRelu downstream scales:

```bash
QAT_RELAY_EXTRA_ARGS='--skip-input-quant --conv1-uint8-direct-params --qlinear-leaky-scales --stop-after upsample' \
  bash make_relay/build_rlfn_x4_qat_relay.sh
```

Generated successfully:

```text
make_relay/out_rlfn_x4_qat_relay_qlinear_leaky/rlfn_x4_qat_relay_qlinear_leaky.relay
make_relay/out_rlfn_x4_qat_relay_qlinear_leaky/rlfn_x4_qat_relay_qlinear_leaky.json
make_relay/out_rlfn_x4_qat_relay_qlinear_leaky/quantized.json
make_relay/out_rlfn_x4_qat_relay_qlinear_leaky/relay_visual.onnx
```

But `deepeye.make_netbin()` still fails:

```text
TVMError: OP not recognized in graph.
```

So `--qlinear-leaky-scales` is numerically useful for replay, but is not yet a
valid full netbin lowering path. The old leaky-keep-input-scale path remains the
last known netbin-producing path.

Add lowering was kept unchanged. Current compare still shows QLinear-style add
is better than `qlinear_add_ms` / Relay mid-scale add at final output level:

```text
qlinear_leaky_plain vs QLinear/ORT:
  rmse=2.01031 p99=4.7742 max=35.8064

qlinear_relay_esa_add vs QLinear/ORT:
  rmse=2.02501 p99=4.7742 max=28.6452

qlinear_relay_block_add vs QLinear/ORT:
  rmse=2.07809 p99=7.16129 max=33.4193

qlinear_relay_global_add vs QLinear/ORT:
  rmse=2.43717 p99=7.16129 max=40.5806

qlinear_semantics vs QLinear/ORT:
  rmse=2.49227 p99=7.16129 max=35.8064

qlinear_add_ms vs QLinear/ORT:
  rmse=2.80131 p99=7.16129 max=40.5806
```

Added upsampler/output targets to:

```text
make_relay/bisect_qlinear_relay_paths.py
```

Generated latest tail bisection:

```text
analysis/qlinear_relay_path_bisect_tail_current/path_bisect.md
analysis/qlinear_relay_path_bisect_tail_current/path_bisect.csv
analysis/qlinear_relay_path_bisect_tail_current/path_bisect.json
```

For the current best replay variant (`qlinear_leaky_plain`), the global tail
progression against QLinear/ORT is:

```text
conv_2 output       rmse=1.28961 p99=3.73453 max=37.3453
top add lhs         rmse=1.28961 p99=3.73453 max=37.3453
top add rhs         rmse=0.00811 p99=0       max=1.10657
top add output      rmse=1.34960 p99=4.48731 max=35.8985
upsampler.0 output  rmse=2.01031 p99=4.7742  max=35.8064
final output        rmse=2.01031 p99=4.7742  max=35.8064
```

`DepthToSpace` still does not add error; final output and upsampler conv output
have the same metrics. The next useful numerical target is therefore the
`conv_2` input/error amplification and then `upsampler.0` amplification, not the
top add rhs or DepthToSpace.

New artifact generated to mimic TyAssist `quantized.json` format:

```text
make_relay/out_rlfn_x4_qat_relay_leaky_keep/quantized.json
```

It is a JSON string wrapping a TVM Relay JSON object, matching the old PTQ artifact shape:

```text
/mnt/d/molchip_SR/repos/RLFN/RLFNx4_yint_nox255/outputs_l2norm_300/nnp310/result/quantized.json
```

The compare scripts now use a reference CPU backend for PyTorch/ONNX checks:

```text
torch.backends.mkldnn.enabled = False
ORT graph_optimization_level = ORT_DISABLE_ALL
```

Updated focused PyTorch fake-quant vs ONNX QDQ result:

```text
rmse=1.91633869
max=26.25807190
p99=4.77420044
round_exact=53.8703%
```

The old `rmse=2.3025 / p99=7.1613` included PyTorch MKLDNN and ORT graph optimization backend differences. PyTorch/ONNX is still not bit-exact; the current drift is concentrated in block4-6 ESA QDQ boundaries and then amplified by `conv_2` and `upsampler.0`.

Latest ESA split:

```text
MaxPool is not the source:
  block_i.esa.maxpool:raw == block_i.esa.conv3.input_quant:raw

The large conv3.input_quant:q mismatch is raw float drift divided by small scale:
  block_4 scale=0.0359619, raw p99=0.642125 -> about 17.9 int8 steps
  block_5 scale=0.0437800, raw p99=0.652026 -> about 14.9 int8 steps
  block_6 scale=0.120625,  raw p99=1.57336  -> about 13.0 int8 steps

c5 / esa.conv1 / esa.conv2 Conv replay on ORT tensors is 1e-7 level and
round_exact=100%, so Conv implementation is not the cause.

Current suspect moved upstream to block4-6 add.lhs:
  /model/block_i/act_2/output_quant/DequantizeLinear_output_0

Further upstream split:
  block4-6 c1_r/c2_r/c3_r Conv replay on ORT tensors is also 1e-6 level.
  The first visible non-zero PyTorch/ONNX drift is already at
  block_1.c1_r.output_quant:raw:
    rmse=1.0193e-05, p99=4.3869e-05, max=0.0002975
  It creates occasional 1-grid QDQ outliers, then those outliers accumulate
  through later Conv/QDQ chains.
```

Reference-backend stage progression:

```text
conv_1:out       rmse=0
block_6:out      rmse=0.166304
conv_2:out       rmse=1.19584
top add:out      rmse=1.25822
upsampler.0:out  rmse=1.91634
output:out       rmse=1.91634
```

Current next target remains PyTorch/ONNX alignment first, before treating Relay/TVM as solved.

## Deployment Golden Chain

The active alignment chain is now:

```text
ONNX QDQ / ORT optimized -> ONNX QLinear -> Relay replay -> TVM/NNP
```

Important distinction:

```text
QDQ with ORT_DISABLE_ALL is not the deployment golden. It runs the unfused
float-QDQ graph and differs from optimized/QLinear semantics.
```

Current results on the exp03 input:

```text
QDQ ORT_ENABLE_EXTENDED vs saved QLinear:
  rmse=0, p99=0, max=0, round_exact=100%

QDQ ORT_DISABLE_ALL vs saved QLinear:
  rmse=2.28938, p99=7.16129, max=42.9677, round_exact=50.2310%

Relay replay relay_plain_qat_input vs saved QLinear:
  rmse=7.43602, p99=38.1935, max=112.194
  uint8 mismatch=63.8857%
```

So the first deployment segment is aligned:

```text
ONNX QDQ / ORT optimized == ONNX QLinear
```

The active unresolved segment is now:

```text
ONNX QLinear -> Relay replay
```

Latest progress on this segment:

```text
Confirmed major source:
  Relay LeakyReLU scale selection was wrong for QLinear replay.

QLinearLeakyRelu output scales are downstream consumer scales:
  block_i.act   -> block_i.c2_r.input_quant
  block_i.act_1 -> block_i.c3_r.input_quant
  block_i.act_2 -> block_i.add.lhs_quant
```

Replay result after adding `leaky_mode="qlinear"`:

```text
old relay_plain_qat_input vs QLinear:
  rmse=7.43602 p99=38.1935 max=112.194

qlinear_semantics vs QLinear:
  rmse=2.65015 p99=7.16130 max=40.5806
  uint8 mismatch=58.7080%

qlinear_leaky_plain vs QLinear:
  rmse=2.34316 p99=7.16129 max=38.1935
```

Code status:

```text
make_relay/compare_qdq_relay_replay.py:
  added qlinear leaky replay and qlinear_add_ms diagnostics.

make_relay/rlfn_x4_build_relay_qat.py:
  CLIP_MIN_INT8=-128.
  added --qlinear-leaky-scales for builder generation.

Validation:
  py_compile PASS.
  builder --dry-run --qlinear-leaky-scales PASS on current leaky_keep params.
  Host env has no TVM, so full Relay JSON/netbin generation still needs TyTVM
  docker.
```

Add requant status:

```text
The first qlinear_add_ms diagnostic is not better than current Relay mid_scale
add at final output level:
  qlinear_add_ms_relay_esa vs QLinear rmse=2.88235
  qlinear_semantics vs QLinear rmse=2.65015

So add still needs per-add intermediate bisection before changing builder
lowering.
```

Latest add bisection:

```text
Generated:
  analysis/qlinear_relay_add_bisect/add_bisect.md
  analysis/qlinear_relay_add_bisect/add_bisect.csv
  analysis/qlinear_relay_add_bisect/add_bisect.json

make_relay/bisect_qlinear_relay_adds.py compares QLinear ONNX add
intermediates against replay features.
```

Key local add finding:

```text
block_1.esa.add is the worst absolute add output:
  esa_out rmse=1.82483 for qlinear_leaky_plain

But its lhs is already nearly as bad:
  esa_lhs rmse=1.80762

So ESA add formula is not the main amplifier; the mismatch is already upstream
of esa.add lhs, likely ESA conv3/resize path under QLinear semantics.
```

Block add finding:

```text
block_i.add Relay mid_scale is worse than QLinear-style add.
Largest local regression is block_1.add:
  qlinear_leaky_plain block_1.add output rmse=1.15170
  qlinear_semantics   block_1.add output rmse=1.41594
```

Final-output add ablation:

```text
qlinear_leaky_plain vs QLinear:
  rmse=2.34316

qlinear_relay_block_add vs QLinear:
  rmse=2.39957  (+0.05641)

qlinear_relay_esa_add vs QLinear:
  rmse=2.33906  (-0.00410)

qlinear_relay_global_add vs QLinear:
  rmse=2.61078  (+0.26762)

qlinear_semantics vs QLinear:
  rmse=2.65015  (+0.30699)
```

Current conclusion:

```text
After fixing QLinear Leaky scales, add is not the dominant remaining source.
Within add, global add has the largest isolated final-output effect; block add
has a smaller but real effect; ESA add is mostly input-driven.

Next target:
  split block_1.esa.add lhs upstream, especially ESA conv3/resize under
  QLinear semantics, and split global add if final output remains priority.
```

## Current Artifacts

The usable trained QAT checkpoint is:

```text
/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_V2_Y_LEAKY_KEEP/best.pth
```

`last.pth` is not the preferred checkpoint. Training reached the best validation PSNR at epoch 5:

```text
best_psnr_y = 28.01183756808978
```

Epochs 8-10 regressed, so the current follow-up work should use `best.pth`.

The corresponding exported ONNX and Relay/netbin artifacts are:

```text
repos/RLFN/RLFNx4_qat_v2/onnx_leaky_keep/rlfn_x4_qat_v2_qdq.onnx
repos/RLFN/RLFNx4_qat_v2/onnx_leaky_keep/rlfn_x4_qat_v2_qlinear_extended.onnx
repos/RLFN/RLFNx4_qat_v2/make_relay/out_rlfn_x4_qat_relay_leaky_keep/net_combine.bin
```

## PyTorch Fake Quant vs ONNX QDQ

Checked with:

```bash
python tools/compare_pytorch_onnx_fake_quant.py --save-outputs
```

Result on the PTQ exp03 input:

```text
rmse=2.30250192
max_abs=47.74193573
p99_abs=7.16129303
cosine=0.9997719072
round_exact=49.8325%
```

This means PyTorch fake quant and ONNX QDQ are not bit/round equivalent yet. The ONNX file was re-exported to `/tmp/rlfn_qat_compare_export` and produced the same numbers, so this is not a stale ONNX artifact.

## Relay Replay vs QDQ ONNX

Checked with:

```bash
python make_relay/compare_qdq_relay_replay.py \
  --qdq onnx_leaky_keep/rlfn_x4_qat_v2_qdq.onnx \
  --meta onnx_leaky_keep/rlfn_x4_qat_v2_export_meta.json \
  --scales onnx_leaky_keep/rlfn_x4_qat_v2_quant_scales.json \
  --params-json make_relay/out_qat_params_leaky_keep/conv_params.json \
  --params-npz make_relay/out_qat_params_leaky_keep/conv_params.npz
```

Key final-output error against QDQ ONNX:

```text
qat_like_plain_float        rmse=2.92728 p99=11.9355
wino_inv_qat_bounds         rmse=3.03717 p99=11.9355
relay_plain_qat_input       rmse=5.70330 p99=26.2581
relay_plain_uint8_fixed     rmse=5.78567 p99=26.2581
```

Largest known deltas from the replay bisection:

```text
conv M/S rounding             rmse=4.08642 p99=16.7097
Relay leaky keep-scale        rmse=2.56682 p99=4.7742
Relay add requant             rmse=2.49590 p99=7.16129
ESA fp16 island               rmse=0.298123 p99=2.3871
```

## Next Engineering Step

Do not treat QAT as solved yet. The next useful step is intermediate-output bisection between PyTorch fake quant and ONNX QDQ, starting before/after:

```text
Resize
LeakyRelu
Add
DepthToSpace
QuantizeLinear/DequantizeLinear round boundaries
```

After PyTorch and ONNX are close enough, use the same external PTQ metric script against QAT/relay outputs.
