# PTQ Replay Alignment Debug Log

Date: 2026-06-19

## Objective

Make local PTQ artifact replay bit-exact against TyAssist fixed outputs:

```text
PTQ artifact parameters + local replay == artifacts/<case>/tvm_fixed_out_0.npy
```

Focus order remains:

1. `pure_int_percentile_0p9999`
2. `mixed_p09999_conv1_b1main_b3_6_tail`

Do not treat any feature dump as golden until final output is exact.

## Environment Notes

The project shell initially had no usable Python environment for this script:

```text
python: command not found
python3: missing numpy
python3 -m venv: ensurepip unavailable
```

Created a local virtual environment without changing system Python:

```bash
python3 -m venv --without-pip .venv_ptq
.venv_ptq/bin/python /tmp/get-pip.py
.venv_ptq/bin/pip install numpy onnx torch --index-url https://download.pytorch.org/whl/cpu
```

Additional packages installed while probing TyTVM import:

```bash
.venv_ptq/bin/pip install psutil decorator attrs tornado cloudpickle scipy pillow opencv-python-headless
```

Use `.venv_ptq/bin/python` for local replay commands.

## Baseline Reproduction

Command:

```bash
.venv_ptq/bin/python scripts/dump_quantized_onnx_golden.py \
  --analysis-dir artifacts \
  --out-dir run_strict
```

Initial strict failure reproduced the handoff status:

```text
pure mismatch_rate=99.098145% max_abs=255 rmse=106.84919279058687
```

Debug dump before fixes:

```bash
.venv_ptq/bin/python scripts/dump_quantized_onnx_golden.py \
  --analysis-dir artifacts \
  --out-dir run_debug_allow_mismatch \
  --allow-mismatch
```

Before fixes:

```text
pure:  mismatch=99.098145% max_abs=255 rmse=106.849
mixed: mismatch=76.566732% max_abs=112 rmse=6.60379
```

Pure local output was collapsed to only `0..13`, while TyAssist fixed output spans `0..255`.

## Confirmed Bug: NumPy Narrow-Dtype Overflow

In `scripts/dump_quantized_onnx_golden.py`, binary ops were computed before applying Relay/ONNX `out_dtype`.

Bad behavior:

```text
int32 * int16 uses NumPy promotion rules, not Relay out_dtype
int8 * int8 can overflow before later cast
int8 + int8 can overflow before later cast
```

TyTVM/Relay semantics make `out_dtype` part of the op result. The interpreter now casts operands to the requested output dtype before `multiply` and `add`.

Also changed `round_right_shift` to match TyTVM TOPI source:

```text
(cast_int64(x) + ((shift != 0) * (1 << (shift - 1)))) >> shift
```

Relevant TyTVM source inspected:

```text
/nfs/opt/intellif/sdk/TyTVM_nnp3xx_v1.0.34/tytvm_src_pkg/topi/include/topi/broadcast.h
/nfs/opt/intellif/sdk/TyTVM_nnp3xx_v1.0.34/tytvm_src_pkg/topi/python/topi/nn/conv2d.py
/nfs/opt/intellif/sdk/TyTVM_nnp3xx_v1.0.34/tytvm_src_pkg/deepeye/python/deepeye/top/nnp300/compute_relay_nnp300.py
```

## Result After Fix

Command:

```bash
.venv_ptq/bin/python scripts/dump_quantized_onnx_golden.py \
  --analysis-dir artifacts \
  --out-dir run_debug_allow_mismatch \
  --allow-mismatch
```

After dtype/rounding fix:

```text
pure:  mismatch=50.204427% max_abs=28 rmse=1.91457
mixed: mismatch=29.904297% max_abs=15 rmse=0.643932
```

Pure output distribution now matches the TyAssist output scale:

```text
ref: min=0 max=255 mean=87.0395 std=64.1433
out: min=0 max=255 mean=87.0406 std=64.1576
```

Pure diff distribution after fix:

```text
exact pixels: 305944 / 614400 = 49.7956%
dominant diffs: -2, +2, +3, -3, -4, +4
abs p99 = 5
abs p99.9 = 9
```

This proves the major mismatch was an interpreter dtype bug, not a PTQ/QAT scale-level mismatch.

## Variant Experiments

Monkey-patch experiments on pure final output:

```text
current:         mismatch=50.2044% max_abs=28 rmse=1.91457
rrs_np_rint:    mismatch=50.8913% max_abs=29 rmse=1.95355
round_floor:    mismatch=51.2580% max_abs=28 rmse=1.91757
sigmoid_f16:    mismatch=50.5120% max_abs=30 rmse=1.92819
resize_f16:     mismatch=50.5728% max_abs=31 rmse=1.92507
winograd_i64:   mismatch=50.2044% max_abs=28 rmse=1.91457
```

Interpretation:

- Current TyTVM-style `round_right_shift` is better than `np.rint(x / 2^s)`.
- Forcing `round` to `floor(x + 0.5)` does not improve final output.
- Forcing sigmoid or resize output to float16 does not improve final output.
- Rewriting Winograd accumulation as explicit int64 gives identical final output, so the remaining error is not from float32 Winograd accumulation precision.

## Current Remaining Gap

Strict acceptance still fails. Current pure output is close but not bit-exact:

```text
mismatch=50.204427%
max_abs=28
rmse=1.91457
p99_abs=5
```

Likely remaining issues:

1. Per-op rounding/cast details outside `round_right_shift`, especially Relay `round`.
2. Exact float island behavior around ESA `cast -> sigmoid -> multiply -> round -> cast`.
3. MaxPool / resize boundary or dtype behavior.
4. Possible final output comparison against board fixed sim rather than pure TVM CPU semantics.

## TyTVM / Board Reference Clarification

User clarified that:

```text
artifacts/pure_int_percentile_0p9999/tvm_fixed_out_0.npy
```

should be understood as the board-consistent fixed output, not as a generic
LLVM Relay CPU output.

I verified this distinction locally:

```text
TyTVM quantized.json via relay.create_executor("graph", target="llvm"):
  mismatch_vs_tvm_fixed = 48.044108%
  max_abs = 27
  rmse = 1.859932

local NumPy replay after dtype/rounding fixes:
  mismatch_vs_tvm_fixed = 50.204427%
  max_abs = 28
  rmse = 1.914571

tvm_float_out_0.npy vs tvm_fixed_out_0.npy:
  mismatch = 80.059245%
  max_abs = 53
  rmse = 2.630646
```

Interpretation:

- `tvm_fixed_out_0.npy` remains the only final acceptance target.
- TyTVM LLVM graph executor is useful as an intermediate semantic probe, but
  it is not the target result.
- ISS / nnp310 build is only an auxiliary way to reproduce or inspect board
  backend behavior, not a replacement for the provided fixed output.

I also confirmed that the nnp310 Deepeye build path can compile this pure
Relay JSON:

```text
build_relay(func, target="nnp310") succeeded
graph_len = 121371
params = 298
reported Total Cycles = 72264060
elapsed ~= 66s
```

No full ISS execution has been required yet.

## Resize2D Dtype Finding

TyTVM TOPI `image.resize2d` returns `out_dtype` if set; otherwise it casts the
bilinear result back to the input dtype. In this graph `out_dtype` is empty and
input dtype is `int8`.

The local interpreter was leaving resize outputs as `float32`. I changed local
`image.resize2d` to cast back to the input dtype when `out_dtype` is empty.

Impact:

```text
block1 ESA resize vs TyTVM LLVM graph_debug:
  float32 resize astype(int8) differs in only 24 / 614400 elements
  max_abs = 1
```

Final pure output did not move after this fix because downstream
`multiply(out_dtype=int32)` already effectively truncated the resize values.
The fix is still semantically correct and avoids misleading feature dumps.

## Reproduction Commands

Run from:

```bash
cd /home/xlx/RLFNx4_qat_relay_first/ptq_artifact_replay_handoff
```

Strict:

```bash
.venv_ptq/bin/python scripts/dump_quantized_onnx_golden.py \
  --analysis-dir artifacts \
  --out-dir run_strict
```

Debug:

```bash
.venv_ptq/bin/python scripts/dump_quantized_onnx_golden.py \
  --analysis-dir artifacts \
  --out-dir run_debug_allow_mismatch \
  --allow-mismatch
```

## TyTVM v1.0.40 / nnp310 Probe

The board-side reference for this handoff should be treated as:

```text
artifacts/pure_int_percentile_0p9999/tvm_fixed_out_0.npy
```

This is the board-consistent pure-int8 target output. It is not just a generic
Relay CPU output. ISS is therefore only an auxiliary way to inspect backend
semantics, not the source of the acceptance target.

The user confirmed their compiler version is `TyTVM_v1.0.40` with nnp310 env.
The local SDK install contains:

