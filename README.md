# RLFN x4 Relay-first QAT

这个目录是新的干净 QAT 工作区，目标是把 PyTorch QAT、relay-first ONNX
golden、Relay/backend 构建和评估指标放在一条固定流程里。

## 当前可上传版本

当前推荐入口是 `fixed_qat/`。这套实现已经完成 TyAssist pure-int8
artifact 到 PyTorch fixed-QAT 再导回 Relay custom-op ONNX 的闭环：

```text
TyAssist quantized.onnx / quantized.json / scale_record.json
-> PyTorch fixed-QAT replay/training
-> exported Relay custom-op ONNX + quantized.json + scale_record.json
```

当前重构版最小闭环已在 2026-06-20 重新验证：

```text
默认 no-refresh:
  python -m py_compile fixed_qat/*.py relay_fixed_qat.py
  PyTorch fixed replay vs tvm_fixed_out_0.npy exact, mismatch=0/614400, max_abs=0, rmse=0
  exported Relay custom-op ONNX replay vs tvm_fixed_out_0.npy exact, mismatch=0/614400, max_abs=0, rmse=0
```

下面这类结果只作为历史记录/迁移参考，不能直接当成当前重构版验收证据；需要用
`fixed_qat/README.md` 里的命令重新跑：

```text
activation refresh all-observed:
  conv groups = 57
  add groups = 13
  activation scale overrides = 107
  PyTorch refreshed checkpoint vs exported Relay replay exact, mismatch=0
  quantized.json b64 constants vs ONNX initializers mismatches=0/383
```

注意：`quantized.onnx` 是 TyAssist/Relay custom-op ONNX，不是 vanilla
onnxruntime 图。普通 ORT 导出应作为单独目标，不要和这条 fixed-QAT 闭环混在一起。

详细说明见：

```text
模型qat.md
fixed_qat/README.md
ptq_artifact_replay_handoff/alignment_debug_log.md
```

## 版本维护

GitHub 仓库：

```text
https://github.com/xll426/molchip_SRx4.git
```

默认分支：

```text
main
```

当前更新分支：

```text
codex/fixed-relay-qat-loop
```

版本记录：

| 版本 | 日期 | commit | 状态 | 重点 |
|---|---|---|---|---|
| v1 | 2026-06-18 | `8734f30 first commit` | 基线快照 | 上传当时的 relay-first QAT 工作区，包括训练脚本、导出脚本、Relay/backend replay、分析结果和 README。 |
| v2 | 2026-06-18 | `dd70634 Fix ESA backend calibration scale collapse` | 当前推荐起点 | 修复 ESA backend-QAT 校准时 `block_1..block_6.esa.conv3.input_quant` 被 eps scale 压死的问题，并在 README 记录 QAT 低于 PTQ 的直接原因。 |
| v3-ablation-1 | 2026-06-18 | 本提交 `Document relay-first QAT stage1 workflow` | 已判定变差 | 保留 v2 其它训练设置，只把 feature imitation 关掉：`--feature-loss-weight 0.0`。epoch5 只有 `teacher_clean=34.3077`，明显低于 v2，所以完全关闭 feature 不是方向。 |
| v4-small-feature | 2026-06-18 | 本提交 `Document relay-first QAT stage1 workflow` | 暂停 | 只把 raw feature MSE 权重从 `0.1` 降到 `0.02`，收益判断不够强，暂不作为主线。 |
| stage1-nobackend-normfeat | 2026-06-18 | 本提交 `Document relay-first QAT stage1 workflow` | 已完成，质量未提升 | 保留 `--backend-qat` 部署 forward，但不再用静态旧 backend reference 做 loss；使用 HR + FP32 teacher output + RMS 归一化 feature imitation。best epoch10 已验证 PTH backend-QAT 与 relay-first 完全一致，但验证集质量低于 v2。 |
| scaletune-qat-10e | 2026-06-19 | 待提交 | 已判定变差，drop | staged ScaleTune-QAT 10E：best epoch1 已低于 FT_v2，`psnr_y=26.136252`, `teacher_rmse=8.145147`；last epoch10 继续降到 `psnr_y=25.004605`, `teacher_rmse=10.205731`。PTH backend-QAT vs relay-first 仍 `rmse=0/mismatch=0%`，说明导出语义正确，训练 recipe 变差。 |
| structural-int8-plan | 2026-06-19 | 待提交 | 计划，优先分析/探针 | mixed-best 只作为质量 oracle，不作为部署形态；板端目标仍是纯 INT8 约 5 FPS。下一步改为 INT8-friendly 结构重设计：tail 分组量化、INT8 residual adapter、ESA gate 重参数化、block3-6 轻量补偿。详细报告见 `refine/scale_tune_qat_research.md`。 |
| fixed-qat-df2k-smoke | 2026-06-20 | 待提交 | CUDA full-scope smoke 已通过；guarded 100-step 已判定变差/drop | `fixed_qat/` DF2K 训练入口已搭好。CPU 上全量反传会被 kill(exit 137)，原因是完整 160x240 -> 640x960 fixed Relay 图的 autograd 内存，不是 `ACCUM_STEPS=4`。CPU-safe smoke 只训练最后 1 个 coupled conv group，仅用于无 CUDA 调试。沙箱外 base CUDA 已确认可用，`TRAIN_LAST_CONV_GROUPS=0` 的 full-scope 1-step teacher/dirty smoke 已跑通。`ablation_cuda100_full_teacher_dirty_guarded` 完成 100 CUDA optimizer steps 后，修正 `VAL_MAX_SAMPLES` 计数 bug 并重跑真实 10-sample val：QAT100 `psnr_y=25.461126/teacher_rmse=3.289009`，低于 pure initial `25.462702/3.281398`，且远低于 mixed frozen PTQ `25.701484/1.005538`；fixed-ref 单图 clean/dirty 也比 pure PTQ 略差。当前 teacher/dirty-loss recipe 不应继续完整 epoch。 |

上表的旧 QAT/stage1 训练结果只做历史复盘和敏感层定位。当前主线是
`fixed_qat/` 的重构闭环；是否可用必须以当前重构脚本重新跑出的 PyTorch vs Relay
exactness 和真实 SR 验证集指标为准。

当前建议以后按这个规则维护：

```text
1. 每次实验或代码修复都更新本表，写清版本、日期、commit、状态和重点。
2. README 先记录问题现象、定位依据、修改点、验证命令，再提交代码。
3. 训练结果不要只写“更好/更差”，要写使用的 checkpoint、数据、指标和命令。
4. GitHub 上的 main 分支保持可复现实验状态；不确定的探索先放 analysis/ 或新分支。
5. QAT 消融实验必须遵守 `docs/ablation_protocol.md`：只追加/标注实验记录，不乱删旧结果。
```

当前 v2 还需要重新跑 calibration/训练验证。预期验证点是：

