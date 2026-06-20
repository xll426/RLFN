#!/bin/bash
set -euo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "${ROOT}"

PYTHON=${PYTHON:-python}
if [[ -z "${DEVICE:-}" ]]; then
  DEVICE=$("${PYTHON}" -c 'import torch; print("cuda" if torch.cuda.is_available() else "cpu")')
fi

# Same image data used by the previous FP/QAT training pipeline. These are used
# only when PREPARE_DATA=1 or the prepared Y-domain npy folders are missing.
TRAIN_HR_DIR=${TRAIN_HR_DIR:-/mnt/d/molchip_SR/datasets/DF2K_train_HR}
TRAIN_LR_DIR=${TRAIN_LR_DIR:-/mnt/d/molchip_SR/datasets/DF2K_train_LR_bicubic/X4}
VAL_HR_DIR=${VAL_HR_DIR:-/mnt/d/molchip_SR/datasets/DF2K_valid_HR}
VAL_LR_DIR=${VAL_LR_DIR:-/mnt/d/molchip_SR/datasets/DF2K_valid_LR_bicubic/X4}

TAG=${TAG:-quick_dirty_teacher}
OUT_ROOT=${OUT_ROOT:-${ROOT}/analysis/fixed_qat_df2k_train/runs/${TAG}}
DATA_ROOT=${DATA_ROOT:-/mnt/d/molchip_SR/experiments/RLFN_X4_FIXED_QAT_DF2K/data_160x240}
TRAIN_INPUT_DIR=${TRAIN_INPUT_DIR:-${DATA_ROOT}/train_crop/input}
TRAIN_TARGET_DIR=${TRAIN_TARGET_DIR:-${DATA_ROOT}/train_crop/target}
VAL_INPUT_DIR=${VAL_INPUT_DIR:-${DATA_ROOT}/val_crop/input}
VAL_TARGET_DIR=${VAL_TARGET_DIR:-${DATA_ROOT}/val_crop/target}

# Prefer artifacts/checkpoints committed beside this checkout, then fall back to
# the earlier local experiment folders on the original workstation.
ARTIFACT_DIR=${ARTIFACT_DIR:-${ROOT}/ptq_artifact_replay_handoff/artifacts/pure_int_percentile_0p9999}
if [[ ! -f "${ARTIFACT_DIR}/quantized.onnx" ]]; then
  ARTIFACT_DIR=/mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_relay_first/analysis/ptq_artifact_replay_handoff/artifacts/pure_int_percentile_0p9999
fi
if [[ ! -f "${ARTIFACT_DIR}/quantized.onnx" ]]; then
  echo "Missing TyAssist PTQ artifact. Set ARTIFACT_DIR to a folder containing quantized.onnx/quantized.json/scale_record.json/tvm_fixed_out_0.npy." >&2
  exit 2
fi
MIXED_ARTIFACT_DIR=${MIXED_ARTIFACT_DIR:-${ROOT}/ptq_artifact_replay_handoff/artifacts/mixed_p09999_conv1_b1main_b3_6_tail}
if [[ ! -f "${MIXED_ARTIFACT_DIR}/quantized.onnx" ]]; then
  MIXED_ARTIFACT_DIR=/mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_relay_first/analysis/ptq_artifact_replay_handoff/artifacts/mixed_p09999_conv1_b1main_b3_6_tail
fi
if [[ ! -f "${MIXED_ARTIFACT_DIR}/quantized.onnx" ]]; then
  echo "Missing mixed TyAssist artifact. Set MIXED_ARTIFACT_DIR to the mixed artifact folder." >&2
  exit 2
fi

