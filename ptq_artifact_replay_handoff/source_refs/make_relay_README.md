# make_relay

第一版 `rlfn_x4_build_relay.py` 复刻 TyTVM 已量化的 `quantized.onnx`，不是最终 QAT QLinearConv parser。

默认输入：

```text
/mnt/d/molchip_SR/repos/RLFN/RLFNx4_yint_nox255/outputs/nnp310/result/quantized.onnx
```

常用命令：

```bash
python rlfn_x4_build_relay.py --dry-run
python rlfn_x4_build_relay.py --dump-report
bash build_rlfn_x4_int8_replay.sh

python qat_mixed_param_parser.py \
  --qdq /mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_v2/onnx_smoke/rlfn_x4_qat_v2_qdq.onnx \
  --qlinear /mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_v2/onnx_smoke/rlfn_x4_qat_v2_qlinear_extended.onnx \
  --scales /mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_v2/onnx_smoke/rlfn_x4_qat_v2_quant_scales.json \
  --out-json /mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_v2/make_relay/out_qat_params/conv_params.json \
  --out-npz /mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_v2/make_relay/out_qat_params/conv_params.npz

python rlfn_x4_build_relay_qat.py --dry-run
bash build_rlfn_x4_qat_relay.sh
```

输出：

```text
out_rlfn_x4_int8_replay/
  quantized_replay_report.md
  rlfn_x4_int8_replay.json      # TVM 可用时
  rlfn_x4_int8_replay.relay     # TVM 可用时
  relay_visual.onnx             # RelayExporter 可用时
  *.ty / *.bin                  # deepeye 可用时
```

已验证输出以 `net_combine.bin` 为主；当前 `deepeye.make_netbin()` 没有额外生成 `.ty` 文件。

当前设计约束：

```text
1. 3x3 主干卷积按 TyTVM 的 nn.contrib_conv2d_winograd1d_without_weight_transform 复刻。
2. 若 TyTVM 环境没有该 Relay API，脚本会直接报错；不能把 Winograd 权重静默当普通 conv 权重。
3. Sigmoid 和 attention multiply 保持 TyTVM 当前 fp16 island。
4. Add、LeakyRelu、Resize 后的 requant 都按 quantized.onnx 中的 M/S 常量复刻。
```

## QAT mixed 参数源

`qat_mixed_param_parser.py` 是 QAT 参数源替换的第一步。它不要求 ORT 把所有 Conv 都融合成 `QLinearConv`：

```text
QLinearConv: 优先标记
QDQ Conv:    直接解析 DQ(input), DQ(weight), Conv, Q(output)
float Conv:  例如 --float-final-conv 下的 upsampler.0
```

早期 `--float-final-conv` smoke 输出：

```text
total convs=57
counts={'qdq': 31, 'qlinear+qdq': 25, 'float': 1}
arrays=226
```

当前 int8-final + parser-derived Winograd 输出见后面的
`2026-06-09 Winograd 参数前移到 parser`。

输出：

```text
out_qat_params/conv_params.json
  每层 Conv 的来源、scale、zero point、attrs、数组 key。

out_qat_params/conv_params.npz
  weight_int8 / bias_int32 / requant_multiplier_int16 / requant_shift_int32。
  eligible 3x3 stride1 conv 还会保存 winograd1d_weight_int8 /
  winograd1d_bias_int32 / winograd1d_requant_multiplier_int16 /
  winograd1d_requant_shift_int32。
  float layer 会保存 weight_float32 / bias_float32。
```

## QAT Relay builder

`rlfn_x4_build_relay_qat.py` 是新的 QAT Relay builder 分支。它不读取 TyTVM PTQ 的
`quantized.onnx`，也不复用 TyTVM 已经变换过的 Winograd 权重；它读取 mixed manifest
和 scale JSON，然后按 RLFN 拓扑手写 Relay：

```text
uint8 input
  -> optional input quant int8
  -> conv2d/int8 or winograd1d + bias(int32) + M/S requant + clip int8
  -> LeakyReLU
  -> residual Add
  -> ESA MaxPool/Resize
  -> ESA Sigmoid/Mul fp16 island + requant int8
  -> upsampler.0 + DepthToSpace x4
```

默认参数源当前指向 int8-final smoke：

```text
onnx_smoke_int8_final/rlfn_x4_qat_v2_qdq.onnx
onnx_smoke_int8_final/rlfn_x4_qat_v2_qlinear_extended.onnx
make_relay/out_qat_params_int8_final/conv_params.json
make_relay/out_qat_params_int8_final/conv_params.npz
```

已验证：

```text
python rlfn_x4_build_relay_qat.py --dry-run
  conv layers: quantized=57 float=0

bash build_rlfn_x4_qat_relay.sh
  OK: rlfn_x4_qat_relay.relay
  OK: rlfn_x4_qat_relay.json
  OK: relay_visual.onnx
```