```text
block_1..block_6.esa.conv3.input_quant.amax
```

应该从错误的 `~1.9e-6` 回到真实 pool 对应的几到几十量级。如果这个量级没有恢复，
先不要继续比较 QAT/PTQ 指标，要继续查校准链路。

说明：

```text
YONLY_TRAIN_README.md 是 x2 Y-only 训练口径参考。
x4 QAT 实际沿用 rlfn_x4_standard 的 DF2K x4 数据、0..255 Y 域和 Y_PSNR 口径。
```

默认数据：

```text
train HR: /mnt/d/molchip_SR/datasets/DF2K_train_HR
train LR: /mnt/d/molchip_SR/datasets/DF2K_train_LR_bicubic/X4
valid HR: /mnt/d/molchip_SR/datasets/DF2K_valid_HR
valid LR: /mnt/d/molchip_SR/datasets/DF2K_valid_LR_bicubic/X4
```

默认 FP32 teacher / 初始化权重：

```text
checkpoints/RLFN_X4_STD_Y_best.pth
```

这个权重来自 `rlfn_x4_standard` 的 x4 Y 模型训练结果。原始 RGB 预训练权重
仍在：

```text
/mnt/d/molchip_SR/repos/RLFN/model_zoo/rlfn_s_x4.pth
```

## 端到端流程定义

当前这套 QAT 不是“训练一个普通 fake-quant PyTorch，再直接相信普通
QDQ ONNX”的流程。目标只有一个：

```text
训练得到的 PTH checkpoint，在 PyTorch backend-QAT 推理语义下，
必须和 relay-first / 板端部署语义逐像素一致。
```

完整链路如下：

```text
1. QAT 训练
   train_rlfn_qat_v2.py
   -> best.pth / last.pth

2. 从 PTH 导出普通 QDQ ONNX 中间产物
   export_rlfn_qdq.py
   -> rlfn_x4_qat_v2_qdq.onnx
   -> rlfn_x4_qat_v2_quant_scales.json

3. 解析 QDQ/QLinear 图中的量化权重、bias、scale、M/S requant 参数
   optimize_qdq_to_qlinear.py
   qat_mixed_param_parser.py
   -> conv_params.json
   -> conv_params.npz

4. 用解析出的参数生成 relay-first 部署语义 ONNX
   generate_relay_first_qdq_onnx.py
   -> *_relay_first.onnx

5. 验证数值一致性
   tools/compare_pytorch_relay_first.py --backend-qat
   -> PyTorch backend-QAT output_uint8 vs relay-first output_uint8
```

每一步的专业含义：

| step | artifact | role | 是否作为最终推理参考 |
|---|---|---|---|
| QAT training | `best.pth` | 训练得到的真实模型权重和 fake-quant scale/buffer | 是，需要用 `--backend-qat` 语义推理 |
| QDQ export | `rlfn_x4_qat_v2_qdq.onnx` | 中间载体，用来稳定导出 Conv 权重、Q/DQ scale、zero point 和图结构 | 否 |
| scale export | `rlfn_x4_qat_v2_quant_scales.json` | 显式保存各 fake quantizer 的 scale/amax，供 parser 和 relay-first 生成使用 | 否，属于参数源 |
| QLinear optimized ONNX | `rlfn_x4_qat_v2_qlinear_extended.onnx` | 辅助 ORT 折叠部分 QDQ pattern，方便 parser 标记 `QLinearConv` | 否 |
| parser output | `conv_params.json/.npz` | 板端/Relay 真正需要的 int8 weight、int32 bias、requant multiplier/shift、Winograd 参数 | 是，作为 relay/backend 参数源 |
| relay-first ONNX | `*_relay_first.onnx` | 按板端语义重写后的可执行 golden，用标准 ONNX Runtime 复现部署整数路径 | 是 |
| compare report | `pytorch_relay_first_backend_qat_compare.json` | 证明 PTH backend-QAT 与 relay-first 数值一致 | 是，作为一致性验收 |

这里的 QDQ ONNX 只解决一个工程问题：PyTorch checkpoint 里有训练后的权重和
fake-quant scale，但 Relay builder 需要明确的 int8 weight、int32 bias 和
requant M/S 常量。普通 QDQ ONNX 是一个方便、可解析、可审计的中间格式，用来把
这些信息导出来。它不是最终部署图，也不是质量评估基准。

为什么普通 QDQ ONNX 不能作为最终参考：

```text
1. 普通 QDQ ONNX 表达的是标准 ONNX fake-quant/float 算子组合。
2. 板端/Relay 路径有明确的整数语义：
   - conv_1 直接消费 uint8 input
   - Conv 使用 int-domain q/w + int32 bias + parser-compatible M/S requant
   - LeakyReLU 使用 Q11 keep input scale
   - Add 使用 Relay mid-scale branch requant
   - ESA pool/resize 走整数 q 值，sigmoid/mul 是 fp16 island
   - 输出 tail 是 round/clip/cast uint8
3. 这些边界语义不是普通 QDQ ONNX 自然等价表达出来的。
4. 所以 QDQ ONNX 与 relay-first 输出不同是预期现象，不代表 PTH 或 relay 错。
```

因此当前验收标准只看：

```text
PyTorch backend-QAT PTH output_uint8
vs
relay-first ONNX output_uint8

要求：
  rmse=0
  max_abs=0
  mismatch=0%
```

如果这一步不一致，才说明训练侧 backend-QAT forward、parser、relay-first 生成或
scale/参数绑定存在问题。普通 QDQ ONNX 的输出不参与最终验收。

以当前 `stage1_nobackend_normfeat` 为例：

```text
checkpoint:
  /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_STAGE1_NOBACKEND_NORMFEAT/best.pth

QDQ intermediate:
  analysis/stage1_nobackend_normfeat_best_epoch10/onnx/rlfn_x4_qat_v2_qdq.onnx

parser params:
  analysis/stage1_nobackend_normfeat_best_epoch10/params/conv_params.json
  analysis/stage1_nobackend_normfeat_best_epoch10/params/conv_params.npz

relay-first golden:
  analysis/stage1_nobackend_normfeat_best_epoch10/onnx_relay_first/rlfn_x4_qat_stage1_nobackend_normfeat_best_epoch10_relay_first.onnx

verification:
  backend replay vs relay-first ONNX: rmse=0, mismatch=0%
  PyTorch backend-QAT vs relay-first ONNX: rmse=0, mismatch=0%
```

对应命令骨架：

