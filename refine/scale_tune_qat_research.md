# RLFN x4 Relay-first QAT Refine Notes

Date: 2026-06-19

## Executive Judgment

当前问题不是 relay-first 导出不对齐。仓库证据已经显示：

- `analysis/qat_relay_first_ft_v2_best_epoch9`：PyTorch backend-QAT vs relay-first ONNX `rmse=0`, `mismatch=0%`，单张 DF2K valid relay-first PSNR-Y `27.868175 dB`。
- `analysis/stage1_nobackend_normfeat_best_epoch10`：PyTorch backend-QAT vs relay-first ONNX `rmse=0`, `mismatch=0%`，但单张 DF2K valid relay-first PSNR-Y 下降到 `27.748694 dB`。
- 同一口径下已有 PTQ pure INT 记录为 `28.576597 dB`；你给出的 mixed-best 目标约 `28.994 dB`。
- stage1 单图对 mixed-best 的差距很大：QAT/relay-first vs mixed-best target `rmse=5.633806`, `p99=28`, exact rate 约 `25.45%`。

所以现在真正瓶颈是质量上限，不是导出、parser 或 Relay 数值语义。我的判断是：

1. **还有救，但不能保证追到 mixed-best。** 追 PTQ pure INT 的 `+0.71 dB` 缺口有工程尝试价值；追 mixed-best 的约 `+1.13 dB` 缺口风险明显更高。
2. **继续只调普通 loss 权重不够。** 当前 activation scale 是校准后冻结的，`TensorFakeQuant.scale()` 只由 `amax / qmax` 或 `export_scale` 给出，fake-quant backward 对 scale 没梯度；这和 PAMS/LSQ/PaC 类工作的核心结论相反。
3. **ScaleTune-QAT 是当前最值得做的主线。** 它在板端约束内：仍导出普通单 scale int8，不引入动态 bit、dual-region、per-channel activation 或新算子。
4. **如果 scale-only 训练完全无收益，再考虑局部解冻。** 解冻顺序应该从 tail 和高敏感 ESA 开始，而不是全网 QAT。

## Current Model And Quantization Constraints

当前 QAT 图在 `rlfn_qat_model.py` 中手写，结构是：

- `conv_1`
- `block_1..block_6`，每个 block 是 `c1_r/c2_r/c3_r -> LeakyReLU -> residual add -> c5 -> ESA`
- `conv_2`
- global low-resolution add
- `upsampler.0` Conv + PixelShuffle

导出参数统计：

- Conv 总数：`57`
- activation quantizer：`189`
- weight channel scale：`1936`
- v2/stage1 都是 `{'qdq': 26, 'qlinear+qdq': 31}`，结构没有发生根本变化。

部署语义已经被绑定进 PyTorch backend-QAT forward：

- `conv_1` 直接消费 uint8 input。
- Conv 使用 int-domain input/weight、int32 bias、parser-compatible M/S requant。
- LeakyReLU 使用 Q11 keep input scale。
- Add 使用 Relay mid-scale branch requant。
- ESA 使用整数 pool/resize，sigmoid/mul 是 fp16 island，mul 后再 requant。
- tail 输出 round/clip/cast uint8。

关键代码位置：

- `quant_ops.py`: `TensorFakeQuant` 当前只存 `amax/export_scale`，`scale()` 没有可训练参数。
- `quant_ops.py`: `QuantConv2d._backend_exact_forward` 用 `x_scale * w_scale / y_scale` 生成部署 requant。
- `quant_ops.py`: `QuantAdd._backend_exact_forward` 固定用 `mid_scale=max(lhs_scale, rhs_scale)`。
- `rlfn_qat_model.py`: `bind_backend_scale_sources()` 把 Leaky/Add/ESA/tail 的很多 scale 绑定到来源 quantizer。
- `make_relay/qat_mixed_param_parser.py`: parser 优先读 `quant_scales.json` 中的 scale，再生成 int8 weight、int32 bias 和 M/S 参数。

这意味着 ScaleTune 的实现可以很小：只要让 `TensorFakeQuant.scale()` 返回训练后的普通 scale，现有导出 JSON 和 parser 可以继续工作。

## Scale Health Observations

我对 v2 和 stage1 的 `rlfn_x4_qat_v2_quant_scales.json` 做了只读统计：

```text
v2 activation scale min/median/max:
  1.0e-6 / 0.268979 / 12.563283
stage1 activation scale min/median/max:
  1.0e-6 / 0.265008 / 12.563896

v2 tiny activations:
  conv_1.input_quant
  block_1..block_6.esa.mul.mask_quant

stage1 tiny activations:
  same list
```

这些 tiny scale 不是当前主故障：

- `conv_1.input_quant` 在部署路径中被 uint8-direct input 绕开。
- ESA mask quant 默认关闭，mask tiny scale 不参与部署量化。
- ESA `conv3.input_quant` collapse 已经修复，v2/stage1 都在真实范围，例如 v2 的 `block_4.esa.conv3.input_quant amax=62.077217`。

更值得盯的 scale 是 tail 与 ESA gate：

```text
v2:
  conv_2.output_quant scale=0.678101
  global add.output_quant scale=1.165243
  upsampler.0.input_quant scale=1.165243
  upsampler.0.output_quant scale=2.167863
  block_5.esa.conv4.output y_scale=2.084938
  block_6.esa.conv4.output y_scale=1.529020

stage1:
  conv_2.output_quant scale=0.652761
  global add.output_quant scale=1.168188
  upsampler.0.input_quant scale=1.168188
  upsampler.0.output_quant scale=2.156914
  block_5.esa.conv4.output y_scale=2.032154
  block_6.esa.conv4.output y_scale=1.547443
```

这些 scale 大，且位于残差汇合、attention gate 或最终重建层。它们对像素误差的放大效应比早期 block 内部的小 scale 更值得优先调。

## Literature Translation To This Repo

下面只写能落到当前 relay-first 约束里的部分。

### PAMS / LSQ

PAMS 的核心是对 SR 的 activation/weight 动态范围做可训练截断，而不是接受一次校准得到的最大范围。LSQ 的核心是直接学习 quantizer step size，并对 step-size 梯度做专门缩放。

对本仓库的启发：

- 当前 `amax` 冻结后没有梯度，ScaleTune 正是补这个缺口。
- 不要先动 conv 权重；先训练 activation log-scale/clip，验证是否能突破固定校准上限。
- 用 `scale = base_scale * exp(log_scale_delta)` 比直接学习 `amax` 更稳，也方便给 delta 加 clamp。

### FQSR

FQSR 强调端到端量化，包括 skip connections。这个仓库已经做到了 skip/add 的部署语义建模，但代价是自由度被锁：Add 的 mid-scale 和 branch requant 是硬语义。

对本仓库的启发：

- 不要幻想绕开 Add/Leaky 绑定还保持板端一致；应该在绑定内调 source scale。
- ScaleTune 参数要按 binding group 管理：被绑定的 quantizer 不单独训练，只训练它的 source。

### DAQ / CADyQ

DAQ 和 CADyQ 都指出 SR 的 feature distribution 随 channel、输入图、局部区域变化很大。CADyQ 用动态 bit selector，DAQ 有 channel-wise / sensitivity 思路。

