#!/bin/bash
set -euo pipefail

HANDOFF=$(cd "$(dirname "$0")/.." && pwd)
ROOT=$(cd "${HANDOFF}/../../.." && pwd)
cd "${ROOT}"

python "${HANDOFF}/scripts/dump_quantized_onnx_golden.py" \
  --analysis-dir "${HANDOFF}/artifacts" \
  --out-dir "${HANDOFF}/run_debug_allow_mismatch" \
  --allow-mismatch