LR_HEIGHT=${LR_HEIGHT:-160}
LR_WIDTH=${LR_WIDTH:-240}
TRAIN_MAX_IMAGES=${TRAIN_MAX_IMAGES:-800}
TRAIN_SAMPLES_PER_IMAGE=${TRAIN_SAMPLES_PER_IMAGE:-16}
VAL_MAX_IMAGES=${VAL_MAX_IMAGES:-100}
SEED=${SEED:-123}
EPOCHS=${EPOCHS:-1}
MAX_STEPS=${MAX_STEPS:-10}
CHECKPOINT_EVERY=${CHECKPOINT_EVERY:-5}
LOG_EVERY=${LOG_EVERY:-10}
LR=${LR:-1e-6}
BATCH_SIZE=${BATCH_SIZE:-1}
ACCUM_STEPS=${ACCUM_STEPS:-2}
QUANT_POLICY=${QUANT_POLICY:-scale_aware}
LOSS=${LOSS:-charbonnier}
MSE_WEIGHT=${MSE_WEIGHT:-0.02}
TEACHER_CHECKPOINT=${TEACHER_CHECKPOINT:-${ROOT}/checkpoints/RLFN_X4_STD_Y_best.pth}
if [[ ! -f "${TEACHER_CHECKPOINT}" && -f /mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth ]]; then
  TEACHER_CHECKPOINT=/mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth
fi
DISTILL_WEIGHT=${DISTILL_WEIGHT:-0.10}
FLAT_WEIGHT=${FLAT_WEIGHT:-0.02}
P99_WEIGHT=${P99_WEIGHT:-0.005}
HF_WEIGHT=${HF_WEIGHT:-0.005}
DIRTY_TARGET=${DIRTY_TARGET:-auto}
PREPARE_DATA=${PREPARE_DATA:-0}
VAL_BATCH_SIZE=${VAL_BATCH_SIZE:-1}
VAL_MAX_SAMPLES=${VAL_MAX_SAMPLES:-10}
RUN_EXPORT=${RUN_EXPORT:-0}
RUN_FIXED_REF_EVAL=${RUN_FIXED_REF_EVAL:-1}
TRAIN_LAST_CONV_GROUPS=${TRAIN_LAST_CONV_GROUPS:-0}
if [[ "${DEVICE}" == "cpu" && "${TRAIN_LAST_CONV_GROUPS}" == "0" ]]; then
  TRAIN_LAST_CONV_GROUPS=${CPU_SMOKE_LAST_CONV_GROUPS:-1}
  echo "DEVICE=cpu detected; using TRAIN_LAST_CONV_GROUPS=${TRAIN_LAST_CONV_GROUPS} for memory-safe smoke training."
fi

TRAIN_SCOPE_ARGS=()
if [[ "${TRAIN_LAST_CONV_GROUPS}" != "0" ]]; then
  TRAIN_SCOPE_ARGS=(--train-last-conv-groups "${TRAIN_LAST_CONV_GROUPS}")
fi

TEACHER_ARGS=()
if [[ -f "${TEACHER_CHECKPOINT}" ]]; then
  TEACHER_ARGS=(--teacher-checkpoint "${TEACHER_CHECKPOINT}")
elif [[ "${DISTILL_WEIGHT}" != "0" && "${DISTILL_WEIGHT}" != "0.0" && "${DISTILL_WEIGHT}" != "0.00" ]]; then
  echo "Missing TEACHER_CHECKPOINT=${TEACHER_CHECKPOINT}; set DISTILL_WEIGHT=0 to train without FP teacher distill." >&2
  exit 4
fi

mkdir -p "${OUT_ROOT}"

if [[ "${PREPARE_DATA}" == "1" || ! -f "${TRAIN_INPUT_DIR}/../prepare_manifest.json" || "${FORCE_PREPARE:-0}" == "1" ]]; then
  "${PYTHON}" tools/prepare_fixed_qat_npy_pairs.py \
    --hr-dir "${TRAIN_HR_DIR}" \
    --lr-dir "${TRAIN_LR_DIR}" \
    --out-input-dir "${TRAIN_INPUT_DIR}" \
    --out-target-dir "${TRAIN_TARGET_DIR}" \
    --lr-height "${LR_HEIGHT}" \
    --lr-width "${LR_WIDTH}" \
    --max-images "${TRAIN_MAX_IMAGES}" \
    --samples-per-image "${TRAIN_SAMPLES_PER_IMAGE}" \
    --crop-mode random \
    --seed "${SEED}" \
    --target-dtype uint8
fi

