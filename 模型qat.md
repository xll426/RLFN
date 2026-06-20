# 模型 QAT 记录

日期：2026-06-20

本文记录当前 `RLFNx4_qat_relay_first_pr1` 目录里的 fixed Relay-QAT 状态、参数更新方式、已验证结果、旧实验可参考但不确定的点，以及 guarded ablation 的结果和下一步判断。

## 当前结论

1. 当前 PR 目录已经包含 fixed-QAT 训练、对比、验证的主要代码和记录。训练/验证集本身没有放进仓库，默认仍从本机 DF2K 路径或已准备好的 `.npy` 数据目录读取。
2. TyAssist pure-int PTQ artifact、mixed PTQ artifact、FP32 Y teacher checkpoint 已放到本目录，另一台机器 pull 下来后不再需要依赖旧的兄弟仓库才能启动脚本。
3. `fixed_qat/` 这条新路径的机械闭环已经验证：TyAssist PTQ artifact 初始 replay exact，训练后 PyTorch fixed replay 到 exported Relay custom-op ONNX 也 exact。
4. QAT 质量没有拉回来。`ablation_cuda100_full_teacher_dirty_guarded` 已完成 100 个 CUDA optimizer step；修正 `VAL_MAX_SAMPLES` 计数 bug 后，真实 10-sample val 比 pure initial 略差，fixed-ref 单图也比 pure PTQ 略差。
5. 不建议继续这条 recipe 跑完整 epoch。下一步应该换 objective 或结构方向，而不是给当前 teacher/dirty-loss 配方继续加训练时间。

## 目录内容

关键代码：

```text
fixed_qat/model.py                    fixed Relay/TyAssist 语义的 PyTorch 可训练图
fixed_qat/train.py                    QAT 训练入口
fixed_qat/loss.py                     HR/teacher/dirty regularization loss
fixed_qat/fp_teacher.py               本仓库内置 FP32 Y teacher 定义和 checkpoint loader
fixed_qat/evaluate_npy_pairs.py       prepared npy 验证集评估
fixed_qat/evaluate_fixed_refs.py      artifact input 上 pure/mixed/float reference 对比
tools/prepare_fixed_qat_npy_pairs.py  从 DF2K HR/LR 生成 Y-domain npy pair
tools/train_fixed_qat_df2k.sh         一键训练、验证、fixed-ref 对比脚本
```

已本地化的复现依赖：

```text
checkpoints/RLFN_X4_STD_Y_best.pth
ptq_artifact_replay_handoff/artifacts/pure_int_percentile_0p9999/
ptq_artifact_replay_handoff/artifacts/mixed_p09999_conv1_b1main_b3_6_tail/
analysis/fixed_qat_df2k_train/runs/quick50_acc4_charb/
analysis/fixed_qat_df2k_train/runs/smoke_cpu1_lastconv_teacher_dirty/
analysis/fixed_qat_df2k_train/runs/smoke_cuda1_full_teacher_dirty/
```

外部数据仍需提供：

```text
train HR: /mnt/d/molchip_SR/datasets/DF2K_train_HR
train LR: /mnt/d/molchip_SR/datasets/DF2K_train_LR_bicubic/X4
valid HR: /mnt/d/molchip_SR/datasets/DF2K_valid_HR
valid LR: /mnt/d/molchip_SR/datasets/DF2K_valid_LR_bicubic/X4
prepared npy: /mnt/d/molchip_SR/experiments/RLFN_X4_FIXED_QAT_DF2K/data_160x240
```

换机器后如果路径不同，设置 `TRAIN_HR_DIR`、`TRAIN_LR_DIR`、`VAL_HR_DIR`、`VAL_LR_DIR` 或 `DATA_ROOT` 即可。

## QAT 参数怎么更新

当前正式策略是 `QUANT_POLICY=scale_aware`，核心类是 `fixed_qat/model.py` 的 `TrainableRelayFixedQAT`。

初始化来源：

```text
quantized.onnx
quantized.json
scale_record.json
```

每个 coupled conv group 包含：

```text
int8 weight initializer
int32 bias initializer
input activation scale
per-channel weight scale
output activation scale
requant multiplier
requant shift
```

训练时真正可学习的量：

```text
master FP conv weight
per-channel log weight scale
FP bias
```

forward 时实时派生：