对本仓库的限制：

- 当前板端目标是普通 int8 scale，不支持动态 bit、local region bit selector 或 per-channel activation。
- 因此 CADyQ/DAQ 不能作为直接部署方案。

可落地启发：

- 用它们的 sensitivity 思路做诊断和实验排序：先找最敏感 layer/block，再局部解冻。
- 可以做 calibration data stratification：用高梯度 patch 和高 feature-std patch 来校准/ScaleTune，而不是随机 patch。

### Outlier-aware PTQ / Toward Accurate PTQ

SR activation 常见 long-tail、asymmetric、highly dynamic。Outlier-aware PTQ 的 dual-region quantizer 不能直接上板，但“不要粗暴砍 outlier”和“敏感层更需要 finetune”的结论有价值。CVPR 2023 的 density-based dual clipping + pixel-aware calibration 对当前更直接：先调 clip/range，再用 FP model 的像素/feature 监督。

对本仓库的启发：

- ScaleTune 前可以做 percentile/DBDC-like 初始化，搜索每个 activation scale 的初始裁剪范围。
- 训练 scale 时要记录 saturation rate，防止为了提升平均 PSNR 把 attention/tail outlier 砍掉导致纹理或边缘炸。

### QuantSR+

QuantSR+ 的 SFD/function-local distillation 和 progressive local schedule 与你提出的“ScaleTune 后局部解冻 conv_2 / upsampler.0 / block3-6 ESA/c5”高度一致。

对本仓库的启发：

- 先 scale-only，后 function-local。
- 局部解冻不应该全网同时开；优先 tail，再 block6/5 ESA gate，再 block3-4 propagation。
- feature loss 应该是 function-local、分阶段，不是全局 raw feature MSE 一直压。

## Proposed Mainline: ScaleTune-QAT

### Stage 0: Add Diagnostics Before Training

先补一个分析工具，避免盲训：

```text
tools/analyze_qat_scale_sensitivity.py
```

建议输出：

- 每个 activation quantizer 的 scale、amax、binding source。
- backend runtime q 的 saturation rate：`q <= clip_min`, `q >= 127`。
- near-zero rate：`abs(q) <= 1`。
- 每个 Conv 的 `real_multiplier = x_scale * w_scale / y_scale` 及 M/S 近似误差。
- 每个 feature key 的 teacher/QAT RMSE、p95、p99。
- tail 输出对 mixed-best/FP 的 per-region 差异，至少保留 flat/edge 分桶。

最关键的诊断问题：

```text
ScaleTune 应该先训全体 source activation scale，还是只训 tail/ESA 高敏感 scale？
```

如果没有 saturation / feature drift 排名，后续实验会很难解释。

### Stage 1: Learn Activation Log-scale Only

新增或改造 `TensorFakeQuant`：

```python
class TensorFakeQuant(nn.Module):
    def __init__(..., learn_scale: bool = False):
        ...
        self.learn_scale = learn_scale
        self.log_scale_delta = nn.Parameter(torch.zeros(()), requires_grad=False)
        self.log_scale_min = math.log(0.25)
        self.log_scale_max = math.log(4.0)

    def enable_learned_scale(self):
        if self.scale_source() is None:
            self.log_scale_delta.requires_grad_(True)

    def scale(self):
        source = self.scale_source()
        if source is not None:
            return source.scale()
        base = export_scale if use_export_scale else amax / qmax
        if self.log_scale_delta.requires_grad:
            delta = self.log_scale_delta.clamp(self.log_scale_min, self.log_scale_max)
            return base * torch.exp(delta)
        return base
```

实现要点：

- 只训练 **unbound source activation quantizer** 的 `log_scale_delta`。
- 保留所有 relay-first scale bindings；bound quantizer 从 source 取 scale。
- 默认排除 `conv_1.input_quant` 和 `*.esa.mul.mask_quant`。
- Conv weight/bias 全冻结；`ChannelWeightFakeQuant.refresh()` 可以继续跑，但权重不变。
- `export_quantizer_scales()` 不需要大改，因为它已经调用 `module.scale()`。
- checkpoint 需要保存 `log_scale_delta`，导出时 `freeze_quantizer_scales_for_export()` 会固化成普通 `export_scale`。

训练建议：

```text
init:
  /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_FT_v2/best.pth

optimizer:
  Adam only on log_scale_delta
  lr = 1e-3 initially
  weight_decay = 0

loss:
  1.0 * L1(pred, HR)
  1.0 * L1(pred, FP teacher)
  0.05~0.2 * RMS-normalized local feature loss
  0.001~0.01 * scale regularization ||log_scale_delta||^2
  optional saturation penalty

schedule:
  2-5 epochs first
  val_max_images=20 smoke
  export relay-first
  evaluate max1 and one-image mixed target
```

不要把旧 static backend reference 当主 loss。它来自旧导出参数，容易把当前 student 锁回旧整数路径。真正验收仍然靠训练后重新 export 的 relay-first ONNX。

### Stage 1A: Tail-first ScaleTune

如果全 scale-only 不稳定，做更小搜索：

```text
trainable scales:
  conv_2.output_quant
  global add.output_quant
  upsampler.0.input_quant/source
  upsampler.0.output_quant
  block_5.esa.conv4.output_quant
  block_6.esa.conv4.output_quant
  block_5.esa.mul.output_quant
  block_6.esa.mul.output_quant
```

理由：

- 这些点离输出近，或控制 ESA gate。
- v2/stage1 中它们 scale 大，单 LSB 对最终 Y 输出影响明显。
- 训练参数少，容易判断 ScaleTune 是否有效。

### Stage 1B: Percentile / DBDC-like Init

ScaleTune 的初始值不一定要等于 max-observer。可以做 cheap search：

```text
candidate scale init:
  max
  p99.9
  p99.95
  p99.99
  p99.995
  p99.999
```

用少量 calibration patch 评估 FP teacher feature/pixel loss，选每个 source quantizer 或每组 quantizer 的初始 scale。这个不改变板端格式，最终仍是普通 single scale。

### Stage 2: Function-local Distillation

只有在 Stage 1 有可见收益后才做局部解冻。顺序建议：

1. `upsampler.0` + global `add` source scale。
2. `conv_2` + `upsampler.0`。
3. `block_6.esa.conv3/conv4/mul` + `block_6.c5`。
4. `block_5.esa.conv3/conv4/mul` + `block_5.c5`。
5. `block_3..block_4` 的 ESA/c5。

训练方式：

- 每次只解冻一个 function group。
- Conv 权重 lr `1e-6` 到 `5e-6`，scale lr 可保持 `5e-4` 到 `1e-3`。
- feature loss 只压当前 group 的 output，不再全局 raw feature MSE。
- 每个 group 训练后立刻 export relay-first，检查 exactness 和 DF2K max1/val20。

如果局部解冻提升但 exactness 仍为 0 mismatch，才继续扩展到下一组。

## Experiment Matrix