```text
/nfs/opt/intellif/sdk/TyTVM_nnp3xx_v1.0.40
/nfs/opt/intellif/sdk/TyTVM_nnp3xx_v1.0.40/env_nnp310.sh
```

`env_nnp310.sh` sets `NNP=nnp310` and the ARM toolchain variables, but this
machine does not expose `/DEngine`, so I mapped the same intent onto the local
`/nfs/opt/intellif/sdk/TyTVM_nnp3xx_v1.0.40` tree instead of sourcing it
literally.

I added a reproducible probe script:

```text
scripts/probe_nnp310_build_link.py
```

The v1.0.40 build/link command was:

```bash
TVM_LIBRARY_PATH=/nfs/opt/intellif/sdk/TyTVM_nnp3xx_v1.0.40/tytvm_build/build \
PYTHONPATH=.tytvm_py312_compat:/nfs/opt/intellif/sdk/TyTVM_nnp3xx_v1.0.40/tytvm_src_pkg/python:/nfs/opt/intellif/sdk/TyTVM_nnp3xx_v1.0.40/tytvm_src_pkg/topi/python:/nfs/opt/intellif/sdk/TyTVM_nnp3xx_v1.0.40/tytvm_src_pkg/nnvm/python:/nfs/opt/intellif/sdk/TyTVM_nnp3xx_v1.0.40/tytvm_src_pkg/deepeye/python \
LD_LIBRARY_PATH=/nfs/opt/intellif/sdk/TyTVM_nnp3xx_v1.0.40/tytvm_build/build:$LD_LIBRARY_PATH \
NNP=nnp310 \
.venv_ptq/bin/python scripts/probe_nnp310_build_link.py \
  --sdk-root /nfs/opt/intellif/sdk/TyTVM_nnp3xx_v1.0.40 \
  --out-dir run_debug_allow_mismatch/pure/nnp310_link_probe_v1040_np126
```

Result:

```text
build_relay target=nnp310 succeeded
reported Total Cycles = 72264060
build_seconds ~= 37.88
export/link_seconds ~= 69.19
graph_len = 121371
params_len = 298
func_names_len = 98
out_func_names = ["fused_reshape"]
artifact_dir = run_debug_allow_mismatch/pure/nnp310_link_probe_v1040_np126
```

The v1.0.34 and v1.0.40 linker probes are materially the same at the model
binary level:

```text
graph.json                  same sha256
ddr_manage_info.json        same sha256
model_mem_info.json         same sha256
nnp.models                  same sha256
zero.in.weight              same sha256
model_asm/*.asm             text differs
```

Important SHA256 evidence:

```text
nnp.models:
62388f8210f02ccbce1a5576136413459e14a240db055148384ae6baf9bdb92f
```

Interpretation:

- Using TyTVM v1.0.40 is correct for this project.
- The v1.0.34 vs v1.0.40 difference is not currently the main reason for the
  pure output mismatch, because the final `nnp.models` from the two probes is
  byte-identical for this Relay JSON.
- The asm text differs in naming/formatting and some DMA expression details,
  but not in the emitted model binary.

## ESA Resize Is VU

The six ESA `image.resize2d` nodes are `1x16x25x38 -> 1x16x160x240`.

In the nnp310 build they lower to the VU extern path:

```text
deepeye/nnp3_vu/nnp3_vu_compute4.py
node_name = "nnp-vu_resize_node"
```

The generated asm files are:

```text
run_debug_allow_mismatch/pure/nnp310_link_probe_v1040_np126/model_asm/fused_image_resize2d*_lg0.asm
```

The asm calls:

```text
resize_bilinear_chw_iint8_oint8_*
```

and uses VU-style instructions such as `vld`, `vmul`, `vmadd`, `vmsub`,
`vasr`, and `vstip`.

This is not float32 bilinear resize. The nnp310 VU path uses int8 input,
int16 coordinate/weight tables, and fixed-point bilinear arithmetic. The core
blend is effectively two rounds of:

```text
(a * w + b * (0x4000 - w) + 0x2000) >> 14
```

Note: the final x4 output upsampling is different. It is not `image.resize2d`;
it is `DepthToSpace` / pixel shuffle after the final conv.

I tried two local approximations of the VU resize weight orientation:

```text
baseline local replay after dtype/rounding fixes:
  mismatch = 50.204427%
  max_abs = 28
  rmse = 1.914571

fixed resize, treating frac as right-pixel weight:
  mismatch = 51.602702%
  max_abs = 40
  rmse = 2.033888

fixed resize, treating 1-frac as left-pixel weight:
  mismatch = 50.896647%
  max_abs = 35
  rmse = 1.955593
```

So the simple VU-resize approximation is not yet correct enough to adopt in
the main replay script. The remaining mismatch likely still needs either exact
VU semantics from ISS/debug output or further analysis of the VU coordinate
generation and downstream VU/LUT fused ops.

## nnp310 Input-Only Export And VU Multiply Patch

I changed the local export helper so `in_func_names` excludes Relay params and
contains only the real runtime input:

```text
collected_names 98 1 1 ['fused_reshape'] ['input']
```

This produces a cleaner ISS candidate:

```text
run_debug_allow_mismatch/pure/nnp310_link_probe_v1040_inputonly_np126
model_input_shape  = [[1, 1, 160, 240]]
model_input_dtype  = ['uint8']
model_output_shape = [[1, 1, 640, 960]]
model_output_dtype = [3]
```

The SDK source under `/nfs/opt/...` is read-only for the current user, so I did
not modify it. The requested VU multiply dtype-map patch is applied through a
project-local overlay:

```text
.tytvm_overlay/deepeye/nnp300/vu_multiply.py
```

The only functional overlay edit is:

```text
[0, 6, 6], [1, 6, 6], [6, 0, 6], [6, 1, 6], [1, 6, 0]
```

The build helper now reports the overlay path in `probe_meta.json`.

Patched export:

```text
run_debug_allow_mismatch/pure/nnp310_link_probe_v1040_inputonly_vumultiply_patched_np126
deepeye_overlay = /home/xlx/RLFNx4_qat_relay_first/ptq_artifact_replay_handoff/.tytvm_overlay
func_names_len  = 99
out_func_names  = ['fused_multiply_clip_round_cast']
in_func_names_len = 1
```

The patched graph has one more final node than the unpatched graph:

```text
unpatched head: fused_reshape
patched head:   fused_multiply_clip_round_cast
```

This confirms the missing `[1,6,0]` support controls whether the final
multiply/clip/round/cast node is retained in the nnp310 graph.

## ISS Runs

ISS initially failed because `nnp310_iss` requires `libreadline.so.6` and
`libhistory.so.6`; the host only has `.so.8`. I did not change system libs.
Instead I created project-local compatibility symlinks:

```text
run_debug_allow_mismatch/compat_libs/libreadline.so.6 -> /usr/lib/x86_64-linux-gnu/libreadline.so.8
run_debug_allow_mismatch/compat_libs/libhistory.so.6  -> /usr/lib/x86_64-linux-gnu/libhistory.so.8
```

With that `LD_LIBRARY_PATH`, both ISS runs completed and wrote outputs.

Unpatched ISS:

```text
artifact: run_debug_allow_mismatch/pure/nnp310_link_probe_v1040_inputonly_np126
output:   run_debug_allow_mismatch/pure/nnp310_iss_v1040_inputonly_unpatched_np126/iss_output_0.npy
vs tvm_fixed_out_0.npy:
  mismatch = 98.903646%
  max_abs  = 255
  rmse     = 62.471299
```

Patched ISS:

```text
artifact: run_debug_allow_mismatch/pure/nnp310_link_probe_v1040_inputonly_vumultiply_patched_np126
output:   run_debug_allow_mismatch/pure/nnp310_iss_v1040_inputonly_vumultiply_patched_np126/iss_output_0.npy
vs tvm_fixed_out_0.npy:
  mismatch = 50.852376%
  max_abs  = 26
  rmse     = 1.951198
  p99_abs  = 5
```

Cross-checks:

```text
patched ISS vs unpatched ISS:
  mismatch = 98.730143%, max_abs = 255

patched ISS vs local ONNX replay:
  mismatch = 49.927897%, max_abs = 24, rmse = 1.944274

patched ISS vs TyTVM graph executor:
  mismatch = 50.757650%, max_abs = 27, rmse = 1.946503

TyTVM graph executor vs tvm_fixed_out_0.npy:
  mismatch = 48.044108%, max_abs = 27, rmse = 1.859932
```

Interpretation:

- The `[1,6,0]` VU multiply patch is real and necessary. Without it, the final
  output node is not the same and ISS output is effectively unusable.
