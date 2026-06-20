# Fixed Reference Diagnostic

This is a one-image diagnostic using the TyAssist artifact input. It is not the training validation set.

## Pair Distances

| reference | candidate | rmse | mae | p99 | max | exact_rate |
|---|---|---:|---:|---:|---:|---:|
| pure_ptq | mixed_ptq | 2.678527 | 1.839028 | 9.00 | 67.00 | 0.196613 |
| pure_ptq | qat | 0.000000 | 0.000000 | 0.00 | 0.00 | 1.000000 |
| mixed_ptq | pure_ptq | 2.678527 | 1.839028 | 9.00 | 67.00 | 0.196613 |
| mixed_ptq | qat | 2.678527 | 1.839028 | 9.00 | 67.00 | 0.196613 |

## Clean Eval Vs Fixed Float

| candidate | decision | clean_score | dirty_loss | psnr | rmse | p99 | flat_std |
|---|---|---:|---:|---:|---:|---:|---:|
| mixed_ptq | clean | 90.82 | 0.3852 | 49.52 | 0.8524 | 3.00 | 0.573 |
| pure_ptq | dirty | 63.18 | 1.8366 | 39.73 | 2.6306 | 9.00 | 1.828 |
| qat | dirty | 63.18 | 1.8366 | 39.73 | 2.6306 | 9.00 | 1.828 |