| ID | Goal | Trainable | Init | Keep/Drop Rule |
|---|---|---|---|---|
| S0 | diagnostics | none | v2 | 产出 saturation/sensitivity 排名 |
| S1 | global ScaleTune | all unbound activation log-scale | v2 | max1 PSNR > 27.868 且 exactness 0 mismatch |
| S1T | tail ScaleTune | tail + block5/6 ESA gate scale | v2 | 如果接近 S1 或更稳，保留 |
| S1P | percentile init + ScaleTune | same as S1/S1T | v2 | 比 max init 稳定或更高即保留 |
| F1 | tail local distill | `conv_2`, `upsampler.0`, relevant scales | best S1 | 提升 >= 0.1 dB 且 no artifact |
| F2 | ESA local distill | block6/5 ESA + c5 | best F1 | mixed-target RMSE/p99 下降 |
| F3 | broader block3-6 | block3-6 ESA/c5 | best F2 | 只有 F2 明显有效才做 |

每个实验必须记录：

- PTH backend-QAT vs relay-first exactness。
- relay-first DF2K `max_images=1` PSNR-Y。
- val20 `psnr_y`, `teacher_rmse`, `teacher_p99_abs`, `uint8_within1_rate`。
- one-image QAT vs FP 和 QAT vs mixed-best。
- saturation summary top 20。

## What I Would Not Do First

- **不做 CADyQ 动态 bit。** 目标板端不支持，且会改变推理格式。
- **不做 dual-region quantizer 上板。** Outlier-aware PTQ 的 dual-region 是论文上有用，但你的导出必须是普通 int8 single scale。
- **不先全网解冻。** 会混淆 scale 问题和权重适配问题，也容易把已有 exactness/导出路径搞复杂。
- **不继续只调 feature loss 权重。** v3 no-feature 和 stage1 normfeat 已经说明这条线单独不够。
- **不放松 Leaky/Add/ESA 绑定来换训练自由度。** 那会把问题退回“PyTorch 好看但 relay 不一致”。

## Engineering Touch Points

最小改动路径：

1. `quant_ops.py`
   - 给 `TensorFakeQuant` 加 `log_scale_delta` 和 enable/disable learned scale API。
   - `scale()` 在无 source 时应用 delta。
   - `export_quantizer_scales()` 可追加 `learned_log_scale_delta` 字段，便于审计；parser 不依赖这个字段。

2. `train_rlfn_qat_v2.py`
   - 新增 `--learn-activation-scales`。
   - 新增 `--scale-tune-only`：冻结 Conv weight/bias，仅优化 activation log-scale。
   - 新增 `--scale-tune-scope {all,tail,esa56}`。
   - optimizer 参数组分开：scale lr 与 conv lr。

3. `tools/analyze_qat_scale_sensitivity.py`
   - 加 forward hooks 或在 quant modules 中读取 `runtime_q()`。
   - 输出 CSV/JSON，后续写入每个 experiment README。

4. 导出链路不变：
   - `export_rlfn_qdq.py`
   - `optimize_qdq_to_qlinear.py`
   - `make_relay/qat_mixed_param_parser.py`
   - `make_relay/generate_relay_first_qdq_onnx.py`
   - `tools/compare_pytorch_relay_first.py --backend-qat`

验收命令仍沿用 README 里的 relay-first flow，不新增板端算子。

## Risk Assessment

ScaleTune 可能失败的原因：

- 当前差距主要来自 single-scale symmetric activation 的表达能力，而不只是 scale 位置。
- Add mid-scale 和 Leaky keep-scale 把部分最佳 range 绑死，scale 学习可能只能在几个冲突目标之间折中。
- Tail `upsampler.0.output_quant scale ~= 2.16` 意味最终层每个 int step 已经很粗，scale 缩小会带来 saturation，放大又会增大 LSB 误差。
- mixed-best 本身可能依赖局部 float/mixed island 的表达力，普通 pure int8 relay-first 未必能完全追到。

停止条件：

- S1/S1T/S1P 都不能让 v2 max1 PSNR 从 `27.868175` 提升至少 `0.1 dB`，且 saturation/feature drift 没有改善。
- 局部解冻 F1/F2 后 exactness 保持但 mixed-target RMSE/p99 不下降。

如果触发停止条件，结论应改为：当前 relay-first pure int8 语义下，质量上限大概率低于 mixed-best，需要回到部署约束本身谈判，而不是继续 QAT。

## Pure INT8 QAT Recovery Plan

### Goal And Non-goal

目标很简单，不是追求论文式 mixed 高分，也不是为了证明 QAT 本身能优于所有 PTQ：

```text
板端 PTQ 后超分画面有脏噪声。
当前 pure INT8 路径约 5 FPS，可以接受。
mixed-best 约 0.1 FPS，不能接受。
所以 QAT 的目标是：保持 pure INT8 / relay-first / 高 FPS 部署语义，
尽量把 PTQ 引入的脏噪声和 tail error 拉回去。
```

mixed-best 只作为参考，不作为实现方向。它的作用是告诉我们哪些结构敏感：

```text
conv1        : feature basis 入口敏感
b1main       : block1 main branch 敏感
b3_6         : block3-6 propagation 敏感
tail         : PixelShuffle 前最终重建敏感
```

这不是让这些层走 mixed，而是把 QAT 训练、feature distill、scale 训练、局部解冻、
以及必要的 INT8-friendly 结构改动集中在这些位置。

### Current Evidence

| item | value |
|---|---:|
| pure INT8 FPS target | about 5 FPS |
| mixed-best FPS | about 0.1 FPS |
| best checked QAT relay-first v2 first-image PSNR-Y | 27.868175 |
| stage1 no-backend normfeat first-image PSNR-Y | 27.748694 |
| PTQ pure INT reference first-image PSNR-Y | 28.576597 |
| mixed-best reference first-image PSNR-Y | 28.994193 |
| ScaleTune-QAT 10E best validation PSNR-Y | 26.136252 |
| ScaleTune-QAT 10E best validation teacher RMSE | 8.145147 |
| ScaleTune-QAT 10E last validation PSNR-Y | 25.004605 |
| ScaleTune-QAT 10E last validation teacher RMSE | 10.205731 |
| QAT/relay-first vs mixed-best RMSE | 5.633806 |
| QAT/relay-first vs mixed-best p99 | 28 |

结论：

```text
1. relay-first exactness 已经不是主问题。
2. 10E staged ScaleTune 不是继续训练不够，而是训练方向错。
3. 直接大范围解冻 tail/ESA/mid-block 会把特征约束搞爆，质量继续下降。
4. mixed-best 不能部署，但它确认了敏感区域：conv1、block1 main、block3-6、tail。
5. 下一步必须是 pure INT8 QAT 恢复，而不是 mixed policy 搜索。
```

### Decision Logic

我不会把方案建立在“你说 1/2/3/4 会有限收益”这个前提上。按现有证据，我会把问题拆成
三类：

1. **部署语义问题**：已经基本解决。PTH backend-QAT 与 relay-first 可做到
   `rmse=0/mismatch=0%`。
2. **训练目标问题**：已有证据显示普通 feature/loss schedule 不可靠。no-feature 变差，
   normfeat 无提升，10E staged 变差。
3. **INT8 表达瓶颈问题**：最可能集中在 tail per-tensor scale、add mid-scale、late
   ESA/gate 和 block3-6 propagation。这个只能靠 targeted QAT + 少量 INT8-friendly
   结构补偿解决。

因此主线应该是：