```bash
python export_rlfn_qdq.py \
  --checkpoint /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_STAGE1_NOBACKEND_NORMFEAT/best.pth \
  --teacher /mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth \
  --out-dir analysis/stage1_nobackend_normfeat_best_epoch10/onnx \
  --height 160 \
  --width 240 \
  --int8-final-conv

python optimize_qdq_to_qlinear.py \
  --input analysis/stage1_nobackend_normfeat_best_epoch10/onnx/rlfn_x4_qat_v2_qdq.onnx \
  --output analysis/stage1_nobackend_normfeat_best_epoch10/onnx/rlfn_x4_qat_v2_qlinear_extended.onnx \
  --level extended \
  --report analysis/stage1_nobackend_normfeat_best_epoch10/onnx/rlfn_x4_qat_v2_qlinear_extended.report.json

python make_relay/qat_mixed_param_parser.py \
  --qdq analysis/stage1_nobackend_normfeat_best_epoch10/onnx/rlfn_x4_qat_v2_qdq.onnx \
  --qlinear analysis/stage1_nobackend_normfeat_best_epoch10/onnx/rlfn_x4_qat_v2_qlinear_extended.onnx \
  --scales analysis/stage1_nobackend_normfeat_best_epoch10/onnx/rlfn_x4_qat_v2_quant_scales.json \
  --out-json analysis/stage1_nobackend_normfeat_best_epoch10/params/conv_params.json \
  --out-npz analysis/stage1_nobackend_normfeat_best_epoch10/params/conv_params.npz

python make_relay/generate_relay_first_qdq_onnx.py \
  --source-qdq analysis/stage1_nobackend_normfeat_best_epoch10/onnx/rlfn_x4_qat_v2_qdq.onnx \
  --params-json analysis/stage1_nobackend_normfeat_best_epoch10/params/conv_params.json \
  --params-npz analysis/stage1_nobackend_normfeat_best_epoch10/params/conv_params.npz \
  --scales analysis/stage1_nobackend_normfeat_best_epoch10/onnx/rlfn_x4_qat_v2_quant_scales.json \
  --out-dir analysis/stage1_nobackend_normfeat_best_epoch10/onnx_relay_first \
  --out-name rlfn_x4_qat_stage1_nobackend_normfeat_best_epoch10_relay_first.onnx

python tools/compare_pytorch_relay_first.py \
  --onnx analysis/stage1_nobackend_normfeat_best_epoch10/onnx_relay_first/rlfn_x4_qat_stage1_nobackend_normfeat_best_epoch10_relay_first.onnx \
  --params-json analysis/stage1_nobackend_normfeat_best_epoch10/params/conv_params.json \
  --params-npz analysis/stage1_nobackend_normfeat_best_epoch10/params/conv_params.npz \
  --scales analysis/stage1_nobackend_normfeat_best_epoch10/onnx/rlfn_x4_qat_v2_quant_scales.json \
  --checkpoint /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_STAGE1_NOBACKEND_NORMFEAT/best.pth \
  --teacher /mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth \
  --meta analysis/stage1_nobackend_normfeat_best_epoch10/onnx/rlfn_x4_qat_v2_export_meta.json \
  --backend-qat \
  --out-json analysis/stage1_nobackend_normfeat_best_epoch10/pytorch_relay_first_backend_qat_compare.json
```

单图验证工具按职责拆开，便于定位：

| script | role | typical output |
|---|---|---|
| `tools/export_qat_checkpoint_to_relay_first.sh` | 从 QAT checkpoint 一键导出 QDQ 中间产物、parser 参数和 relay-first ONNX | `onnx/`, `params/`, `onnx_relay_first/` |
| `tools/infer_pytorch_backend_qat_one_image.py` | 用 PTH checkpoint 的 PyTorch backend-QAT 语义推理一张 LR Y 图 | `pth_backend_qat_sr_y.{npy,bin,png}` |
| `tools/infer_relay_first_onnx_one_image.py` | 用 relay-first ONNX 推理同一张 LR Y 图 | `relay_first_sr_y.{npy,bin,png}` |
| `tools/compare_single_sr_outputs.py` | 对一个或多个 SR 输出和 FP/reference SR 输出计算 clean score、dirty loss、PSNR、RMSE、p99 等指标 | `*.csv`, `*.json`, `*.md` |

和旧 TyAssist FP 输出同源对比时，建议直接使用 TyAssist 保存的输入 NPY，而不是
重新从 RGB 图转 Y。RGB 转 Y 与 TyAssist 自定义预处理可能有 1 LSB 以内差异；
使用同一个 `0_input_uint8_1x1x160x240.npy` 可以避免输入差异污染结论。

当前 stage1 的单图参考已复制到 QAT 目录。这里有两类参考：

```text
1. FP reference:
   old TyTVM/FP 超分输出，用作 clean score 的 reference。

2. mixed best target:
   outputs_p09999_conv1_b1main_b3_6_tail_300 的 fixed 输出。
   这是目前主观/指标最接近 FP 的混合量化结果，但板端约 0.1 FPS，速度不可接受。
   它不是最终部署方案，而是 QAT/纯 INT8 路线需要逼近的质量标杆。
```

旧 KLD/FP 参考副本：

```text
analysis/stage1_nobackend_normfeat_best_epoch10/fp_reference_kld300/
  0_input_uint8_1x1x160x240.npy
  0_input_uint8_1x1x160x240.bin
  tvm_float_out_0.npy
  tvm_float_out_0.bin
```

当前 mixed best 质量标杆副本：

```text
analysis/stage1_nobackend_normfeat_best_epoch10/mixed_best_reference_p09999_conv1_b1main_b3_6_tail/
  0_input_uint8_1x1x160x240.npy
  0_input_uint8_1x1x160x240.bin
  tvm_float_out_0.npy
  tvm_float_out_0.bin
  tvm_fixed_out_0.npy
  tvm_fixed_out_0.bin
```

单图 PTH 推理：

```bash
python tools/infer_pytorch_backend_qat_one_image.py \
  --checkpoint /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_STAGE1_NOBACKEND_NORMFEAT/best.pth \
  --teacher /mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth \
  --input-npy analysis/stage1_nobackend_normfeat_best_epoch10/fp_reference_kld300/0_input_uint8_1x1x160x240.npy \
  --out-dir analysis/stage1_nobackend_normfeat_best_epoch10/one_image_pipeline \
  --prefix pth_backend_qat \
  --device cpu
```

单图 relay-first 推理：

```bash
python tools/infer_relay_first_onnx_one_image.py \
  --onnx analysis/stage1_nobackend_normfeat_best_epoch10/onnx_relay_first/rlfn_x4_qat_stage1_nobackend_normfeat_best_epoch10_relay_first.onnx \
  --input-npy analysis/stage1_nobackend_normfeat_best_epoch10/fp_reference_kld300/0_input_uint8_1x1x160x240.npy \
  --out-dir analysis/stage1_nobackend_normfeat_best_epoch10/one_image_pipeline \
  --prefix relay_first
```

用 FP SR 输出作为 reference，同时放入 mixed best 和当前 QAT/relay-first，计算
“谁更接近 FP”：

