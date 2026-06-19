#!/bin/bash
set -euo pipefail

cd /mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_relay_first

# Stage 1:
# Keep backend-QAT forward so the student is trained in the deployable quantized
# path, but do not imitate the static old backend reference. Supervise with HR,
# FP32 teacher output, and RMS-normalized feature imitation to preserve SR
# quality without letting high-energy feature maps dominate the total loss.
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