```text
先定位脏噪声来自哪些结构/区域，
再只针对这些结构做 pure INT8 QAT，
最后只有在 tail scale 这类结构瓶颈确认后，才改 INT8-friendly student。
```

### Phase A: Quantization Noise Attribution

先补诊断，不要再盲训。新增工具建议：

```text
tools/analyze_qat_noise_attribution.py
```

输入：

```text
1. pure INT8/QAT relay-first 输出
2. FP teacher 输出
3. mixed-best 输出，仅作为 oracle
4. optional HR
5. checkpoint + quant_scales.json + conv_params.json
```

输出：

```text
analysis/.../noise_attribution/
  per_region_metrics.csv
  per_block_feature_drift.csv
  quantizer_saturation.csv
  add_scale_conflicts.csv
  tail_phase_error.csv
  summary.md
```

必须回答的问题：

```text
1. 脏噪声主要在 flat 区、edge 区还是 texture 区？
2. pure INT8 vs FP 和 pure INT8 vs mixed-best 的高 p99 区域是否重合？
3. tail 16 个 subpixel phase 中是否有少数 phase/channel 误差特别大？
4. block3-6 哪个 block 的 feature drift 最大？
5. Add 的 lhs/rhs scale ratio 是否经常极端，导致某分支被 mid-scale 粗化？
6. ESA gate 前后的 feature drift 是否集中在 block5/6？
```

诊断代码骨架：

```python
def split_regions(ref_y):
    gy, gx = np.gradient(ref_y.astype(np.float32))
    grad = np.sqrt(gx * gx + gy * gy)
    flat = grad < np.percentile(grad, 40)
    edge = grad > np.percentile(grad, 85)
    texture = ~(flat | edge)
    return {"flat": flat, "edge": edge, "texture": texture}


def region_metrics(candidate, reference, regions):
    diff = candidate.astype(np.float32) - reference.astype(np.float32)
    out = {}
    for name, mask in regions.items():
        ad = np.abs(diff[mask])
        out[f"{name}_rmse"] = float(np.sqrt(np.mean(ad * ad)))
        out[f"{name}_p99"] = float(np.percentile(ad, 99.0))
        out[f"{name}_bad_gt2"] = float(np.mean(ad > 2.0))
    return out


def tail_phase_metrics(sr, reference, scale=4):
    rows = []
    diff = np.abs(sr.astype(np.float32) - reference.astype(np.float32))
    for py in range(scale):
        for px in range(scale):
            d = diff[py::scale, px::scale]
            rows.append({
                "phase_y": py,
                "phase_x": px,
                "rmse": float(np.sqrt(np.mean(d * d))),
                "p99": float(np.percentile(d, 99.0)),
                "bad_gt2": float(np.mean(d > 2.0)),
            })
    return rows
```

这个阶段不改模型。它决定后续是先做 tail、add、ESA，还是 block3-6。

### Phase B: Pure INT8 QAT Recipe Rebuild

不要继续 10E staged 方案。新的 QAT recipe 应该从 FT_v2 开始，目标是稳定贴 FP teacher，
同时压脏噪声区域。

建议 B0：

```text
init:
  /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_FT_v2/best.pth

trainable:
  all activation scale deltas, but clamp small
  no Conv weight update first

loss:
  1.0 * HR L1
  1.0 * FP teacher L1
  0.05 * feature loss only on pre_upsampler, upsampler, block_6, block_5
  0.01 * flat-region noise loss if Phase A confirms flat noise
  1e-4 * scale delta regularization

do not use:
  old static backend target
  all-block raw feature MSE
  staged unfreeze from the failed 10E run
```

训练命令草案：

```bash
python train_rlfn_qat_v2.py \
  --teacher /mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth \
  --init /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_FT_v2/best.pth \
  --save-dir /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_RECOVERY_B0 \
  --epochs 5 \
  --batch-size 4 \
  --num-workers 2 \
  --hr-patch-size 640 \
  --calib-batches 0 \
  --skip-activation-recalibration \
  --lr 0.0 \
  --learn-activation-scales \
  --activation-scale-lr 5.0e-5 \
  --activation-scale-delta-clamp 0.25 \
  --task-loss-weight 1.0 \
  --distill-loss-weight 1.0 \
  --feature-loss-weight 0.05 \
  --feature-loss-mode rms_norm_mse \
  --feature-loss-names block_5,block_6,pre_upsampler,upsampler \
  --backend-distill-weight 0.0 \
  --backend-qat \
  --best-metric teacher_rmse
```

其中 `--skip-activation-recalibration`、`--learn-activation-scales`、
`--activation-scale-lr`、`--activation-scale-delta-clamp` 需要以已有 ScaleTune 代码
或新参数实现。关键不是命令名，而是策略：

```text
FT_v2 ranges 不重校准；
小范围 scale 学习；
先不动 Conv；
feature 只压敏感末端，不再全局压。
```

### Phase C: Targeted Local QAT

只有 B0 有正收益，才做局部权重更新。顺序：

| stage | trainable | feature distill | lr |
|---|---|---|---|
| C1 tail | `conv_2`, global `add` scale, `upsampler.0` | `pre_upsampler`, `upsampler` | weight `1e-6`, scale `5e-5` |
| C2 late ESA | block6/5 `c5`, ESA `conv3/conv_f/conv4`, related scales | `block_5`, `block_6` | weight `5e-7~1e-6` |
| C3 block3-4 | block3/4 `c5` and ESA only | `block_3`, `block_4` | weight `5e-7` |
| C4 conv1/b1main | only if attribution says early source noise dominates | `conv_1`, `block_1` | very small |

和失败 10E 的区别：

```text
1. 不按固定 epoch 强行扩大范围。
2. 每个 stage 单独导出 relay-first 验证。
3. 只要 teacher_rmse / p99 / single-image dirty metrics 变差就停。
4. feature loss 不累计全开，只针对当前 stage。
```

### Phase D: INT8-friendly Student Only If Needed

如果 B/C 能改善但仍卡在 tail 脏噪声，才考虑轻微改结构。注意这里仍然是纯 INT8。

优先级：

1. `phase-split tail`
2. `tail residual adapter`
3. `global add scale adapter`
4. `late ESA output adapter`

#### D1 Phase-split Tail

当前 tail 是一个 `upsampler.0` 输出 16 个 subpixel channel，再 PixelShuffle。它的问题是
16 个 phase/channel 共用 per-tensor output scale。一个 phase 的 outlier 会让所有 phase
量化步长变粗，最后变成空间脏噪声。

结构草案：

```python
class PhaseSplitTail(nn.Module):
    def __init__(self, in_channels: int, upscale: int = 4, groups: int = 4):
        super().__init__()
        assert groups in (4, 16)
        out_channels = upscale * upscale
        assert out_channels % groups == 0
        per_group = out_channels // groups
        self.heads = nn.ModuleList(
            nn.Conv2d(in_channels, per_group, 3, 1, 1)
            for _ in range(groups)
        )
        self.shuffle = nn.PixelShuffle(upscale)

    def forward(self, x):
        y = torch.cat([head(x) for head in self.heads], dim=1)
        return self.shuffle(y)
```

QAT 版要求：