```text
master FP weight / weight_scale -> round/clip -> int8 weight code
FP bias / (input_scale * weight_scale) -> round -> int32 bias
input_scale * weight_scale / output_scale -> requant multiplier/shift
```

也就是说，训练没有把 int8 weight、bias_int32、multiplier、shift 当成彼此独立的参数乱调，而是用一个 coupled relation 保持 TyAssist/Relay fixed 语义一致。导出时也按同一关系重新写回：

```text
quantized.onnx initializers
quantized.json TVM b64 constants
scale_record.json metadata
```

activation scale 当前默认不训练、不 refresh。只有显式跑 activation observer/refresh 时才会改 activation scale，并同步更新 conv/add/attention 相关常量。

当前 loss：

```text
HR reconstruction: Charbonnier + 0.02 * MSE
teacher distill: 0.10 * Charbonnier(pred, FP32 teacher)
dirty regularization:
  flat_weight = 0.02
  p99_weight = 0.005
  hf_weight = 0.005
```

默认 optimizer：

```text
Adam, LR=1e-6, BATCH_SIZE=1, ACCUM_STEPS=2
```

## CPU 被 kill 的原因

`smoke_cpu1_teacher_dirty` 在 CPU 上第一步训练被 kill，exit 137。这个不是“4 个 step 才算一个 batch，所以把 4 个图都留住撑爆”的问题。

原因更直接：完整 fixed Relay 图输入是 `1x1x160x240`，输出是 `1x1x640x960`，中间还包含 57 个 coupled conv group、13 个 add group、ESA attention、resize/depth_to_space 等节点。CPU autograd 要保存大量中间 tensor，单个 micro-batch 的反传内存就很重。

当前 `train.py` 是每个 micro-batch 立刻 `loss.backward()`，再按 `ACCUM_STEPS` 做 optimizer step；正常不会保留 4 个完整 forward graph。`ACCUM_STEPS=4` 主要影响一次参数更新累积多少梯度，不是这个 exit 137 的根因。

## 只训最后 N 个 coupled conv group 是否合理

合理，但只适合 smoke/debug，不适合作为正式 QAT 质量结论。

`TRAIN_LAST_CONV_GROUPS=1` 的作用：

```text
只开放最后 1 个 coupled conv group 的 weight / weight_scale / bias
冻结其它 fixed Relay 图参数
降低 CPU autograd 内存
验证 forward/backward、loss、optimizer、checkpoint、export 是否通
```

已验证结果：

```text
smoke_cpu1_lastconv_teacher_dirty
trainable_params = 9248 / 595808
first backward finite/nonzero gradients = 9248 / 9248
trained PyTorch fixed replay vs exported Relay custom-op ONNX:
  exact=True, mismatch=0/614400, rmse=0
```

所以它解决的是“脚本能不能跑、梯度有没有、导出是否一致”。它不能证明 full QAT 能改善画质，因为绝大多数参数被冻结了。

正式质量实验必须用：

```bash
DEVICE=cuda TRAIN_LAST_CONV_GROUPS=0 bash tools/train_fixed_qat_df2k.sh
```

## CUDA 可用但之前不可见的原因

本机 `conda activate base` 的 CUDA Torch 是可用的。沙箱内运行命令时，GPU 设备一开始被执行环境隔离，所以 `torch.cuda.is_available()` 返回 false，`nvidia-smi` 也不可见。

在沙箱外确认后：

```text
RTX 3090 可见
torch 2.6.0+cu118
torch.cuda.is_available() == True
```

并且已跑过 full-scope CUDA smoke：

```bash
TAG=smoke_cuda1_full_teacher_dirty \
DEVICE=cuda TRAIN_LAST_CONV_GROUPS=0 \
MAX_STEPS=1 ACCUM_STEPS=1 VAL_MAX_SAMPLES=1 \
RUN_FIXED_REF_EVAL=0 RUN_EXPORT=0 \
bash tools/train_fixed_qat_df2k.sh
```

结果：

```text
trainable_params = 595808 / 595808
trainable_tensors = 171 / 171
first backward finite gradients = 595808
first backward nonzero gradients = 595184

initial teacher_rmse = 2.912422
after 1 step teacher_rmse = 2.901657

trained PyTorch fixed replay vs exported Relay custom-op ONNX:
  exact=True, mismatch=0/614400, max_abs=0, rmse=0
```

这证明 CUDA full-scope 训练链路能跑通。

## 已完成验证

### initial fixed replay