```bash
python tools/compare_single_sr_outputs.py \
  --reference analysis/stage1_nobackend_normfeat_best_epoch10/mixed_best_reference_p09999_conv1_b1main_b3_6_tail/tvm_float_out_0.bin \
  --candidate mixed_best=analysis/stage1_nobackend_normfeat_best_epoch10/mixed_best_reference_p09999_conv1_b1main_b3_6_tail/tvm_fixed_out_0.bin \
  --candidate pth_backend_qat=analysis/stage1_nobackend_normfeat_best_epoch10/one_image_pipeline/pth_backend_qat_sr_y.bin \
  --candidate relay_first=analysis/stage1_nobackend_normfeat_best_epoch10/one_image_pipeline/relay_first_sr_y.bin \
  --shape 1,1,640,960 \
  --out-dir analysis/stage1_nobackend_normfeat_best_epoch10/one_image_pipeline \
  --prefix mixed_best_and_qat_vs_fp_reference
```

用 mixed best fixed 输出作为 reference，直接计算当前 QAT 离目标输出还有多远：

```bash
python tools/compare_single_sr_outputs.py \
  --reference analysis/stage1_nobackend_normfeat_best_epoch10/mixed_best_reference_p09999_conv1_b1main_b3_6_tail/tvm_fixed_out_0.bin \
  --candidate pth_backend_qat=analysis/stage1_nobackend_normfeat_best_epoch10/one_image_pipeline/pth_backend_qat_sr_y.bin \
  --candidate relay_first=analysis/stage1_nobackend_normfeat_best_epoch10/one_image_pipeline/relay_first_sr_y.bin \
  --shape 1,1,640,960 \
  --out-dir analysis/stage1_nobackend_normfeat_best_epoch10/one_image_pipeline \
  --prefix qat_vs_mixed_best_target
```

当前单图结论：

```text
mixed best vs FP reference:
  decision=clean
  clean_score=90.8193
  dirty_loss=0.385195
  psnr=49.5180
  rmse=0.852391
  p99=3

PTH backend-QAT / relay-first vs FP reference:
  decision=dirty
  clean_score=51.5281
  dirty_loss=2.652169
  psnr=33.0912
  rmse=5.649140
  p99=28

PTH backend-QAT vs relay-first:
  clean_score=100
  dirty_loss=0
  psnr=99
  rmse=0
  p99=0
  uint8_exact_rate=100%

PTH backend-QAT / relay-first vs mixed best target:
  clean_score=51.2547
  dirty_loss=2.673451
  psnr=33.1148
  rmse=5.633806
  p99=28
```

所以当前真正的问题是质量标杆差距：mixed best 已经很接近 FP，但太慢；当前
QAT/relay-first 虽然语义完全一致，质量还远没有追上 mixed best。

## 追 mixed-best 质量的纯 INT8 结构性策略

约束先写清楚：

```text
mixed-best 约 0.1 FPS，不能作为部署方向。
当前纯 INT8 约 5 FPS，结构性变化必须尽量留在 NPU/int8 fast path。
mixed-best 只能作为质量 oracle / block 敏感性参考，不能作为候选实现。
```

staged ScaleTune-QAT 10E 已经证明当前 pure int8 recipe 不会自然拉回质量：

| model | psnr_y | teacher_rmse | decision |
|---|---:|---:|---|
| FT_v2 baseline | 26.686774 | 7.018632 | keep as QAT baseline |
| ScaleTune-QAT 10E best epoch1 | 26.136252 | 8.145147 | worse/drop |
| ScaleTune-QAT 10E last epoch10 | 25.004605 | 10.205731 | worse/drop |

所以后续重点不是“把 mixed 层缩小一点”，而是把 mixed-best 暴露出的敏感结构，
转成 **纯 INT8 QAT 的训练重点和 INT8-friendly student 结构**。部署候选必须满足：

```text
1. Conv / Add / Requant / PixelShuffle 主体仍走 int8 fast path。
2. 不新增大面积 fp16/VU conv。
3. 新结构必须能导出 relay-first，并重新验证 PTH backend-QAT vs relay-first exactness。
4. 速度目标接近当前纯 INT8，优先保 5 FPS 量级。
```

mixed-best 名字 `p09999_conv1_b1main_b3_6_tail_300` 的价值是定位敏感 block：

```text
conv1  : feature basis 入口敏感，量化误差会被后面所有 block 放大。
b1main : early main branch 敏感，影响早期特征重组。
b3_6   : 后半段 propagation path 敏感，错误更难被后续修正。
tail   : PixelShuffle 前最终重建敏感，per-tensor scale 太粗会变成空间脏噪声。
```

建议的纯 INT8 结构实验：

| ID | idea | change | why INT8-friendly | keep/drop |
|---|---|---|---|---|
| I0 | oracle diff | 不改模型，只比较 pure INT8 vs mixed-best/FP 输出和分区误差 | 只做分析 | 产出 flat/edge/texture 差异图和 p99 区域 |
| I1 | phase-split tail | 把 `upsampler.0` 拆成 4 或 16 个 INT8 tail heads，各自独立 output scale，再 concat + PixelShuffle | 总 MAC 接近原 tail，避免 16 个 subpixel channel 共用一个粗 scale | first-image +0.2 dB 或 tail p99 明显下降 |
| I2 | INT8 tail adapter | 在 `pre_upsampler` 后加轻量 1x1/3x3 INT8 residual adapter，再接原 tail | 用少量 INT8 MAC 补偿 tail 前分布 | 质量提升且 FPS 接近 5 |
| I3 | add-scale adapter | 在 global add 后加 1x1 INT8 adapter 或 scale-align conv | 缓解 Add mid-scale 分支冲突 | teacher_rmse/p99 同时下降 |
| I4 | late ESA INT8 adapter | 在 block5/6 `c5` 或 ESA output 后加小 INT8 adapter | 针对 late attention 误差，不走 fp16 conv | mixed-target p99 下降 |
| I5 | block3-6 INT8 student | 对 block3-6 加轻量 INT8 compensation 或替换为量化友好 block | 用结构容量替代 mixed 精度 | 只有 I2/I4 有效后再做 |

最优先的是 I1。当前 `upsampler.0.output_quant scale ~= 2.16`，PixelShuffle 前 16 个
subpixel channel 共用 per-tensor output scale，任何一个相位/channel 的 outlier 都会把
所有相位的量化步长变粗。phase-split tail 保持纯 INT8，但给不同 subpixel group 独立
scale，是最像“结构性解决量化脏噪声”的方案。

phase-split tail 结构草案：

```python
class PhaseSplitTail(nn.Module):
    def __init__(self, in_channels: int, upscale: int = 4, groups: int = 4):
        super().__init__()
        assert upscale == 4
        assert groups in (4, 16)
        out_channels = upscale * upscale
        assert out_channels % groups == 0
        per_group = out_channels // groups
        self.heads = nn.ModuleList(
            [
                nn.Conv2d(in_channels, per_group, 3, 1, 1)
                for _ in range(groups)
            ]
        )
        self.shuffle = nn.PixelShuffle(upscale)

    def forward(self, x):
        y = torch.cat([head(x) for head in self.heads], dim=1)
        return self.shuffle(y)
```