早期直接手写普通 `nn.conv2d` 全图时，`deepeye.make_netbin()` 会在 fusion
stitching 阶段报 `OP not recognized in graph`。这不是 mixed parser 或 Relay
语法问题，而是 TyTVM 后端对图形模式很挑：旧 PTQ replay 能出 bin，是因为它复刻了
TyTVM lowered graph，其中 3x3 主干多为
`nn.contrib_conv2d_winograd1d_without_weight_transform`、PTQ-style add、native
LeakyReLU right shift、以及固定的量化边界。

## 2026-06-09 QAT Relay 二分记录

先尝试 1：按 TyTVM PTQ 的 Winograd1D 路径复刻。

实现：

```text
--no-winograd1d 默认关闭，即默认启用 winograd1d
eligible 3x3 convs: 27
op: nn.contrib_conv2d_winograd1d_without_weight_transform
weight probe: normal int8 OIHW -> U = weight @ G.T -> int8 OIH(3)x4
```

结论：

```text
Winograd1D 本身不是 blocker。
只打开 Winograd1D，全图仍会在 deepeye fusion stitching 报 OP not recognized。
conv1-only + --skip-input-quant 可以出 net_combine.bin。
```

关键发现 1：输入量化边界必须贴近 PTQ。

```text
显式 uint8 -> cast/right_shift -> int8 输入量化会让 conv1-only 失败。
--skip-input-quant 让 conv_1 直接消费 uint8 后，conv1-only 成功。
```

先尝试 2：二分 partial build。

已加调试参数：

```text
--num-blocks 1..6
--stop-after conv1|block_c1|block_c2|block_c3|block_add|block_c5|
             esa_c1|esa_pool|esa_c3|esa_c3_resize|esa_add|esa_conv4|
             esa_out|blocks|conv2|global_add|upsample
```

关键发现 2：LeakyReLU 不能按 QAT act output scale 额外 requant。

失败形态：

```text
conv -> requant -> LeakyReLU -> extra QAT act-scale requant -> next conv
```

可编译形态：

```text
conv -> requant -> clip int8
nn.leaky_relu(x, alpha=102, out_dtype="int32")
nn.relu_right_shift(..., 11, out_dtype="int32")
clip int8
```

也就是使用：

```bash
QAT_RELAY_EXTRA_ARGS='--skip-input-quant --leaky-keep-input-scale ...' \
  bash build_rlfn_x4_qat_relay.sh
```

训练侧约束：LeakyReLU 输出 fake quant scale 要和前一层 conv 输出 scale 统一，或者 export/parser 阶段把这个 requant 折叠掉；不要在 Leaky 后单独插一个 scale-changing requant。

关键发现 3：Residual/ESA Add 要按 PTQ-style 分段。

失败形态：

```text
lhs/rhs 直接 requant 到 output scale -> int64 add -> clip
```

可编译形态：

```text
lhs -> multiply(int8) -> round_right_shift(int32) -> clip int8
rhs -> multiply(int8) -> round_right_shift(int32) -> clip int8
add(lhs, rhs, out_dtype="int32")
multiply(int16) -> round_right_shift(int64) -> clip int8
```

当前验证结果：

```text
PASS  --skip-input-quant --leaky-keep-input-scale --stop-after conv1
PASS  --skip-input-quant --leaky-keep-input-scale --num-blocks 1 --stop-after block_c5
PASS  --skip-input-quant --leaky-keep-input-scale --num-blocks 1 --stop-after esa_pool
PASS  --skip-input-quant --leaky-keep-input-scale --num-blocks 1 --stop-after esa_c3_resize
PASS  --skip-input-quant --leaky-keep-input-scale --num-blocks 1 --stop-after esa_add
PASS  --skip-input-quant --leaky-keep-input-scale --num-blocks 1 --stop-after esa_conv4
PASS  --skip-input-quant --leaky-keep-input-scale --num-blocks 1 --stop-after blocks
PASS  --skip-input-quant --leaky-keep-input-scale --num-blocks 2 --stop-after blocks
```

`num-blocks=2` 产物：

```text
make_relay/out_rlfn_x4_qat_relay/net_combine.bin        4,037,272 bytes
make_relay/out_rlfn_x4_qat_relay/net_combine_no_list.bin  408,896 bytes
Total Cycles: 23555484
```

下一步：

```text
1. 对比 parser-derived Winograd Relay 输出和 PyTorch/QDQ ONNX 输出，做逐层数值误差定位。
2. 对最终 uint8 输出边界做和部署输入输出一致的数值校准。
3. 若误差集中在 Winograd transform，检查 TyTVM 的 G 矩阵/rounding/scale 选择是否还需完全复刻。
```

## 2026-06-09 scale 追踪显式化

问题通俗说：

```text
int8 张量里的数字本身不是最终真实值。
真实值约等于 int8_value * scale。

所以每条边都要知道自己的 scale。否则两个 int8 张量看起来都是 37，
但一个 scale=0.02，另一个 scale=0.005，真实值就是 0.74 和 0.185。
直接 add 或直接喂给下游 conv，数值语义就是错的，TyTVM pattern 也容易断。
```

