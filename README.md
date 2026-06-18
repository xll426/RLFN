# RLFN x4 Relay-first QAT

这个目录是新的干净 QAT 工作区，目标是把 PyTorch QAT、relay-first ONNX
golden、Relay/backend 构建和评估指标放在一条固定流程里。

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
/mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth
```

这个权重来自 `rlfn_x4_standard` 的 x4 Y 模型训练结果。原始 RGB 预训练权重
仍在：

```text
/mnt/d/molchip_SR/repos/RLFN/model_zoo/rlfn_s_x4.pth
```

## 当前 Golden

部署数值先以 relay-first ONNX 为 golden：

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

default QAT PyTorch rounded uint8 vs relay-first ONNX:
  rmse=5.9276052
  mismatch=65.241699%

--backend-qat PyTorch rounded uint8 vs relay-first ONNX:
  rmse=0.070837162
  p99=0
  max=5
  mismatch=0.077148%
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

## Evaluate 指标

训练 validate 除了 `Y_PSNR` 和 `teacher_l1`，还接入了：

```text
tools/evaluate_quant.py
```

这就是旧目录里的：

```text
/mnt/d/molchip_SR/repos/RLFN/RLFNx4_yint_nox255/tools/evaluate_quant.py
```

核心指标是同一个综合评价的两种表达：

```text
dirty_loss         越低越好，用于排序和定位脏点。
quant_clean_score 越高越好，0..100 综合评分，便于读数。
```

`evaluate_quant.py` 内部定义是：

```text
quant_clean_score = 100 * exp(-0.25 * dirty_loss)
```

所以它们排序单调一致，不是两个互相独立的目标。训练选 best 时，
如果想沿用“综合评分”这个说法，用 `*_clean_score`；如果想和旧实验表格的
dirty 排序一致，用 `*_dirty_loss`。

每次 validation 会写入 `train_log.csv`：

```text
hr_dirty_loss
hr_clean_score
hr_eval_psnr_db
hr_rmse
hr_p99_abs
hr_bad_abs_gt2_rate
hr_flat_std
hr_flat_bad_gt1_rate
hr_hfen_norm
hr_patch_rmse_p95
hr_global_ssim
teacher_dirty_loss
teacher_clean_score
teacher_eval_psnr_db
teacher_rmse
teacher_p99_abs
teacher_bad_abs_gt2_rate
teacher_flat_std
teacher_flat_bad_gt1_rate
teacher_hfen_norm
teacher_patch_rmse_p95
teacher_global_ssim
teacher_uint8_exact_rate
```

含义：

```text
hr_*      : QAT output vs HR，用于看最终 SR 质量。
teacher_* : QAT output vs FP32 teacher，用于看量化/后端语义退化。
```

`best.pth` 的选择指标可配置：

```text
--best-metric psnr_y                   # 默认，越高越好
--best-metric hr_clean_score           # QAT vs HR 的 evaluate_quant 综合评分，越高越好
--best-metric hr_dirty_loss            # QAT vs HR 的综合 dirty loss，越低越好
--best-metric teacher_clean_score      # QAT vs FP32 teacher 的综合评分，越高越好
--best-metric teacher_dirty_loss       # QAT vs FP32 teacher 的综合 dirty loss，越低越好
--best-metric teacher_l1               # FP32 teacher imitation L1，越低越好
--best-metric teacher_uint8_exact_rate # 越高越好
```

推荐：

```text
正式 QAT 优先用 --best-metric teacher_clean_score
看最终 HR 质量时可对照 --best-metric hr_clean_score 或 psnr_y
需要和旧实验表格按 dirty 排序对齐时用 teacher_dirty_loss / hr_dirty_loss
```

独立评估：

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
  --best-metric teacher_clean_score
```

参数说明：

| 参数 | 当前建议 | 说明 |
|---|---|---|
| `--teacher` | `RLFN_X4_STD_Y/best.pth` | FP32 Y 域 teacher，用来做输出 imitation 和 feature imitation。 |
| `--init` | `RLFN_X4_STD_Y/best.pth` | 正式从之前训练好的 x4 Y 域 FP32 权重初始化，不从 RGB 原始权重重新开始。 |
| `--task-loss-weight` | `1.0` | HR supervision，防止只贴 teacher 而偏离真实 HR。 |
| `--distill-loss-weight` | `1.0` | 让 QAT 输出贴近 FP32 teacher，稳定 SR 纹理和亮度。 |
| `--feature-loss-weight` | `0.1` | 中间 feature imitation，只作为约束，不压过像素 loss。 |
| `--feature-loss-names` | `conv_1,block_1,block_3,block_4,block_5,block_6,conv_2,pre_upsampler` | 来自旧系统实验结论：对齐 early source、block1、block3-6 propagation 和 tail input；不默认全层对齐。 |
| `--backend-distill-weight` | `0.25` | 让 PyTorch backend-QAT forward 贴近 relay-first/backend uint8 target。正式从 FP32 起训先用较小权重，避免一开始被硬后端目标拉坏。 |
| `--backend-qat` | 开启 | 使用 uint8-direct input、M/S conv、Q11 leaky、Relay add、ESA int/fp16 island、uint8 tail 语义。 |
| `--best-metric` | `teacher_clean_score` | 使用 `evaluate_quant.py` 的综合评分选 best；越高越好，直接反映 QAT 相对 FP32 teacher 的量化退化。 |

如果要从已有 QAT checkpoint 继续：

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
  --best-metric teacher_clean_score
```

继续训练时 `--backend-distill-weight` 可以提高到 `1.0`，因为已有 QAT
checkpoint 通常已经接近 relay-first/backend 语义，重点是继续压
PyTorch backend-QAT 与 relay-first ONNX 的细小残差。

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
  --best-metric teacher_clean_score
```

## Export 和 Relay

导出 QDQ ONNX：

```bash
python export_rlfn_qdq.py \
  --checkpoint /mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST/best.pth \
  --teacher /mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth \
  --out-dir onnx \
  --output-uint8
```

解析 QDQ 参数给 Relay/backend：

```bash
python make_relay/qat_mixed_param_parser.py \
  --qdq onnx/rlfn_x4_qat_v2_qdq.onnx \
  --scales onnx/rlfn_x4_qat_v2_quant_scales.json \
  --out-json make_relay/out_qat_params/conv_params.json \
  --out-npz make_relay/out_qat_params/conv_params.npz
```

生成/验证 relay-first ONNX reference：

```bash
python make_relay/backend_spec_replay.py \
  --params-json make_relay/out_qat_params/conv_params.json \
  --params-npz make_relay/out_qat_params/conv_params.npz \
  --scales onnx/rlfn_x4_qat_v2_quant_scales.json \
  --out-dir analysis/backend_relay_first \
  --onnx-debug-outputs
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
