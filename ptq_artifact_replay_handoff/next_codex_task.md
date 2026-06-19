# Task For Next Codex

## Objective

Make local PTQ artifact replay bit-exact against TyAssist fixed outputs.

The mandatory equality is:

```text
PTQ artifact parameters + local replay == tvm_fixed_out_0.npy
```

## Start With Pure

Focus first on:

```text
artifacts/pure_int_percentile_0p9999
```

Do not start with mixed. Mixed has protected float islands and should be handled
after pure all-INT8 is exact.

## Existing Failure

Run:

```bash
analysis/ptq_artifact_replay_handoff/scripts/run_strict_acceptance.sh
```

Current pure failure:

```text
mismatch=99.098145%
rmse=106.849
max_abs=255
```

## Likely Debug Order

1. Verify ONNX initializer constants are being used exactly, not recomputed.
2. Verify `round_right_shift` semantics against TyTVM:
   - rounding mode
   - signed negative behavior
   - dtype before and after shift
   - saturation timing
3. Verify `nn.contrib_conv2d_winograd1d_without_weight_transform`:
   - input tile transform
   - stored transformed weight layout
   - accumulation dtype
   - output tile transform
   - padding/boundary handling
4. Verify `clip` and `cast` ordering.
5. Verify `maximum/minimum` LeakyReLU pattern and Q11 behavior.
6. Verify `image.resize2d` half-pixel/floor behavior.
7. Only after pure is exact, implement mixed protected float island handling.

## Do Not

- Do not call mismatch feature dumps golden.
- Do not use QAT PyTorch exactness as proof of PTQ artifact exactness.
- Do not collapse PTQ per-channel activation scales to scalar and call it exact.
- Do not compare against `tvm_float_out_0.npy` for the acceptance test.

## Done Means

The strict command writes:

```text
analysis/ptq_artifact_replay_handoff/run_strict/pure/output_uint8.npy
analysis/ptq_artifact_replay_handoff/run_strict/pure/features/*.npy
analysis/ptq_artifact_replay_handoff/run_strict/mixed/output_uint8.npy
analysis/ptq_artifact_replay_handoff/run_strict/mixed/features/*.npy
analysis/ptq_artifact_replay_handoff/run_strict/compare_summary.csv
```

and `compare_summary.csv` has exact matches for both cases.