```text
1. 每个 head 一个 QuantConv2d，独立 output scale。
2. concat 后直接 PixelShuffle，不新增大面积 float。
3. Relay builder 支持多 Conv + concatenate + depth_to_space。
4. 板端 profiling 必须确认 FPS 仍接近 pure INT8。
```

#### D2 Tail Residual Adapter

如果 Phase A 显示 tail 前 `pre_upsampler` 分布偏移大，可以加纯 INT8 小 adapter：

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

这个方案增加 MAC，但仍是 INT8 Conv + Add，不走 VU mixed conv。

### Validation Protocol

每个候选必须过完整闭环：

```text
1. val20: psnr_y, teacher_rmse, teacher_p99_abs, teacher_l1
2. one-image vs FP: clean_score, dirty_loss, rmse, p99, bad>2
3. one-image vs mixed-best: rmse, p99, exact_rate
4. PTH backend-QAT vs relay-first: rmse=0, max_abs=0, mismatch=0%
5. board FPS: target close to 5 FPS; below 4.5 FPS 需要明确收益很大才保留
6. visual check: flat 区不能出现新噪声，edge 不能出现明显 halo
```

推荐 keep/drop：

```text
B0 scale recovery:
  keep if teacher_rmse < FT_v2 and one-image dirty_loss/p99 improves.
  drop if epoch1-2 already worse and scale deltas push many quantizers to clamp.

C1 tail local:
  keep if p99 and flat dirty loss decline, even if PSNR only小幅提升.
  drop if tail feature loss下降但输出脏噪声不下降.

C2 late ESA:
  keep if block5/6 feature drift and mixed-target p99 both下降.
  drop if feature loss像10E那样跳大.

D1 phase-split tail:
  keep if quality明显提升且 FPS >= 4.5.
  drop if FPS或builder复杂度换来的收益小于0.1 dB / p99无改善.
```

### What I Need As Reference

当前可以先按仓库已有数据推进。但如果要把方案做得更准，最好补这些参考：

```text
1. 当前 pure INT8 PTQ 的板端输出 bin/npy，以及对应输入。
2. 当前 pure INT8 PTQ 的板端 FPS 记录和 netbin/quantized.json。
3. mixed-best 的 layer 配置或 quantized.json，用来确认 conv1/b1main/b3_6/tail 到底对应哪些层。
4. 一到三张你认为“脏噪声明显”的真实样例，包含 LR input、FP/HR reference、PTQ output。
5. 板端 profiler 信息：哪些 op 走 NPU，哪些 op 走 VU，尤其是 concat、PixelShuffle、small 1x1 conv 的代价。
```

没有这些也可以先做 B0/C1；但做 D1 phase-split tail 前，最好有 profiler 或最小
Relay/netbin smoke，避免设计出质量好了但速度掉太多的结构。

### Deprecated Mixed-deploy Note

下面旧的 structural mixed 部署思路已废弃，只保留为历史记录。原因是 mixed-best
约 `0.1 FPS`，与当前 pure INT8 约 `5 FPS` 的板端目标冲突。后续不要按下面这段做
部署实现。

## Deprecated Structural Mixed Strategy Report

### Executive Position

你对 1/2/3/4 的判断是合理的：scale-only、tail-first、percentile init、
局部误差定位大概率会有收益，但收益上限应该有限。现在要追的不是普通 PTQ pure
INT，而是 `p09999_conv1_b1main_b3_6_tail_300` 这种 mixed-best 质量。这个目标
本身已经在名字里暴露了方向：

```text
mixed-best 不是靠全网小幅 QAT 拉回来的；
它是靠把少数结构位置留在更高精度/更友好的量化状态来保质量的。
```

当前量化路径的硬证据：

| item | value |
|---|---:|
| best checked QAT relay-first v2 first-image PSNR-Y | 27.868175 |
| stage1 no-backend normfeat first-image PSNR-Y | 27.748694 |
| PTQ pure INT reference first-image PSNR-Y | 28.576597 |
| mixed-best reference first-image PSNR-Y | 28.994193 |
| ScaleTune-QAT 10E best validation PSNR-Y | 26.136252 |
| ScaleTune-QAT 10E best validation teacher RMSE | 8.145147 |
| ScaleTune-QAT 10E last validation PSNR-Y | 25.004605 |
| ScaleTune-QAT 10E last validation teacher RMSE | 10.205731 |
| QAT/relay-first vs mixed-best RMSE | 5.633806 |
| QAT/relay-first vs mixed-best p99 | 28 |
| mixed-best board speed note | about 0.1 FPS, too slow |

所以目标应该改成：

```text
不要问“怎么把 pure INT QAT 硬训到 mixed-best”。
应该问“mixed-best 中哪些结构真的必须 mixed，哪些可以重新压回 int8”。
```

10E staged ScaleTune 的失败进一步支持这个判断：best 已经停在 epoch1，后续 tail、
late ESA/c5、mid block unfreeze 都继续变差。这不是继续训练能解决的形态，而是
当前 pure int8 结构表达力和局部 unfreeze recipe 都不匹配目标。

这是一条 Pareto 搜索线：质量、速度、Relay/backend 可实现性三者一起看。最终如果
要接近 mixed-best，很可能不是 pure relay-first int8，而是 **结构性 mixed relay-first**：
低敏感主体保持 int8，高敏感边界保留 fp16 或更宽容的量化岛，然后重新训练/蒸馏让
PTH mixed-backend 和 Relay mixed graph 对齐。

### Why Pure QAT Is Hitting A Ceiling

从现有结果看，pure QAT 最大的问题不是 “loss 不够聪明”，而是结构边界过硬：

1. `upsampler.0.output_quant scale ~= 2.16`，最后一层每个 int step 对最终 Y 像素
   都很粗。PixelShuffle 后，通道误差直接变成空间纹理误差。
2. `conv_1` 是全网低分辨率 feature basis 的入口。这里的量化误差会被 6 个 block
   和 global skip 反复携带。
3. `block_3..block_6` 是后半段 propagation path。它们更接近 tail，误差更难被后续
   block 修正。
4. `block_1` main branch 是早期特征重组点，mixed-best 名字中特意出现 `b1main`，
   说明它不是普通层。
5. ESA 里面 sigmoid/mul 已经是 fp16 island，但进入 gate 的 `c5/conv4/add` 仍然是
   int8 hard boundary。mask 计算前的 int8 误差会通过 sigmoid 非线性变成空间选择误差。
6. Add 使用 `mid_scale=max(lhs_scale, rhs_scale)`，小 scale 分支会被拉到较粗 mid-scale。
   这类分支冲突靠普通 QAT 很难完全解决。

因此 pure QAT 的优化空间主要是 scale 和少量权重补偿。它能补一些平均误差，但很难
补掉 mixed-best 那种 `p99=3` 级别的结构保护。

### Structural Hypotheses

下面这些假设要逐个验证，而不是一次性复刻 mixed-best。

