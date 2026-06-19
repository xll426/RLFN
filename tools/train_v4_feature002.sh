#!/bin/bash
set -euo pipefail

cd /mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_relay_first

# v4-small-feature:
# Keep the v2 backend-aware FT recipe, but reduce feature imitation from 0.1 to
# 0.02. v3 with feature loss disabled regressed badly, so this run keeps the
# feature constraint while preventing its unnormalized MSE from dominating.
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