这次把 builder 内部的裸 Relay expr 改成了 `QTensor(expr, scale, dtype, name)`。
每个函数返回的不只是 Relay 表达式，还带着当前这条边的量化单位：

```text
conv_int8_q:
  输出 scale = 当前 Conv 的 y_scale。

LeakyReLU:
  使用 TyTVM native LeakyReLU + relu_right_shift。
  在 --leaky-keep-input-scale 下，输出 scale 不变。
  也就是 LeakyReLU 不再额外制造一个新的 QAT act scale。

Add:
  lhs/rhs 各自拿自己的 QTensor.scale。
  先把其中需要调整的分支 requant 到共同 add 单位。
  int32 add。
  add 后再 requant 到这个 Add 输出应该使用的 scale。

MaxPool:
  只选最大值，不改变单位，所以 scale 不变。

Resize:
  只做空间重采样，不改变单位，所以 scale 不变。

Sigmoid:
  当前沿用 TyTVM/PTQ 的 LUT/fp16 island。
  mask 进入 sigmoid 前有自己的 int8 scale，LUT 输出是 fp16 mask。

ESA multiply:
  feature 分支先用 feature.scale 转 fp16。
  sigmoid mask 是 fp16。
  fp16 multiply 后再量化回 block.esa.mul.output_quant 对应的 int8 scale。

PixelShuffle:
  reshape/transpose 只是搬位置，不改变单位，所以 scale 不变。
```

这样做解决的是“不要靠猜某个 layer 名字的 scale”。以前 block residual 里有
`block_1` 这类特判，本质是在补一条丢失的边信息；现在每条边自己携带 scale，
6 个 block 串起来后，`conv2`、`global_add`、`upsample` 都可以继续按真实边界构图。

扩展验证结果：

```text
PASS  --skip-input-quant --leaky-keep-input-scale --num-blocks 6 --stop-after blocks
      Total Cycles: 70193836
      net_combine.bin: 11,607,826 bytes

PASS  --skip-input-quant --leaky-keep-input-scale --stop-after conv2
      Total Cycles: 71412396
      net_combine.bin: 11,873,450 bytes

PASS  --skip-input-quant --leaky-keep-input-scale --stop-after global_add
      Total Cycles: 72282860
      net_combine.bin: 12,166,305 bytes

PASS  --skip-input-quant --leaky-keep-input-scale --stop-after upsample
      Total Cycles: 72812408
      net_combine.bin: 12,875,577 bytes
```

目前可以确定：

```text
1. 6 个 RLFN block 内部的 residual add、ESA add、maxpool、resize、sigmoid LUT、
   feature multiply 都能被 TyTVM 后端接受。
2. block 输出接 conv2 没有 scale 断点。
3. conv2 输出和 conv1 skip 做 global_add 时，显式分支 requant 能被 FusionS 接受。
4. upsample tail conv + PixelShuffle 的 reshape/transpose 结构也能出 bin。
```

## 2026-06-09 Winograd 参数前移到 parser

```text
目标：
  不再让 Relay builder 临时把 int8 OIHW weight 做 Winograd transform。
  mixed parser 从 QAT QDQ Conv 的 float weight 直接生成 Winograd 参数。
```

parser 现在对所有 eligible conv 额外做：

```text
1. 从 QDQ weight path 解析 QAT float weight。
2. 对 3x3 float weight 做 TyTVM Winograd1D transform:
     U = W @ G.T
   形状从 O,I,3,3 变成 O,I,3,4。
3. 从 transformed float weight 按 output channel 重新推导 weight scale:
     winograd_w_scale[c] = max(abs(U[c])) / 127
4. 用这个新 scale 量化 transformed weight:
     winograd1d_weight_int8
5. 用 input activation scale 和 winograd_w_scale 重新量化 bias:
     bias_int32 = round(float_bias / (x_scale * winograd_w_scale))
6. 用同一套 scale 重新推导 Conv 输出 requant:
     M_real = x_scale * winograd_w_scale / y_scale
     M/S = choose_ms(M_real)
```

重新生成参数：

```bash
python RLFNx4_qat_v2/make_relay/qat_mixed_param_parser.py \
  --qdq RLFNx4_qat_v2/onnx_smoke_int8_final/rlfn_x4_qat_v2_qdq.onnx \
  --qlinear RLFNx4_qat_v2/onnx_smoke_int8_final/rlfn_x4_qat_v2_qlinear_extended.onnx \
  --scales RLFNx4_qat_v2/onnx_smoke_int8_final/rlfn_x4_qat_v2_quant_scales.json \
  --out-json RLFNx4_qat_v2/make_relay/out_qat_params_int8_final/conv_params.json \
  --out-npz RLFNx4_qat_v2/make_relay/out_qat_params_int8_final/conv_params.npz
```

当前 parser 输出：