- The patched ISS output is still not aligned with the provided board-consistent
  `tvm_fixed_out_0.npy`.
- The remaining issue is therefore not just the final VU multiply dtype map.
  It likely sits in another VU/LUT/resize fixed-point semantic difference, or in
  a mismatch between the compiled artifact used for `tvm_fixed_out_0.npy` and
  the artifact generated in this replay directory.

## Current Numeric Shape Of The Remaining Error

The final output scale before `/Clip -> /Round -> /Cast` is the scalar
`tensor_845 = float16(2.201)`.

Rounding-rule sweep from `tensor_846` (`DepthToSpace` output cast to f16 and
multiplied by 2.201) showed that final rounding is not the main unresolved
issue:

```text
rint_even:        mismatch = 50.204427%, max_abs = 28, rmse = 1.914571
floor(x + 0.5):  mismatch = 51.257975%, max_abs = 28, rmse = 1.917573
floor/trunc:      mismatch = 70.737630%, max_abs = 29, rmse = 1.993256
ceil:             mismatch = 76.953776%, max_abs = 28, rmse = 2.023113
```

Because the final scale is ~2.201, final uint8 differences of `±2` correspond
mostly to pre-final int8 differences of `±1`.

For non-saturated pixels, inverting `tvm_fixed_out_0.npy` through the final
scale and comparing with local `DepthToSpace` output gives:

```text
non-saturated pixels = 98.145671%
pre-final int8 mismatch = 49.953483%
rmse = 0.865198
p99_abs = 2
top signed diffs: 0, -1, +1, -2, +2
```

So the current dominant error is a one-LSB int8 difference before the final
float scale, not a final output formatting bug.

## Fused Debug Node Matching

I generated a nearest-match CSV between TyTVM graph debug fused outputs and the
local ONNX replay feature dump:

```text
run_debug_allow_mismatch/pure/tytvm_graph_debug/local_feature_nearest_matches.csv
```

Key observations:

- Early fused outputs match local replay exactly through block1 main and most
  block1 ESA ops.
- First small mismatch appears around block1 ESA resize/attention:

```text
fused_image_resize2d_0 vs /model/block_1/esa/Resize:
  rmse = 0.00625, mismatch = 0.004%, max_abs = 1

block1 ESA final multiply vs /model/block_1/esa/Mul_:
  rmse = 0.071288, mismatch = 0.508%, max_abs = 1
```

- The small difference accumulates across later blocks.
- Near the tail:

```text
upsampler conv fused output vs /model/upsampler/upsampler.0/Conv:
  rmse = 0.862130, mismatch = 49.972%, max_abs = 10

final fused depth_to_space/cast/multiply/clip/round/cast vs /Cast:
  rmse = 1.912, mismatch = 50.275%, max_abs = 22
```

Interpretation:

- Local replay is structurally aligned with TyTVM graph executor.
- The remaining final-output mismatch is consistent with accumulated one-LSB
  int8 differences from fixed-point VU/resize/attention/requant semantics.
- Since patched ISS still differs from the provided board-consistent target,
  the next high-value check is whether the target was generated from an SDK
  tree with additional patches beyond `[1,6,0]`, or whether ISS and board use
  different execution paths for these VU/fused nodes.

## TyAssist Fixed CPU Path Is The Acceptance Target

The user provided the original TyAssist build/quant config for the pure INT8
artifact. Important fields:

```text
target: nnp310
enable_quant: true
enable_build: false
sync_outdtype: 1
calib_method: percentile_0.9999
float_list: []
extras.winograd1d_enable: true
enable_dump: 2
```

This means the saved `tvm_fixed_out_0.npy` was produced by the TyAssist
quantization/fixed simulation path, not by a freshly compiled ISS run.

I added:

```text
scripts/probe_tytvm_cpu_fixed.py
```

This script loads `quantized.json`, calls:

```text
deepeye.golden.run_on_cpu(func, params, ..., sim_target="nnp310")
```

and compares the output with the artifact `tvm_fixed_out_0.npy`.

Results:

```text
pure golden.run_on_cpu vs pure tvm_fixed_out_0.npy:
  mismatch = 0
  max_abs  = 0
  rmse     = 0

mixed golden.run_on_cpu vs mixed tvm_fixed_out_0.npy:
  mismatch = 0
  max_abs  = 0
  rmse     = 0
```

Saved outputs and debug tensors:

```text
run_debug_allow_mismatch/pure/tytvm_cpu_fixed_v1040/
run_debug_allow_mismatch/mixed/tytvm_cpu_fixed_v1040/
```

Important distinction:

- This does not mean mixed equals pure or that mixed is all INT8.
- It means each artifact's own `quantized.json` matches its own TyAssist fixed
  target when executed through `golden.run_on_cpu`.
- Mixed still contains its fp16/float islands; the CPU fixed path respects that
  graph.

Why earlier paths disagreed:

```text
pure eval_relay vs pure target:
  mismatch = 51.395833%, max_abs = 20, rmse = 1.912010

pure local visual ONNX replay vs pure target:
  mismatch = 50.204427%, max_abs = 28, rmse = 1.914571

pure patched ISS vs pure target:
  mismatch = 50.852376%, max_abs = 26, rmse = 1.951198
```

The CPU fixed rewrite path is different. In debug names it inserts additional
saturating clips, for example:

```text
fused_nn_conv2d_clip_nn_bias_add_clip_multiply_round_right_shift_clip
```

while the plain graph executor / visual ONNX replay path does not fully mirror
that rewritten Relay.

Current conclusion:

- The correct acceptance/golden source for these artifacts is TyTVM/TyAssist
  `golden.run_on_cpu(..., sim_target="nnp310")`.
- ISS is useful for checking compiled board/ISS behavior, but it is not the
  source of the provided `tvm_fixed_out_0.npy` under the shared config because
  `enable_build: false`.
- The next implementation step is to base golden feature dumping on the CPU
  fixed rewrite debug tensors, not on the visual ONNX node-by-node replay.

## Manual PTQ Replay Is Not Yet Fixed-Exact

Time: 2026-06-19 21:52:10 CST

Question being clarified:

```text
Does our own Relay/ONNX reference, using the PTQ json weights/scales, match
the fixed target?
```

Current answer:

```text
No, not yet.
```

There are three different paths:

```text
1. Manual visual ONNX / NumPy replay from quantized.json
   pure vs pure tvm_fixed_out_0.npy:
     mismatch = 50.204427%
     max_abs  = 28
     rmse     = 1.914571

2. Raw TyTVM eval_relay on quantized.json
   pure vs pure tvm_fixed_out_0.npy:
     mismatch = 51.395833%
     max_abs  = 20
     rmse     = 1.912010

3. TyAssist fixed CPU path: deepeye.golden.run_on_cpu(..., sim_target="nnp310")
   pure vs pure tvm_fixed_out_0.npy:
     mismatch = 0
     max_abs  = 0
     rmse     = 0
```

Interpretation:

- The manual reference is using the PTQ weights/scales, and early layers prove
  that most basic parameter handling is correct.
- The mismatch is not simply because weights/scales are missing.
- The provided fixed target corresponds to TyAssist's fixed CPU rewrite path,
  not to directly executing the visible quantized Relay/ONNX graph.
- That fixed path inserts additional fixed-point semantics, especially
  saturating clip stages such as:

```text
fused_nn_conv2d_clip_nn_bias_add_clip_multiply_round_right_shift_clip
```

- Therefore a hand-written reference must mirror `golden.run_on_cpu`'s rewritten
  Relay semantics if it needs to be bit-exact with `tvm_fixed_out_0.npy`.
- For acceptance and feature dumping, use the TyAssist fixed CPU debug tensors
  as the golden source unless/until the manual replay is upgraded to reproduce
  those rewrite rules exactly.

## Manual Replay Layer Debug Round 1

Time: 2026-06-19 22:08:46 CST

Goal:

```text
Make the local ONNX/NumPy replay match TyAssist fixed CPU output, using
golden.run_on_cpu debug tensors only as the teacher for layer-by-layer repair.
```

Baseline before this round:

```text
manual replay pure vs pure tvm_fixed_out_0.npy:
  mismatch = 50.204427%
  max_abs  = 28
  rmse     = 1.914571

first mapped fixed-debug differences:
  idx0 /model/conv_1/Conv              exact
  idx1 /model/block_1/act/LeakyRelu    exact
  idx2 /model/block_1/act_1/LeakyRelu  30 mismatches, rmse 0.004600, max_abs 2
```

First real semantic issue:

```text
visible ONNX path around /model/block_1/act_1/LeakyRelu:
  tensor_32 pre-clip conv quant output: -131, -139, ...
  /model/block_1/c2_r/Conv after clip: -128
  visible LeakyReLU negative branch uses clipped -128:
    -128 * 102 round_right_shift 11 = -6
  fixed debug output uses pre-clip value:
    -131 * 102 round_right_shift 11 = -7
```

