# 模型 QAT 当前记录

日期：2026-06-20

本文只记录当前目录 `RLFNx4_qat_relay_first_pr1` 的 fixed-QAT 状态。旧
relay-first/QAT 实验没有证明和原版 TyAssist PTQ fixed Relay 输出对齐，不作为当前
判断依据。

## 当前结论

当前代码和 artifact 已经能复现 fixed-QAT 机械闭环：

```text
TyAssist pure-int PTQ artifact
-> PyTorch fixed-QAT replay / training
-> exported Relay custom-op ONNX replay
```

但当前 QAT recipe 没有把质量拉回来：

```text
ablation_cuda100_full_teacher_dirty_guarded = worse / drop
```

不要继续这条 teacher/dirty-loss recipe 跑完整 epoch。下一步必须换 objective 或模型结构。

## 当前可信证据

### Pure PTQ 初始 replay

本仓库内 pure artifact：

```text
ptq_artifact_replay_handoff/artifacts/pure_int_percentile_0p9999/
```

PyTorch fixed replay 对 TyAssist `tvm_fixed_out_0.npy`：

```text
exact=True
mismatch=0/614400
max_abs=0
rmse=0
```

这是当前 fixed-QAT 路径的可信起点。

### CUDA full-scope smoke

`smoke_cuda1_full_teacher_dirty` 已验证：

```text
TRAIN_LAST_CONV_GROUPS=0
trainable_params = 595808 / 595808
first backward finite gradients = 595808
first backward nonzero gradients = 595184
trained PyTorch fixed replay vs exported Relay custom-op ONNX:
  exact=True, mismatch=0/614400, rmse=0
```

这说明 full-scope 训练和导出机制可跑通。

### Guarded 100-step QAT

实验：

```text
analysis/fixed_qat_df2k_train/runs/ablation_cuda100_full_teacher_dirty_guarded/
```

命令：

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

训练摘要：

```text
optimizer_steps = 100
micro_steps = 200
trainable_params = 595808 / 595808
first_backward finite/nonzero gradients = 595808 / 595520
checkpoint = analysis/fixed_qat_df2k_train/runs/ablation_cuda100_full_teacher_dirty_guarded/train/checkpoint.pth
```

## 10-Sample Val 结果

`fixed_qat/evaluate_npy_pairs.py` 已修正 `--max-samples` 计数：现在按样本数
统计，并输出 `num_samples`。旧 `num_values=614400` 的结果只代表一张 640x960
输出图，不代表 10 张验证样本。

修正后的 10-sample val：

| candidate | policy | samples | psnr_y | rmse | mae | teacher_rmse | teacher_p99 | teacher_mae | exact | within1 | conclusion |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| pure PTQ initial | scale_aware | 10 | 25.462702 | 13.595810 | 7.902349 | 3.281398 | 10.428711 | 2.397169 | 8.1140% | 22.8148% | baseline |
| QAT 100-step | scale_aware | 10 | 25.461126 | 13.598277 | 7.904563 | 3.289009 | 10.462280 | 2.402854 | 8.1084% | 22.7839% | worse |
| mixed PTQ | frozen replay | 10 | 25.701484 | 13.227141 | 7.301786 | 1.005538 | 3.463380 | 0.631972 | 12.1172% | 30.7465% | external PTQ reference |

QAT100 相比 pure initial：

```text
psnr_y        -0.001576 dB
rmse          +0.002467
mae           +0.002215
teacher_rmse  +0.007611
teacher_p99   +0.033569
teacher_mae   +0.005684
```

结论：没有改善，判定 `worse/drop`。

## Fixed-Reference 单图结果

单图输入来自 artifact：

```text
ptq_artifact_replay_handoff/artifacts/pure_int_percentile_0p9999/0_input_uint8_1x1x160x240.npy
```

输出和报告：

```text
analysis/fixed_qat_df2k_train/runs/ablation_cuda100_full_teacher_dirty_guarded/fixed_ref_eval/
```

Clean/dirty vs fixed-float:

| candidate | decision | clean_score | dirty_loss | psnr | rmse | p99 | flat_std |
|---|---|---:|---:|---:|---:|---:|---:|
| mixed PTQ | clean | 90.819 | 0.3852 | 49.518 | 0.8524 | 3 | 0.5725 |
| pure PTQ | dirty | 63.183 | 1.8366 | 39.730 | 2.6306 | 9 | 1.8283 |
| QAT 100-step | dirty | 63.038 | 1.8457 | 39.679 | 2.6461 | 9 | 1.8291 |

Pair distance:

| reference | candidate | rmse | mae | p99 | max | exact_rate |
|---|---|---:|---:|---:|---:|---:|
| pure PTQ | QAT 100-step | 2.084324 | 1.345422 | 7 | 31 | 48.4886% |
| mixed PTQ | QAT 100-step | 2.695320 | 1.845091 | 9 | 69 | 19.6680% |
| mixed PTQ | pure PTQ | 2.678527 | 1.839028 | 9 | 67 | 19.6613% |

