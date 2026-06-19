# QAT Ablation Validation Summary

This table records only QAT training ablations. It intentionally excludes PTQ
pure INT and mixed-best references, because those are external compiled
artifacts rather than trainable QAT checkpoints.

Validation protocol for all rows:

```text
valid set: /mnt/d/molchip_SR/datasets/DF2K_valid_HR
valid LR:  /mnt/d/molchip_SR/datasets/DF2K_valid_LR_bicubic/X4
val_max_images=20
val_lr_crop_size=160
historical best_metric=teacher_clean_score
```

Note: `teacher_clean_score` was used by the historical runs listed below. For
new training runs, use direct metrics such as `psnr_y` or `teacher_rmse`; do not
select `best.pth` by composite clean score.

| experiment | change | best epoch | PSNR-Y | historical HR clean | historical teacher clean | backend loss | result | conclusion |
|---|---|---:|---:|---:|---:|---:|---|---|
| `RLFN_X4_QAT_RELAY_FIRST` | first relay-first QAT; backend distill `0.25`; raw feature `0.1`; init from FP32 | 1 | 26.292501 | 25.116690 | 34.361571 | 2.320432 | worse than v2 | early short run, not a good recipe |
| `RLFN_X4_QAT_RELAY_FIRST_FT` | continue from `QAT_V2_Y_LEAKY_KEEP`; backend distill `1.0`; raw feature `0.1`; before final ESA interpretation | 9 | 26.611118 | 26.309819 | 40.163736 | 1.865981 | score high but caveat | later analysis found ESA conv3 calibration collapse in export path |
| `RLFN_X4_QAT_RELAY_FIRST_FT_v2` | fixed ESA conv3 calibration collapse; backend distill `1.0`; raw feature `0.1` | 9 | 26.689440 | 26.376949 | 40.000205 | 1.982804 | baseline best | best confirmed QAT recipe so far |
| `RLFN_X4_QAT_RELAY_FIRST_FT_v3_no_feature` | feature loss disabled; backend distill `1.0` | 1 | 26.436001 | 25.494503 | 36.920664 | 1.950974 | worse than v2 | bad ablation; fully removing feature loss hurts |
| `RLFN_X4_QAT_RELAY_FIRST_STAGE1_NOBACKEND_NORMFEAT` | backend loss removed; backend-QAT forward kept; feature loss `rms_norm_mse`; feature weight `1.0` | 10 | 26.593234 | 25.932879 | 39.820307 | 0.000000 | worse than v2 | export exact but no validation gain |

Current QAT ablation conclusion:

```text
best confirmed training recipe:
  RLFN_X4_QAT_RELAY_FIRST_FT_v2

bad directions already checked:
  - fully disabling feature loss
  - removing backend loss while using rms-normalized feature loss

next useful search space:
  - keep backend-QAT export/equality path
  - keep some feature constraint, but tune schedule/weight
  - explicitly train toward the mixed-best quality target or FP/mixed target
    without reintroducing slow mixed deployment
```