```text
total convs=57
counts={'qdq': 31, 'qlinear+qdq': 26}
arrays=336
winograd1d eligible layers=27

示例：
conv_1.winograd1d_weight_int8: shape=(48, 1, 3, 4), dtype=int8
conv_1.winograd1d_bias_int32:  shape=(48,), dtype=int32
conv_1.winograd1d_requant_multiplier_int16: shape=(48, 1, 1), dtype=int16
conv_1.winograd1d_requant_shift_int32:      shape=(48, 1, 1), dtype=int32
```

builder 变化：

```text
Winograd enabled:
  直接读取 parser 生成的 winograd1d_weight_int8 / bias / M / S。
  不再调用 builder 内部的 weight transform probe。

Plain conv:
  仍读取普通 weight_int8 / bias_int32 / M / S。
```

验证：

```text
python -m py_compile \
  RLFNx4_qat_v2/make_relay/qat_mixed_param_parser.py \
  RLFNx4_qat_v2/make_relay/rlfn_x4_build_relay_qat.py
PASS

python RLFNx4_qat_v2/make_relay/rlfn_x4_build_relay_qat.py --dry-run
PASS, winograd1d enabled=True eligible=27

QAT_RELAY_EXTRA_ARGS='--skip-input-quant --leaky-keep-input-scale --stop-after upsample' \
  bash RLFNx4_qat_v2/make_relay/build_rlfn_x4_qat_relay.sh
PASS
Total Cycles: 72812408
net_combine.bin: 12,875,577 bytes
```

## 2026-06-09 QDQ/PyTorch vs Relay replay 误差定位

新增脚本：

```bash
python RLFNx4_qat_v2/make_relay/compare_qdq_relay_replay.py
```

输入使用真实 Y plane：

```text
data/akiyo_cif_240x160.yuv
shape=(1,1,160,240)
range=(1,226)
mean=90.236
```

脚本对比口径：

```text
1. PyTorch QAT checkpoint: 训练时 fake quant 图。
2. QDQ ONNX: export_rlfn_qdq.py 导出的 QDQ 图，ORT CPU 跑。
3. qat_like_plain:
   input / conv / leaky / add / ESA 都按 QAT fake quant 边界 replay。
4. relay_*:
   按当前 Relay builder 的 int8 边界 replay：
     LeakyReLU keep input scale
     Add 做 PTQ-style branch requant
     ESA sigmoid/mul 用 fp16 island
5. wino_inv_*:
   从 parser 生成的 transformed int8 Winograd weight 反推等效 3x3 float weight。
   这是 Winograd transform scale/rounding 的近似隔离，不等价于 TyTVM contrib Winograd1D 的逐步整数实现。
```

关键结果：

```text
PyTorch vs QDQ ONNX:
  max=30.3359 mean=1.53937 rmse=2.21408 p99=6.50056

Final float error vs QDQ ONNX:
  qat_like_plain              mean=1.60535 rmse=2.32346 p99=6.50056
  relay_plain_qat_input       mean=3.15133 rmse=6.04230 p99=28.1691
  relay_plain_uint8_input     mean=70.1252 rmse=78.0639 p99=130.011
  wino_inv_qat_bounds         mean=1.95906 rmse=2.97313 p99=8.66742
  wino_inv_relay_qat_input    mean=3.26787 rmse=6.20423 p99=28.1691

Delta between replay variants:
  conv M/S rounding:
    mean=1.59191 rmse=2.38865 p99=6.50056
  winograd transform only:
    mean=1.77966 rmse=2.59552 p99=6.50056
  relay bounds conv rounding:
    mean=1.37001 rmse=1.95129 p99=4.33371
  winograd under relay bounds:
    mean=1.15902 rmse=1.73584 p99=4.33371
  input boundary:
    mean=71.5404 rmse=79.3858 p99=132.178
  Relay leaky keep-scale:
    mean=2.72671 rmse=5.61340 p99=26.0022
  Relay add requant:
    mean=1.57752 rmse=2.15917 p99=4.33371
  ESA fp16 island:
    mean=0.802099 rmse=1.39588 p99=4.33371
```

当前判断：

```text
1. 最大误差不是 Winograd，也不是 ESA fp16，而是 input boundary。
   relay_plain_uint8_input 直接把 uint8 pixel 喂给 conv_1，但 Conv M/S 仍来自 QAT 的 x_scale。
   这会在 conv_1 就把误差放大：
     conv_1 stage mean=6.1052, p99=53.114

2. 如果输入按 QAT signed activation quant 对齐，Relay 边界总误差主要来自 LeakyReLU keep-scale：
     Leaky keep-scale mean=2.72671
     Add requant mean=1.57752
     ESA fp16 mean=0.802099

3. Winograd transform scale/rounding 目前看是中等量级：
     QAT bounds 下 mean=1.77966
     Relay bounds 下 mean=1.15902
   它会增加误差，但不是当前最主要问题。

4. PyTorch QAT 和 QDQ ONNX 本身不是 bit-exact：
     mean=1.53937, p99=6.50056
   所以后续判断要用 delta between variants，而不是只看绝对 output error。
```