当前 refactored fixed-QAT no-refresh 初始闭环：

```text
PyTorch fixed replay vs TyAssist tvm_fixed_out_0.npy:
  exact=True, mismatch=0/614400, max_abs=0, rmse=0

exported Relay custom-op ONNX replay vs TyAssist tvm_fixed_out_0.npy:
  exact=True, mismatch=0/614400, max_abs=0, rmse=0
```

这点比旧实验更关键，因为它说明当前新路径的起点已经和 TyAssist pure-int PTQ fixed output 对齐。

本仓库内路径也已单独检查：

```bash
python fixed_qat/inference_pytorchquant.py \
  --artifact-dir ptq_artifact_replay_handoff/artifacts/pure_int_percentile_0p9999 \
  --out-dir /tmp/rlfn_pr1_local_artifact_replay
```

结果：

```text
exact=True, mismatch=0/614400, max_abs=0, rmse=0
```

本仓库内 FP32 Y teacher checkpoint 也已加载并参与 1 个 val crop 评估：

```bash
python fixed_qat/evaluate_npy_pairs.py \
  --artifact-dir ptq_artifact_replay_handoff/artifacts/pure_int_percentile_0p9999 \
  --input-dir /mnt/d/molchip_SR/experiments/RLFN_X4_FIXED_QAT_DF2K/data_160x240/val_crop/input \
  --target-dir /mnt/d/molchip_SR/experiments/RLFN_X4_FIXED_QAT_DF2K/data_160x240/val_crop/target \
  --out-json /tmp/rlfn_pr1_local_teacher_eval.json \
  --batch-size 1 \
  --max-samples 1 \
  --device cpu \
  --quant-policy scale_aware \
  --teacher-checkpoint checkpoints/RLFN_X4_STD_Y_best.pth
```

结果和历史 1-crop initial 指标对齐：

```text
psnr_y = 31.6092165
rmse = 6.7000702
teacher_rmse = 2.9126312
```

### quick50_acc4_charb

设置：

```text
MAX_STEPS=50
BATCH_SIZE=1
ACCUM_STEPS=4
LOSS=charbonnier
MSE_WEIGHT=0.02
VAL_MAX_SAMPLES=10
RUN_EXPORT=0
```

10 个固定 Y-domain val crop：

| metric | initial | quick50 |
|---|---:|---:|
| psnr_y | 31.609217 | 31.632084 |
| rmse | 6.700070 | 6.682454 |
| mae | 4.387388 | 4.376195 |
| uint8_exact_rate | 0.096292 | 0.096118 |
| uint8_within1_rate | 0.279548 | 0.280249 |

artifact input 对 pure/mixed PTQ reference：

| comparison | rmse | p99_abs | conclusion |
|---|---:|---:|---|
| pure PTQ vs QAT quick50 | 2.036608 | 6 | 从 pure 初始点移动了 |
| mixed PTQ vs QAT quick50 | 2.695909 | 9 | 没有比 initial/pure 更接近 mixed |
| pure PTQ vs mixed PTQ | 2.678527 | 9 | mixed target 距离基线 |

clean/dirty：

| candidate | clean_score | dirty_loss | rmse | decision |
|---|---:|---:|---:|---|
| mixed PTQ | 90.82 | 0.3852 | 0.8524 | clean |
| pure PTQ / initial QAT | 63.18 | 1.8366 | 2.6306 | dirty |
| QAT quick50 | 63.06 | 1.8442 | 2.6501 | dirty, 略差 |

判断：quick50 证明可训练，但不证明这条 objective 能把 fixed output 往 clean/mixed 拉回来。

### smoke_cuda1_full_teacher_dirty

设置：

```text
MAX_STEPS=1
ACCUM_STEPS=1
VAL_MAX_SAMPLES=1
DISTILL_WEIGHT=0.10
FLAT_WEIGHT=0.02
P99_WEIGHT=0.005
HF_WEIGHT=0.005
TRAIN_LAST_CONV_GROUPS=0
```

1 个 val crop：

| metric | initial | after 1 step |
|---|---:|---:|
| psnr_y | 31.609217 | 31.621221 |
| rmse | 6.700070 | 6.690816 |
| mae | 4.387388 | 4.378288 |
| teacher_rmse | 2.912422 | 2.901657 |
| teacher_p99_abs | 8.606644 | 8.611717 |
| teacher_l1/mae | 2.199478 | 2.188289 |

