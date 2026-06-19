from __future__ import annotations

import base64
import json
import struct
from pathlib import Path

import numpy as np
import onnx
from onnx import numpy_helper


TVM_NDARRAY_MAGIC = 0xDD5E40F096B4A13F
CPU_DEVICE_TYPE = 1

DTYPE_TO_TVM = {
    np.dtype("int8"): (0, 8),
    np.dtype("int16"): (0, 16),
    np.dtype("int32"): (0, 32),
    np.dtype("int64"): (0, 64),
    np.dtype("uint8"): (1, 8),
    np.dtype("uint16"): (1, 16),
    np.dtype("uint32"): (1, 32),
    np.dtype("uint64"): (1, 64),
    np.dtype("float16"): (2, 16),
    np.dtype("float32"): (2, 32),
    np.dtype("float64"): (2, 64),
}
TVM_TO_DTYPE = {value: key for key, value in DTYPE_TO_TVM.items()}


def encode_tvm_b64ndarray(array: np.ndarray) -> str:
    """Encode a numpy array as the TVM JSON b64ndarray payload.

    This matches the DLTensor binary format used by `tvm.ir.save_json` for
    Relay constants: magic, reserved, CPU device, ndim, dtype, shape, byte size,
    then raw little-endian C-order tensor bytes.
    """

    arr = np.asarray(array)
    if not arr.flags.c_contiguous:
        arr = np.ascontiguousarray(arr)
    dtype = np.dtype(arr.dtype)
    if dtype not in DTYPE_TO_TVM:
        raise TypeError(f"unsupported TVM JSON dtype: {dtype}")
    code, bits = DTYPE_TO_TVM[dtype]
    header = [
        struct.pack("<Q", TVM_NDARRAY_MAGIC),
        struct.pack("<Q", 0),
        struct.pack("<i", CPU_DEVICE_TYPE),
        struct.pack("<i", 0),
        struct.pack("<i", arr.ndim),
        struct.pack("<BBH", code, bits, 1),
    ]
    if arr.ndim:
        header.append(struct.pack("<" + "q" * arr.ndim, *arr.shape))
    data = arr.astype(dtype.newbyteorder("<"), copy=False).tobytes(order="C")
    header.append(struct.pack("<Q", len(data)))
    return base64.b64encode(b"".join(header) + data).decode("ascii")


def decode_tvm_b64ndarray(payload: str) -> np.ndarray:
    raw = base64.b64decode(payload)
    magic, _reserved = struct.unpack_from("<QQ", raw, 0)
    if magic != TVM_NDARRAY_MAGIC:
        raise ValueError(f"bad TVM NDArray magic: 0x{magic:x}")
    _device_type, _device_id, ndim = struct.unpack_from("<iii", raw, 16)
    code, bits, lanes = struct.unpack_from("<BBH", raw, 28)
    if lanes != 1:
        raise ValueError(f"unsupported TVM dtype lanes: {lanes}")
    dtype = TVM_TO_DTYPE[(code, bits)]
    shape = struct.unpack_from("<" + "q" * ndim, raw, 32) if ndim else ()
    offset = 32 + 8 * ndim
    nbytes = struct.unpack_from("<Q", raw, offset)[0]
    data = raw[offset + 8 : offset + 8 + nbytes]
    return np.frombuffer(data, dtype=dtype.newbyteorder("<")).copy().reshape(shape)


def load_quantized_json_graph(path: str | Path) -> tuple[dict, bool]:
    raw = json.loads(Path(path).read_text(encoding="utf-8"))
    if isinstance(raw, str):
        return json.loads(raw), True
    return raw, False


def write_quantized_json_graph(path: str | Path, graph: dict, *, wrapped_as_string: bool) -> Path:
    out = Path(path)
    out.parent.mkdir(parents=True, exist_ok=True)
    inner = json.dumps(graph, indent=2, ensure_ascii=False)
    text = json.dumps(inner, ensure_ascii=False) if wrapped_as_string else inner
    out.write_text(text + "\n", encoding="utf-8")
    return out


def patch_quantized_json_from_onnx(
    source_quantized_json: str | Path,
    updated_quantized_onnx: str | Path,
    out_quantized_json: str | Path,
) -> Path:
    graph, wrapped = load_quantized_json_graph(source_quantized_json)
    model = onnx.load(str(updated_quantized_onnx))
    arrays = [numpy_helper.to_array(init) for init in model.graph.initializer]
    if len(arrays) != len(graph.get("b64ndarrays", [])):
        raise ValueError(
            f"initializer count {len(arrays)} does not match b64ndarrays count {len(graph.get('b64ndarrays', []))}"
        )
    graph["b64ndarrays"] = [encode_tvm_b64ndarray(array) for array in arrays]
    return write_quantized_json_graph(out_quantized_json, graph, wrapped_as_string=wrapped)


def validate_quantized_json_matches_onnx(quantized_json: str | Path, quantized_onnx: str | Path) -> dict[str, int]:
    graph, _wrapped = load_quantized_json_graph(quantized_json)
    model = onnx.load(str(quantized_onnx))
    arrays = [numpy_helper.to_array(init) for init in model.graph.initializer]
    payloads = graph.get("b64ndarrays", [])
    mismatches = 0
    for payload, expected in zip(payloads, arrays):
        actual = decode_tvm_b64ndarray(payload)
        if actual.shape != expected.shape or actual.dtype != expected.dtype or not np.array_equal(actual, expected):
            mismatches += 1
    return {
        "b64ndarrays": len(payloads),
        "initializers": len(arrays),
        "mismatches": mismatches + abs(len(payloads) - len(arrays)),
    }