Patch applied in `scripts/dump_quantized_onnx_golden.py`:

```text
For LeakyReLU patterns implemented as maximum/minimum/multiply/shift/add/clip,
when maximum/minimum consumes the output of the preceding int8 clip, use the
clip input tensor instead. In other words, the fixed fusion applies LeakyReLU
to the pre-clip quantized value and lets the LeakyReLU final clip saturate.
```

Rejected experiment:

```text
Changing the whole LeakyReLU negative branch to arithmetic right shift was
wrong. It broke /model/block_1/act/LeakyRelu:
  pure final mismatch = 59.453776%
```

Second semantic issue:

The SDK rewrite has an int8 sigmoid LUT rule:

```text
cast(int8) -> multiply(scale) -> sigmoid
```

is rewritten as a LUT:

```text
lut_data = sigmoid(int8_value * scale).astype(float16)
```

Patch applied in `scripts/dump_quantized_onnx_golden.py`:

```text
Detect cast(int8)->multiply(scale)->sigmoid and execute it through the same
256-entry int8 LUT order: [0..127, -128..-1].
```

Current patched replay result:

```text
run_debug_allow_mismatch/onnx_replay_preclip_sigmoid_lut_probe/

pure:
  mismatch = 50.238770%
  max_abs  = 28
  rmse     = 1.904101

mixed:
  mismatch = 29.875814%
  max_abs  = 14
  rmse     = 0.641090
```

Current mapped layer diff:

```text
run_debug_allow_mismatch/onnx_replay_preclip_sigmoid_lut_probe/pure/fixed_debug_vs_replay_mapped.csv

idx0  /model/conv_1/Conv                exact
idx1  /model/block_1/act/LeakyRelu      exact
idx2  /model/block_1/act_1/LeakyRelu    exact
idx3  /model/block_1/Add                exact
idx4  /model/block_1/c5/Conv            exact
idx5  /model/block_1/esa/conv1/Conv     exact
idx6  /model/block_1/esa/conv2/Conv     exact
idx7  /model/block_1/esa/MaxPool        exact
idx8  /model/block_1/esa/conv3/Conv     exact
idx9  /model/block_1/esa/Resize         21 mismatches, rmse 0.005846, max_abs 1
idx10 /model/block_1/esa/Add            5 mismatches, rmse 0.002853, max_abs 1
idx11 /model/block_1/esa/Mul_           6217 mismatches, rmse 0.058077, max_abs 1
idx12 /model/block_2/act/LeakyRelu      68302 mismatches, rmse 0.193360, max_abs 2
idx14 /model/block_2/Add                365660 mismatches, rmse 0.885826, max_abs 15
```

Resize finding:

```text
The first remaining mismatch is image.resize2d in block1 ESA.
Current implementation is half_pixel + bilinear + cast back to int8.
Only 21 pixels differ by +/-1.

float64 interpolation reduces this to 20 pixels but worsens final output.
float16, round-to-nearest, and low-bit fixed-point coefficient tests are worse.

SDK VU resize uses 32768 fixed scale coefficients, so the remaining resize
error is likely a boundary/detail difference in VU scale table generation or
integer interpolation, not a high-level coordinate-mode mismatch.
```

Round experiment:

```text
For float round after attention multiply:
  rint/current:  block1 Mul_ mismatches 6217, final rmse 1.904101
  half_up:       block1 Mul_ mismatches 4918, final rmse 1.897035, but final mismatch worsens
  away_zero:     worse
  floor:         clearly wrong

Keep current rint/np.round-style behavior for now.
```

## Manual Replay Layer Debug Round 2

Time: 2026-06-19 22:22:26 CST

CPU rewrite dump:

```text
run_debug_allow_mismatch/pure/tytvm_cpu_fixed_v1040/cpu_rewrite_relay.txt
```

Important correction:

```text
The golden.run_on_cpu path does not apply the SDK sigmoid LUT rewrite for this
model. The CPU-rewritten Relay keeps:

  cast(int8) -> multiply(float16 scale) -> sigmoid

with the sigmoid output typed as float16.
```

Therefore the previous "sigmoid LUT" experiment was useful as a probe but is
not the correct CPU fixed semantics.

Confirmed CPU rewrite semantics now mirrored in the replay script:

```text
1. AddSaturateClip inserts clip(-8388608, 8388607) around conv/bias int paths.
2. Leaky/PReLU input clip is widened from int8 [-128,127] to int16 [-256,255]
   before maximum/minimum negative branch handling.
3. sigmoid(float16) itself matches NumPy exp(float32)->float16 for all 256
   possible int8-scaled inputs tested.
```

Attention subgraph isolation:

```text
Input tensors:
  tensor_84                            # float16 feature branch
  /model/block_1/esa/conv4/Conv        # int8 attention branch

TVM subgraph:
  cast -> multiply(scale) -> sigmoid -> multiply -> multiply(scale)
  -> round -> clip -> cast(int8)
```

Results:

```text
Python replay attention vs fixed debug idx11:
  10168 mismatches, rmse 0.074273, max_abs 1

TVM graph-executor attention subgraph vs fixed debug idx11:
  4857 mismatches, rmse 0.051333, max_abs 1

TVM debug tuple attention subgraph vs fixed debug idx11:
  10372 mismatches, rmse 0.075014, max_abs 1
```

Interpretation:

```text
The full fixed debug tensor behaves closer to the optimized graph executor than
to a naive op-by-op tuple debug of the attention subgraph. This means the replay
needs to mimic fused graph execution for this attention pattern, not just the
surface Relay text one op at a time.
```

Attention multiply experiment:

```text
Keeping sigmoid output float16, but promoting the two post-sigmoid multiply
outputs to float32 gives the closest match to the TVM graph-executor subgraph:

  f16 sigmoid, f32 multiply, f32 multiply:
    4202 mismatches vs TVM subgraph, rmse 0.047747, max_abs 1

This rule was added as a pattern in scripts/dump_quantized_onnx_golden.py:
  sigmoid output consumer multiply -> float32
  next multiply after that -> float32
```

Current probe with that attention f32 pattern:

```text
run_debug_allow_mismatch/onnx_replay_attention_f32_probe/

pure:
  mismatch = 51.397624%
  max_abs  = 27
  rmse     = 1.910443

mixed:
  mismatch = 29.704590%
  max_abs  = 12
  rmse     = 0.644383
```

Round status:

```text
A standalone TVM debug tuple shows round(float16) is half-away-from-zero.
However, for the current incomplete replay, rint gives a better final pure
metric than half-away:

  attention_f32 + rint:
    pure mismatch = 50.358236%, max_abs = 27, rmse = 1.906618

  attention_f32 + half-away:
    pure mismatch = 51.397624%, max_abs = 27, rmse = 1.910443

This is not settled yet because upstream resize/attention differences can
change which round behavior appears closer at final output.
```

Current first unresolved source remains:

```text
block1 ESA image.resize2d:
  21 mismatches, rmse 0.005846, max_abs 1

Then attention /model/block_1/esa/Mul_ amplifies the tiny resize/add difference
and the fused float behavior into thousands of +/-1 differences.
```

Current saved baseline after reverting global round to rint:

```text
run_debug_allow_mismatch/onnx_replay_current_probe/
run_debug_allow_mismatch/onnx_replay_current_probe/pure/fixed_debug_vs_replay_mapped.csv

pure:
  mismatch = 50.358236%
  max_abs  = 27
  rmse     = 1.906618

mixed:
  mismatch = 29.902832%
  max_abs  = 13
  rmse     = 0.645155

mapped pure:
  idx0-idx8 exact
  idx9  /model/block_1/esa/Resize  21 mismatches, rmse 0.005846, max_abs 1
  idx10 /model/block_1/esa/Add     5 mismatches, rmse 0.002853, max_abs 1
  idx11 /model/block_1/esa/Mul_    9055 mismatches, rmse 0.070090, max_abs 1
  idx14 /model/block_2/Add         403808 mismatches, rmse 0.974700, max_abs 15
```

## Round 3 - Resize Exact and Attention Fusion Rules

Starting point:

```text
run_debug_allow_mismatch/onnx_replay_current_probe/

pure:
  mismatch = 50.358236%
  max_abs  = 27
  rmse     = 1.906618

mapped pure:
  idx0-idx8 exact
  idx9  /model/block_1/esa/Resize  21 mismatches, rmse 0.005846, max_abs 1
  idx10 /model/block_1/esa/Add     5 mismatches, rmse 0.002853, max_abs 1
  idx11 /model/block_1/esa/Mul_    9055 mismatches, rmse 0.070090, max_abs 1
```

