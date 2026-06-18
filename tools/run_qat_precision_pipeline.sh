#!/bin/bash
set -euo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "${ROOT}"

TEACHER=${TEACHER:-/mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth}
TRAIN_DIR=${TRAIN_DIR:-/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_V2_Y_LEAKY_KEEP}
CHECKPOINT=${CHECKPOINT:-${TRAIN_DIR}/best.pth}
ONNX_DIR=${ONNX_DIR:-${ROOT}/onnx_leaky_keep}
PARAM_DIR=${PARAM_DIR:-${ROOT}/make_relay/out_qat_params_leaky_keep}
RELAY_OUT_DIR=${RELAY_OUT_DIR:-make_relay/out_rlfn_x4_qat_relay_leaky_keep}
MODEL_NAME=${MODEL_NAME:-rlfn_x4_qat_relay_leaky_keep}
HEIGHT=${HEIGHT:-160}
WIDTH=${WIDTH:-240}

RUN_TRAIN=${RUN_TRAIN:-0}
RUN_DOCKER_BUILD=${RUN_DOCKER_BUILD:-0}

if [[ "${RUN_TRAIN}" == "1" ]]; then
  python train_rlfn_qat_v2.py \
    --teacher "${TEACHER}" \
    --save-dir "${TRAIN_DIR}" \
    --epochs "${EPOCHS:-10}" \
    --batch-size "${BATCH_SIZE:-4}" \
    --hr-patch-size "${HR_PATCH_SIZE:-640}" \
    --calib-batches "${CALIB_BATCHES:-64}" \
    ${TRAIN_EXTRA_ARGS:-}
fi

python export_rlfn_qdq.py \
  --checkpoint "${CHECKPOINT}" \
  --teacher "${TEACHER}" \
  --out-dir "${ONNX_DIR}" \
  --height "${HEIGHT}" \
  --width "${WIDTH}" \
  --int8-final-conv \
  ${EXPORT_EXTRA_ARGS:-}

python optimize_qdq_to_qlinear.py \
  --input "${ONNX_DIR}/rlfn_x4_qat_v2_qdq.onnx" \
  --output "${ONNX_DIR}/rlfn_x4_qat_v2_qlinear_extended.onnx" \
  --level extended \
  --report "${ONNX_DIR}/rlfn_x4_qat_v2_qlinear_extended.report.json"

mkdir -p "${PARAM_DIR}"
python make_relay/qat_mixed_param_parser.py \
  --qdq "${ONNX_DIR}/rlfn_x4_qat_v2_qdq.onnx" \
  --qlinear "${ONNX_DIR}/rlfn_x4_qat_v2_qlinear_extended.onnx" \
  --scales "${ONNX_DIR}/rlfn_x4_qat_v2_quant_scales.json" \
  --out-json "${PARAM_DIR}/conv_params.json" \
  --out-npz "${PARAM_DIR}/conv_params.npz"

python make_relay/compare_qdq_relay_replay.py \
  --qdq "${ONNX_DIR}/rlfn_x4_qat_v2_qdq.onnx" \
  --ort-reference "${ONNX_DIR}/rlfn_x4_qat_v2_qlinear_extended.onnx" \
  --meta "${ONNX_DIR}/rlfn_x4_qat_v2_export_meta.json" \
  --scales "${ONNX_DIR}/rlfn_x4_qat_v2_quant_scales.json" \
  --params-json "${PARAM_DIR}/conv_params.json" \
  --params-npz "${PARAM_DIR}/conv_params.npz"

python make_relay/rlfn_x4_build_relay_qat.py \
  --dry-run \
  --params-json "${PARAM_DIR}/conv_params.json" \
  --params-npz "${PARAM_DIR}/conv_params.npz" \
  --scales "${ONNX_DIR}/rlfn_x4_qat_v2_quant_scales.json" \
  --height "${HEIGHT}" \
  --width "${WIDTH}"

if [[ "${RUN_DOCKER_BUILD}" == "1" ]]; then
  QAT_PARAMS_JSON="${PARAM_DIR#${ROOT}/}/conv_params.json" \
  QAT_PARAMS_NPZ="${PARAM_DIR#${ROOT}/}/conv_params.npz" \
  QAT_SCALES_JSON="${ONNX_DIR#${ROOT}/}/rlfn_x4_qat_v2_quant_scales.json" \
  QAT_RELAY_OUT_DIR="${RELAY_OUT_DIR}" \
  QAT_RELAY_MODEL_NAME="${MODEL_NAME}" \
  QAT_RELAY_HEIGHT="${HEIGHT}" \
  QAT_RELAY_WIDTH="${WIDTH}" \
  QAT_RELAY_EXTRA_ARGS="${QAT_RELAY_EXTRA_ARGS:---skip-input-quant --conv1-uint8-direct-params --leaky-keep-input-scale --stop-after upsample}" \
    bash make_relay/build_rlfn_x4_qat_relay.sh
fi
