# Relay-first vs QDQ ONNX Boundary Compare

## Boundary Actions

| boundary_action | worst key | rmse | p99 | max | round exact | recommendation |
|---|---|---:|---:|---:|---:|---|
| `conv1_uint8_direct_ms` | `conv_1` | 0.264446 | 1.10656 | 1.10657 | 94.29% | Use conv_1 uint8-direct fixed-point params, not float Conv + QDQ. |
| `esa_fp16_sigmoid_mul` | `block_1.esa.mul` | 1.41429 | 5.65991 | 23.6687 | 47.77% | Cast ESA sigmoid/mul island through fp16 before output requant. |
| `esa_pool_integer_domain` | `block_1.esa.maxpool` | 4.31938 | 10.5852 | 15.1626 | 7.07% | Pool int-domain q values and keep scale. |
| `esa_pool_requant_to_conv3_scale` | `block_1.esa.conv3.input_quant` | 4.32105 | 10.5775 | 15.1558 | 7.07% | Insert explicit pool output requant to conv3 input scale. |
| `input_uint8_direct` | `conv_1.input_boundary` | 0.583518 | 0.968504 | 1 | 49.57% | Remove QDQ input quant for backend path; conv_1 consumes uint8 and uses uint8-direct bias/M/S. |
| `integer_conv_ms` | `block_1.c3_r` | 89.7054 | 344.955 | 710.607 | 7.28% | Lower Conv as int-domain Conv + int32 bias + fixed M/S requant + clip. |
| `integer_half_pixel_floor_resize` | `block_2.esa.resize` | 3.87902 | 11.7335 | 22.815 | 11.42% | Resize int-domain q with half_pixel/floor and round/clip before ESA add. |
| `output_uint8_tail` | `upsampler` | 5.92653 | 28.6452 | 105.032 | 34.57% | Append round/clip/cast uint8 tail for deployment output. |
| `propagated_block_output` | `block_1` | 1.41429 | 5.65991 | 23.6687 | 47.77% | Stage output difference is propagated from earlier boundaries. |
| `propagated_tail_output` | `pre_upsampler` | 3.45639 | 13.4619 | 121.157 | 44.71% | Tail difference is propagated from earlier boundaries. |
| `q11_leaky_keep_scale` | `block_1.act_2.output_quant` | 30.2713 | 117.285 | 296.661 | 35.06% | Replace float LeakyRelu+QDQ with Q11 native leaky and keep input scale. |
| `relay_mid_scale_add` | `block_1.add` | 30.3764 | 120.603 | 297.095 | 23.52% | Replace QDQ add branch quantization with Relay mid_scale branch requant/add/post-requant. |

## Top Differences