QAT100 没有朝 mixed PTQ 靠近：

```text
mixed -> QAT100 rmse = 2.695320
mixed -> pure   rmse = 2.678527
```

## Mixed PTQ 注意事项

Mixed artifact 不是 pure-int 全 conv 的同一 `scale_aware` QAT pattern。用
`scale_aware` parser 会失败：

```text
ValueError: unexpected conv quant pattern at ONNX node 2
```

Mixed PTQ 可以作为外部质量参照，用 frozen replay 跑：

```bash
python fixed_qat/evaluate_npy_pairs.py \
  --artifact-dir ptq_artifact_replay_handoff/artifacts/mixed_p09999_conv1_b1main_b3_6_tail \
  --quant-policy frozen \
  --max-samples 10 \
  ...
```

## QAT 参数更新方式

当前 QAT policy：

```text
QUANT_POLICY=scale_aware
```

每个 coupled conv group 训练：

```text
master FP conv weight
per-channel log weight scale
FP bias
```

forward/export 派生：

```text
master FP weight / weight_scale -> round/clip -> int8 weight code
FP bias / (input_scale * weight_scale) -> round -> int32 bias
input_scale * weight_scale / output_scale -> requant multiplier / shift
```

因此 int8 weight、bias_int32、multiplier、shift 不是独立乱调，而是保持
TyAssist fixed Relay 语义的 coupled relation。

Activation scale 默认不训练、不 refresh。

当前 loss recipe：

```text
HR reconstruction: Charbonnier + 0.02 * MSE
teacher distill: 0.10 * Charbonnier(pred, FP32 teacher)
dirty regularization:
  flat_weight = 0.02
  p99_weight = 0.005
  hf_weight = 0.005
```

这个 recipe 已判定变差。

## CPU/CUDA 结论

CPU full training step 被 kill 不是因为 `ACCUM_STEPS=4` 保留了 4 个完整图。
代码每个 micro-batch 都会立即 `backward()`。主要原因是完整 fixed Relay 图在
CPU autograd 下中间 tensor 很多，内存压力大。

`TRAIN_LAST_CONV_GROUPS=1` 只适合 CPU smoke/debug：

```text
trainable_params = 9248 / 595808
```

正式质量实验必须用 CUDA 和 full scope：

```bash
DEVICE=cuda TRAIN_LAST_CONV_GROUPS=0 bash tools/train_fixed_qat_df2k.sh
```

## 复现命令

静态检查：

```bash
python -m py_compile fixed_qat/*.py relay_fixed_qat.py tools/prepare_fixed_qat_npy_pairs.py
bash -n tools/train_fixed_qat_df2k.sh
```

Pure PTQ exact replay：

```bash
python fixed_qat/inference_pytorchquant.py \
  --artifact-dir ptq_artifact_replay_handoff/artifacts/pure_int_percentile_0p9999 \
  --out-dir outputs/pure_initial_replay
```

Corrected 10-sample val：

```bash
python fixed_qat/evaluate_npy_pairs.py \
  --artifact-dir ptq_artifact_replay_handoff/artifacts/pure_int_percentile_0p9999 \
  --input-dir /mnt/d/molchip_SR/experiments/RLFN_X4_FIXED_QAT_DF2K/data_160x240/val_crop/input \
  --target-dir /mnt/d/molchip_SR/experiments/RLFN_X4_FIXED_QAT_DF2K/data_160x240/val_crop/target \
  --max-samples 10 \
  --device cuda \
  --quant-policy scale_aware \
  --teacher-checkpoint checkpoints/RLFN_X4_STD_Y_best.pth \
  --out-json outputs/val_initial_10samples.json
```

Fixed-reference one-image diagnostic：

```bash
python fixed_qat/evaluate_fixed_refs.py \
  --artifact-dir ptq_artifact_replay_handoff/artifacts/pure_int_percentile_0p9999 \
  --mixed-artifact-dir ptq_artifact_replay_handoff/artifacts/mixed_p09999_conv1_b1main_b3_6_tail \
  --checkpoint analysis/fixed_qat_df2k_train/runs/ablation_cuda100_full_teacher_dirty_guarded/train/checkpoint.pth \
  --out-dir outputs/fixed_ref_eval \
  --device cuda \
  --quant-policy scale_aware
```

## 下一步

不要继续当前 teacher/dirty-loss recipe。下一步应改方向：

```text
1. 直接把 mixed/fixed-float diagnostic target 纳入 objective 或选择标准；
2. 或做 INT8-friendly 结构改造，而不是继续加 epoch；
3. 每次新 ablation 必须先跑 50-100 step guarded probe，再决定是否长训。
```