下一步建议：

```text
A. 先修 input boundary：
   不要在最终候选里使用 --skip-input-quant。
   或者如果部署输入必须 uint8 direct，就要重新推导 conv_1 的 x_scale/M/S，使第一层语义和 QDQ 输入一致。

B. 再处理 LeakyReLU：
   当前 --leaky-keep-input-scale 是为了贴 TyTVM PTQ lowering，但它和 QAT act.output_quant scale 不一致。
   如果后端允许，优先用 expanded LeakyReLU 并 requant 到 QAT act scale。

C. Add requant 暂时接受，但需要继续看每个 block.add / esa.add 哪个贡献最大。

D. ESA fp16 island 不是主因，可以后置。

E. Winograd 需要后续写 exact Winograd1D Python replay 或跑 TyTVM runtime dump，确认 transformed int8 weight 的 backend 算法 rounding。
```

## 2026-06-10 input boundary 修正和 LeakyReLU 尝试

目标：

```text
1. 先修最大误差源 input boundary。
2. 再验证 LeakyReLU 是否能改成 QAT act output scale。
```

### input boundary 为什么不能直接打开输入量化

尝试去掉 `--skip-input-quant`：

```bash
QAT_RELAY_EXTRA_ARGS='--leaky-keep-input-scale --stop-after upsample' \
  bash RLFNx4_qat_v2/make_relay/build_rlfn_x4_qat_relay.sh
```

Relay 会在输入和 `conv_1` 中间插入一段显式量化：

```text
uint8 input
  -> cast int32
  -> multiply
  -> round_right_shift
  -> clip int8
  -> conv_1
```

这条路语义更接近 QAT，但 TyTVM fusion/stitching 失败：

```text
TVMError: OP not recognized in graph.
```

具体原因是第一层前面多出来的 `cast/mul/shift/clip` 会变成独立 atomic op，
FusionS 能生成 graph，但 `deepeye.make_netbin()` 在子图拼接阶段找不到对应节点。
所以“最终候选不用 `--skip-input-quant`”目前不是可编译路径。

### 当前采用的修法：uint8 direct input + 重算 conv_1 参数

保留后端已经验证过的图结构：

```text
uint8 input -> conv_1
```

但是不再沿用 QAT signed input scale 去算 `conv_1` 的 bias 和 requant。
mixed parser 额外为 `conv_1` 生成一套 direct uint8 输入参数：

```text
conv_1.uint8_direct_bias_int32
conv_1.uint8_direct_requant_multiplier_int16
conv_1.uint8_direct_requant_shift_int32
conv_1.uint8_direct_winograd1d_bias_int32
conv_1.uint8_direct_winograd1d_requant_multiplier_int16
conv_1.uint8_direct_winograd1d_requant_shift_int32
```

这套参数使用：

```text
x_scale = 1.0
w_scale = QAT/Winograd parser weight scale
bias_scale = x_scale * w_scale
requant_scale = x_scale * w_scale / y_scale
```

也就是让 `conv_1` 承认输入就是原始 Y 像素值，而不是假装输入已经经过
QAT activation quant。

重新生成参数：

```bash
python RLFNx4_qat_v2/make_relay/qat_mixed_param_parser.py \
  --onnx RLFNx4_qat_v2/onnx_smoke_int8_final/rlfn_x4_qat_v2_qlinear_extended.onnx \
  --out-dir RLFNx4_qat_v2/make_relay/out_qat_params_int8_final
```

结果：

```text
[QAT parser] total convs=57 counts={'qdq': 31, 'qlinear+qdq': 26}
[QAT parser] arrays=342
```

### replay 对比结果

重新跑：

```bash
python RLFNx4_qat_v2/make_relay/compare_qdq_relay_replay.py
```

核心变化：

```text
relay_plain_uint8_input vs QDQ:
  mean=70.1252 rmse=78.0639 p99=130.011

relay_plain_uint8_fixed vs QDQ:
  mean=3.24335 rmse=6.10325 p99=28.1691

relay_plain_qat_input vs QDQ:
  mean=3.15133 rmse=6.04230 p99=28.1691

wino_inv_relay_fixed vs QDQ:
  mean=3.33202 rmse=6.24044 p99=28.1691
```

第一层局部误差：

```text
relay_plain_uint8_input conv_1:
  mean=6.1052 p99=53.114

relay_plain_uint8_fixed conv_1:
  mean=0.060494 p99=1.0214
```

delta：

```text
uint8 direct conv1 fix:
  mean=71.522 rmse=79.3974 p99=132.178

fixed uint8 vs QAT input:
  mean=1.26235 rmse=1.83575 p99=4.33371

fixed uint8 plus wino:
  mean=1.39805 rmse=1.98325 p99=4.33371
```

通俗讲：