判断：full-scope CUDA 训练机械上通过，1-step 指标方向不坏，但样本太少，不能据此跑完整 epoch。

## 旧实验怎么参考

旧目录：

```text
/mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_relay_first
```

旧实验有价值，但只能作为方向参考，不能作为当前新路径的硬证据。关键不确定性是：旧实验里自建的 relay/replay 并没有完全证明和原版 TyAssist PTQ relay 对齐。用户也指出这一点，所以旧实验不能直接用来判断“QAT 一定不行”或“某个 loss 一定有效”。

旧实验可参考结论：

1. `qat_relay_first_ft_v2_best_epoch9` 是旧主线里相对最好的 QAT，PTH backend-QAT vs relay-first exact，但单图 PSNR 仍低于 pure INT PTQ。
2. `stage1_nobackend_normfeat` 没有带来质量提升，说明简单去掉 backend loss 加 normalized feature imitation 不够。
3. `scaletune_b0_quick` 有很小正信号，但幅度太小，不能证明 scale-only 是主方向。
4. `scaletune_qat_10e` 明确变差，说明 naive staged scale tune 不值得继续盲跑。
5. 旧结果共同指向：问题主要不是 export exactness，而是训练 objective/目标不够把 fixed output 往 clean/mixed 方向拉。

和旧实验相比，当前新 PR 的优势是：

```text
当前 fixed_qat 初始点已经和 TyAssist pure PTQ tvm_fixed_out_0.npy exact 对齐。
```

所以当前新路径的可信度更高，但质量仍要重新用当前脚本验证。

## 现在 QAT 能不能拉回来

谨慎判断：有机械可行性，但当前 teacher/dirty-loss recipe 没有把质量拉回来。

支持继续短测的证据：

```text
initial TyAssist pure PTQ replay exact
CUDA full-scope backward 全参数梯度有效
训练后 PyTorch fixed replay vs exported Relay exact
1-step teacher_rmse/HR rmse 方向略好
```

反对直接长跑的证据：

```text
quick50 没有改善 clean/dirty
quick50 没有朝 mixed PTQ reference 靠近
旧实验多次说明普通 loss tweak 容易 exact 但质量差
旧 relay 对齐本身有不确定性，不能靠旧结论赌完整 epoch
```

因此当前判断是：

```text
已经跑完 100 optimizer steps 的 guarded CUDA ablation。
结果未过继续标准，不值得把当前 recipe 延长到 4 小时完整 epoch。
```

## ablation_cuda100_full_teacher_dirty_guarded 结果

实验名：

```text
ablation_cuda100_full_teacher_dirty_guarded
```

目的：

```text
验证 full-scope scale-aware coupled conv QAT 在当前 TyAssist-aligned fixed_qat 路径上，
是否同时改善 HR validation、teacher drift、fixed-ref clean/dirty，并且不破坏 Relay export exactness。
```

已执行命令：

```bash
TAG=ablation_cuda100_full_teacher_dirty_guarded \
DEVICE=cuda \
TRAIN_LAST_CONV_GROUPS=0 \
MAX_STEPS=100 \
CHECKPOINT_EVERY=25 \
LOG_EVERY=10 \
BATCH_SIZE=1 \
ACCUM_STEPS=2 \
VAL_MAX_SAMPLES=10 \
RUN_FIXED_REF_EVAL=1 \
RUN_EXPORT=0 \
bash tools/train_fixed_qat_df2k.sh
```

训练结果：

```text
optimizer_steps = 100
micro_steps = 200
trainable_params = 595808 / 595808
first_backward finite/nonzero gradients = 595808 / 595520
checkpoint = analysis/fixed_qat_df2k_train/runs/ablation_cuda100_full_teacher_dirty_guarded/train/checkpoint.pth
```

重要修正：`fixed_qat/evaluate_npy_pairs.py` 原来把 `--max-samples` 和像素数
`num_values` 比较，所以旧的 `VAL_MAX_SAMPLES=10` 报告只评了 1 张图。现在已改为
单独记录 `num_samples`，并重跑了真实 10-sample validation。

真实 10-sample val：