QAT 版要点：

```text
1. 每个 tail head 是独立 QuantConv2d，因此每个 head 有自己的 output_quant scale。
2. concat 后不重新 fake-quant；直接 PixelShuffle。
3. Relay builder 需要支持多 head Conv + concatenate + depth_to_space。
4. parser 可以继续解析 QDQ Conv，但 hand-written builder 需要加 tail variant。
```

训练建议：

```bash
python train_rlfn_qat_v2.py \
  --teacher /mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth \
  --init /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_FT_v2/best.pth \
  --save-dir /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_TAIL_PHASE4 \
  --student-arch rlfn_x4_qat_tail_phase4 \
  --epochs 10 \
  --batch-size 4 \
  --hr-patch-size 640 \
  --calib-batches 64 \
  --lr 2.0e-6 \
  --task-loss-weight 1.0 \
  --distill-loss-weight 1.0 \
  --feature-loss-weight 0.05 \
  --feature-loss-mode rms_norm_mse \
  --feature-loss-names pre_upsampler,upsampler \
  --backend-distill-weight 0.0 \
  --backend-qat \
  --best-metric teacher_rmse
```

`--student-arch` 是待实现接口，不是现有参数。实现时需要同步改：

```text
rlfn_qat_model.py          : 增加 tail phase-split QAT module
train_rlfn_qat_v2.py       : 增加 --student-arch
export_rlfn_qdq.py         : 根据 checkpoint args 选择 student arch
qat_mixed_param_parser.py  : 解析新增 tail head Conv
rlfn_x4_build_relay_qat.py : builder 支持 tail head concat + depth_to_space
```

I2/I3 的轻量 INT8 adapter 草案：

```python
class Int8ResidualAdapter(nn.Module):
    def __init__(self, channels: int, hidden: int = 16):
        super().__init__()
        self.body = nn.Sequential(
            nn.Conv2d(channels, hidden, 1, 1, 0),
            nn.LeakyReLU(0.05, inplace=True),
            nn.Conv2d(hidden, channels, 1, 1, 0),
        )

    def forward(self, x):
        return x + self.body(x)
```

部署侧仍是 INT8 Conv + Leaky + Add。风险是新增 MAC 和 add scale，需要实际 profiling；
但它比大面积 mixed/VU conv 更可能保住 5 FPS 量级。

判定规则：

```text
I1 phase-split tail:
  keep if first-image PSNR >= v2 + 0.20 dB or mixed-target p99 <= 22.
  drop if gain < 0.10 dB; tail 不是主瓶颈。

I2/I3 adapter:
  keep if val20 teacher_rmse 和 teacher_p99_abs 同时下降，且 board FPS >= 4.5。
  drop if只提升训练指标但 relay-first/board 输出没改善。

I4 late ESA adapter:
  keep if mixed-target p99 明显下降，且不引入 VU-heavy op。

I5 block3-6 student:
  只有 I1/I2/I4 至少一个有效才做；否则搜索空间太大。
```

完整纯 INT8 结构性分析报告记录在：

```text
refine/scale_tune_qat_research.md
```

QAT 训练 ablation 的验证集结果单独记录在：

```text
analysis/stage1_nobackend_normfeat_best_epoch10/qat_ablation_validation_summary.md
analysis/stage1_nobackend_normfeat_best_epoch10/qat_ablation_validation_summary.csv
```

这个表只记录 QAT checkpoint 的训练后验证集结果，不混入 PTQ pure INT 或
mixed-best 编译产物。PTQ/mixed 只作为外部质量/速度参考。

## 当前 Golden

部署数值以 relay-first ONNX 为唯一 golden。普通 QDQ ONNX 只用于导出和解析参数，
不作为部署推理参考。

早期默认 golden 路径是：

```text
onnx_relay_first/rlfn_x4_qat_v2_qdq_relay_first.onnx
```

它对应的 backend 语义：

```text
uint8 input direct
int-domain Conv + int32 bias + parser-compatible M/S requant
Q11 LeakyReLU keep input scale
Relay mid-scale Add
ESA int-domain pool/resize + fp16 sigmoid/mul island
uint8 output tail
```

当前已知对齐结果：

```text
relay-first ONNX vs backend reference:
  rmse=0
  mismatch=0.000000%

历史默认 QAT PyTorch rounded uint8 vs relay-first ONNX:
  rmse=5.9276052
  mismatch=65.241699%

历史 --backend-qat PyTorch rounded uint8 vs relay-first ONNX:
  rmse=0.070837162
  p99=0
  max=5
  mismatch=0.077148%

当前 stage1_nobackend_normfeat:
  backend replay vs relay-first ONNX:
    rmse=0
    mismatch=0.000000%
  PyTorch --backend-qat rounded uint8 vs relay-first ONNX:
    rmse=0
    max=0
    mismatch=0.000000%
```

验证命令：

```bash
cd /mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_relay_first

python tools/compare_pytorch_relay_first.py --skip-qat

python tools/compare_pytorch_relay_first.py \
  --backend-qat \
  --out-json analysis/pytorch_relay_first_backend_qat_compare.json
```

## Loss 设计

训练 loss 是显式可加权组合：

```text
loss =
  task_loss_weight    * HR supervision
+ distill_loss_weight * FP32 teacher output imitation
+ feature_loss_weight * intermediate feature imitation
+ backend_distill_weight * relay-first/backend uint8 target imitation
```

对应参数：

```text
--task-loss-weight
--distill-loss-weight
--feature-loss-weight
--feature-loss-mode
--feature-loss-norm-eps
--feature-loss-names
--backend-distill-weight
```

默认中间 feature：

```text
conv_1,block_1,block_3,block_4,block_5,block_6,conv_2,pre_upsampler
```

这不是全层 feature imitation。它对应旧实验里效果最稳定的结构判断：

```text
conv_1 source / skip anchor
+ block1 main residual source path
+ block3-6 propagation path
+ conv_2 / pre_upsampler tail input
```

当前训练代码能直接取到的是块级输出，所以 `block_1` 用来约束 block1
整体输出；后续如果要更细到 `block_1.c3_r/Add/c5`，需要再给
`RLFNSQAT` 和 `RLFNFeatureWrapper` 增加内部 feature hook。

`--backend-qat` 是结构语义开关，不只是 loss：

```text
conv_1 uint8 direct
Conv integer q/w + int32 bias + M/S requant
Q11 LeakyReLU
Relay Add
ESA pool requant / integer resize / fp16 sigmoid-mul
trainable uint8 output tail
```

这个 forward 用整数语义，backward 仍走 fakequant/float surrogate，所以可以训练。