| order | category | boundary_action | key | rmse | p99 | max | round exact | qdq tensor |
|---:|---|---|---|---:|---:|---:|---:|---|
| 289 | input_boundary | `input_uint8_direct` | `conv_1.input_boundary` | 0.583518 | 0.968504 | 1 | 49.57% | `/model/conv_1/input_quant/DequantizeLinear_output_0` |
| 300 | conv_output | `conv1_uint8_direct_ms` | `conv_1` | 0.264446 | 1.10656 | 1.10657 | 94.29% | `/model/conv_1/output_quant/DequantizeLinear_output_0` |
| 316 | conv_output | `integer_conv_ms` | `block_1.c1_r` | 1.37748 | 2.99125 | 8.97373 | 79.11% | `/model/block_1/c1_r/output_quant/DequantizeLinear_output_0` |
| 319 | leaky_output | `q11_leaky_keep_scale` | `block_1.act.output_quant` | 0.986854 | 2.99124 | 8.97373 | 89.25% | `/model/block_1/act/output_quant/DequantizeLinear_output_0` |
| 335 | conv_output | `integer_conv_ms` | `block_1.c2_r` | 5.26725 | 9.5666 | 57.3996 | 71.98% | `/model/block_1/c2_r/output_quant/DequantizeLinear_output_0` |
| 338 | leaky_output | `q11_leaky_keep_scale` | `block_1.act_1.output_quant` | 3.91617 | 9.5666 | 57.3996 | 84.19% | `/model/block_1/act_1/output_quant/DequantizeLinear_output_0` |
| 354 | conv_output | `integer_conv_ms` | `block_1.c3_r` | 89.7054 | 344.955 | 710.607 | 7.28% | `/model/block_1/c3_r/output_quant/DequantizeLinear_output_0` |
| 357 | leaky_output | `q11_leaky_keep_scale` | `block_1.act_2.output_quant` | 30.2713 | 117.285 | 296.661 | 35.06% | `/model/block_1/act_2/output_quant/DequantizeLinear_output_0` |
| 362 | add_branch | `relay_mid_scale_add` | `block_1.add.lhs_mid` | 30.2518 | 118.227 | 294.501 | 33.19% | `/model/block_1/add/lhs_quant/DequantizeLinear_output_0` |
| 367 | add_branch | `relay_mid_scale_add` | `block_1.add.rhs_mid` | 1.75647 | 3.31969 | 4.69722 | 25.87% | `/model/block_1/add/rhs_quant/DequantizeLinear_output_0` |
| 368 | add_raw | `relay_mid_scale_add` | `block_1.add.raw` | 30.3139 | 120.44 | 297.821 | 9.40% | `/model/block_1/add/Add_output_0` |
| 373 | add_output | `relay_mid_scale_add` | `block_1.add` | 30.3764 | 120.603 | 297.095 | 23.52% | `/model/block_1/add/output_quant/DequantizeLinear_output_0` |
| 389 | conv_output | `integer_conv_ms` | `block_1.c5` | 13.177 | 40.0619 | 140.863 | 6.02% | `/model/block_1/c5/output_quant/DequantizeLinear_output_0` |
| 405 | conv_output | `integer_conv_ms` | `block_1.esa.conv1` | 4.19606 | 10.862 | 32.3499 | 6.89% | `/model/block_1/esa/conv1/output_quant/DequantizeLinear_output_0` |
| 421 | conv_output | `integer_conv_ms` | `block_1.esa.conv2` | 4.79579 | 13.4461 | 31.4695 | 11.13% | `/model/block_1/esa/conv2/output_quant/DequantizeLinear_output_0` |
| 422 | esa_pool | `esa_pool_integer_domain` | `block_1.esa.maxpool` | 4.31938 | 10.5852 | 15.1626 | 7.07% | `/model/block_1/esa/MaxPool_output_0` |
| 427 | esa_pool_requant | `esa_pool_requant_to_conv3_scale` | `block_1.esa.conv3.input_quant` | 4.32105 | 10.5775 | 15.1558 | 7.07% | `/model/block_1/esa/conv3/input_quant/DequantizeLinear_output_0` |
| 438 | conv_output | `integer_conv_ms` | `block_1.esa.conv3` | 3.76571 | 10.9979 | 14.6222 | 13.20% | `/model/block_1/esa/conv3/output_quant/DequantizeLinear_output_0` |
| 453 | esa_resize | `integer_half_pixel_floor_resize` | `block_1.esa.resize` | 3.73854 | 10.8897 | 14.5402 | 12.68% | `/model/block_1/esa/Resize_output_0` |
| 469 | conv_output | `integer_conv_ms` | `block_1.esa.conv_f` | 2.4286 | 6.73425 | 17.2318 | 19.60% | `/model/block_1/esa/conv_f/output_quant/DequantizeLinear_output_0` |
| 474 | add_branch | `relay_mid_scale_add` | `block_1.esa.add.lhs_mid` | 3.74176 | 10.9067 | 14.5667 | 12.81% | `/model/block_1/esa/add/lhs_quant/DequantizeLinear_output_0` |
| 479 | add_branch | `relay_mid_scale_add` | `block_1.esa.add.rhs_mid` | 2.4286 | 6.73425 | 17.2318 | 19.60% | `/model/block_1/esa/add/rhs_quant/DequantizeLinear_output_0` |
| 480 | add_raw | `relay_mid_scale_add` | `block_1.esa.add.raw` | 3.76342 | 11.3035 | 19.2846 | 10.06% | `/model/block_1/esa/add/Add_output_0` |
| 485 | add_output | `relay_mid_scale_add` | `block_1.esa.add` | 3.76398 | 11.265 | 19.2756 | 9.95% | `/model/block_1/esa/add/output_quant/DequantizeLinear_output_0` |
| 501 | conv_output | `integer_conv_ms` | `block_1.esa.conv4` | 1.52802 | 6.06615 | 22.4804 | 52.38% | `/model/block_1/esa/conv4/output_quant/DequantizeLinear_output_0` |
| 508 | block_output | `propagated_block_output` | `block_1` | 1.41429 | 5.65991 | 23.6687 | 47.77% | `/model/block_1/esa/mul/output_quant/DequantizeLinear_output_0` |
| 508 | esa_mul_output | `esa_fp16_sigmoid_mul` | `block_1.esa.mul` | 1.41429 | 5.65991 | 23.6687 | 47.77% | `/model/block_1/esa/mul/output_quant/DequantizeLinear_output_0` |
| 524 | conv_output | `integer_conv_ms` | `block_2.c1_r` | 3.99084 | 12.686 | 39.0339 | 11.82% | `/model/block_2/c1_r/output_quant/DequantizeLinear_output_0` |
| 527 | leaky_output | `q11_leaky_keep_scale` | `block_2.act.output_quant` | 1.83562 | 7.56282 | 31.4711 | 64.20% | `/model/block_2/act/output_quant/DequantizeLinear_output_0` |
| 543 | conv_output | `integer_conv_ms` | `block_2.c2_r` | 7.35716 | 26.3124 | 102.528 | 8.28% | `/model/block_2/c2_r/output_quant/DequantizeLinear_output_0` |
| 546 | leaky_output | `q11_leaky_keep_scale` | `block_2.act_1.output_quant` | 2.45597 | 9.98056 | 53.5321 | 48.80% | `/model/block_2/act_1/output_quant/DequantizeLinear_output_0` |
| 562 | conv_output | `integer_conv_ms` | `block_2.c3_r` | 25.3693 | 96.9575 | 361.387 | 12.79% | `/model/block_2/c3_r/output_quant/DequantizeLinear_output_0` |
| 565 | leaky_output | `q11_leaky_keep_scale` | `block_2.act_2.output_quant` | 3.44017 | 11.7524 | 61.7002 | 57.76% | `/model/block_2/act_2/output_quant/DequantizeLinear_output_0` |
| 570 | add_branch | `relay_mid_scale_add` | `block_2.add.lhs_mid` | 3.45211 | 11.644 | 41.095 | 57.76% | `/model/block_2/add/lhs_quant/DequantizeLinear_output_0` |
| 575 | add_branch | `relay_mid_scale_add` | `block_2.add.rhs_mid` | 1.57589 | 6.0663 | 24.1161 | 44.31% | `/model/block_2/add/rhs_quant/DequantizeLinear_output_0` |
| 576 | add_raw | `relay_mid_scale_add` | `block_2.add.raw` | 3.76305 | 13.4262 | 41.095 | 27.97% | `/model/block_2/add/Add_output_0` |
| 581 | add_output | `relay_mid_scale_add` | `block_2.add` | 3.75738 | 13.5631 | 41.02 | 27.71% | `/model/block_2/add/output_quant/DequantizeLinear_output_0` |
| 597 | conv_output | `integer_conv_ms` | `block_2.c5` | 2.23508 | 6.71202 | 21.9539 | 20.22% | `/model/block_2/c5/output_quant/DequantizeLinear_output_0` |
| 613 | conv_output | `integer_conv_ms` | `block_2.esa.conv1` | 1.42741 | 4.23053 | 12.2415 | 29.23% | `/model/block_2/esa/conv1/output_quant/DequantizeLinear_output_0` |
| 629 | conv_output | `integer_conv_ms` | `block_2.esa.conv2` | 2.41002 | 6.92426 | 16.1938 | 17.47% | `/model/block_2/esa/conv2/output_quant/DequantizeLinear_output_0` |
| 630 | esa_pool | `esa_pool_integer_domain` | `block_2.esa.maxpool` | 3.29886 | 9.38126 | 15.4121 | 12.11% | `/model/block_2/esa/MaxPool_output_0` |
| 635 | esa_pool_requant | `esa_pool_requant_to_conv3_scale` | `block_2.esa.conv3.input_quant` | 3.29953 | 9.36172 | 15.4078 | 12.19% | `/model/block_2/esa/conv3/input_quant/DequantizeLinear_output_0` |
| 646 | conv_output | `integer_conv_ms` | `block_2.esa.conv3` | 3.9438 | 12.1675 | 23.0156 | 11.47% | `/model/block_2/esa/conv3/output_quant/DequantizeLinear_output_0` |
| 665 | esa_resize | `integer_half_pixel_floor_resize` | `block_2.esa.resize` | 3.87902 | 11.7335 | 22.815 | 11.42% | `/model/block_2/esa/Resize_output_0` |
| 681 | conv_output | `integer_conv_ms` | `block_2.esa.conv_f` | 2.24224 | 6.88507 | 17.7562 | 22.57% | `/model/block_2/esa/conv_f/output_quant/DequantizeLinear_output_0` |
| 686 | add_branch | `relay_mid_scale_add` | `block_2.esa.add.lhs_mid` | 3.87926 | 11.7017 | 22.7746 | 11.61% | `/model/block_2/esa/add/lhs_quant/DequantizeLinear_output_0` |
| 691 | add_branch | `relay_mid_scale_add` | `block_2.esa.add.rhs_mid` | 2.24064 | 6.8675 | 17.686 | 22.45% | `/model/block_2/esa/add/rhs_quant/DequantizeLinear_output_0` |
| 692 | add_raw | `relay_mid_scale_add` | `block_2.esa.add.raw` | 4.29315 | 12.718 | 25.9274 | 10.84% | `/model/block_2/esa/add/Add_output_0` |
| 697 | add_output | `relay_mid_scale_add` | `block_2.esa.add` | 4.29328 | 12.8193 | 24.8498 | 10.85% | `/model/block_2/esa/add/output_quant/DequantizeLinear_output_0` |
| 713 | conv_output | `integer_conv_ms` | `block_2.esa.conv4` | 2.36828 | 8.47578 | 25.1625 | 31.58% | `/model/block_2/esa/conv4/output_quant/DequantizeLinear_output_0` |
| 720 | block_output | `propagated_block_output` | `block_2` | 1.0818 | 3.87786 | 13.6249 | 59.97% | `/model/block_2/esa/mul/output_quant/DequantizeLinear_output_0` |
| 720 | esa_mul_output | `esa_fp16_sigmoid_mul` | `block_2.esa.mul` | 1.0818 | 3.87786 | 13.6249 | 59.97% | `/model/block_2/esa/mul/output_quant/DequantizeLinear_output_0` |
| 736 | conv_output | `integer_conv_ms` | `block_3.c1_r` | 3.15182 | 10.0742 | 30.7529 | 14.88% | `/model/block_3/c1_r/output_quant/DequantizeLinear_output_0` |
| 739 | leaky_output | `q11_leaky_keep_scale` | `block_3.act.output_quant` | 1.46978 | 5.56733 | 23.3298 | 59.39% | `/model/block_3/act/output_quant/DequantizeLinear_output_0` |
| 755 | conv_output | `integer_conv_ms` | `block_3.c2_r` | 6.82264 | 24.5878 | 119.732 | 9.54% | `/model/block_3/c2_r/output_quant/DequantizeLinear_output_0` |
| 758 | leaky_output | `q11_leaky_keep_scale` | `block_3.act_1.output_quant` | 1.5803 | 6.41421 | 32.071 | 58.62% | `/model/block_3/act_1/output_quant/DequantizeLinear_output_0` |
| 774 | conv_output | `integer_conv_ms` | `block_3.c3_r` | 7.89121 | 29.9373 | 69.4771 | 7.94% | `/model/block_3/c3_r/output_quant/DequantizeLinear_output_0` |
| 777 | leaky_output | `q11_leaky_keep_scale` | `block_3.act_2.output_quant` | 2.37127 | 9.03768 | 36.1507 | 23.02% | `/model/block_3/act_2/output_quant/DequantizeLinear_output_0` |
| 782 | add_branch | `relay_mid_scale_add` | `block_3.add.lhs_mid` | 2.36894 | 9.10844 | 34.2995 | 22.99% | `/model/block_3/add/lhs_quant/DequantizeLinear_output_0` |
| 787 | add_branch | `relay_mid_scale_add` | `block_3.add.rhs_mid` | 1.09198 | 3.87786 | 13.8754 | 54.38% | `/model/block_3/add/rhs_quant/DequantizeLinear_output_0` |
| 788 | add_raw | `relay_mid_scale_add` | `block_3.add.raw` | 2.61846 | 9.56849 | 34.7188 | 26.78% | `/model/block_3/add/Add_output_0` |
| 793 | add_output | `relay_mid_scale_add` | `block_3.add` | 2.62776 | 9.72121 | 34.2943 | 24.65% | `/model/block_3/add/output_quant/DequantizeLinear_output_0` |
| 809 | conv_output | `integer_conv_ms` | `block_3.c5` | 1.74744 | 5.68346 | 16.7589 | 28.73% | `/model/block_3/c5/output_quant/DequantizeLinear_output_0` |
| 825 | conv_output | `integer_conv_ms` | `block_3.esa.conv1` | 0.933704 | 2.69704 | 7.15541 | 41.67% | `/model/block_3/esa/conv1/output_quant/DequantizeLinear_output_0` |
| 841 | conv_output | `integer_conv_ms` | `block_3.esa.conv2` | 1.73621 | 4.68978 | 10.4113 | 20.82% | `/model/block_3/esa/conv2/output_quant/DequantizeLinear_output_0` |
| 842 | esa_pool | `esa_pool_integer_domain` | `block_3.esa.maxpool` | 1.39062 | 4.2208 | 7.97262 | 31.55% | `/model/block_3/esa/MaxPool_output_0` |
| 847 | esa_pool_requant | `esa_pool_requant_to_conv3_scale` | `block_3.esa.conv3.input_quant` | 1.39164 | 4.26204 | 7.95581 | 32.07% | `/model/block_3/esa/conv3/input_quant/DequantizeLinear_output_0` |
| 858 | conv_output | `integer_conv_ms` | `block_3.esa.conv3` | 2.33388 | 6.52152 | 10.1549 | 17.09% | `/model/block_3/esa/conv3/output_quant/DequantizeLinear_output_0` |
| 877 | esa_resize | `integer_half_pixel_floor_resize` | `block_3.esa.resize` | 2.30342 | 6.42233 | 10.1225 | 17.13% | `/model/block_3/esa/Resize_output_0` |
| 893 | conv_output | `integer_conv_ms` | `block_3.esa.conv_f` | 1.33114 | 3.86743 | 9.47125 | 32.60% | `/model/block_3/esa/conv_f/output_quant/DequantizeLinear_output_0` |
| 898 | add_branch | `relay_mid_scale_add` | `block_3.esa.add.lhs_mid` | 2.30356 | 6.40009 | 10.0902 | 17.23% | `/model/block_3/esa/add/lhs_quant/DequantizeLinear_output_0` |
| 903 | add_branch | `relay_mid_scale_add` | `block_3.esa.add.rhs_mid` | 1.33095 | 3.83121 | 9.46475 | 32.60% | `/model/block_3/esa/add/rhs_quant/DequantizeLinear_output_0` |
| 904 | add_raw | `relay_mid_scale_add` | `block_3.esa.add.raw` | 2.40583 | 6.82152 | 12.1453 | 18.48% | `/model/block_3/esa/add/Add_output_0` |
| 909 | add_output | `relay_mid_scale_add` | `block_3.esa.add` | 2.40667 | 6.79854 | 12.2143 | 18.65% | `/model/block_3/esa/add/output_quant/DequantizeLinear_output_0` |
| 925 | conv_output | `integer_conv_ms` | `block_3.esa.conv4` | 1.42665 | 6.03741 | 12.6075 | 45.39% | `/model/block_3/esa/conv4/output_quant/DequantizeLinear_output_0` |
| 932 | block_output | `propagated_block_output` | `block_3` | 0.613115 | 2.59737 | 11.6362 | 75.13% | `/model/block_3/esa/mul/output_quant/DequantizeLinear_output_0` |
| 932 | esa_mul_output | `esa_fp16_sigmoid_mul` | `block_3.esa.mul` | 0.613115 | 2.59737 | 11.6362 | 75.13% | `/model/block_3/esa/mul/output_quant/DequantizeLinear_output_0` |
| 948 | conv_output | `integer_conv_ms` | `block_4.c1_r` | 1.26768 | 3.96082 | 14.5656 | 34.08% | `/model/block_4/c1_r/output_quant/DequantizeLinear_output_0` |
| 951 | leaky_output | `q11_leaky_keep_scale` | `block_4.act.output_quant` | 0.652597 | 2.4276 | 9.58264 | 70.39% | `/model/block_4/act/output_quant/DequantizeLinear_output_0` |
| 967 | conv_output | `integer_conv_ms` | `block_4.c2_r` | 2.3359 | 8.61789 | 36.1289 | 24.22% | `/model/block_4/c2_r/output_quant/DequantizeLinear_output_0` |
| 970 | leaky_output | `q11_leaky_keep_scale` | `block_4.act_1.output_quant` | 0.864693 | 3.31457 | 13.9212 | 64.18% | `/model/block_4/act_1/output_quant/DequantizeLinear_output_0` |
| 986 | conv_output | `integer_conv_ms` | `block_4.c3_r` | 3.9468 | 13.5978 | 43.6777 | 17.27% | `/model/block_4/c3_r/output_quant/DequantizeLinear_output_0` |
| 989 | leaky_output | `q11_leaky_keep_scale` | `block_4.act_2.output_quant` | 1.6749 | 6.1808 | 20.1906 | 50.08% | `/model/block_4/act_2/output_quant/DequantizeLinear_output_0` |
| 994 | add_branch | `relay_mid_scale_add` | `block_4.add.lhs_mid` | 1.6695 | 6.23814 | 19.3439 | 50.08% | `/model/block_4/add/lhs_quant/DequantizeLinear_output_0` |
| 999 | add_branch | `relay_mid_scale_add` | `block_4.add.rhs_mid` | 0.632412 | 2.58679 | 11.4425 | 76.46% | `/model/block_4/add/rhs_quant/DequantizeLinear_output_0` |
| 1000 | add_raw | `relay_mid_scale_add` | `block_4.add.raw` | 1.83471 | 6.54629 | 20.6945 | 39.34% | `/model/block_4/add/Add_output_0` |
| 1005 | add_output | `relay_mid_scale_add` | `block_4.add` | 1.83941 | 6.64126 | 20.6418 | 39.03% | `/model/block_4/add/output_quant/DequantizeLinear_output_0` |
| 1021 | conv_output | `integer_conv_ms` | `block_4.c5` | 1.30425 | 3.96257 | 13.0199 | 34.55% | `/model/block_4/c5/output_quant/DequantizeLinear_output_0` |
| 1037 | conv_output | `integer_conv_ms` | `block_4.esa.conv1` | 0.758676 | 2.17153 | 6.09087 | 50.50% | `/model/block_4/esa/conv1/output_quant/DequantizeLinear_output_0` |
| 1053 | conv_output | `integer_conv_ms` | `block_4.esa.conv2` | 1.49081 | 3.66929 | 7.7055 | 24.68% | `/model/block_4/esa/conv2/output_quant/DequantizeLinear_output_0` |
| 1054 | esa_pool | `esa_pool_integer_domain` | `block_4.esa.maxpool` | 2.5924 | 4.77007 | 7.24684 | 1.49% | `/model/block_4/esa/MaxPool_output_0` |
| 1059 | esa_pool_requant | `esa_pool_requant_to_conv3_scale` | `block_4.esa.conv3.input_quant` | 2.59247 | 4.74697 | 6.58102 | 1.49% | `/model/block_4/esa/conv3/input_quant/DequantizeLinear_output_0` |
| 1070 | conv_output | `integer_conv_ms` | `block_4.esa.conv3` | 1.46027 | 4.9428 | 7.38034 | 35.64% | `/model/block_4/esa/conv3/output_quant/DequantizeLinear_output_0` |
| 1089 | esa_resize | `integer_half_pixel_floor_resize` | `block_4.esa.resize` | 1.43947 | 4.86801 | 7.35764 | 36.41% | `/model/block_4/esa/Resize_output_0` |
| 1105 | conv_output | `integer_conv_ms` | `block_4.esa.conv_f` | 1.15218 | 3.21581 | 8.8052 | 35.96% | `/model/block_4/esa/conv_f/output_quant/DequantizeLinear_output_0` |
| 1110 | add_branch | `relay_mid_scale_add` | `block_4.esa.add.lhs_mid` | 1.43796 | 4.86076 | 7.36555 | 36.44% | `/model/block_4/esa/add/lhs_quant/DequantizeLinear_output_0` |
| 1115 | add_branch | `relay_mid_scale_add` | `block_4.esa.add.rhs_mid` | 1.15218 | 3.21581 | 8.8052 | 35.96% | `/model/block_4/esa/add/rhs_quant/DequantizeLinear_output_0` |
| 1116 | add_raw | `relay_mid_scale_add` | `block_4.esa.add.raw` | 1.86261 | 5.62175 | 9.81569 | 25.80% | `/model/block_4/esa/add/Add_output_0` |
| 1121 | add_output | `relay_mid_scale_add` | `block_4.esa.add` | 1.86278 | 5.65662 | 9.8125 | 25.84% | `/model/block_4/esa/add/output_quant/DequantizeLinear_output_0` |
| 1137 | conv_output | `integer_conv_ms` | `block_4.esa.conv4` | 1.53986 | 5.57088 | 12.813 | 45.18% | `/model/block_4/esa/conv4/output_quant/DequantizeLinear_output_0` |
| 1144 | block_output | `propagated_block_output` | `block_4` | 0.710066 | 2.585 | 9.93609 | 62.45% | `/model/block_4/esa/mul/output_quant/DequantizeLinear_output_0` |
| 1144 | esa_mul_output | `esa_fp16_sigmoid_mul` | `block_4.esa.mul` | 0.710066 | 2.585 | 9.93609 | 62.45% | `/model/block_4/esa/mul/output_quant/DequantizeLinear_output_0` |
| 1160 | conv_output | `integer_conv_ms` | `block_5.c1_r` | 1.35003 | 4.04226 | 14.7254 | 31.51% | `/model/block_5/c1_r/output_quant/DequantizeLinear_output_0` |
| 1163 | leaky_output | `q11_leaky_keep_scale` | `block_5.act.output_quant` | 0.810565 | 2.88733 | 10.5387 | 66.81% | `/model/block_5/act/output_quant/DequantizeLinear_output_0` |
| 1179 | conv_output | `integer_conv_ms` | `block_5.c2_r` | 2.87149 | 10.997 | 38.4895 | 20.61% | `/model/block_5/c2_r/output_quant/DequantizeLinear_output_0` |
| 1182 | leaky_output | `q11_leaky_keep_scale` | `block_5.act_1.output_quant` | 0.72242 | 3.142 | 14.139 | 78.82% | `/model/block_5/act_1/output_quant/DequantizeLinear_output_0` |
| 1198 | conv_output | `integer_conv_ms` | `block_5.c3_r` | 3.32636 | 12.2843 | 48.7135 | 24.82% | `/model/block_5/c3_r/output_quant/DequantizeLinear_output_0` |
| 1201 | leaky_output | `q11_leaky_keep_scale` | `block_5.act_2.output_quant` | 1.50615 | 7.20113 | 22.027 | 59.79% | `/model/block_5/act_2/output_quant/DequantizeLinear_output_0` |
| 1206 | add_branch | `relay_mid_scale_add` | `block_5.add.lhs_mid` | 1.50308 | 7.2478 | 21.9679 | 59.96% | `/model/block_5/add/lhs_quant/DequantizeLinear_output_0` |
| 1211 | add_branch | `relay_mid_scale_add` | `block_5.add.rhs_mid` | 0.722445 | 2.54562 | 9.83562 | 62.57% | `/model/block_5/add/rhs_quant/DequantizeLinear_output_0` |
| 1212 | add_raw | `relay_mid_scale_add` | `block_5.add.raw` | 1.70682 | 7.16702 | 22.7134 | 38.87% | `/model/block_5/add/Add_output_0` |
| 1217 | add_output | `relay_mid_scale_add` | `block_5.add` | 1.70851 | 7.19198 | 22.6336 | 39.54% | `/model/block_5/add/output_quant/DequantizeLinear_output_0` |
| 1233 | conv_output | `integer_conv_ms` | `block_5.c5` | 1.33031 | 4.06774 | 13.6466 | 33.98% | `/model/block_5/c5/output_quant/DequantizeLinear_output_0` |
| 1249 | conv_output | `integer_conv_ms` | `block_5.esa.conv1` | 1.08938 | 2.83909 | 7.24257 | 31.46% | `/model/block_5/esa/conv1/output_quant/DequantizeLinear_output_0` |
| 1265 | conv_output | `integer_conv_ms` | `block_5.esa.conv2` | 1.59422 | 3.91216 | 10.4324 | 22.57% | `/model/block_5/esa/conv2/output_quant/DequantizeLinear_output_0` |
| 1266 | esa_pool | `esa_pool_integer_domain` | `block_5.esa.maxpool` | 1.44907 | 4.65733 | 7.35858 | 27.93% | `/model/block_5/esa/MaxPool_output_0` |
| 1271 | esa_pool_requant | `esa_pool_requant_to_conv3_scale` | `block_5.esa.conv3.input_quant` | 1.44885 | 4.64068 | 7.35504 | 28.59% | `/model/block_5/esa/conv3/input_quant/DequantizeLinear_output_0` |
| 1282 | conv_output | `integer_conv_ms` | `block_5.esa.conv3` | 1.79109 | 4.86157 | 7.67308 | 21.67% | `/model/block_5/esa/conv3/output_quant/DequantizeLinear_output_0` |
| 1301 | esa_resize | `integer_half_pixel_floor_resize` | `block_5.esa.resize` | 1.77791 | 4.75091 | 7.66306 | 21.21% | `/model/block_5/esa/Resize_output_0` |
| 1317 | conv_output | `integer_conv_ms` | `block_5.esa.conv_f` | 1.84646 | 5.2002 | 13.1819 | 23.59% | `/model/block_5/esa/conv_f/output_quant/DequantizeLinear_output_0` |
| 1322 | add_branch | `relay_mid_scale_add` | `block_5.esa.add.lhs_mid` | 1.77865 | 4.75705 | 7.61173 | 21.80% | `/model/block_5/esa/add/lhs_quant/DequantizeLinear_output_0` |
| 1327 | add_branch | `relay_mid_scale_add` | `block_5.esa.add.rhs_mid` | 1.84646 | 5.2002 | 13.1819 | 23.59% | `/model/block_5/esa/add/rhs_quant/DequantizeLinear_output_0` |
| 1328 | add_raw | `relay_mid_scale_add` | `block_5.esa.add.raw` | 1.61991 | 4.76147 | 10.0296 | 27.32% | `/model/block_5/esa/add/Add_output_0` |
| 1333 | add_output | `relay_mid_scale_add` | `block_5.esa.add` | 1.62095 | 4.75425 | 10.0253 | 28.15% | `/model/block_5/esa/add/output_quant/DequantizeLinear_output_0` |
| 1349 | conv_output | `integer_conv_ms` | `block_5.esa.conv4` | 3.46345 | 23.7366 | 53.9467 | 60.44% | `/model/block_5/esa/conv4/output_quant/DequantizeLinear_output_0` |
| 1356 | block_output | `propagated_block_output` | `block_5` | 0.546801 | 2.10197 | 9.2972 | 77.16% | `/model/block_5/esa/mul/output_quant/DequantizeLinear_output_0` |
| 1356 | esa_mul_output | `esa_fp16_sigmoid_mul` | `block_5.esa.mul` | 0.546801 | 2.10197 | 9.2972 | 77.16% | `/model/block_5/esa/mul/output_quant/DequantizeLinear_output_0` |
| 1372 | conv_output | `integer_conv_ms` | `block_6.c1_r` | 1.06541 | 3.17721 | 13.9003 | 39.32% | `/model/block_6/c1_r/output_quant/DequantizeLinear_output_0` |
| 1375 | leaky_output | `q11_leaky_keep_scale` | `block_6.act.output_quant` | 0.716987 | 2.51529 | 11.5174 | 69.78% | `/model/block_6/act/output_quant/DequantizeLinear_output_0` |
| 1391 | conv_output | `integer_conv_ms` | `block_6.c2_r` | 1.98886 | 6.71093 | 42.0958 | 27.88% | `/model/block_6/c2_r/output_quant/DequantizeLinear_output_0` |
| 1394 | leaky_output | `q11_leaky_keep_scale` | `block_6.act_1.output_quant` | 0.942521 | 3.6605 | 19.5227 | 75.50% | `/model/block_6/act_1/output_quant/DequantizeLinear_output_0` |
| 1410 | conv_output | `integer_conv_ms` | `block_6.c3_r` | 5.65631 | 21.538 | 52.7682 | 14.12% | `/model/block_6/c3_r/output_quant/DequantizeLinear_output_0` |
| 1413 | leaky_output | `q11_leaky_keep_scale` | `block_6.act_2.output_quant` | 3.17902 | 11.8459 | 52.7682 | 28.05% | `/model/block_6/act_2/output_quant/DequantizeLinear_output_0` |
| 1418 | add_branch | `relay_mid_scale_add` | `block_6.add.lhs_mid` | 3.17219 | 11.8213 | 52.6565 | 28.05% | `/model/block_6/add/lhs_quant/DequantizeLinear_output_0` |
| 1423 | add_branch | `relay_mid_scale_add` | `block_6.add.rhs_mid` | 0.563208 | 2.12944 | 9.27128 | 67.94% | `/model/block_6/add/rhs_quant/DequantizeLinear_output_0` |
| 1424 | add_raw | `relay_mid_scale_add` | `block_6.add.raw` | 3.26789 | 12.0374 | 59.6346 | 25.08% | `/model/block_6/add/Add_output_0` |
| 1429 | add_output | `relay_mid_scale_add` | `block_6.add` | 3.25272 | 12.1714 | 59.698 | 24.96% | `/model/block_6/add/output_quant/DequantizeLinear_output_0` |
| 1445 | conv_output | `integer_conv_ms` | `block_6.c5` | 3.47524 | 15.0673 | 53.0146 | 18.60% | `/model/block_6/c5/output_quant/DequantizeLinear_output_0` |
| 1461 | conv_output | `integer_conv_ms` | `block_6.esa.conv1` | 3.15128 | 12.7259 | 18.4395 | 22.09% | `/model/block_6/esa/conv1/output_quant/DequantizeLinear_output_0` |
| 1477 | conv_output | `integer_conv_ms` | `block_6.esa.conv2` | 2.6051 | 9.83348 | 22.4203 | 21.80% | `/model/block_6/esa/conv2/output_quant/DequantizeLinear_output_0` |
| 1478 | esa_pool | `esa_pool_integer_domain` | `block_6.esa.maxpool` | 2.39814 | 9.83348 | 12.9802 | 22.11% | `/model/block_6/esa/MaxPool_output_0` |
| 1483 | esa_pool_requant | `esa_pool_requant_to_conv3_scale` | `block_6.esa.conv3.input_quant` | 2.40114 | 9.77061 | 12.9069 | 21.86% | `/model/block_6/esa/conv3/input_quant/DequantizeLinear_output_0` |
| 1494 | conv_output | `integer_conv_ms` | `block_6.esa.conv3` | 1.86162 | 4.8653 | 6.31174 | 24.88% | `/model/block_6/esa/conv3/output_quant/DequantizeLinear_output_0` |
| 1513 | esa_resize | `integer_half_pixel_floor_resize` | `block_6.esa.resize` | 1.85606 | 4.82092 | 6.30813 | 24.94% | `/model/block_6/esa/Resize_output_0` |
| 1529 | conv_output | `integer_conv_ms` | `block_6.esa.conv_f` | 2.54999 | 11.1046 | 15.2047 | 32.77% | `/model/block_6/esa/conv_f/output_quant/DequantizeLinear_output_0` |
| 1534 | add_branch | `relay_mid_scale_add` | `block_6.esa.add.lhs_mid` | 1.8691 | 4.85898 | 6.34014 | 22.92% | `/model/block_6/esa/add/lhs_quant/DequantizeLinear_output_0` |
| 1539 | add_branch | `relay_mid_scale_add` | `block_6.esa.add.rhs_mid` | 2.54999 | 11.1046 | 15.2047 | 32.77% | `/model/block_6/esa/add/rhs_quant/DequantizeLinear_output_0` |
| 1540 | add_raw | `relay_mid_scale_add` | `block_6.esa.add.raw` | 2.33492 | 8.8123 | 17.3933 | 23.02% | `/model/block_6/esa/add/Add_output_0` |
| 1545 | add_output | `relay_mid_scale_add` | `block_6.esa.add` | 2.32471 | 8.83976 | 17.5027 | 23.49% | `/model/block_6/esa/add/output_quant/DequantizeLinear_output_0` |
| 1561 | conv_output | `integer_conv_ms` | `block_6.esa.conv4` | 1.3604 | 4.45011 | 28.7234 | 32.92% | `/model/block_6/esa/conv4/output_quant/DequantizeLinear_output_0` |
| 1568 | block_output | `propagated_block_output` | `block_6` | 0.694035 | 2.57452 | 32.7332 | 93.30% | `/model/block_6/esa/mul/output_quant/DequantizeLinear_output_0` |
| 1568 | esa_mul_output | `esa_fp16_sigmoid_mul` | `block_6.esa.mul` | 0.694035 | 2.57452 | 32.7332 | 93.30% | `/model/block_6/esa/mul/output_quant/DequantizeLinear_output_0` |
| 1584 | conv_output | `integer_conv_ms` | `conv_2` | 3.26937 | 13.0709 | 119.505 | 52.30% | `/model/conv_2/output_quant/DequantizeLinear_output_0` |
| 1589 | add_branch | `relay_mid_scale_add` | `add.lhs_mid` | 3.26937 | 13.0709 | 119.505 | 52.30% | `/model/add/lhs_quant/DequantizeLinear_output_0` |
| 1594 | add_branch | `relay_mid_scale_add` | `add.rhs_mid` | 0.600749 | 1.86727 | 2.2102 | 54.49% | `/model/add/rhs_quant/DequantizeLinear_output_0` |
| 1595 | add_raw | `relay_mid_scale_add` | `add.raw` | 3.31986 | 12.725 | 120.06 | 27.83% | `/model/add/Add_output_0` |
| 1600 | add_output | `relay_mid_scale_add` | `add` | 3.45639 | 13.4619 | 121.157 | 44.71% | `/model/add/output_quant/DequantizeLinear_output_0` |
| 1600 | stage_output | `propagated_tail_output` | `pre_upsampler` | 3.45639 | 13.4619 | 121.157 | 44.71% | `/model/add/output_quant/DequantizeLinear_output_0` |
| 1616 | conv_output | `integer_conv_ms` | `upsampler.0` | 5.92653 | 28.6452 | 105.032 | 34.57% | `/model/upsampler/upsampler.0/output_quant/DequantizeLinear_output_0` |
| 1617 | output | `output_uint8_tail` | `output_uint8` | 5.92608 | 29 | 105 | 34.88% | `output` |
| 1617 | stage_output | `output_uint8_tail` | `upsampler` | 5.92653 | 28.6452 | 105.032 | 34.57% | `output` |
