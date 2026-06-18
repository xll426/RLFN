# QDQ / QLinearConv Fusion Analysis

验证样本：

```text
/mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_v2/onnx_smoke/rlfn_x4_qat_v2_qdq.onnx
/mnt/d/molchip_SR/repos/RLFN/RLFNx4_qat_v2/onnx_smoke/rlfn_x4_qat_v2_qlinear_extended.onnx
```

## 结论

`QAT -> QDQ ONNX` 是可用的参数源，但 `ORT graph optimization -> QLinearConv` 只能部分融合，不能作为唯一输入。

统计：

```text
QDQ ONNX:
  Conv: 57
  QuantizeLinear: 231
  DequantizeLinear: 231

QDQ Conv pattern:
  Conv total: 57
  QDQ qlinear candidates: 56
  float Conv: 1, upsampler.0, because smoke uses --float-final-conv

ORT optimized ONNX:
  QLinearConv: 25
  remaining Conv: 32
  QLinearAdd: 6
  QLinearLeakyRelu: 18
```

这不是 ONNX 格式硬伤。ONNX 可以表达 `QLinearConv`；问题在于 ONNX Runtime 的优化器不是“完整 QDQ 到 QOperator 转换器”，它只覆盖一部分图拓扑。

## 没融合的主要位置

ORT 保留为 `Conv + Q/DQ` 的层主要集中在：

```text
conv_1
block_i.c1_r
block_i.c5
block_i.esa.conv1
block_i.esa.conv2
block_i.esa.conv_f
upsampler.0
```

其中 `upsampler.0` 是我们主动用 `--float-final-conv` 保留 float，所以不该融合。

其他没融合的层大多处在这些边界：

```text
1. residual / ESA 分支起点或汇合点
2. 一个 tensor 有多个消费者，例如 conv_1 skip、c5 同时进 ESA feature 和 attention path
3. MaxPool / Resize / Sigmoid / Mul float island 附近
4. ORT 已把部分 LeakyRelu/Add 转成 QLinear op，但没有把相邻所有 Conv 一起转掉
```

也就是说，ORT 的 pass 更像 runtime optimization：能融合线性链路就融合，遇到分支、跨量化边界、float island 或 pass 顺序限制时会保守地保留 QDQ。

## 能不能强行融合

可选方案：

```text
方案 A: 继续调 ORT optimization
  结果：已经试过 extended/all，QLinearConv 仍为 25。
  all 还会引入 NCHWc ReorderInput/ReorderOutput，不适合作为稳定 parser 输入。

方案 B: 用 onnxruntime.quantization 的 QOperator 量化
  问题：它更偏 PTQ/static quantization 流程，默认会重新校准或走 tensor overrides。
  如果强行接 QAT scale，需要额外维护所有 tensor override，复杂度不比自己解析 QDQ 低。

方案 C: 自己写 QDQ Conv -> QLinearConv graph rewrite
  可行：QDQ 图里 56 个 Conv 都有标准 DQ(input), DQ(weight), Conv, Q(output) pattern。
  但对 build 来说不是必须，因为 Relay builder 只需要 scale/weight/bias/M/S。

方案 D: 直接解析 QDQ pattern
  当前选择。
  优点：完整保留 QAT scale，不依赖 ORT pass 覆盖率。
  缺点：parser 要同时处理 QLinearConv 和 QDQ Conv 两种输入。
```

## 当前 parser 策略

`make_relay/qat_mixed_param_parser.py` 采用：

```text
1. 读取 QDQ ONNX 作为权威参数源。
2. 读取 ORT QLinear ONNX，只用于标注哪些层 ORT 能融合。
3. QLinearConv 层标记为 qlinear+qdq。
4. 未融合 Conv 直接解析 QDQ pattern。
5. 对 --float-final-conv 的 upsampler.0 标记为 float。
```

实际输出：

```text
total convs=57
counts={'qdq': 31, 'qlinear+qdq': 25, 'float': 1}
```

因此后续 Relay builder 应该从这个 mixed manifest / npz 取参数，而不是要求 ORT 生成全 QLinearConv 图。

