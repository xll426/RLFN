#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
import os
import sys
import time
import types
from pathlib import Path


def install_deepeye_package_stub(sdk_root: Path, overlay_root: Path | None = None) -> None:
    """Avoid deepeye.__init__ side effects while keeping submodule imports alive."""
    deepeye_root = sdk_root / "tytvm_src_pkg" / "deepeye" / "python" / "deepeye"
    pkg_paths = []
    if overlay_root is not None:
        overlay_deepeye = overlay_root / "deepeye"
        if overlay_deepeye.exists():
            pkg_paths.append(str(overlay_deepeye))
            os.environ["TYTVM_OVERLAY_SDK_NNP300"] = str(deepeye_root / "nnp300")
    pkg_paths.append(str(deepeye_root))

    pkg = types.ModuleType("deepeye")
    pkg.__path__ = pkg_paths
    sys.modules["deepeye"] = pkg

    build_module = types.ModuleType("deepeye.build_module")
    build_module.__path__ = [str(deepeye_root / "build_module")]
    sys.modules["deepeye.build_module"] = build_module


def patch_relay_target_update() -> None:
    import tvm.relay.build_module as build_module

    original = build_module._update_target

    def patched(target):
        if isinstance(target, dict) and target:
            first_key = next(iter(target.keys()))
            if not isinstance(first_key, str):
                return target
        return original(target)

    build_module._update_target = patched


def load_relay_func(path: Path):
    import tvm

    with path.open() as f:
        payload = json.load(f)
    return tvm.load_json(payload)


def graph_for_linker(graph: str) -> dict:
    try:
        from deepeye.linker.ddr_manage import graph_update

        return graph_update(json.loads(graph))
    except Exception:
        return json.loads(graph)


def collect_nnp_names(graph: str, params: dict) -> tuple[list[str], list[str], list[str]]:
    g = graph_for_linker(graph)
    nodes = g["nodes"]
    func_names = [node["name"] for node in nodes if node.get("op") == "tvm_op"]
    out_func_names = []
    for head in g.get("heads", []):
        node = nodes[head[0]]
        if node.get("op") == "tvm_op":
            out_func_names.append(node["name"])
    if not out_func_names and func_names:
        out_func_names.append(func_names[-1])
    in_func_names = [
        node["name"]
        for node in nodes
        if node.get("op") == "null" and node["name"] not in params
    ]
    return func_names, out_func_names, in_func_names


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--sdk-root",
        type=Path,
        default=Path("/nfs/opt/intellif/sdk/TyTVM_nnp3xx_v1.0.40"),
    )
    parser.add_argument(
        "--relay-json",
        type=Path,
        default=Path("artifacts/pure_int_percentile_0p9999/quantized.json"),
    )
    parser.add_argument(
        "--out-dir",
        type=Path,
        default=Path("run_debug_allow_mismatch/pure/nnp310_link_probe_v1040_np126"),
    )
    parser.add_argument("--target", default="nnp310")
    parser.add_argument(
        "--deepeye-overlay",
        type=Path,
        default=Path(".tytvm_overlay"),
        help="Optional local deepeye package overlay for SDK source patches.",
    )
    args = parser.parse_args()

    sdk_root = args.sdk_root.resolve()
    relay_json = args.relay_json.resolve()
    out_dir = args.out_dir.resolve()
    deepeye_overlay = args.deepeye_overlay.resolve()
    if not deepeye_overlay.exists():
        deepeye_overlay = None
    os.environ.setdefault("NNP", args.target)
    os.environ["PATH"] = str(sdk_root / "tytvm_build" / "bin") + os.pathsep + os.environ.get("PATH", "")

    install_deepeye_package_stub(sdk_root, deepeye_overlay)
    patch_relay_target_update()

    from deepeye.build_module.build_module import build_relay
    from deepeye.linker.linker import linker

    func = load_relay_func(relay_json)
    out_dir.mkdir(parents=True, exist_ok=True)

    print(f"sdk_root={sdk_root}")
    print(f"relay_json={relay_json}")
    print(f"out_dir={out_dir}")
    print(f"target={args.target}")
    print(f"deepeye_overlay={deepeye_overlay}")

    start = time.time()
    graph, lib, params = build_relay(
        func,
        target=args.target,
        target_host="deck",
        params=None,
        work_dir=str(out_dir),
    )
    build_seconds = time.time() - start

    func_names, out_func_names, in_func_names = collect_nnp_names(graph, params)
    print(
        "collected_names",
        len(func_names),
        len(out_func_names),
        len(in_func_names),
        out_func_names,
        in_func_names[:5],
    )

    start = time.time()
    lib.imported_modules[0].export_library(
        "nnp_test.o",
        linker,
        params=params,
        graph=graph,
        outdir=str(out_dir),
        func_names=func_names,
        out_func_names=out_func_names,
        in_func_names=in_func_names,
        args_map=lib.get_source(),
        target=args.target,
    )
    export_seconds = time.time() - start

    meta = {
        "sdk_root": str(sdk_root),
        "relay_json": str(relay_json),
        "out_dir": str(out_dir),
        "deepeye_overlay": str(deepeye_overlay) if deepeye_overlay else None,
        "target": args.target,
        "graph_len": len(graph),
        "params_len": len(params),
        "func_names_len": len(func_names),
        "out_func_names": out_func_names,
        "in_func_names_len": len(in_func_names),
        "build_seconds": build_seconds,
        "export_seconds": export_seconds,
    }
    (out_dir / "probe_meta.json").write_text(json.dumps(meta, indent=2, sort_keys=True))
    print(json.dumps(meta, indent=2, sort_keys=True))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