if [[ "${PREPARE_DATA}" == "1" || ! -f "${VAL_INPUT_DIR}/../prepare_manifest.json" || "${FORCE_PREPARE:-0}" == "1" ]]; then
  "${PYTHON}" tools/prepare_fixed_qat_npy_pairs.py \
    --hr-dir "${VAL_HR_DIR}" \
    --lr-dir "${VAL_LR_DIR}" \
    --out-input-dir "${VAL_INPUT_DIR}" \
    --out-target-dir "${VAL_TARGET_DIR}" \
    --lr-height "${LR_HEIGHT}" \
    --lr-width "${LR_WIDTH}" \
    --max-images "${VAL_MAX_IMAGES}" \
    --samples-per-image 1 \
    --crop-mode center \
    --seed "${SEED}" \
    --target-dtype uint8
fi

train_count=$(find "${TRAIN_INPUT_DIR}" -maxdepth 1 -name '*.npy' | wc -l)
train_target_count=$(find "${TRAIN_TARGET_DIR}" -maxdepth 1 -name '*.npy' | wc -l)
val_count=$(find "${VAL_INPUT_DIR}" -maxdepth 1 -name '*.npy' | wc -l)
val_target_count=$(find "${VAL_TARGET_DIR}" -maxdepth 1 -name '*.npy' | wc -l)
if [[ "${train_count}" != "${train_target_count}" || "${val_count}" != "${val_target_count}" ]]; then
  echo "Input/target count mismatch: train ${train_count}/${train_target_count}, val ${val_count}/${val_target_count}" >&2
  exit 3
fi
echo "Using prepared Y-domain npy data:"
echo "  train: ${train_count} pairs from ${TRAIN_INPUT_DIR} and ${TRAIN_TARGET_DIR}"
echo "  val:   ${val_count} pairs from ${VAL_INPUT_DIR} and ${VAL_TARGET_DIR}"

"${PYTHON}" fixed_qat/inference_pytorchquant.py \
  --artifact-dir "${ARTIFACT_DIR}" \
  --out-dir "${OUT_ROOT}/verify_initial_pytorch_fixed"

"${PYTHON}" fixed_qat/evaluate_npy_pairs.py \
  --artifact-dir "${ARTIFACT_DIR}" \
  --input-dir "${VAL_INPUT_DIR}" \
  --target-dir "${VAL_TARGET_DIR}" \
  --out-json "${OUT_ROOT}/val_report_initial.json" \
  --batch-size "${VAL_BATCH_SIZE}" \
  --max-samples "${VAL_MAX_SAMPLES}" \
  --device "${DEVICE}" \
  --quant-policy "${QUANT_POLICY}" \
  "${TEACHER_ARGS[@]}"

"${PYTHON}" fixed_qat/train.py \
  --artifact-dir "${ARTIFACT_DIR}" \
  --input-dir "${TRAIN_INPUT_DIR}" \
  --target-dir "${TRAIN_TARGET_DIR}" \
  --out-dir "${OUT_ROOT}/train" \
  --epochs "${EPOCHS}" \
  --max-steps "${MAX_STEPS}" \
  --checkpoint-every "${CHECKPOINT_EVERY}" \
  --log-every "${LOG_EVERY}" \
  --lr "${LR}" \
  --batch-size "${BATCH_SIZE}" \
  --accum-steps "${ACCUM_STEPS}" \
  --device "${DEVICE}" \
  --quant-policy "${QUANT_POLICY}" \
  "${TRAIN_SCOPE_ARGS[@]}" \
  --loss "${LOSS}" \
  --mse-weight "${MSE_WEIGHT}" \
  "${TEACHER_ARGS[@]}" \
  --distill-weight "${DISTILL_WEIGHT}" \
  --flat-weight "${FLAT_WEIGHT}" \
  --p99-weight "${P99_WEIGHT}" \
  --hf-weight "${HF_WEIGHT}" \
  --dirty-target "${DIRTY_TARGET}"

"${PYTHON}" fixed_qat/evaluate_npy_pairs.py \
  --artifact-dir "${ARTIFACT_DIR}" \
  --input-dir "${VAL_INPUT_DIR}" \
  --target-dir "${VAL_TARGET_DIR}" \
  --checkpoint "${OUT_ROOT}/train/checkpoint.pth" \
  --out-json "${OUT_ROOT}/val_report.json" \
  --batch-size "${VAL_BATCH_SIZE}" \
  --max-samples "${VAL_MAX_SAMPLES}" \
  --device "${DEVICE}" \
  --quant-policy "${QUANT_POLICY}" \
  "${TEACHER_ARGS[@]}"