## 当前问题记录：QAT 为什么会低于 PTQ

这版实验里，QAT 结果低于之前纯 INT PTQ，并不优先解释为“feature loss 把
网络学坏了”，也不是“QAT 理论上一定不如 PTQ”。目前定位到的直接问题是
backend-aware calibration 把 ESA 的一组关键 activation scale 覆盖坏了：

```text
block_1..block_6.esa.conv3.input_quant
```

ESA backend 分支里，`conv2 -> maxpool -> conv3` 之间有一个特殊步骤：pool
输出要先从 `conv2.output_quant.scale` requant 到
`conv3.input_quant.scale`，再进入 `conv3`。问题是校准刚开始时 observer 会被
reset，`conv3.input_quant.scale()` 还没有见过真实 pool 值，只剩 eps 量级。
如果这时 backend forward 先拿这个 eps scale 做 requant，pool 会被压成接近
0，随后 `conv3.input_quant` observer 也只能观察到接近 0。这样 scale 会被
永久冻成 tiny scale。

实测一张 valid crop 时，真实 ESA pool 范围和坏掉的 backend pool 范围差距是：

```text
block_1 real_pool_amax=24.176874  backend_pool_amax=0.000001907
block_2 real_pool_amax=26.729053  backend_pool_amax=0.000001907
block_4 real_pool_amax=62.758682  backend_pool_amax=0
block_6 real_pool_amax=69.271523  backend_pool_amax=0.000003815
```

继续训练的 init checkpoint 中，这 6 个 observer 本来是正常的：

```text
block_1.esa.conv3.input_quant.amax = 20.05
block_2.esa.conv3.input_quant.amax = 12.38
block_3.esa.conv3.input_quant.amax = 7.22
block_4.esa.conv3.input_quant.amax = 4.57
block_5.esa.conv3.input_quant.amax = 5.56
block_6.esa.conv3.input_quant.amax = 15.32
```

FT 重新 calibration 后变成 `~1.907e-6`，所以这是训练前校准顺序造成的 scale
污染，不是训练 loss 慢慢把特征压坏。后果很直接：conv3 的 int32 bias 分母
包含 input_scale，tiny input_scale 会把 bias_int32 放大到异常范围，已经看到
`block_1_esa_conv3.bias_int32` 和 `block_6_esa_conv3.bias_int32` 触到
`-2147483648`。

本目录当前修复：

```text
1. backend-QAT 校准时，ESA pool 分支先把真实 pool range 交给
   conv3.input_quant observer，不再用未观测的 conv3 scale 做 circular requant。
2. TensorFakeQuant.reset_observer() 同时清理 runtime_q，避免旧 forward 的整数缓存
   影响新一轮校准。
3. train_rlfn_qat_v2.py 校准后会打印 block_i.esa.conv3.input_quant 的 amax/scale；
   若 amax 小于 --min-esa-conv3-input-amax，默认 1e-3，直接报错停止训练。
```

另外几个 tiny scale 要分开看：

```text
conv_1.input_quant
block_1..block_6.esa.mul.mask_quant
```

`conv_1.input_quant` 在 backend uint8-direct input 语义下不是同一类问题；
`esa.mul.mask_quant` 默认关闭，mask 在当前 backend 语义里属于 fp16 sigmoid/mul
island，也不能和 `esa.conv3.input_quant` 的 int32 bias 溢出问题混为一谈。

## 数据读取记录

训练中偶发出现：

```text
libpng error: bad adaptive filter value
```

这个现象更像 WSL 通过 `/mnt/d` 并发读取 PNG 时 OpenCV/libpng 路径直接往
stderr 打出的解码噪声。此前 FP32 训练没有稳定复现坏图，PIL 逐张检查也未
发现明确损坏样本。当前处理：

```text
1. `rlfn_x4_standard/rlfn_x4/io.py` 对 `.png` 训练数据优先使用 PIL 解码。
2. OpenCV 仍作为 fallback 保留。
3. `PairedX4Dataset` 最终读失败时会打印具体 lr/hr 路径，后续若真有坏图可定位。
```

注意：已经启动的训练进程不会自动使用这个读图改动，需要重启训练才生效。

## Validate 指标

训练阶段不再使用 `clean_score/dirty_loss` 作为主指标，也不再写入新训练日志。
这类综合分只保留在离线分析脚本里，用来做单图或结果复盘。

每次 validation 会写入直接、可解释的指标：

```text
hr_eval_psnr_db
hr_rmse
hr_mae
hr_max_abs
hr_p95_abs
hr_p99_abs
hr_bad_abs_gt2_rate
hr_bad_abs_gt4_rate
hr_flat_std
hr_flat_bad_gt1_rate
hr_global_ssim
hr_uint8_exact_rate
hr_uint8_within1_rate

teacher_eval_psnr_db
teacher_rmse
teacher_mae
teacher_max_abs
teacher_p95_abs
teacher_p99_abs
teacher_bad_abs_gt2_rate
teacher_bad_abs_gt4_rate
teacher_flat_std
teacher_flat_bad_gt1_rate
teacher_global_ssim
teacher_uint8_exact_rate
teacher_uint8_within1_rate
```

含义：

```text
hr_*      : QAT output vs HR，用于看最终 SR 质量。
teacher_* : QAT output vs FP32 teacher，用于看量化/后端语义退化。
```

`best.pth` 的选择指标可配置：

```text
--best-metric psnr_y                     # 默认，QAT vs HR，越高越好
--best-metric hr_eval_psnr_db            # QAT vs HR，越高越好
--best-metric hr_rmse                    # QAT vs HR，越低越好
--best-metric hr_p99_abs                 # QAT vs HR，越低越好
--best-metric hr_uint8_exact_rate        # QAT vs HR round/clip 后完全相同的比例，越高越好
--best-metric hr_uint8_within1_rate      # QAT vs HR round/clip 后 1 LSB 内的比例，越高越好
--best-metric teacher_l1                 # QAT vs FP32 teacher，越低越好
--best-metric teacher_rmse               # QAT vs FP32 teacher，越低越好
--best-metric teacher_p99_abs            # QAT vs FP32 teacher，越低越好
--best-metric teacher_uint8_exact_rate   # QAT vs FP32 teacher，越高越好
--best-metric teacher_uint8_within1_rate # QAT vs FP32 teacher，越高越好
```

推荐：

```text
正式 QAT 默认用 --best-metric psnr_y
如果本轮目标是尽量贴近 FP32 teacher，用 --best-metric teacher_rmse
如果关注尾部大误差，用 --best-metric teacher_p99_abs
clean_score/dirty_loss 只在离线分析里看，不参与训练选 best
```

独立评估仍然可以使用 `evaluate_qat_checkpoint.py` 或
`compare_single_sr_outputs.py` 输出 clean score 作为复盘参考：