| candidate | policy | samples | psnr_y | rmse | mae | teacher_rmse | teacher_p99 | teacher_mae | exact | within1 | conclusion |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| pure PTQ initial | scale_aware | 10 | 25.462702 | 13.595810 | 7.902349 | 3.281398 | 10.428711 | 2.397169 | 8.1140% | 22.8148% | baseline |
| QAT 100-step | scale_aware | 10 | 25.461126 | 13.598277 | 7.904563 | 3.289009 | 10.462280 | 2.402854 | 8.1084% | 22.7839% | worse |
| mixed PTQ | frozen replay | 10 | 25.701484 | 13.227141 | 7.301786 | 1.005538 | 3.463380 | 0.631972 | 12.1172% | 30.7465% | external reference best |

mixed PTQ 说明：

```text
mixed artifact 不能用 scale_aware QAT parser 跑，因为它不是 pure-int 全 conv pattern：
ValueError: unexpected conv quant pattern at ONNX node 2

但 mixed 可以用 --quant-policy frozen 跑固定 PTQ replay，作为外部质量参照。
```

fixed-ref 单图：

| candidate | decision | clean_score | dirty_loss | psnr | rmse | p99 | flat_std |
|---|---|---:|---:|---:|---:|---:|---:|
| mixed PTQ | clean | 90.819 | 0.3852 | 49.518 | 0.8524 | 3 | 0.5725 |
| pure PTQ | dirty | 63.183 | 1.8366 | 39.730 | 2.6306 | 9 | 1.8283 |
| QAT 100-step | dirty | 63.038 | 1.8457 | 39.679 | 2.6461 | 9 | 1.8291 |

原继续标准：

```text
10-crop psnr_y 相比 initial 至少 +0.02 dB
teacher_rmse 相比 initial 下降至少 0.02
clean/dirty 中 dirty_loss 不能比 pure/initial 更差
mixed reference rmse 必须低于 initial/pure vs mixed 的 2.678527
export exactness 必须保持 mismatch=0, rmse=0
```

结论：

```text
QAT100 psnr_y 低于 pure initial: 25.461126 vs 25.462702
QAT100 teacher_rmse 高于 pure initial: 3.289009 vs 3.281398
QAT100 dirty_loss 高于 pure PTQ: 1.8457 vs 1.8366
QAT100 没有朝 mixed 走：mixed->qat rmse=2.695320，高于 mixed->pure rmse=2.678527
```

这个 ablation 判定为 `worse/drop`。下一步不应该继续加 epoch，而应该换 objective：

```text
显式加入 mixed/float diagnostic target
或把 clean/dirty 指标直接做成训练/选择目标
或回到结构层面做 INT8-friendly adapter/tail/ESA 改造
```

## 复现流程

环境检查：

```bash
conda activate base
python -c "import torch; print(torch.__version__, torch.cuda.is_available())"
nvidia-smi
```

静态校验：

```bash
python -m py_compile fixed_qat/*.py relay_fixed_qat.py tools/prepare_fixed_qat_npy_pairs.py
bash -n tools/train_fixed_qat_df2k.sh
```

准备数据：

```bash
PREPARE_DATA=1 TRAIN_MAX_IMAGES=800 TRAIN_SAMPLES_PER_IMAGE=16 VAL_MAX_IMAGES=100 \
bash tools/train_fixed_qat_df2k.sh
```

CPU 只做 smoke：

```bash
TAG=smoke_cpu_lastconv \
DEVICE=cpu \
MAX_STEPS=1 ACCUM_STEPS=1 VAL_MAX_SAMPLES=1 \
RUN_FIXED_REF_EVAL=0 RUN_EXPORT=0 \
bash tools/train_fixed_qat_df2k.sh
```

CUDA full-scope smoke：

```bash
TAG=smoke_cuda_full \
DEVICE=cuda TRAIN_LAST_CONV_GROUPS=0 \
MAX_STEPS=1 ACCUM_STEPS=1 VAL_MAX_SAMPLES=1 \
RUN_FIXED_REF_EVAL=0 RUN_EXPORT=0 \
bash tools/train_fixed_qat_df2k.sh
```

当前 `ablation_cuda100_full_teacher_dirty_guarded` 已判定 `worse/drop`。后续新 probe
可以复用同样的 checkpoint-every/val/fixed-ref 记录方式，但不要继续同一 recipe。

## 当前状态标签

```text
mechanical_fixed_qat_loop: pass
cpu_full_training: blocked by memory, use last-conv smoke only
cuda_full_scope_smoke: pass
quality_ablation: not proven
next_action: run guarded CUDA 50-100 step probe, not full 4h epoch
```