if [[ "${RUN_FIXED_REF_EVAL}" == "1" ]]; then
  "${PYTHON}" fixed_qat/evaluate_fixed_refs.py \
    --artifact-dir "${ARTIFACT_DIR}" \
    --mixed-artifact-dir "${MIXED_ARTIFACT_DIR}" \
    --checkpoint "${OUT_ROOT}/train/checkpoint.pth" \
    --out-dir "${OUT_ROOT}/fixed_ref_eval" \
    --device "${DEVICE}" \
    --quant-policy "${QUANT_POLICY}"
fi

if [[ "${RUN_EXPORT}" == "1" ]]; then
  "${PYTHON}" fixed_qat/export_relay_artifact.py \
    --artifact-dir "${ARTIFACT_DIR}" \
    --checkpoint "${OUT_ROOT}/train/checkpoint.pth" \
    --out-dir "${OUT_ROOT}/exported_artifact"

  "${PYTHON}" fixed_qat/inference_relay_onnx.py \
    --artifact-dir "${OUT_ROOT}/exported_artifact" \
    --onnx "${OUT_ROOT}/exported_artifact/quantized.onnx" \
    --out-dir "${OUT_ROOT}/verify_exported_relay_onnx" \
    --allow-mismatch
fi

cat > "${OUT_ROOT}/run_config.txt" <<EOF
TAG=${TAG}
ARTIFACT_DIR=${ARTIFACT_DIR}
MIXED_ARTIFACT_DIR=${MIXED_ARTIFACT_DIR}
TRAIN_HR_DIR=${TRAIN_HR_DIR}
TRAIN_LR_DIR=${TRAIN_LR_DIR}
VAL_HR_DIR=${VAL_HR_DIR}
VAL_LR_DIR=${VAL_LR_DIR}
TRAIN_INPUT_DIR=${TRAIN_INPUT_DIR}
TRAIN_TARGET_DIR=${TRAIN_TARGET_DIR}
VAL_INPUT_DIR=${VAL_INPUT_DIR}
VAL_TARGET_DIR=${VAL_TARGET_DIR}
LR_HEIGHT=${LR_HEIGHT}
LR_WIDTH=${LR_WIDTH}
TRAIN_MAX_IMAGES=${TRAIN_MAX_IMAGES}
TRAIN_SAMPLES_PER_IMAGE=${TRAIN_SAMPLES_PER_IMAGE}
VAL_MAX_IMAGES=${VAL_MAX_IMAGES}
PREPARE_DATA=${PREPARE_DATA}
EPOCHS=${EPOCHS}
MAX_STEPS=${MAX_STEPS}
CHECKPOINT_EVERY=${CHECKPOINT_EVERY}
LOG_EVERY=${LOG_EVERY}
LR=${LR}
BATCH_SIZE=${BATCH_SIZE}
ACCUM_STEPS=${ACCUM_STEPS}
EFFECTIVE_BATCH_SIZE=$((BATCH_SIZE * ACCUM_STEPS))
VAL_BATCH_SIZE=${VAL_BATCH_SIZE}
VAL_MAX_SAMPLES=${VAL_MAX_SAMPLES}
DEVICE=${DEVICE}
QUANT_POLICY=${QUANT_POLICY}
TRAIN_LAST_CONV_GROUPS=${TRAIN_LAST_CONV_GROUPS}
LOSS=${LOSS}
MSE_WEIGHT=${MSE_WEIGHT}
TEACHER_CHECKPOINT=${TEACHER_CHECKPOINT}
DISTILL_WEIGHT=${DISTILL_WEIGHT}
FLAT_WEIGHT=${FLAT_WEIGHT}
P99_WEIGHT=${P99_WEIGHT}
HF_WEIGHT=${HF_WEIGHT}
DIRTY_TARGET=${DIRTY_TARGET}
RUN_EXPORT=${RUN_EXPORT}
RUN_FIXED_REF_EVAL=${RUN_FIXED_REF_EVAL}
EOF

echo "done: ${OUT_ROOT}"