Resize finding:

```text
TVM standalone image.resize2d on /model/block_1/esa/conv3/Conv exactly matches
golden fixed debug idx9.

The Python resize expression was wrong only at 21 integer-boundary pixels. TVM
lowered the resize to scalar float32 mulss/addss order, not to the equivalent
vector expression:

  y_mul = float32(y * scale_y)
  in_y  = float32(y_mul + offset_y)
  y_lerp       = float32(float32(y_mul - floor(in_y)) + offset_y)
  one_minus_y  = float32(float32(floor(in_y) - y_mul) + (1 - offset_y))

and the same for x. Lerp is also separate mulss/addss:

  top    = float32(float32(ceil_floor * one_x) + float32(ceil_ceil * wx))
  bottom = float32(float32(floor_floor * one_x) + float32(floor_ceil * wx))
  out    = float32(float32(bottom * one_y) + float32(top * wy))
```

After patching `resize_half_pixel_floor` to this TVM LLVM order:

```text
run_debug_allow_mismatch/onnx_replay_resize_llvm_probe/

pure:
  mismatch = 50.345703%
  max_abs  = 26
  rmse     = 1.908242

mapped pure:
  idx0-idx10 exact
  idx11 /model/block_1/esa/Mul_ 9051 mismatches, rmse 0.070075, max_abs 1
```

Attention block1 finding:

The fixed output for `/model/block_1/esa/Mul_` is reproduced exactly by this
portable rule:

```text
sigmoid path:
  detect cast(int8) -> multiply(scale) -> sigmoid
  compute sigmoid input as int8.astype(float32) * scale.astype(float32)
  compute sigmoid in float32 and cast output to float16

attention multiply path:
  the two post-sigmoid multiply ops use float32 inputs and output float32

main branch dequant feeding attention:
  if the non-sigmoid input is cast(int8) -> multiply(scale),
  do not use the stored float16 dequant tensor;
  use int8.astype(float32) * scale.astype(float32) directly
```

Evidence:

```text
block1 c5 + conv4 + attention TVM opt1/2 subgraph:
  exact vs fixed idx11

formula search:
  q_f32 main dequant + sigmoid f32 input + f32/f32 multiplies:
    0 mismatches vs fixed idx11

intermediate attempts:
  sigmoid int8-scale + result-cast-only multiply:
    idx11 3962 mismatches
  sigmoid int8-scale + true f32 attention multiplies:
    idx11 12 mismatches
  plus q_f32 main dequant:
    idx11 exact
```

After patching those rules:

```text
run_debug_allow_mismatch/onnx_replay_resize_sigmoid_mul32_deq32_probe/

pure:
  mismatch = 48.212565%
  max_abs  = 20
  rmse     = 1.792522

mapped pure:
  idx0-idx21 exact
  idx22 /model/block_2/esa/Mul_ 1299 mismatches, rmse 0.026547, max_abs 1
```

Current unresolved point:

```text
The first non-exact node is now block2 attention output:
  /model/block_2/esa/Mul_

A local block2 c5 + conv4 + attention TVM opt1/2 subgraph matches the current
replay exactly but still differs from full golden fixed idx22 by 1299 +/-1
points. A formula grid over:

  main local_f16/q_f16/q_f32
  sigmoid f16-input/f32-input
  multiply f16/f32
  round rint/away/floor(x+0.5)

cannot reduce below the current 1299 mismatches.

The 1299 points are all close to half-integer final-round thresholds, for
example:

  Q=14, M=7:   C=14.501681, replay=15, fixed=14
  Q=-14, M=7:  C=-14.501681, replay=-15, fixed=-14
  Q=-24, M=27: C=-32.498131, replay=-32, fixed=-33

This suggests a larger full-graph fusion context or codegen-specific ULP shift,
not an already identified local op semantic.
```

## Round 4 - Sigmoid/Final Dequant Float32 Rules Finish Pure Match

Starting point:

```text
run_debug_allow_mismatch/onnx_replay_resize_sigmoid_mul32_deq32_probe/

pure:
  mismatch = 48.212565%
  max_abs  = 20
  rmse     = 1.792522

mapped pure:
  idx0-idx21 exact
  idx22 /model/block_2/esa/Mul_ 1299 mismatches, rmse 0.026547, max_abs 1
```

I added a reusable context probe:

```text
scripts/probe_block2_attention_context.py
run_debug_allow_mismatch/pure/block2_attention_context_probe/
```

It saves:

```text
cpu_rewrite_relay.txt
graph.json
graph_nodes.csv
llvm_source.ll
debug_tensors.npz
block2_replay_vs_fixed_metrics.json
block2_channel_mismatch_stats.csv
```

The probe confirmed `golden.run_on_cpu` is exact vs
`artifacts/pure_int_percentile_0p9999/tvm_fixed_out_0.npy`, while the old replay
still had block2 idx22 1299 `+/-1` mismatches.

### Block2 Attention Fix

The block2 LLVM source for the fused primitive shows the attention pattern is
lowered as a fused primitive:

```text
graph node:
  func_name  = fused_cast_multiply_nn_conv2d_clip_nn_bias_add_clip_multiply_round_right_shift_c_3689913780371187370__4
  debug_name = /model/block_2/esa/Mul

ONNX/TyTVM constants:
  main scale    tensor_218 = 0x2d92 = 0.0870361328125
  sigmoid scale tensor_272 = 0x3123 = 0.1605224609375
  output scale  tensor_274 = 0x4be2 = 15.765625
```

The decisive test used exact block2 int8 inputs from the replay:

```text
c5    = /model/block_2/c5/Conv
conv4 = /model/block_2/esa/conv4/Conv

formula:
  q   = c5.astype(float32) * main_scale.astype(float32)
  sig = sigmoid(conv4.astype(float32) * sigmoid_scale.astype(float32))
  out = round(q * sig * output_scale.astype(float32))

result:
  0 mismatches vs fixed debug idx22
```

The previous replay recomputed the multiply in float32, but it consumed the
stored sigmoid tensor, which had already been rounded to float16. That explains
the 1299 half-threshold `+/-1` differences.

Patch applied in `scripts/dump_quantized_onnx_golden.py`:

```text
When a float32 attention multiply input is a detected
cast(int8)->multiply(scale)->sigmoid output, do not read the stored float16
sigmoid tensor. Recompute sigmoid from the int8 source and scale in float32.
```

After that patch:

```text
run_debug_allow_mismatch/onnx_replay_attention_sigmoid_f32_probe/

pure:
  mismatch = 1.924642%
  max_abs  = 1
  rmse     = 0.138731

mapped pure:
  idx0-idx68 exact
  idx69 final /Cast 11825 mismatches, max_abs 1
```

### Final Output Fix

The final LLVM fused primitive is:

```text
fused_nn_depth_to_space_cast_multiply_clip_round_clip_cast

lowered order:
  int8 depth_to_space
  sitofp i8 -> half
  fmul scale 0x4067
  clip [0, 255]
  llvm.round.f16
  clip [0, 255]
  fptoui -> uint8

scale:
  tensor_845 = 0x4067 = 2.201171875
```

Empirical formula check from exact `DepthToSpace` input:

```text
half multiply + np.rint:
  11825 mismatches, max_abs 1

float32 multiply + round:
  0 mismatches
```

Patch applied in `scripts/dump_quantized_onnx_golden.py`:

```text
Detect final output dequant chains:
  multiply -> clip -> round -> cast(uint8)

For those multiply nodes, compute the dequant multiply in float32 instead of
using the stored float16 cast value.
```

I also added a reusable mapper:

```text
scripts/map_fixed_debug_to_replay.py
```

It maps TyTVM graph debug outputs to replay features using graph node order,
graph debug spans, and feature shape/dtype. It handles attention nodes where
the graph span is `/Mul` but the actual int8 replay output is `/Mul_`.

Final result:

```text
run_debug_allow_mismatch/onnx_replay_attention_sigmoid_f32_final_f32_probe/

pure:
  exact = 1.0
  mismatch = 0.000000%
  max_abs  = 0
  rmse     = 0

mapped pure:
  70 / 70 graph debug tensors exact
  idx0-idx69 all mismatch_count = 0
```

Reference files:

```text
run_debug_allow_mismatch/onnx_replay_attention_sigmoid_f32_final_f32_probe/compare_summary.csv
run_debug_allow_mismatch/onnx_replay_attention_sigmoid_f32_final_f32_probe/pure/report.json
run_debug_allow_mismatch/onnx_replay_attention_sigmoid_f32_final_f32_probe/pure/fixed_debug_vs_replay_mapped.csv
```

Strict pure-only exact gate:

```text
.venv_ptq/bin/python scripts/dump_quantized_onnx_golden.py \
  --analysis-dir artifacts \
  --out-dir run_debug_allow_mismatch/onnx_replay_pure_exact_gate \
  --case pure

result:
  pure exact, mismatch = 0, max_abs = 0, rmse = 0
```

Current important semantic rules for porting to PyTorch:

```text
1. Resize uses TVM LLVM scalar float32 mul/add order and casts back to int8.
2. Leaky/PReLU fused negative path uses pre-clip int16 range [-256, 255].
3. Attention main dequant uses int8 * scale in float32.
4. Attention sigmoid input and sigmoid value consumed by attention multiply are
   recomputed from int8 * scale in float32.
5. Attention post-sigmoid multiplies run in float32 before round/cast.
6. Final output dequant multiply runs in float32 before clip/round/cast(uint8).
```

## Round 5 - ISS Recheck And Meaning Of `eval_relay`

User asked whether the previous unfinished/old ISS path should also be
validated, because theoretically ISS should be bit-exact with the board/fixed
result.

### Terminology

There are two different CPU execution paths for the same exported TyAssist
artifact:

```text
eval_relay:
  Loads artifacts/pure_int_percentile_0p9999/quantized.json and evaluates the
  Relay graph as-is with the normal TVM Relay executor.

golden.run_on_cpu:
  Runs TyAssist's fixed CPU path. This path applies the fixed rewrite used as
  the quantized golden reference and is the producer of tvm_fixed_out_0.npy.
```

Observed numbers from `scripts/probe_tytvm_cpu_fixed.py`:

```text
eval_relay vs tvm_fixed_out_0.npy:
  mismatch_count = 315776 / 614400
  mismatch_rate  = 51.395833%
  max_abs        = 20
  rmse           = 1.912010

golden.run_on_cpu vs tvm_fixed_out_0.npy:
  mismatch_count = 0 / 614400
  mismatch_rate  = 0.000000%
  max_abs        = 0
  rmse           = 0
```

This means `tvm_fixed_out_0.npy` is aligned with the TyAssist fixed rewrite
path, not with a plain Relay CPU execution of `quantized.json`.

### Existing ISS Results

The unpatched local ISS/link probe did not keep the final output dequant on the
board/ISS side:

```text
artifact:
  run_debug_allow_mismatch/pure/nnp310_link_probe_v1040_inputonly_np126

ISS output:
  run_debug_allow_mismatch/pure/nnp310_iss_v1040_inputonly_unpatched_np126/iss_output_0.npy

vs tvm_fixed_out_0.npy:
  mismatch_count = 607664 / 614400
  mismatch_rate  = 98.903646%
  max_abs        = 255
  rmse           = 62.471299
```

With the local `.tytvm_overlay/deepeye/nnp300/vu_multiply.py` patch, the
compiled output head is correct:

```text
artifact:
  run_debug_allow_mismatch/pure/nnp310_link_probe_v1040_inputonly_vumultiply_patched_np126

probe_meta:
  deepeye_overlay = .tytvm_overlay
  out_func_names  = ["fused_multiply_clip_round_cast"]
```

But this ISS result is still not bit-exact with `tvm_fixed_out_0.npy`:

```text
output:
  run_debug_allow_mismatch/pure/nnp310_iss_v1040_inputonly_vumultiply_patched_np126/iss_output_0.npy

vs tvm_fixed_out_0.npy:
  mismatch_count = 312437 / 614400
  mismatch_rate  = 50.852376%
  max_abs        = 26
  mean_abs       = 1.272770
  p99_abs        = 5
  rmse           = 1.951198
```

Reinterpreting the input bytes as int8 did not change the result:

```text
run_debug_allow_mismatch/pure/nnp310_iss_v1040_inputonly_vumultiply_patched_input_int8view_np126

same mismatch_count = 312437 / 614400
same mismatch_rate  = 50.852376%
same max_abs        = 26
```

### Fresh ISS Recheck

I reran the ISS execution using the same patched linked artifact and native
uint8 input:

```text
TVM_LIBRARY_PATH=/nfs/opt/intellif/sdk/TyTVM_nnp3xx_v1.0.40/tytvm_build/build
PYTHONPATH=.tytvm_py312_compat:.../tytvm_src_pkg/deepeye/python
LD_LIBRARY_PATH=run_debug_allow_mismatch/compat_libs:.../tytvm_build/build
NNP=nnp310

.venv_ptq/bin/python scripts/probe_nnp310_iss.py \
  --artifact-dir run_debug_allow_mismatch/pure/nnp310_link_probe_v1040_inputonly_vumultiply_patched_np126 \
  --work-dir run_debug_allow_mismatch/pure/nnp310_iss_v1040_recheck_native \
  --case-name pure_int_v1040_vumultiply_patched_recheck \
  --input-view-dtype native
```

Result:

```text
output:
  run_debug_allow_mismatch/pure/nnp310_iss_v1040_recheck_native/iss_output_0.npy

vs tvm_fixed_out_0.npy:
  mismatch_count = 312437 / 614400
  mismatch_rate  = 50.852376%
  max_abs        = 26
  mean_abs       = 1.272770
  p99_abs        = 5
  rmse           = 1.951198
```

The recheck exactly reproduces the previous patched ISS result. Therefore the
ISS issue is not an unfinished run or a transient simulator failure.

### Current Interpretation

The current hand-written ISS probe is:

```text
quantized.json -> build_relay -> linker -> run_iss_wrapper
```

This path is not currently proven to be the same path that TyAssist uses to
produce `tvm_fixed_out_0.npy` through `golden.run_on_cpu`. The output mismatch
scale is close to the plain `eval_relay` mismatch scale, while
`golden.run_on_cpu` and the repaired ONNX replay are both exact.

Current conclusion:

```text
ONNX replay pure path:
  bit-exact with tvm_fixed_out_0.npy

TyAssist golden.run_on_cpu:
  bit-exact with tvm_fixed_out_0.npy

current direct ISS probe:
  not bit-exact with tvm_fixed_out_0.npy
  likely missing or bypassing part of the TyAssist fixed/build/test rewrite
  path, despite using the local vu_multiply output-head patch
```

Next ISS-specific debugging should start from a TyAssist-generated build/test
artifact, or reproduce the exact TyAssist build pipeline configuration, rather
than relying on this direct `build_relay` probe as the board-equivalence check.

## Round 6 - Standalone Relay-ONNX Y-Bin Inference Script

User asked for a practical inference script that:

```text
RGB image -> Y-domain uint8 bin -> relay-ONNX replay -> saved output ->
compare with TyAssist tvm_fixed_out_0.npy
```

Important clarification:

```text
`import onnx` only reads the ONNX file and extracts graph nodes/initializers.
It does not by itself execute this graph correctly.

This exported `quantized.onnx` is a Relay-style ONNX visualization/export with
TyTVM/Relay operator names and fixed-runtime semantic details. Therefore the
script uses `onnx.load` to read weights/constants, then executes the graph with
our custom `QuantizedOnnxInterpreter` that has the repaired TyAssist fixed
semantics.
```

Added script:

```text
scripts/run_relay_onnx_ybin_inference.py
```

Input conversion:

```text
cv2.imread(image) gives BGR
cv2.cvtColor(BGR, cv2.COLOR_BGR2YCrCb)[:, :, 0] gives Y
reshape to uint8 NCHW [1, 1, 160, 240]
save as raw bin and npy
```

This conversion was checked against the TyAssist input artifact:

```text
input_image/akiyo_cif_240x160_frame0_rgb.png
-> generated Y input

vs artifacts/pure_int_percentile_0p9999/0_input_uint8_1x1x160x240.npy:
  exact = true
  mismatch_count = 0 / 38400
```

Command:

```text
.venv_ptq/bin/python scripts/run_relay_onnx_ybin_inference.py
```

Saved files:

```text
run_debug_allow_mismatch/relay_onnx_ybin_inference/input_y_uint8_1x1x160x240.bin
run_debug_allow_mismatch/relay_onnx_ybin_inference/input_y_uint8_1x1x160x240.npy
run_debug_allow_mismatch/relay_onnx_ybin_inference/input_y_uint8_1x1x160x240.png

run_debug_allow_mismatch/relay_onnx_ybin_inference/relay_onnx_output_uint8_1x1x640x960.bin
run_debug_allow_mismatch/relay_onnx_ybin_inference/relay_onnx_output_uint8_1x1x640x960.npy
run_debug_allow_mismatch/relay_onnx_ybin_inference/relay_onnx_output_uint8_1x1x640x960.png

run_debug_allow_mismatch/relay_onnx_ybin_inference/compare_report.json
```

Result:

```text
relay-ONNX output vs TyAssist tvm_fixed_out_0.npy:
  exact = true
  mismatch_count = 0 / 614400
  mismatch_rate = 0
  max_abs = 0
  rmse = 0
```
## 2026-06-19 Fixed Relay-QAT PyTorch Modularization

- Added a clean PyTorch fixed-QAT path under `/home/xlx/RLFNx4_qat_relay_first/fixed_qat`.
- Initialization source is the TyAssist pure-int8 artifact directory:
  - `quantized.json` remains the Relay graph metadata record.
  - `quantized.onnx` provides the executable initializer tensors used by PyTorch: int8 weights, int32 biases, scale constants, multipliers, and shifts.
- `TrainableRelayFixedQAT` is a `ModuleList` of 586 `RelayNodeModule` layers. Features are returned by original Relay tensor names for later distillation.
- Fixed PyTorch execution rules included:
  - ordinary integer casts use truncation, not round;
  - `round` and `round_right_shift` are the only rounding points;
  - large int64 multiply stays out of float32 to avoid low-bit loss;
  - ESA resize uses the TVM LLVM float32 operation order and then casts back to input int8;
  - attention dequant/sigmoid/multiply and final dequant use the fixed float32 rules discovered earlier.
- Verified PyTorch fixed-QAT initial inference:
  - command: `ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/inference_pytorchquant.py --out-dir outputs/fixed_qat_inference/pytorchquant_initial`
  - result: exact vs `tvm_fixed_out_0.npy`, mismatch `0/614400`, max_abs `0`, rmse `0`.
- Verified PyTorch parameter export back to Relay custom-op ONNX:
  - command: `ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/export_relay_onnx.py --out-onnx outputs/fixed_qat_export/relay_quantized_from_pytorch.onnx`
  - replay command: `ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/inference_relay_onnx.py --onnx outputs/fixed_qat_export/relay_quantized_from_pytorch.onnx --out-dir outputs/fixed_qat_inference/relay_onnx_exported_initial`
  - result: exact vs `tvm_fixed_out_0.npy`, mismatch `0/614400`, max_abs `0`, rmse `0`.
- Verified trainability with a target-offset smoke run:
  - command: `ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/train.py --epochs 1 --lr 1e-6 --target-offset 1 --out-dir outputs/fixed_qat_train_smoke_offset`
  - first backward gradients: `592864 / 593872` trainable parameters nonzero, all `593872` finite.
- ONNX boundary note:
  - exported Relay-ONNX is still a TyAssist/Relay custom-op graph, not a vanilla `onnxruntime` graph.
  - A standard ORT export must be a separate target because Winograd conv, `round_right_shift`, resize truncation, and attention fixed rules need explicit lowering to standard ONNX ops.

### Coupled Quantization Parameter Guard

- Updated `fixed_qat/model.py` so `train_bias=False` is now the default.
- Default trainable set is convolution int8 weight code tensors only.
- Bias, scales, requant multipliers, requant shifts, and clamp constants remain frozen as one coupled TyAssist artifact.
- Rationale: these parameters are not independent. If weight scale changes, the int8 weight, bias_int32, multiplier, and shift must be refreshed together. Independent learning of these tensors would create a graph that can train numerically but no longer represents a valid fixed quantization export.
- `train.py --train-bias` exists only as an ablation/debug switch, not the default path.
- Coupled-policy recheck:
  - PyTorch fixed-QAT command: `ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/inference_pytorchquant.py --out-dir outputs/fixed_qat_inference/pytorchquant_coupled_recheck`
  - result: exact vs `tvm_fixed_out_0.npy`, mismatch `0/614400`, max_abs `0`, rmse `0`.
  - exported Relay-ONNX: `outputs/fixed_qat_export/relay_quantized_from_pytorch_coupled.onnx`
  - replay result: exact vs `tvm_fixed_out_0.npy`, mismatch `0/614400`, max_abs `0`, rmse `0`.
  - train smoke command: `ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/train.py --epochs 1 --lr 1e-6 --target-offset 1 --out-dir outputs/fixed_qat_train_smoke_coupled`
  - first backward gradients: `590928 / 591936` weight-code parameters nonzero, all `591936` finite.

### Relay Artifact Export Boundary

- Added `fixed_qat/export_relay_artifact.py`.
- Export contract: graph semantics are unchanged; only trainable constants are rewritten.
- Current frozen-scale exporter copies `quantized.json`, `scale_record.json`, and frontend files from the source TyAssist artifact, then writes a new `quantized.onnx` with current rounded PyTorch weights.
- If a future scale-aware QAT policy changes weight scales, the exporter must rewrite the coupled group together: weight int8, bias_int32, requant multiplier, requant shift, and scale metadata. These are not independent files/parameters.

### Scale-Aware Coupled QAT Implementation

- Added `fixed_qat/quant_params.py` to extract 57 conv quant groups from `quantized.onnx` + `scale_record.json`.
- Added scale-aware policy in `TrainableRelayFixedQAT`:
  - master FP conv weights are trainable;
  - per-channel conv weight log-scales are trainable;
  - FP conv bias is trainable;
  - int8 weight, int32 bias, requant multiplier, and requant shift are derived together during forward/export.
- Requant encoding was validated against TyAssist initializers:
  - `real_scale = input_scale * weight_scale / output_activation_scale`
  - graph computes `round_right_shift(acc * multiplier, shift)`.
- Added `fixed_qat/tvm_json.py`, a TVM DLTensor b64 serializer/parser for `quantized.json`.
- `export_relay_artifact.py` now writes:
  - updated `quantized.onnx`;
  - updated `scale_record.json`;
  - updated `quantized.json` with 383 b64 constants regenerated from the exported ONNX initializers.
- Scale-aware initial inference remains exact vs `tvm_fixed_out_0.npy`, mismatch `0/614400`.
- Scale-aware train smoke:
  - command: `ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/train.py --epochs 1 --lr 1e-6 --target-offset 1 --out-dir outputs/fixed_qat_train_scale_aware_smoke`
  - first backward gradients: `594800 / 595808` nonzero, all `595808` finite.
- Exported trained smoke artifact:
  - command: `ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/export_relay_artifact.py --checkpoint outputs/fixed_qat_train_scale_aware_smoke/checkpoint.pth --out-dir outputs/fixed_qat_artifact_export_scale_aware_trained_v5`
  - `artifact_manifest.json` reports `quantized_json_validation`: `b64ndarrays=383`, `initializers=383`, `mismatches=0`.
  - PyTorch checkpoint output vs exported Relay-ONNX replay output: exact, mismatch `0`, max_abs `0`, rmse `0`.

## 2026-06-20 Activation Observer / Calibration Refresh

User requested:

```text
Add activation observer / calibration refresh strategy, and include non-conv
activation scales in the unified refresh path.
```

Implemented:

- Added `fixed_qat/activation_observer.py`.
- Added activation-scale overrides to `TrainableRelayFixedQAT`.
- Checkpoints now save/load `activation_scales`.
- Export now uses `load_trainable_checkpoint()`, so activation scale overrides are restored before ONNX / `scale_record.json` / `quantized.json` export.
- `update_scale_record()` already accepts activation-scale overrides; the model now actually feeds those overrides into:
  - conv bias quantization: `bias_fp / (input_scale * weight_scale)`;
  - conv requant: `input_scale * weight_scale / output_scale`;
  - exported `scale_record.json` metadata.

Observer mapping result on the pure-int8 artifact input:

```text
command:
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/activation_observer.py \
  --out-dir outputs/fixed_qat_activation_observer_report_only

points = 107
skipped = 8
apply = 0
mode = none
```

Point breakdown:

```text
conv2d_bias_add                    30
conv2d_winograd1d_bias_add         27
nn_leaky_relu                      18
add                                13
nn_max_pool2d                       6
image_resize2d                      6
multiply                            6
nn_depth_to_space                   1
```

Policy breakdown:

```text
producer_requant_supported          57
tied_to_input_scale                 31
deferred_requires_add_requant       13
deferred_requires_attention_requant  6
```

Skipped records:

```text
sigmoid x6: float output, not an int8 activation scale
clip x1: final uint8 clip handled by output cast
empty x1
```

Important conclusion:

```text
Non-conv activation scales are now observed and written into the refresh plan.
They are not silently ignored.
```

However, not every non-conv activation scale is safe to apply by only editing
`scale_record.json`:

- `leaky_relu`: current graph has an unrequanted positive path and a separate
  negative-path multiplier/shift. Independent output-scale refresh requires
  rewriting that branch, not only metadata.
- `maxpool`, `resize`, `depth_to_space`: these move or interpolate integer
  codes without independent requant constants, so their output scales are tied
  to input scales unless the graph is rewritten.
- `add`: has explicit add requant constants, but those constants are not yet
  grouped/exported by the current QAT exporter.