| hypothesis | structural target | expected quality | expected speed risk | priority |
|---|---|---:|---:|---:|
| H1 | final `upsampler.0` / tail 保持 fp16 | 高，直接保护最终重建 | 中，高分辨率输出前 conv 成本大 | 1 |
| H2 | `conv_1` 保持 fp16 或更高精度输入边界 | 中到高，保护 feature basis | 低到中，低分辨率单层 | 2 |
| H3 | `block_1` main branch mixed | 中，保护早期重组 | 中 | 3 |
| H4 | `block_5/6` 的 `c5 + ESA gate` mixed | 中到高，保护 late attention | 中 | 4 |
| H5 | `block_3..6` propagation mixed | 高，接近 mixed-best | 高 | 5 |
| H6 | 复刻 `conv1+b1main+b3_6+tail` | 最高，接近现有 mixed-best | 已知不可接受，约 0.1 FPS | reference only |

优先顺序不是按 mixed-best 名字从左到右，而是按 “质量收益 / 速度成本 / 实现难度”
排序。`tail` 和 `conv_1` 应该先单独做，因为它们最容易解释。`block_3..6` 如果一上来
全开，很可能只证明“质量可以回来但速度不可接受”，对最终方案帮助有限。

### Mixed Policy Levels

建议把结构 mixed 明确定义为 policy，而不是散落在 builder 的 if/else 里。

| level | name | policy | use |
|---|---|---|---|
| M0 | pure relay-first int8 | 当前 v2/stage1 语义 | baseline |
| M1 | tail-float | only `upsampler.0` fp16, body int8 | 最小结构 mixed 试验 |
| M2 | conv1-tail | `conv_1` + `upsampler.0` fp16 | 验证入口和出口是否主导 |
| M3 | b1main-tail | block1 main branch + tail fp16 | 验证 early feature basis |
| M4 | late-esa-tail | block5/6 `c5` and ESA gate convs + tail fp16 | 验证 late attention |
| M5 | b3_6-tail-lite | block3-6 only selected `c5/esa.conv4/mul` + tail | 压缩版 mixed-best |
| M6 | mixed-best clone | `conv1+b1main+b3_6+tail` | upper bound / speed reference |

`M6` 不应该作为最终部署目标，因为已有速度记录约 `0.1 FPS`。它的作用是证明：
如果按这些结构保护，质量能接近 FP；然后再反向缩小 policy，找到可接受速度下的最小
mixed 集合。

### What Existing Code Already Supports

当前 `make_relay/rlfn_x4_build_relay_qat.py` 已经有一部分基础：

- int8 Conv + int32 bias + M/S requant。
- LeakyReLU / Add / ESA fp16 sigmoid-mul island。
- `upsampler.0` 可以在 layer manifest 里是 float 时走 `conv_float()`。
- `--output-float` 可以保留 final output float/int8，而不是强制 uint8。
- `--stop-after` 和 `--num-blocks` 可做局部 Relay bisection。

但是它还不支持任意层 policy mixed。当前 `conv_float()` 有一个关键限制：

```text
它只能处理 manifest 中标记为 non-quantized 的 layer。
对于普通 quantized Conv，parser 只保存 int8 weight / int32 bias / M/S；
如果要把任意 block conv 切成 fp16，需要额外导出 fp16 weight/bias。
```

所以结构性方案不能只改 builder 一个开关。最小工程闭环需要三个东西：

1. `mixed_policy.json`：声明哪些 layer / function group 走 fp16。
2. `mixed_fp16_weights.npz`：从 checkpoint 导出所有 Conv 的 fp16 weight/bias，供
   policy-selected layer 使用。
3. policy-driven Relay builder：遇到 fp16 layer 时，插入 int8->fp16 dequant，
   fp16 conv，必要时 fp16->int8 requant 回当前 output scale。

### Proposed Mixed Policy Format

建议先用显式 layer list，不要一开始写复杂 pattern DSL。

```json
{
  "name": "M1_tail_float",
  "description": "Keep only final upsampler.0 in fp16; body remains relay-first int8.",
  "float_layers": ["upsampler.0"],
  "float_functions": [],
  "requant_after_float": true,
  "output_uint8": true,
  "notes": [
    "This is the smallest structural mixed probe.",
    "A fresh checkpoint/export with float-final-conv is cleaner than forcing an int8-final checkpoint."
  ]
}
```

压缩版 late ESA policy：

```json
{
  "name": "M4_late_esa_tail",
  "description": "Protect late c5 and ESA gate path, plus final tail.",
  "float_layers": [
    "block_5.c5",
    "block_5.esa.conv3",
    "block_5.esa.conv_f",
    "block_5.esa.conv4",
    "block_6.c5",
    "block_6.esa.conv3",
    "block_6.esa.conv_f",
    "block_6.esa.conv4",
    "upsampler.0"
  ],
  "float_functions": [
    "block_5.esa.gate",
    "block_6.esa.gate"
  ],
  "requant_after_float": true,
  "output_uint8": true
}
```

mixed-best clone 上限 policy：

```json
{
  "name": "M6_mixed_best_clone",
  "description": "Approximate the historical p09999_conv1_b1main_b3_6_tail mixed policy.",
  "float_layers": [
    "conv_1",
    "block_1.c1_r",
    "block_1.c2_r",
    "block_1.c3_r",
    "block_1.c5",
    "block_3.c1_r",
    "block_3.c2_r",
    "block_3.c3_r",
    "block_3.c5",
    "block_4.c1_r",
    "block_4.c2_r",
    "block_4.c3_r",
    "block_4.c5",
    "block_5.c1_r",
    "block_5.c2_r",
    "block_5.c3_r",
    "block_5.c5",
    "block_6.c1_r",
    "block_6.c2_r",
    "block_6.c3_r",
    "block_6.c5",
    "upsampler.0"
  ],
  "float_functions": [
    "block_3.esa",
    "block_4.esa",
    "block_5.esa",
    "block_6.esa"
  ],
  "requant_after_float": true,
  "output_uint8": true,
  "reference_only": true
}
```

注意：`M6` 的 list 只是从历史名字推导出的近似 policy，不能假定和旧
`RLFNx4_yint_nox255` 的 mixed 实现逐层完全一致。正式复刻前要对旧 quantized JSON
做 layer-level diff。

### Required Helper: Export FP16 Conv Weights

任意 layer mixed 需要从 checkpoint 额外导出 fp16 权重。建议新增工具：

```text
tools/export_qat_fp16_conv_weights.py
```

代码骨架：

```python
#!/usr/bin/env python3
from __future__ import annotations

import argparse
from pathlib import Path

import numpy as np
import torch

from export_rlfn_qdq import load_qat_model
from quant_ops import QuantConv2d


def parse_args():
    p = argparse.ArgumentParser()
    p.add_argument("--checkpoint", type=Path, required=True)
    p.add_argument("--teacher", type=Path, default=Path("/mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth"))
    p.add_argument("--out-npz", type=Path, required=True)
    return p.parse_args()


def main():
    args = parse_args()
    device = torch.device("cpu")
    model, _ = load_qat_model(
        args.checkpoint,
        args.teacher,
        device,
        float_final_conv=None,
        quantize_mask=None,
        leaky_keep_input_scale=None,
        backend_qat=False,
        backend_scale_bindings=True,
        backend_output_uint8=True,
    )

    arrays = {}
    for name, module in model.named_modules():
        if isinstance(module, QuantConv2d):
            key = name.replace("model.", "").replace(".", "_")
            arrays[f"{key}.weight_fp16"] = module.weight.detach().cpu().numpy().astype(np.float16)
            if module.bias is not None:
                arrays[f"{key}.bias_fp16"] = module.bias.detach().cpu().numpy().astype(np.float16)

    args.out_npz.parent.mkdir(parents=True, exist_ok=True)
    np.savez(args.out_npz, **arrays)
    print(f"wrote {args.out_npz} with {len(arrays)} arrays")


if __name__ == "__main__":
    main()
```