```bash
python tools/evaluate_qat_checkpoint.py \
  --checkpoint /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST/best.pth \
  --teacher /mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth \
  --backend-qat \
  --out-dir analysis/eval_qat_checkpoint
```

输出：

```text
analysis/eval_qat_checkpoint/per_image_metrics.csv
analysis/eval_qat_checkpoint/summary.json
analysis/eval_qat_checkpoint/summary.md
```

## 推荐训练

从 FP32 Y teacher 初始化，开启 backend-aware QAT：

```bash
python train_rlfn_qat_v2.py \
  --teacher /mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth \
  --init /mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth \
  --save-dir /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST \
  --epochs 10 \
  --batch-size 4 \
  --num-workers 2 \
  --hr-patch-size 640 \
  --calib-batches 64 \
  --lr 1e-5 \
  --task-loss-weight 1.0 \
  --distill-loss-weight 1.0 \
  --feature-loss-weight 0.1 \
  --feature-loss-names conv_1,block_1,block_3,block_4,block_5,block_6,conv_2,pre_upsampler \
  --backend-distill-weight 0.25 \
  --backend-qat \
  --best-metric teacher_rmse
```

参数说明：

| 参数 | 当前建议 | 说明 |
|---|---|---|
| `--teacher` | `RLFN_X4_STD_Y/best.pth` | FP32 Y 域 teacher，用来做输出 imitation 和 feature imitation。 |
| `--init` | `RLFN_X4_STD_Y/best.pth` | 正式从之前训练好的 x4 Y 域 FP32 权重初始化，不从 RGB 原始权重重新开始。 |
| `--task-loss-weight` | `1.0` | HR supervision，防止只贴 teacher 而偏离真实 HR。 |
| `--distill-loss-weight` | `1.0` | 让 QAT 输出贴近 FP32 teacher，稳定 SR 纹理和亮度。 |
| `--feature-loss-weight` | `0.1` | 中间 feature imitation，只作为约束，不压过像素 loss。 |
| `--feature-loss-mode` | `raw_mse` | 默认保留旧配方；阶段1使用 `rms_norm_mse`，把每层 feature 误差除以 teacher RMS，避免高能量层用数值尺度主导训练。 |
| `--feature-loss-norm-eps` | `1.0` | `rms_norm_mse` 的最小分母，防止低能量 feature 把相对误差放大到不合理。 |
| `--feature-loss-names` | `conv_1,block_1,block_3,block_4,block_5,block_6,conv_2,pre_upsampler` | 来自旧系统实验结论：对齐 early source、block1、block3-6 propagation 和 tail input；不默认全层对齐。 |
| `--backend-distill-weight` | `0.25` | 让 PyTorch backend-QAT forward 贴近 relay-first/backend uint8 target。正式从 FP32 起训先用较小权重，避免一开始被硬后端目标拉坏。 |
| `--backend-qat` | 开启 | 使用 uint8-direct input、M/S conv、Q11 leaky、Relay add、ESA int/fp16 island、uint8 tail 语义。 |
| `--best-metric` | `teacher_rmse` | 用直接 RMSE 选择更贴近 FP32 teacher 的 checkpoint；越低越好。不再用综合 clean score 选 best。 |

如果要从已有 QAT checkpoint 继续：

下面这条是原始 FT 配方，先保留不删，方便和 v2 结果对照：

```bash
python train_rlfn_qat_v2.py \
  --teacher /mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth \
  --init /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_V2_Y_LEAKY_KEEP/best.pth \
  --save-dir /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_FT \
  --epochs 10 \
  --batch-size 4 \
  --num-workers 2 \
  --hr-patch-size 640 \
  --calib-batches 64 \
  --lr 1e-5 \
  --task-loss-weight 1.0 \
  --distill-loss-weight 1.0 \
  --feature-loss-weight 0.1 \
  --feature-loss-names conv_1,block_1,block_3,block_4,block_5,block_6,conv_2,pre_upsampler \
  --backend-distill-weight 1.0 \
  --backend-qat \
  --best-metric teacher_rmse
```

继续训练时 `--backend-distill-weight` 可以提高到 `1.0`，因为已有 QAT
checkpoint 通常已经接近 relay-first/backend 语义，重点是继续压
PyTorch backend-QAT 与 relay-first ONNX 的细小残差。

### Ablation 1: 关闭 feature loss

当前 v2 的 `feature_loss` 原值明显大于其它 loss，乘 `0.1` 后仍是总 loss
主导项。这个 ablation 只改一件事：把 `--feature-loss-weight` 从 `0.1`
改为 `0.0`，其它训练设置尽量保持和 v2 一致。这样可以判断 QAT 没追上 PTQ
是不是因为中间 feature 对齐压住了 backend-QAT 自己适应整数语义。

当前结论：不要继续这版。训练到 epoch5 时：

```text
epoch=5
Y_PSNR=26.2053
teacher_clean=34.3077
teacher_dirty=4.329334
```

这是历史日志里的综合分记录，明显低于 v2 的 `teacher_clean ~= 40`。新训练不再
用 clean score 选 best，但这个历史结果仍说明 feature 约束不能完全去掉，下一步
应当保留 feature loss，但降低权重或改调度。

```bash
# v3-ablation-1: disable feature imitation, keep the old v2 recipe above.
cd /mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_relay_first

python train_rlfn_qat_v2.py \
  --teacher /mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth \
  --init /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_V2_Y_LEAKY_KEEP/best.pth \
  --save-dir /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_FT_v3_no_feature \
  --epochs 10 \
  --batch-size 4 \
  --num-workers 2 \
  --hr-patch-size 640 \
  --calib-batches 64 \
  --lr 1e-5 \
  --task-loss-weight 1.0 \
  --distill-loss-weight 1.0 \
  --feature-loss-weight 0.0 \
  --feature-loss-names conv_1,block_1,block_3,block_4,block_5,block_6,conv_2,pre_upsampler \
  --backend-distill-weight 1.0 \
  --backend-qat \
  --best-metric teacher_rmse
```

这条是已验证变差的 ablation 命令，保留作对照，不再作为当前待跑命令。训练产物：

```text
/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_FT_v3_no_feature/train_log.csv
/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_FT_v3_no_feature/best.pth
/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_FT_v3_no_feature/best.quant_scales.json
```

注意：

```text
1. 这里不要删除原始 `--feature-loss-weight 0.1` 配方；它是 v2 对照组。
2. v3 训练完成后，仍按 relay-first ONNX 单图 tiled PSNR 和 PTQ baseline 比较。
3. v3 已经没有明显回升，说明不能简单关闭 feature；下一步改为 feature loss 归一化。
```

### 暂停: 小权重 raw feature loss

`v4-small-feature`：保留和 v2 相同的 feature 对齐点，但把
`--feature-loss-weight` 从 `0.1` 降到 `0.02`。这样 feature loss 仍然提供
中间层约束，但不会像 v2 那样在总 loss 中占主导。

