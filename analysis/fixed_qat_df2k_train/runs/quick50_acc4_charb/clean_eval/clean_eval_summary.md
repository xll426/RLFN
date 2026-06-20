# Clean Eval Summary

Reference for all rows: `tvm_float_out_0.npy`; lower `dirty_loss` and higher `quant_clean_score` are better.

| rank | name | decision | clean | dirty | psnr | rmse | p99 | flat_std | >2 | within1 |
|---:|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | mixed_ptq_vs_float | clean | 90.82 | 0.3852 | 49.52 | 0.8524 | 3.00 | 0.573 | 1.29% | 95.97% |
| 2 | pure_ptq_vs_float | dirty | 63.18 | 1.8366 | 39.73 | 2.6306 | 9.00 | 1.828 | 23.79% | 53.22% |
| 3 | qat_initial_vs_float | dirty | 63.18 | 1.8366 | 39.73 | 2.6306 | 9.00 | 1.828 | 23.79% | 53.22% |
| 4 | qat_quick50_vs_float | dirty | 63.06 | 1.8442 | 39.67 | 2.6501 | 9.00 | 1.828 | 23.79% | 53.25% |