这个工具不改变 QAT checkpoint，也不影响 int8 parser。它只是给 mixed Relay builder
提供 fp16 layer 参数。

### Required Builder Patch

建议给 builder 增加：

```text
--mixed-policy refine/mixed_policies/M1_tail_float.json
--float-weights analysis/.../mixed_fp16_weights.npz
```

核心伪代码：

```python
@dataclass
class MixedPolicy:
    float_layers: set[str]
    float_functions: set[str]
    requant_after_float: bool = True


def dequant_to_fp16(self, x: QTensor):
    if x.dtype == "float16":
        return x.expr
    if x.scale is None:
        raise ValueError(f"Missing scale for fp16 boundary {x.name}")
    y = relay.cast(x.expr, "float16")
    return relay.multiply(y, np_const(np.array(x.scale, dtype=np.float16), "float16"))


def quantize_fp16_to_int8(self, y, output_scale: float, name: str) -> QTensor:
    q = relay.multiply(y, np_const(np.array(1.0 / output_scale, dtype=np.float16), "float16"))
    q = relay.round(q)
    q = relay_clip(q, CLIP_MIN_INT8, CLIP_MAX_INT8)
    return QTensor(relay.cast(q, "int8"), output_scale, "int8", name)


def conv_policy_q(self, x: QTensor, name: str) -> QTensor:
    if name not in self.policy.float_layers:
        return self.conv_int8_q(x, name)

    layer = self.layers[name]
    y = self.dequant_to_fp16(x)
    weight = self.float_arrays[f"{name.replace('.', '_')}.weight_fp16"]
    bias = self.float_arrays[f"{name.replace('.', '_')}.bias_fp16"]
    y = relay.nn.conv2d(
        y,
        np_const(weight, "float16"),
        kernel_size=tuple(int(v) for v in layer.attrs.get("kernel_shape", weight.shape[2:4])),
        padding=pads_to_relay(layer.attrs.get("pads", [0, 0, 0, 0])),
        strides=tuple(int(v) for v in layer.attrs.get("strides", [1, 1])),
        dilation=tuple(int(v) for v in layer.attrs.get("dilations", [1, 1])),
        groups=int(layer.attrs.get("group", 1)),
        channels=int(weight.shape[0]),
        out_dtype="float16",
    )
    y = relay_bias_add(y, np_const(bias, "float16"), out_dtype="float16")

    if not self.policy.requant_after_float:
        return QTensor(y, None, "float16", name)

    if layer.y_scale is None:
        raise ValueError(f"Missing output scale for mixed layer {name}")
    out_scale = float(layer.y_scale.reshape(-1)[0])
    return self.quantize_fp16_to_int8(y, out_scale, name)
```

然后把 `rlfb()`、`esa()`、`build()` 里直接调用 `conv_int8_q()` 的地方逐步换成
`conv_policy_q()`。第一版只支持 layer-level mixed，function-level mixed 后续再加。

### Training Strategy For Mixed Policy

结构 mixed 不能只靠 PTQ。建议每个可行 policy 都有一条匹配训练：

```text
teacher:
  FP32 teacher and mixed-best single-image target both used for analysis,
  but training main teacher remains FP32.

student:
  same topology as selected mixed policy.

forward:
  int8 layers use backend-QAT exact integer surrogate.
  policy float layers use fp16 surrogate or float32 training with fp16 export check.

loss:
  1.0 * HR supervision
  1.0 * FP32 teacher output distill
  0.05 * function-local feature loss near mixed boundaries
  optional 0.1 * mixed-best target on fixed diagnostic image only for reporting, not main training

best metric:
  teacher_rmse for validation,
  but keep/drop must include relay-first one-image PSNR and speed.
```

重要原则：

```text
不要拿 mixed-best fixed 输出当全训练集 teacher。
mixed-best 是结构选择和单图质量标杆，不是泛化 teacher。
正式 teacher 仍然应该是 FP32 Y model。
```

### Experiment Schedule

| ID | policy | implementation | expected result | keep rule |
|---|---|---|---|---|
| M0 | pure int8 v2 | existing | 27.868175 first-image | baseline |
| M1 | tail-float | existing float-final path or policy builder | 如果 tail 是主瓶颈，应有明显提升 | first-image +0.2 dB or val20 teacher_rmse improves |
| M2 | conv1-tail | needs policy builder + fp16 weights | 验证入口保护 | beat M1 by +0.1 dB |
| M3 | b1main-tail | needs policy builder | 验证 block1 main | quality/speed better than M4 |
| M4 | block5/6 late ESA-tail | needs policy builder | 验证 late attention | mixed-target p99 drops below 20 |
| M5 | block3-6 lite-tail | needs policy builder | 接近 PTQ pure INT 或 mixed-best | first-image >= 28.5 and speed acceptable |
| M6 | mixed-best clone | reference only | quality upper bound | do not deploy if speed stays ~0.1 FPS |

每个实验必须同时记录：

```text
1. DF2K relay-first max1 PSNR-Y
2. DF2K val20 psnr_y / teacher_rmse / teacher_p99_abs
3. one-image vs FP reference: rmse, p99, clean_score
4. one-image vs mixed-best: rmse, p99, exact_rate
5. PTH mixed-backend vs Relay mixed exactness, if PTH mixed forward exists
6. TyAssist / board speed
7. policy layer count and estimated fp16 MAC share
```

### Shell Skeleton For A Mixed Probe

第一版可以先不改训练，只验证结构上限。下面是目标脚本形态：

```bash
#!/bin/bash
set -euo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "${ROOT}"

CHECKPOINT=${CHECKPOINT:-/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_FT_v2/best.pth}
TEACHER=${TEACHER:-/mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth}
POLICY=${POLICY:-refine/mixed_policies/M1_tail_float.json}
TAG=${TAG:-M1_tail_float_v2}
OUT=${OUT:-analysis/structural_mixed/${TAG}}

python export_rlfn_qdq.py \
  --checkpoint "${CHECKPOINT}" \
  --teacher "${TEACHER}" \
  --out-dir "${OUT}/onnx" \
  --height 160 \
  --width 240 \
  --int8-final-conv

python optimize_qdq_to_qlinear.py \
  --input "${OUT}/onnx/rlfn_x4_qat_v2_qdq.onnx" \
  --output "${OUT}/onnx/rlfn_x4_qat_v2_qlinear_extended.onnx" \
  --level extended \
  --report "${OUT}/onnx/rlfn_x4_qat_v2_qlinear_extended.report.json"

python make_relay/qat_mixed_param_parser.py \
  --qdq "${OUT}/onnx/rlfn_x4_qat_v2_qdq.onnx" \
  --qlinear "${OUT}/onnx/rlfn_x4_qat_v2_qlinear_extended.onnx" \
  --scales "${OUT}/onnx/rlfn_x4_qat_v2_quant_scales.json" \
  --out-json "${OUT}/params/conv_params.json" \
  --out-npz "${OUT}/params/conv_params.npz"

python tools/export_qat_fp16_conv_weights.py \
  --checkpoint "${CHECKPOINT}" \
  --teacher "${TEACHER}" \
  --out-npz "${OUT}/params/fp16_conv_weights.npz"

python make_relay/rlfn_x4_build_relay_qat.py \
  --params-json "${OUT}/params/conv_params.json" \
  --params-npz "${OUT}/params/conv_params.npz" \
  --scales "${OUT}/onnx/rlfn_x4_qat_v2_quant_scales.json" \
  --mixed-policy "${POLICY}" \
  --float-weights "${OUT}/params/fp16_conv_weights.npz" \
  --out-dir "${OUT}/relay" \
  --model-name "rlfn_x4_${TAG}" \
  --height 160 \
  --width 240 \
  --skip-input-quant \
  --conv1-uint8-direct-params \
  --leaky-keep-input-scale \
  --write-quantized-json
```