```text
之前最大问题是第一层拿错了尺子。
输入是 0..255 的 uint8 像素，但 conv_1 的 M/S 按 QAT 激活 scale 算。
这等于卷积累加值和 requant 比例不在同一个量纲里，误差从 conv_1 开始被放大。

现在把 conv_1 的 bias/M/S 按 uint8 direct input 重算，第一层误差从 p99=53 降到 p99=1。
最终整体误差也回到和 QAT-input replay 接近的水平。
```

### 可编译候选

当前可编译候选命令：

```bash
QAT_RELAY_EXTRA_ARGS='--skip-input-quant --conv1-uint8-direct-params --leaky-keep-input-scale --stop-after upsample' \
  bash RLFNx4_qat_v2/make_relay/build_rlfn_x4_qat_relay.sh
```

结果：

```text
PASS
Total Cycles: 72812408
out_rlfn_x4_qat_relay/net_combine.bin: 12,875,577 bytes
```

注意：builder 里的 `deepeye.make_netbin()` 当前会 catch exception 并打印 `[Skip]`，
所以不能只看 shell exit code，必须检查输出目录里是否真的有新的 `net_combine.bin`。

### LeakyReLU 两条修法都暂时不可编译

尝试 1：expanded LeakyReLU，显式拆成 `max/min/requant/add`，希望输出回到 QAT act scale。

```bash
QAT_RELAY_EXTRA_ARGS='--skip-input-quant --conv1-uint8-direct-params --expanded-leaky --stop-after upsample --out-dir make_relay/out_rlfn_x4_qat_relay_expanded_leaky --model-name rlfn_x4_qat_relay_expanded_leaky' \
  bash RLFNx4_qat_v2/make_relay/build_rlfn_x4_qat_relay.sh
```

结果：

```text
Relay/json/visual ONNX 已生成。
deepeye.make_netbin() 失败：
TVMError: OP not recognized in graph.
没有 net_combine.bin。
```

尝试 2：使用 native `nn.leaky_relu`，但后面 requant 到 QAT act output scale。

```bash
QAT_RELAY_EXTRA_ARGS='--skip-input-quant --conv1-uint8-direct-params --stop-after upsample --out-dir make_relay/out_rlfn_x4_qat_relay_native_requant_leaky --model-name rlfn_x4_qat_relay_native_requant_leaky' \
  bash RLFNx4_qat_v2/make_relay/build_rlfn_x4_qat_relay.sh
```

结果：

```text
Relay/json/visual ONNX 已生成。
deepeye.make_netbin() 同样失败：
TVMError: OP not recognized in graph.
没有 net_combine.bin。
```

当前结论：

```text
1. input boundary 已经用 conv_1 uint8-direct 参数修掉，并且能编译。
2. LeakyReLU 的误差确实是第二大头，但图级显式修法会破坏当前 TyTVM 可编译结构。
3. 现阶段最终候选继续使用 --leaky-keep-input-scale。
4. 后续更稳的 Leaky 方向不是继续硬插 requant，而是：
   - 训练/QAT 端把 Leaky 输出 scale 策略改成 keep input scale；
   - 或者确认 TyTVM 是否有可融合的 Leaky+requant 写法；
   - 或者拿 backend 支持的 atomic op 组合重新写一个受控 Leaky island。
5. Add requant、ESA fp16、Winograd exact replay 可以放到 Leaky 之后继续排。
```

## 2026-06-10 QAT 侧 Leaky keep-scale 对齐

已把训练/导出侧的 `QuantLeakyRelu.output_quant` 默认绑定到前一层 Conv 的
`output_quant`：

```text
block_i.act.output_quant   <- block_i.c1_r.output_quant
block_i.act_1.output_quant <- block_i.c2_r.output_quant
block_i.act_2.output_quant <- block_i.c3_r.output_quant
```

这样 QAT fake quant、导出的 scale JSON、以及当前可编译 Relay 的
`--leaky-keep-input-scale` 使用同一套 Leaky 输出单位。需要复现旧策略时，训练可加：

```bash
python train_rlfn_qat_v2.py --no-leaky-keep-input-scale ...
```

smoke 验证：

```text
python -m py_compile quant_ops.py rlfn_qat_model.py train_rlfn_qat_v2.py \
  export_rlfn_qdq.py make_relay/compare_qdq_relay_replay.py
PASS

1-step smoke train:
  /tmp/RLFN_X4_QAT_V2_LEAKY_KEEP_SMOKE/best.pth
  config: leaky_keep_input_scale=True

export QDQ:
  checked 18 exported leaky scales: all equal to preceding conv output scale

ORT optimize:
  QLinearConv: 26
  QLinearLeakyRelu: 18

parser:
  total convs=57 counts={'qdq': 31, 'qlinear+qdq': 26}
  arrays=342

Relay dry-run:
  conv layers: quantized=57 float=0
  winograd1d enabled=True eligible=27
```

smoke compare 结果显示 Leaky keep-scale 的 delta 已下降：

