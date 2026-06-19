#!/bin/bash
set -euo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "${ROOT}"

CHECKPOINT=${CHECKPOINT:-/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_RELAY_FIRST_STAGE1_NOBACKEND_NORMFEAT/best.pth}
TEACHER=${TEACHER:-/mnt/d/molchip_SR/experiments/RLFN_X4_STD_Y/best.pth}
OUT_ROOT=${OUT_ROOT:-analysis/stage1_nobackend_normfeat_best_epoch10}
MODEL_NAME=${MODEL_NAME:-rlfn_x4_qat_stage1_nobackend_normfeat_best_epoch10_relay_first.onnx}
HEIGHT=${HEIGHT:-160}
WIDTH=${WIDTH:-240}

ONNX_DIR="${OUT_ROOT}/onnx"
PARAM_DIR="${OUT_ROOT}/params"
RELAY_DIR="${OUT_ROOT}/onnx_relay_first"

# Step 1: export the trained checkpoint to standard QDQ ONNX.
# This file is only a parameter carrier: it preserves trained weights,
# zero-points, and fake-quant scales in a format that the parser can audit.
python export_rlfn_qdq.py \
  --checkpoint "${CHECKPOINT}" \
  --teacher "${TEACHER}" \
  --out-dir "${ONNX_DIR}" \
  --height "${HEIGHT}" \
  --width "${WIDTH}" \
  --int8-final-conv

# Step 2: ask ONNX Runtime to expose QLinear-style Conv metadata where it can.
# The parser uses this optimized graph as an auxiliary source; it is not the
# deployment golden.
python optimize_qdq_to_qlinear.py \
  --input "${ONNX_DIR}/rlfn_x4_qat_v2_qdq.onnx" \
  --output "${ONNX_DIR}/rlfn_x4_qat_v2_qlinear_extended.onnx" \
  --level extended \
  --report "${ONNX_DIR}/rlfn_x4_qat_v2_qlinear_extended.report.json"

mkdir -p "${PARAM_DIR}"
# Step 3: extract the backend-facing constants: int8 weights, int32 bias,
# activation/weight scales, and integer requant M/S parameters.
python make_relay/qat_mixed_param_parser.py \
  --qdq "${ONNX_DIR}/rlfn_x4_qat_v2_qdq.onnx" \
  --qlinear "${ONNX_DIR}/rlfn_x4_qat_v2_qlinear_extended.onnx" \
  --scales "${ONNX_DIR}/rlfn_x4_qat_v2_quant_scales.json" \
  --out-json "${PARAM_DIR}/conv_params.json" \
  --out-npz "${PARAM_DIR}/conv_params.npz"

# Step 4: build the relay-first ONNX golden. This graph is the executable
# deployment semantic reference used by the one-image Relay inference script.
python make_relay/generate_relay_first_qdq_onnx.py \
  --source-qdq "${ONNX_DIR}/rlfn_x4_qat_v2_qdq.onnx" \
  --params-json "${PARAM_DIR}/conv_params.json" \
  --params-npz "${PARAM_DIR}/conv_params.npz" \
  --scales "${ONNX_DIR}/rlfn_x4_qat_v2_quant_scales.json" \
  --height "${HEIGHT}" \
  --width "${WIDTH}" \
  --out-dir "${RELAY_DIR}" \
  --out-name "${MODEL_NAME}"

echo "[OK] relay-first ONNX: ${RELAY_DIR}/${MODEL_NAME}"
echo "[OK] params: ${PARAM_DIR}/conv_params.json"
