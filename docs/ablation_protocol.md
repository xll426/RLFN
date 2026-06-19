# QAT Ablation Protocol

This repository treats every QAT training, quantization, relay-first export, or
evaluation change as an experiment unless it is purely mechanical formatting.
Do not leave an experiment without a recorded metric judgment.

## When To Record

Update the ablation record when changing any of:

- model structure, fake-quant modules, backend-QAT semantics, scale binding, output uint8 tail;
- train script, dataset script, loss script, metric script, calibration, feature imitation, backend loss, teacher distillation;
- PyTorch one-image inference, ONNX export, parser, relay-first generation, relay-first inference, or comparison scripts;
- hyperparameters intended to test whether quality, exactness, or deployability improves.

## Required Files

For a completed or partially completed experiment, update:

- `README.md` version table and relevant workflow notes;
- `analysis/<experiment_name>/README.md`;
- `analysis/<experiment_name>/qat_ablation_validation_summary.md`;
- `analysis/<experiment_name>/qat_ablation_validation_summary.csv`;
- one-image comparison reports when generated.

If the experiment has no dedicated analysis folder yet, create one under
`analysis/<experiment_name>/`.

Append by default. Do not delete old experiments, analysis folders, ONNX files,
model outputs, `.bin/.npy` dumps, CSV/JSON/MD reports, or historical rows when
adding a new result. If a new experiment supersedes an old one, mark the old row
as historical, superseded, worse, or dropped. Only remove artifacts when the
user explicitly asks for cleanup.

## Required Fields

Every QAT ablation row should include:

| field | meaning |
|---|---|
| experiment | experiment name and output directory |
| baseline | comparison target, usually the current confirmed QAT baseline |
| change | exact variable being tested |
| init | init checkpoint |
| teacher | FP32 teacher checkpoint |
| command | train script or full command |
| validation protocol | dataset, crop, image count, best metric |
| best epoch | epoch used for result comparison |
| validation metrics | `psnr_y`, `teacher_rmse`, `teacher_p99_abs`, `teacher_l1`, useful HR-side metrics |
| losses | `task_loss`, `distill_loss`, `feature_loss`, `backend_loss` if available |
| relay exactness | PTH backend-QAT vs relay-first `rmse`, `max_abs`, mismatch/exact rate |
| one-image metrics | QAT vs FP, mixed-best vs FP, QAT vs mixed-best when available |
| conclusion | better/worse/inconclusive plus keep/drop/retest |

## Metric Policy

Use direct metrics for training and ablation decisions:

```text
psnr_y
teacher_rmse
teacher_p99_abs
teacher_l1
bad_abs_gt2_rate
flat_std
global_ssim
uint8_exact_rate
uint8_within1_rate
```

Do not use composite `clean_score/dirty_loss` to select new `best.pth`.
Those scores are offline diagnostics for one-image artifact review only.

Historical rows may keep historical clean-score columns, but label them as
historical so they are not confused with the current training objective.

Keep PTQ pure INT and mixed-best compiled references separate from QAT ablation
rows. They are external quality/speed references, not trainable QAT checkpoints.

## Decision Rule

Every experiment must end with one of:

```text
keep          clearly improves or is required for exactness/deployability
drop          clearly worse than baseline
retest        incomplete or conflicting evidence; list the missing validation
```

The final summary should state which metric supports the decision.
