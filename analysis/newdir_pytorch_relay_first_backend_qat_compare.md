# PyTorch Relay-first Compare

Golden ONNX: `/mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_relay_first/onnx_relay_first/rlfn_x4_qat_v2_qdq_relay_first.onnx`
Input: `/mnt/d/molchip_SR/repos/RLFN/RLFNx4_yint_nox255/outputs_exp03_block6_tail_island_300/nnp310/result/0_input_uint8_1x1x160x240.npy`

## Backend Reference vs ONNX

| output | ref key | rmse | p99 | max | exact | mismatch |
|---|---|---:|---:|---:|---:|---:|
| `output_uint8` | `output_uint8` | 0 | 0 | 0 | 100.00% | 0.000000% |

## QAT PyTorch vs Relay-first ONNX

| compare | rmse | p99 | max | exact | mismatch |
|---|---:|---:|---:|---:|---:|
| `output_float_minus_golden_uint8_float` | 0.0708372 | 0 | 5 | 99.92% |  |
| `rounded_uint8_minus_golden_uint8` | 0.0708372 | 0 | 5 | 99.92% | 0.077148% |