这条思路暂时不作为主线，因为它只调系数，没有解决 raw feature MSE 的尺度问题；
如果某些层 feature 本身能量很高，哪怕权重降低，优化方向仍可能被少数层牵着走。
保留命令作为对照，不优先跑。

```bash
# v4-small-feature: keep feature imitation, reduce its weight from 0.1 to 0.02.
cd /mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_relay_first

python train_rlfn_qat_v2.py \
  --teacher /mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth \
  --init /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_V2_Y_LEAKY_KEEP/best.pth \
  --save-dir /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_FT_v4_feature002 \
  --epochs 10 \
  --batch-size 4 \
  --num-workers 2 \
  --hr-patch-size 640 \
  --calib-batches 64 \
  --lr 1e-5 \
  --task-loss-weight 1.0 \
  --distill-loss-weight 1.0 \
  --feature-loss-weight 0.02 \
  --feature-loss-names conv_1,block_1,block_3,block_4,block_5,block_6,conv_2,pre_upsampler \
  --backend-distill-weight 1.0 \
  --backend-qat \
  --best-metric teacher_rmse
```

训练完成后优先检查：

```text
/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_FT_v4_feature002/train_log.csv
/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_FT_v4_feature002/best.pth
/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_FT_v4_feature002/best.quant_scales.json
```

### Stage 1: 无 backend target + 归一化 feature

当前主线不是“只去掉 `backend_loss`”。单独去掉 backend target 的收益有限，因为
PyTorch backend-QAT、relay-first ONNX 和 backend replay 已经可以做到一致；真正要解决
的是训练目标本身不要被旧 backend reference 或 raw feature MSE 的尺度牵偏。

阶段1保持 `--backend-qat` 开启，让 student 仍然在部署量化 forward 下训练；但
`--backend-distill-weight 0.0`，不再拟合旧的静态 backend 目标。监督项只保留：

```text
HR supervision
FP32 teacher output imitation
RMS-normalized selected feature imitation
```

训练脚本：

```bash
bash tools/train_stage1_nobackend_normfeat.sh
```

等价完整命令：

```bash
cd /mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_relay_first

python train_rlfn_qat_v2.py \
  --teacher /mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth \
  --init /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_V2_Y_LEAKY_KEEP/best.pth \
  --save-dir /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_STAGE1_NOBACKEND_NORMFEAT \
  --epochs 10 \
  --batch-size 4 \
  --num-workers 2 \
  --hr-patch-size 640 \
  --calib-batches 64 \
  --lr 1e-5 \
  --task-loss-weight 1.0 \
  --distill-loss-weight 1.0 \
  --feature-loss-weight 1.0 \
  --feature-loss-mode rms_norm_mse \
  --feature-loss-norm-eps 1.0 \
  --feature-loss-names conv_1,block_1,block_3,block_4,block_5,block_6,conv_2,pre_upsampler \
  --backend-distill-weight 0.0 \
  --backend-qat \
  --best-metric teacher_rmse
```

阶段1判定标准：

```text
1. train_log.csv 里 `teacher_rmse / teacher_p99_abs` 应接近或优于 v2，不能像 v3 一样明显退化。
2. relay-first ONNX 单图 tiled PSNR 至少要接近 PTQ baseline；如果仍落后 ~0.7 dB，说明瓶颈不只是 loss 权重，而在量化 fake/backend-QAT 语义或 scale 学习本身。
3. best.quant_scales.json 里不能再出现大量 tiny scale；如果 tiny scale 仍存在，继续查 observer/calibration 或对应模块激活路径。
```

CPU smoke：

```bash
python train_rlfn_qat_v2.py \
  --init /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_V2_Y_LEAKY_KEEP/best.pth \
  --save-dir /tmp/RLFN_X4_QAT_RELAY_FIRST_SMOKE \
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
  --backend-distill-weight 1.0 \
  --best-metric teacher_rmse
```

## Export 和 Relay

导出 QDQ ONNX 中间产物：

注意：这里的 QDQ ONNX 是参数载体，目的是让 parser 读取训练后的权重、Q/DQ
scale、zero point 和 Conv 拓扑。它不是最终部署推理结果，也不参与最终质量验收。

```bash
python export_rlfn_qdq.py \
  --checkpoint /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST/best.pth \
  --teacher /mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth \
  --out-dir onnx \
  --output-uint8
```

解析 QDQ/QLinear 参数给 Relay/backend：

```bash
python optimize_qdq_to_qlinear.py \
  --input onnx/rlfn_x4_qat_v2_qdq.onnx \
  --output onnx/rlfn_x4_qat_v2_qlinear_extended.onnx \
  --level extended \
  --report onnx/rlfn_x4_qat_v2_qlinear_extended.report.json

python make_relay/qat_mixed_param_parser.py \
  --qdq onnx/rlfn_x4_qat_v2_qdq.onnx \
  --qlinear onnx/rlfn_x4_qat_v2_qlinear_extended.onnx \
  --scales onnx/rlfn_x4_qat_v2_quant_scales.json \
  --out-json make_relay/out_qat_params/conv_params.json \
  --out-npz make_relay/out_qat_params/conv_params.npz
```

生成/验证 relay-first ONNX reference。这个文件才是部署语义 golden：

```bash
python make_relay/generate_relay_first_qdq_onnx.py \
  --source-qdq onnx/rlfn_x4_qat_v2_qdq.onnx \
  --params-json make_relay/out_qat_params/conv_params.json \
  --params-npz make_relay/out_qat_params/conv_params.npz \
  --scales onnx/rlfn_x4_qat_v2_quant_scales.json \
  --out-dir onnx_relay_first \
  --out-name rlfn_x4_qat_v2_qdq_relay_first.onnx
```

最终一致性验收只比较 PTH backend-QAT 和 relay-first：

```bash
python tools/compare_pytorch_relay_first.py \
  --onnx onnx_relay_first/rlfn_x4_qat_v2_qdq_relay_first.onnx \
  --params-json make_relay/out_qat_params/conv_params.json \
  --params-npz make_relay/out_qat_params/conv_params.npz \
  --scales onnx/rlfn_x4_qat_v2_quant_scales.json \
  --backend-qat
```

构建 TyTVM Relay/netbin 的脚本仍在：

```text
make_relay/build_rlfn_x4_qat_relay.sh
make_relay/rlfn_x4_build_relay_qat.py
```

当前默认 golden 使用的是本目录内复制的：

```text
make_relay/out_qat_params_leaky_keep/conv_params.json
make_relay/out_qat_params_leaky_keep/conv_params.npz
onnx_leaky_keep/rlfn_x4_qat_v2_quant_scales.json
```

完整历史分析仍保留在旧目录：

```text
/mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_v2/analysis
```

本目录只保留必要记录和当前 golden，避免混入历史尝试产物。
