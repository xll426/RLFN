# Evaluate Quant Results

`quant_clean_score` 越高越好，`dirty_loss` 越低越好。排序优先使用 `dirty_loss`。

## Ranking Validation

| check | value | expectation |
|---|---:|---|
| dirty_loss vs MSE Spearman | 0.0000 | 接近 1 表示 MSE 差的方案综合指标也差 |
| clean_score vs SNR Spearman | 0.0000 | 接近 1 表示 SNR 好的方案综合指标也好 |
| clean_score vs PSNR Spearman | 0.0000 | 接近 1 表示 PSNR 好的方案综合指标也好 |

## Summary

| rank | experiment | decision | clean | dirty | PSNR | SNR | RMSE | MSE | p99 | flat_std | flat>1 | HFENn | patch95 | >2 | u8_exact |
|---:|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | quick50_acc4_charb | dirty | 63.06 | 1.8442 | 39.67 | 32.18 | 2.6501 | 7.0228 | 9.00 | 1.828 | 40.95% | 0.714 | 4.596 | 23.79% | 19.97% |
