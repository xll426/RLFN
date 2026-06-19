# Material Checklist

## PTQ Artifacts

- [x] pure `quantized.onnx`
- [x] pure `quantized.json`
- [x] pure `frontend.onnx`
- [x] pure `frontend.json`
- [x] pure `scale_record.json`
- [x] pure input NPY
- [x] pure `tvm_fixed_out_0.npy`
- [x] pure `tvm_float_out_0.npy`
- [x] mixed `quantized.onnx`
- [x] mixed `quantized.json`
- [x] mixed `frontend.onnx`
- [x] mixed `frontend.json`
- [x] mixed `scale_record.json`
- [x] mixed input NPY
- [x] mixed `tvm_fixed_out_0.npy`
- [x] mixed `tvm_float_out_0.npy`

## Existing Scripts

- [x] local PTQ visual ONNX interpreter: `scripts/dump_quantized_onnx_golden.py`
- [x] PTQ scale injection probe: `scripts/export_ptq_scale_checkpoint_compare.py`
- [x] QAT relay-first backend replay: `source_refs/backend_spec_replay.py`
- [x] QAT relay-first ONNX generator: `source_refs/generate_relay_first_qdq_onnx.py`
- [x] QAT parser: `source_refs/qat_mixed_param_parser.py`
- [x] QAT Relay builder: `source_refs/rlfn_x4_build_relay_qat.py`

## Existing Reports

- [x] current golden dump failure status
- [x] feature dumpability report
- [x] pure vs mixed PTQ structural summary
- [x] PTQ scale injection failure summary

## Missing Work

- [ ] Exact TyTVM `round_right_shift` behavior confirmed.
- [ ] Exact TyTVM Winograd1D custom op replay confirmed.
- [ ] Exact cast/clip dtype order confirmed.
- [ ] Pure PTQ final output exact.
- [ ] Mixed PTQ float/protected island replay exact.
- [ ] Golden features generated only after exact final output.