上面脚本里的 `--mixed-policy`、`--float-weights`、`tools/export_qat_fp16_conv_weights.py`
是待实现项。先把它们写进 README，是为了固定工程目标，不让后续实验继续漂回
pure QAT loss tuning。

### Evaluation Skeleton

结构 mixed 的评估必须带速度，否则容易选回 0.1 FPS 的旧方案。

```bash
python tools/eval_relay_first_onnx_df2k.py \
  --onnx analysis/structural_mixed/M1_tail_float_v2/relay/rlfn_x4_M1_tail_float_v2.onnx \
  --hr-dir /mnt/d/molchip_SR/datasets/DF2K_valid_HR \
  --lr-dir /mnt/d/molchip_SR/datasets/DF2K_valid_LR_bicubic/X4 \
  --max-images 20 \
  --crop-size 160 \
  --out-dir analysis/structural_mixed/M1_tail_float_v2/eval_df2k_max20

python tools/compare_single_sr_outputs.py \
  --reference analysis/stage1_nobackend_normfeat_best_epoch10/mixed_best_reference_p09999_conv1_b1main_b3_6_tail/tvm_fixed_out_0.bin \
  --candidate mixed_policy=analysis/structural_mixed/M1_tail_float_v2/one_image/relay_first_sr_y.bin \
  --shape 1,1,640,960 \
  --out-dir analysis/structural_mixed/M1_tail_float_v2/one_image \
  --prefix mixed_policy_vs_mixed_best
```

如果是 TyTVM/netbin 输出，则把 `relay_first_sr_y.bin` 换成 TyAssist fixed output。

### Decision Rules

结构 mixed 的 keep/drop 规则要比 QAT scale tuning 更严格：

```text
M1 tail-float:
  keep if first-image PSNR >= v2 + 0.20 dB or mixed-target p99 <= 22.
  drop if gain < 0.10 dB; tail is then not the main bottleneck.

M2 conv1-tail:
  keep if it beats M1 by >= 0.10 dB with small speed hit.
  drop if conv1 protection does not reduce flat/edge p99.

M3/M4 local block policies:
  keep if mixed-target RMSE and p99 both drop, not just PSNR.
  drop if quality gain requires many high-cost convs and speed approaches M6.

M5 block3-6 lite:
  keep only if it reaches at least PTQ pure INT quality (~28.58 dB first-image)
  with clearly better speed than historical mixed-best.

M6 clone:
  never treat as final unless speed is solved elsewhere.
```

### Likely Outcome

我的预期排序：

```text
M1 tail-float:
  最值得先做。它能快速回答最终层是不是主瓶颈。

M2 conv1-tail:
  如果 M1 有收益但不够，第二个做。conv1 成本相对低。

M4 late ESA-tail:
  比 block3-6 全开更有价值，因为它针对 attention/gate，而不是盲目保护所有 late conv。

M5 block3-6 lite:
  只有 M4 明显有效才扩展。

M6 mixed-best clone:
  用来确认 policy builder 能复现旧质量上限，不作为部署目标。
```

如果 M1/M2/M4 都没有明显收益，说明 mixed-best 的质量主要来自更宽的大范围
`block3-6` mixed，而不是少数可负担边界。那时结论应该直接写清楚：

```text
在当前板端约束下，接近 mixed-best 需要的 mixed island 太大；
pure INT 或 small mixed policy 的质量上限低于 mixed-best。
后续应转向板端算子/性能优化，而不是继续 QAT。
```

### Relation To ScaleTune

ScaleTune 仍然有用，但它的位置要后移：

```text
1. 先用 structural mixed policy 找到质量瓶颈。
2. 对保留 int8 的部分再做 ScaleTune，压缩 mixed island 数量。
3. 对必须 mixed 的层，不要强行 pure int8 QAT。
```

也就是说，ScaleTune 的角色从 “把 pure int8 拉回 mixed-best” 改成：

```text
在结构性 mixed policy 已经保护关键层后，
尽量把剩余 int8 部分调稳，并尝试把少数 mixed 层退回 int8。
```

## Sources

Primary papers and code used for this analysis:

- PAMS: Quantized Super-Resolution via Parameterized Max Scale, ECCV 2020. https://arxiv.org/abs/2011.04212 and official code https://github.com/colorjam/PAMS
- Fully Quantized Image Super-Resolution Networks, ACM MM 2021. https://arxiv.org/abs/2011.14265 and official code https://github.com/billhhh/FQSR
- DAQ: Channel-Wise Distribution-Aware Quantization for Deep Image Super-Resolution Networks, WACV 2022. https://arxiv.org/abs/2012.11230 and official code https://github.com/Cheeun/DAQ-pytorch
- CADyQ: Content-Aware Dynamic Quantization for Image Super-Resolution, ECCV 2022. https://arxiv.org/abs/2207.10345 and official code https://github.com/Cheeun/CADyQ
- Learned Step Size Quantization, ICLR 2020. https://arxiv.org/abs/1902.08153
- Toward Accurate Post-Training Quantization for Image Super Resolution, CVPR 2023. https://openaccess.thecvf.com/content/CVPR2023/papers/Tu_Toward_Accurate_Post-Training_Quantization_for_Image_Super_Resolution_CVPR_2023_paper.pdf
- Overcoming Distribution Mismatch in Quantizing Image Super-Resolution Networks, ECCV 2024. https://arxiv.org/abs/2307.13337 and code placeholder https://github.com/Cheeun/ODM
- Outlier-Aware Post-Training Quantization for Image Super-Resolution, ICCV 2025. https://arxiv.org/abs/2511.00682
- QuantSR+: Pushing the Limit of Quantized Image Super-Resolution Networks, 2026. https://arxiv.org/abs/2605.22351 and official code https://github.com/Efficient-ML/QuantSRv2

Local evidence used:

- `README.md`
- `analysis/qat_relay_first_ft_v2_best_epoch9/README.md`
- `analysis/stage1_nobackend_normfeat_best_epoch10/README.md`
- `analysis/stage1_nobackend_normfeat_best_epoch10/qat_ablation_validation_summary.md`
- `rlfn_qat_model.py`
- `quant_ops.py`
- `train_rlfn_qat_v2.py`
- `make_relay/qat_mixed_param_parser.py`