- `attention multiply`: has a float multiplier/dequant path before int8 cast.
  Its scale refresh needs that multiplier constant refreshed together.

Safe/currently supported apply path:

```text
--apply-mode conv
```

Command:

```text
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/activation_observer.py \
  --apply-mode conv \
  --out-dir outputs/fixed_qat_activation_observer_apply_conv
```

Result:

```text
points = 107
skipped = 8
apply = 57
checkpoint = outputs/fixed_qat_activation_observer_apply_conv/checkpoint_with_activation_scales.pth
```

Export check:

```text
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/export_relay_artifact.py \
  --checkpoint outputs/fixed_qat_activation_observer_apply_conv/checkpoint_with_activation_scales.pth \
  --out-dir outputs/fixed_qat_artifact_export_activation_conv
```

Manifest:

```text
activation_scale_override_count = 57
quantized_json_validation: b64ndarrays=383, initializers=383, mismatches=0
```

PyTorch checkpoint vs exported Relay replay:

```text
exact = true
mismatch = 0
max_abs = 0
rmse = 0
```

But both differ heavily from the original `tvm_fixed_out_0.npy`:

```text
mismatch_vs_fixed = 599468 / 614400
max_abs = 255
rmse ~= 63.8787
```

Interpretation:

```text
Only refreshing conv producer scales breaks the end-to-end scale chain. This is
the concrete evidence that non-conv activation scale propagation cannot be
treated as optional metadata.
```

Experimental full apply:

```text
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/activation_observer.py \
  --apply-mode all-observed \
  --out-dir outputs/fixed_qat_activation_observer_apply_all
```

Result:

```text
apply = 107
checkpoint = outputs/fixed_qat_activation_observer_apply_all/checkpoint_with_activation_scales.pth
```

Export still writes a structurally valid artifact:

```text
activation_scale_override_count = 107
quantized_json_validation: b64ndarrays=383, initializers=383, mismatches=0
```

But it is not deployment-clean yet:

```text
PyTorch vs exported Relay:
  mismatch = 12592
  max_abs = 9
  rmse ~= 0.37185

vs original fixed output:
  mismatch ~= 501k / 614400
  max_abs = 115
  rmse ~= 8.326
```

Reason:

```text
The all-observed path updates activation scale metadata and downstream conv
groups, but add/multiply/leaky op-specific requant constants are not rewritten
yet. Therefore all-observed is analysis-only until those non-conv groups are
implemented.
```

Next engineering step:

```text
Promote add, attention multiply, and leaky negative-path constants into the
same kind of coupled quant groups as conv. Only then should --apply-mode
all-observed become a deployable calibration refresh.
```

Regression checks after adding observer:

```text
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/inference_pytorchquant.py \
  --out-dir outputs/fixed_qat_inference/pytorch_after_activation_observer_changes

result:
  exact = true
  mismatch = 0 / 614400
  max_abs = 0
  rmse = 0
```

```text
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/export_relay_onnx.py \
  --out-onnx outputs/fixed_qat_export/relay_quantized_after_activation_observer_changes.onnx

ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/inference_relay_onnx.py \
  --onnx outputs/fixed_qat_export/relay_quantized_after_activation_observer_changes.onnx \
  --out-dir outputs/fixed_qat_inference/relay_after_activation_observer_changes

result:
  exact = true
  mismatch = 0 / 614400
  max_abs = 0
  rmse = 0
```

Train smoke after checkpoint format change:

```text
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/train.py \
  --epochs 1 --lr 1e-6 --target-offset 1 \
  --out-dir outputs/fixed_qat_train_after_activation_observer_changes

result:
  loss = 1.0
  first backward gradients: finite=595808, nonzero=594800, total=595808
  checkpoint keys: activation_scales, history, model
  activation_scales count = 0 for default no-refresh training
```

Follow-up runtime precision guard:

```text
`nn.bias_add` with `out_dtype=int32` now keeps the bias-add accumulator in
float64 inside `TrainableRelayFixedQAT`.
```

Reason:

```text
After activation-scale refresh, derived bias_int32 can become larger than the
exact integer range of float32. Keeping this path in float64 avoids an avoidable
training-side precision loss before the explicit integer requant nodes.
```

Regression after this guard:

```text
PyTorch default inference vs fixed:
  exact = true
  mismatch = 0 / 614400

Train smoke:
  loss = 1.0
  first backward gradients: finite=595808, nonzero=594800, total=595808
```

## 2026-06-20 Non-Conv Coupled Groups Completed

Implemented non-conv coupled quant groups required for a deployable
activation-scale refresh:

- Add groups:
  - extracted `13` add groups;
  - each group owns optional branch requants and the final add requant;
  - branch requants use int8 multiplier encoding;
  - final add requants use int16 multiplier encoding;
  - add accumulator scale follows unrequanted branch constraints when the graph
    has no branch requant node.
- Attention multiply groups:
  - extracted `6` attention output inverse-scale constants;
  - refreshed the input dequant float16 scale constants;
  - refreshed the output `1 / activation_scale` float16 constants.
- Tied non-conv activations:
  - `leaky_relu`, `maxpool`, `resize`, and `depth_to_space` stay tied to input
    scale because the existing graph has no independent positive-path or
    movement-op requant for them.

Updated all-observed apply semantics:

```text
conv/add/attention: use observed proposed activation scale
leaky/maxpool/resize/depth_to_space: use input activation scale
```

Latest observer run:

```text
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/activation_observer.py \
  --apply-mode all-observed \
  --out-dir outputs/fixed_qat_activation_observer_apply_all_v3

points = 107
skipped = 8
apply = 107
```

Policy split:

```text
producer_requant_supported  57
tied_to_input_scale         31
add_requant_supported       13
attention_requant_supported  6
```

Export:

```text
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/export_relay_artifact.py \
  --checkpoint outputs/fixed_qat_activation_observer_apply_all_v3/checkpoint_with_activation_scales.pth \
  --out-dir outputs/fixed_qat_artifact_export_activation_all_v3

parameter_coupling:
  conv_group_count = 57
  add_group_count = 13
  activation_scale_override_count = 107

quantized_json_validation:
  b64ndarrays = 383
  initializers = 383
  mismatches = 0
```

Critical equivalence check:

```text
PyTorch refreshed checkpoint output vs exported Relay custom-op ONNX replay:
  exact = true
  mismatch = 0
  max_abs = 0
  rmse = 0
```

Both refreshed outputs differ from the original fixed reference:

```text
vs tvm_fixed_out_0.npy:
  mismatch = 513936 / 614400
  max_abs = 66
  rmse ~= 5.62795
```

Interpretation:

```text
This mismatch is expected because activation scales were recalibrated. The
industrial acceptance criterion for this step is PyTorch QAT semantics vs
exported Relay artifact exactness, plus quantized.json constants matching ONNX
initializers. Both now pass.
```

Default no-refresh regression remains exact:

```text
PyTorch fixed replay vs tvm_fixed_out_0.npy:
  exact = true
  mismatch = 0 / 614400

Exported default Relay custom-op ONNX replay vs tvm_fixed_out_0.npy:
  exact = true
  mismatch = 0 / 614400
```

## 2026-06-20 Refactored `fixed_qat` Validation Scope

Important scope correction:

```text
Older QAT/stage1/mixed-quant records are historical only. They are useful for
replay context and sensitive-layer localization, but they are not acceptance
evidence for the refactored fixed_qat package.
```

Current refactored minimum closed-loop checks rerun:

```text
ptq_artifact_replay_handoff/.venv_ptq/bin/python -m py_compile fixed_qat/*.py relay_fixed_qat.py

ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/inference_pytorchquant.py \
  --out-dir outputs/fixed_qat_inference/pytorch_baseline_current

PyTorch fixed-QAT vs tvm_fixed_out_0.npy:
  exact = true
  mismatch = 0 / 614400
  max_abs = 0
  rmse = 0
```

Export/replay check:

```text
ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/export_relay_onnx.py \
  --out-onnx outputs/fixed_qat_export/relay_quantized_from_pytorch_current.onnx

ptq_artifact_replay_handoff/.venv_ptq/bin/python fixed_qat/inference_relay_onnx.py \
  --onnx outputs/fixed_qat_export/relay_quantized_from_pytorch_current.onnx \
  --out-dir outputs/fixed_qat_inference/relay_onnx_exported_current

Relay-ONNX replay vs tvm_fixed_out_0.npy:
  exact = true
  mismatch = 0 / 614400
  max_abs = 0
  rmse = 0
```

Interpretation:

```text
The refactored no-refresh path is currently bit-exact with the fixed artifact.
Activation refresh, QAT training quality, and any older mixed/stage1 conclusions
must be rerun with the current scripts before being used as release evidence.
```