```text
旧记录 Relay leaky keep-scale:
  mean=2.72671 rmse=5.61340 p99=26.0022

本次 smoke Relay leaky keep-scale:
  mean=1.59895 rmse=2.52886 p99=6.50056
```

注意：这次是 1-step smoke checkpoint，不是正式重训模型。下一步应使用正式训练配置重训/
校准后重新导出，再用同一套 compare/parser/build 流程评估 Add、ESA fp16、Winograd
和最终 uint8 输出校准。

## 2026-06-10 本机 Docker/TyTVM 验证方式

本机已有 TyTVM docker 镜像：

```text
113.100.143.90:8091/dengine/tytvm:v0.36
```

`make_relay/build_rlfn_x4_qat_relay.sh` 已参数化，默认路径保持不变，也可以通过环境变量
指定正式训练导出的参数源：

```bash
QAT_PARAMS_JSON=make_relay/out_qat_params_leaky_keep/conv_params.json \
QAT_PARAMS_NPZ=make_relay/out_qat_params_leaky_keep/conv_params.npz \
QAT_SCALES_JSON=onnx_leaky_keep/rlfn_x4_qat_v2_quant_scales.json \
QAT_RELAY_OUT_DIR=make_relay/out_rlfn_x4_qat_relay_leaky_keep \
QAT_RELAY_MODEL_NAME=rlfn_x4_qat_relay_leaky_keep \
QAT_RELAY_EXTRA_ARGS='--skip-input-quant --conv1-uint8-direct-params --leaky-keep-input-scale --stop-after upsample' \
  bash make_relay/build_rlfn_x4_qat_relay.sh
```

新增端到端精度流水线脚本：

```bash
tools/run_qat_precision_pipeline.sh
```

常用方式：

```bash
# 使用已有正式 checkpoint：export -> ORT optimize -> parser -> compare -> Relay dry-run
CHECKPOINT=/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_V2_Y_LEAKY_KEEP/best.pth \
  tools/run_qat_precision_pipeline.sh

# 同时在本机 Docker/TyTVM 里 build netbin
RUN_DOCKER_BUILD=1 \
CHECKPOINT=/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_V2_Y_LEAKY_KEEP/best.pth \
  tools/run_qat_precision_pipeline.sh

# 从正式配置重训开始跑全流程
RUN_TRAIN=1 RUN_DOCKER_BUILD=1 \
TRAIN_DIR=/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_V2_Y_LEAKY_KEEP \
  tools/run_qat_precision_pipeline.sh
```

本机 Docker build 已用当前默认 int8-final 参数实际验证：

```text
QAT_RELAY_EXTRA_ARGS='--skip-input-quant --conv1-uint8-direct-params --leaky-keep-input-scale --stop-after upsample'

PASS
Total Cycles: 72812408
make_relay/out_rlfn_x4_qat_relay/net_combine.bin: 12,875,577 bytes
make_relay/out_rlfn_x4_qat_relay/net_combine_no_list.bin: 1,314,544 bytes
```

## 2026-06-10 当前工作记录和判断逻辑

### 已经真正做完的事情

当前不是只有脚本草稿，下面这些链路都已经实际跑过：

```text
1. PTQ quantized.onnx replay:
   quantized.onnx -> hand-written Relay -> deepeye netbin
   PASS, net_combine.bin: 12,671,601 bytes

2. QAT QDQ/QLinear 参数源:
   PyTorch QAT checkpoint -> QDQ ONNX -> ORT extended optimize
   QLinearConv 只融合一部分，所以 parser 必须同时支持 QDQ Conv 和 QLinearConv。

3. mixed parser:
   total convs=57
   counts={'qdq': 31, 'qlinear+qdq': 26}
   arrays=342
   Winograd eligible=27

4. QAT Relay builder:
   读取 conv_params.json/npz + quant_scales.json
   手写 RLFN 拓扑
   PASS dry-run

5. QAT Relay TyTVM build:
   --skip-input-quant
   --conv1-uint8-direct-params
   --leaky-keep-input-scale
   --stop-after upsample
   PASS, net_combine.bin: 12,875,577 bytes

6. QAT 训练/导出侧 Leaky keep-scale:
   18 个 QuantLeakyRelu.output_quant 绑定到前一层 Conv output_quant。
   QDQ export 后已检查 18 个 scale 全部相等。

7. 本机可重复执行环境:
   Docker 镜像已存在。
   build_rlfn_x4_qat_relay.sh 已参数化。
   tools/run_qat_precision_pipeline.sh 已新增。
```

### 为什么当前图结构是这个样子

TyTVM 后端对图模式很敏感。原则是：

```text
能用 PTQ replay 已证明可编译的 pattern，就不要随便换成更“理论正确”的 Relay 写法。
如果数值语义和 QAT 不一致，优先从参数或训练/export scale 策略上对齐。
只有确认后端能接受时，才改 Relay op 结构。
```

