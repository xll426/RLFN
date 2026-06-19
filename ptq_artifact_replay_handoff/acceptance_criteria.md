# Acceptance Criteria

## Required Pass Condition

For each PTQ artifact case:

```text
local_replay_output_uint8.npy == artifacts/<case>/tvm_fixed_out_0.npy
```

Required metrics:

```text
exact = 1
mismatch_rate = 0
rmse = 0
max_abs = 0
p99_abs = 0
```

Only after this passes may the replayed intermediate tensors be treated as
golden feature data.

## Cases

Required first:

```text
pure_int_percentile_0p9999
```

Required second:

```text
mixed_p09999_conv1_b1main_b3_6_tail
```

Pure should be solved first because it is the all-INT8 PTQ path. Mixed includes
protected float islands and is expected to need extra handling.

## Rejection Rule

If final output differs from `tvm_fixed_out_0.npy`, all intermediate feature
dumps from that run are invalid for QAT analysis.

Do not relax this by using `within1`, RMSE, or visual similarity. The purpose is
to prove semantic equivalence, so final output must be bit-exact.

## What Passing Proves

Passing proves:

```text
The local replay can execute TyAssist PTQ artifact parameters with the same
observable final output as TyAssist fixed simulation.
```

It does not by itself prove QAT quality. It only unlocks trustworthy feature
inspection and parameter replacement experiments.
