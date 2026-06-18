#!/bin/bash
set -e

sdk_path=/mnt/d/molchip/cv_molchip/sdk
project_path=$(cd "$(dirname "$0")/.." && pwd)
build_time=$(date "+%Y-%m-%d-%H-%M-%S")

version=v0.36
machine_name=tytvm_rlfn_qatv2
machine_id=$(docker ps -a -q -f name=${machine_name})

echo "project path: ${project_path}"
echo "machine_id: ${machine_id}"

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
  -w /DEngine/projects/RLFN/RLFNx4_qat_v2 ${docker_addr} /bin/bash -c " \
    source /DEngine/tytvm/env_nnp310.sh; \
    mkdir -p logs; \
    python3 make_relay/rlfn_x4_build_relay.py \
      --onnx /DEngine/projects/RLFN/RLFNx4_yint_nox255/outputs/nnp310/result/quantized.onnx \
      --out-dir make_relay/out_rlfn_x4_int8_replay \
      --model-name rlfn_x4_int8_replay \
      2>&1 | tee logs/rlfn_x4_int8_replay-${build_time}.log; \
    ls -la make_relay/out_rlfn_x4_int8_replay \
  "