这就是为什么最终候选不是：

```text
uint8 -> explicit input quant -> conv_1
conv -> Leaky -> extra requant to QAT act scale
```

而是：

```text
uint8 -> conv_1，配套 conv_1 uint8-direct 参数
conv -> native Leaky keep-scale，配套 QAT 训练/export 也 keep-scale
```

通俗说：

```text
后端喜欢的“管道形状”不要动。
如果尺子不对，就换参数里的尺子；
如果训练里多换了一把尺子，就让训练也少换一次尺子。
```

### 当前 compare 里怎么看问题

`compare_qdq_relay_replay.py` 不是为了给一个最终 PSNR，而是为了二分每类误差来源。

重点看这些 delta：

```text
input boundary:
  relay_plain_qat_input -> relay_plain_uint8_input
  用来判断第一层输入量纲是否错。

uint8 direct conv1 fix:
  relay_plain_uint8_input -> relay_plain_uint8_fixed
  用来确认 conv_1 uint8-direct 参数是否修掉第一层问题。

Relay leaky keep-scale:
  qat_like_plain -> relay_leaky_only
  用来判断 Leaky keep-scale 和 QAT fake quant 的差距。

Relay add requant:
  relay_leaky_only -> relay_leaky_add_fp32esa
  用来判断 residual/ESA add 的 PTQ-style branch requant 误差。

ESA fp16 island:
  relay_leaky_add_fp32esa -> relay_plain_qat_input
  用来判断 sigmoid/mul fp16 island 的误差。

winograd under relay bounds:
  relay_plain_float_qat_input -> wino_inv_relay_qat_input
  用来粗略判断 Winograd transform/scale/rounding 影响。
```

旧记录里最大问题是 input boundary：

```text
relay_plain_uint8_input vs QDQ:
  mean=70.1252 rmse=78.0639 p99=130.011
```

修 `conv_1` uint8-direct 参数后：

```text
relay_plain_uint8_fixed vs QDQ:
  mean=3.24335 rmse=6.10325 p99=28.1691
```

然后剩下的大头转移到 Leaky/Add/ESA/Winograd。

### Leaky keep-scale 这一步的意义

这一步不是为了让 1-step smoke 模型本身精度好，而是为了让训练/export 的量化边界和
TyTVM 可编译 Relay 边界一致。

旧策略：

```text
Conv output scale = A
Leaky output fake quant scale = B
Relay native Leaky 实际继续使用 A
```

新策略：

```text
Conv output scale = A
Leaky output fake quant scale = A
Relay native Leaky 也使用 A
```

因此新策略下，后续正式训练会直接适应后端可编译的 Leaky 行为，不需要在 Relay 里插入
TyTVM 不接受的额外 requant。

### 正式重训后怎么判断是否继续

正式训练完成后，按下面顺序看结果：

```text
1. export 是否成功：
   rlfn_x4_qat_v2_qdq.onnx
   rlfn_x4_qat_v2_quant_scales.json
   rlfn_x4_qat_v2_export_meta.json

2. ORT optimize 是否退化：
   QLinearConv 应该仍约 26。
   QLinearLeakyRelu 应该仍是 18。

3. parser 是否完整：
   total convs=57
   float=0
   arrays=342 左右
   winograd eligible=27

4. compare 是否显示 input boundary 已经稳定：
   relay_plain_uint8_input 仍会很差，这是预期。
   relay_plain_uint8_fixed 应该接近 relay_plain_qat_input。

5. Docker build 是否成功：
   必须实际检查 net_combine.bin 是否刷新。
   不要只看 shell exit code，因为 builder 可能 catch deepeye exception 后继续。

6. 如果 build 成功，再看下一大 delta：
   - 如果 Add 最大，继续细分 block_i.add / block_i.esa.add。
   - 如果 ESA fp16 最大，比较 fp32/fp16 sigmoid 和 multiply 的量化回写。
   - 如果 Winograd 最大，写 exact Winograd1D Python replay 或做 backend dump。
   - 如果 final uint8 最大，检查 PixelShuffle 后 scale/clip/round/cast。
```

### 当前推荐执行命令

正式从头训练并完成本机 Docker build：

```bash
cd /mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_v2

RUN_TRAIN=1 RUN_DOCKER_BUILD=1 \
TRAIN_DIR=/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_V2_Y_LEAKY_KEEP \
  tools/run_qat_precision_pipeline.sh
```

如果正式训练已经完成，只重跑导出/parser/compare/build：

```bash
cd /mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_v2

RUN_DOCKER_BUILD=1 \
CHECKPOINT=/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_V2_Y_LEAKY_KEEP/best.pth \
  tools/run_qat_precision_pipeline.sh
```

如果只想先看精度 compare，不跑 Docker：

```bash
CHECKPOINT=/mnt/d/molchip_SR/experiments/RLFN_X4_QAT_V2_Y_LEAKY_KEEP/best.pth \
  tools/run_qat_precision_pipeline.sh
```
