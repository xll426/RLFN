#!/bin/bash
set -e

sdk_path=/mnt/d/molchip/cv_molchip/sdk
project_path=$(cd "$(dirname "$0")/.." && pwd)
project_name=$(basename "${project_path}")
build_time=$(date "+%Y-%m-%d-%H-%M-%S")

version=v0.36
machine_name=${TYTVM_MACHINE_NAME:-tytvm_rlfn_qatv2_builder}
machine_id=$(docker ps -a -q -f name=${machine_name})

params_json=${QAT_PARAMS_JSON:-make_relay/out_qat_params_int8_final/conv_params.json}
params_npz=${QAT_PARAMS_NPZ:-make_relay/out_qat_params_int8_final/conv_params.npz}
scales_json=${QAT_SCALES_JSON:-onnx_smoke_int8_final/rlfn_x4_qat_v2_quant_scales.json}
out_dir=${QAT_RELAY_OUT_DIR:-make_relay/out_rlfn_x4_qat_relay}
model_name=${QAT_RELAY_MODEL_NAME:-rlfn_x4_qat_relay}
height=${QAT_RELAY_HEIGHT:-160}
width=${QAT_RELAY_WIDTH:-240}

echo "project path: ${project_path}"
echo "machine_id: ${machine_id}"
echo "params_json: ${params_json}"
echo "params_npz: ${params_npz}"
echo "scales_json: ${scales_json}"
echo "out_dir: ${out_dir}"
echo "model_name: ${model_name}"

log_highlight() {
  echo -e "\e[30;31m$1$(tput sgr0)"
}

if [[ -n ${machine_id} ]]; then
  log_highlight "Remove docker: ${machine_name}/${machine_id} ..."
  docker rm -f ${machine_id}
fi

docker_addr=113.100.143.90:8091/dengine/tytvm:${version}
echo "Run docker from ${docker_addr}"

docker run -i --net=host --privileged --device /dev --name ${machine_name} \
  -v ${sdk_path}/TyTVM_v1.0.40:/DEngine/tytvm \
  -v ${sdk_path}/tyassist-dev:/DEngine/tyassist \
  -v /mnt/d/molchip_SR/repos/RLFN:/DEngine/projects/RLFN \
  -w /DEngine/projects/RLFN/${project_name} ${docker_addr} /bin/bash -c " \
    source /DEngine/tytvm/env_nnp310.sh; \
    mkdir -p logs; \
    python3 make_relay/rlfn_x4_build_relay_qat.py \
      --params-json ${params_json} \
      --params-npz ${params_npz} \
      --scales ${scales_json} \
      --out-dir ${out_dir} \
      --model-name ${model_name} \
      --height ${height} \
      --width ${width} \
      --write-quantized-json \
      ${QAT_RELAY_EXTRA_ARGS} \
      2>&1 | tee logs/rlfn_x4_qat_relay-${build_time}.log; \
    ls -la ${out_dir} \
  "
