#!/usr/bin/env python3
"""Create a verified E3 functional-build plan; execution is deliberately disabled."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import os
import sys
from pathlib import Path
from typing import Any


REPOSITORY_ROOT = Path(__file__).resolve().parents[4]
E3_ROOT = REPOSITORY_ROOT / "experiments/E3_n3_pipeline"
CONFIG_PATH = Path(__file__).with_name("e3_functional_cases.json")
APPROVED_RUNTIME_ROOT = Path("/home/asd9112000/DATE2026_HANDOFF_RUNS/E3").resolve()
MASK_STAGING_RELATIVE = Path("input_staging/dss_latency/N3_CONTINUOUS_ANALYSIS/N3_RC_GROUP_FIXED_MASK_EQUIVALENCE.csv")


class ContractError(RuntimeError):
    """Raised when a future execution contract is incomplete or unsafe."""


def sha256_file(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def under(path: Path, parent: Path) -> bool:
    try:
        path.resolve().relative_to(parent.resolve())
        return True
    except ValueError:
        return False


def repository_path(value: str | Path) -> Path:
    path = Path(value)
    resolved = (REPOSITORY_ROOT / path).resolve() if not path.is_absolute() else path.resolve()
    if not under(resolved, REPOSITORY_ROOT):
        raise ContractError(f"unapproved external path: {value}")
    return resolved


def load_config() -> dict[str, Any]:
    with CONFIG_PATH.open(encoding="utf-8") as handle:
        return json.load(handle)


def load_source_closure(snapshot: str, manifest: Path) -> list[dict[str, Any]]:
    if not manifest.is_file():
        raise ContractError(f"missing source manifest: {manifest}")
    snapshot_root = E3_ROOT / "snapshots" / snapshot
    if not under(manifest, snapshot_root):
        raise ContractError(f"source manifest escapes snapshot: {manifest}")
    closure: list[dict[str, Any]] = []
    with manifest.open(newline="", encoding="utf-8") as handle:
        for row in csv.DictReader(handle):
            relative = Path(row["relative_path"])
            source = (snapshot_root / relative).resolve()
            if not under(source, snapshot_root):
                raise ContractError(f"source closure path escapes snapshot: {relative}")
            if not source.is_file():
                raise ContractError(f"missing source closure member: {source}")
            actual_size = source.stat().st_size
            actual_sha256 = sha256_file(source)
            if actual_size != int(row["size_bytes"]) or actual_sha256 != row["sha256"]:
                raise ContractError(f"source closure hash mismatch: {source}")
            closure.append({"relative_path": str(relative), "size_bytes": actual_size,
                            "sha256": actual_sha256, "delivery_path": str(source)})
    if not closure:
        raise ContractError(f"empty source closure: {manifest}")
    return closure


def fixed_mask_consumers(snapshot: str) -> list[str]:
    marker = "N3_RC_GROUP_FIXED_MASK_EQUIVALENCE.csv"
    root = E3_ROOT / "snapshots" / snapshot / "tb"
    consumers = []
    for path in sorted(root.rglob("*")):
        if path.is_file() and marker in path.read_text(encoding="utf-8", errors="replace"):
            consumers.append(str(path.relative_to(E3_ROOT / "snapshots" / snapshot)))
    if not consumers:
        raise ContractError(f"unresolved generated-header/mask consumer mapping for {snapshot}")
    return consumers


def validate_request(snapshot: str, fixed_mask: str, expected_mask_sha256: str,
                     output_root: str) -> tuple[dict[str, Any], Path, Path, Path]:
    config = load_config()
    if snapshot not in config["snapshots"]:
        raise ContractError(f"unsupported snapshot ID: {snapshot}")
    expected_mask = config["fixed_mask"]
    if expected_mask_sha256 != expected_mask["sha256"]:
        raise ContractError("expected fixed-mask SHA-256 does not match reviewed contract")
    mask_path = repository_path(fixed_mask)
    approved_mask = repository_path(expected_mask["repository_relative_path"])
    if mask_path != approved_mask:
        raise ContractError("fixed-mask input must be the reviewed delivery-local fixed-mask path")
    if not mask_path.is_file():
        raise ContractError(f"missing fixed-mask input: {mask_path}")
    if sha256_file(mask_path) != expected_mask_sha256:
        raise ContractError(f"fixed-mask hash mismatch: {mask_path}")
    requested_output = Path(output_root).resolve()
    if requested_output == APPROVED_RUNTIME_ROOT or not under(requested_output, APPROVED_RUNTIME_ROOT):
        raise ContractError(f"runtime output root must be a new child of {APPROVED_RUNTIME_ROOT}")
    if requested_output.exists():
        raise ContractError(f"runtime output directory already exists: {requested_output}")
    if APPROVED_RUNTIME_ROOT.exists() and not APPROVED_RUNTIME_ROOT.is_dir():
        raise ContractError(f"approved runtime root is not a directory: {APPROVED_RUNTIME_ROOT}")
    return config, mask_path, requested_output, repository_path(config["snapshots"][snapshot]["source_manifest"])


def build_plan(snapshot: str, fixed_mask: str, expected_mask_sha256: str,
               output_root: str) -> dict[str, Any]:
    config, mask_path, runtime_root, manifest = validate_request(
        snapshot, fixed_mask, expected_mask_sha256, output_root)
    case = config["snapshots"][snapshot]
    closure = load_source_closure(snapshot, manifest)
    snapshot_root = E3_ROOT / "snapshots" / snapshot
    testbench = (snapshot_root / case["functional_testbench"]).resolve()
    if not testbench.is_file() or not under(testbench, snapshot_root):
        raise ContractError(f"missing approved functional testbench: {testbench}")
    consumers = fixed_mask_consumers(snapshot)
    generated_root = runtime_root / "generated_headers" / "verilator"
    mask_staging = runtime_root / MASK_STAGING_RELATIVE
    rtl_paths = [entry["delivery_path"] for entry in closure]
    return {
        "schema": "DATE2026_E3_FUNCTIONAL_DRY_RUN_PLAN_V1",
        "mode": "DRY_RUN_ONLY", "snapshot": snapshot,
        "historical_source_commit": case["source_commit"],
        "source_manifest": str(manifest), "source_closure": closure,
        "fixed_mask": {"delivery_path": str(mask_path), "sha256": expected_mask_sha256,
                       "staged_runtime_path": str(mask_staging),
                       "direct_retained_consumer_count": config["fixed_mask"]["direct_retained_consumer_count"]},
        "generated_header_contract": {
            "status": "GENERATED_BUILD_OUTPUT_NOT_CREATED",
            "retained_input": False,
            "producer": "future-authorized Verilator --cc only",
            "producer_inputs": rtl_paths + [str(testbench)],
            "expected_output_root": str(generated_root),
            "expected_headers": [f"V{case['top_module']}.h", "verilated.h"],
            "consumer_source_files": consumers,
            "validation_required": "Verify generated model/header names and compiler include paths before a separately authorized execution phase."
        },
        "non_secret_environment_requirements": [
            "A separately authorized Verilator installation.",
            "A separately authorized C++17 compiler.",
            "An empty case-local runtime output directory under the approved runtime root.",
            "No historical worktree path, EDA library, or generated artifact may be used as an input."
        ],
        "expected_runtime_outputs": [str(generated_root), str(mask_staging),
                                     str(runtime_root / "bin/e3_functional_test"),
                                     str(runtime_root / "logs/functional_test.log")],
        "expected_build_command_sequence": [
            {"status": "NOT_EXECUTED", "argv": ["mkdir", "-p", str(mask_staging.parent)]},
            {"status": "NOT_EXECUTED", "argv": ["cp", str(mask_path), str(mask_staging)]},
            {"status": "NOT_EXECUTED", "argv": ["verilator", "--cc", "--Mdir", str(generated_root), "--top-module", case["top_module"]] + rtl_paths},
            {"status": "NOT_EXECUTED", "argv": ["c++", "-std=c++17", "-I", str(generated_root), str(testbench), "<generated Verilator C++ sources>", "-o", str(runtime_root / "bin/e3_functional_test")]},
            {"status": "NOT_EXECUTED", "argv": [str(runtime_root / "bin/e3_functional_test"), "1000"]}
        ],
        "execution_boundary": "No build command is run by this runner. --execute is intentionally fail-closed pending a later authorized phase."
    }


def write_dry_run(plan: dict[str, Any], output_root: str) -> None:
    root = Path(output_root).resolve()
    # The phase-owned parent may be absent on first use.  Only this exact
    # approved parent is created; a case root itself must still be new.
    APPROVED_RUNTIME_ROOT.mkdir(parents=True, exist_ok=True)
    root.mkdir(parents=False, exist_ok=False)
    (root / "source_closure.json").write_text(json.dumps(plan["source_closure"], indent=2) + "\n", encoding="utf-8")
    (root / "fixed_mask.json").write_text(json.dumps(plan["fixed_mask"], indent=2) + "\n", encoding="utf-8")
    (root / "generated_header_contract.json").write_text(json.dumps(plan["generated_header_contract"], indent=2) + "\n", encoding="utf-8")
    (root / "dry_run_plan.json").write_text(json.dumps(plan, indent=2) + "\n", encoding="utf-8")
    (root / "STATUS.txt").write_text("DOCUMENTED_DRY_RUN_ONLY\nNO_BUILD_OR_SIMULATION_EXECUTED\n", encoding="utf-8")


def parse_args(argv: list[str]) -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--snapshot", required=True)
    parser.add_argument("--fixed-mask", required=True)
    parser.add_argument("--expected-fixed-mask-sha256", required=True)
    parser.add_argument("--output-root", required=True)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--dry-run", action="store_true")
    mode.add_argument("--execute", action="store_true")
    return parser.parse_args(argv)


def main(argv: list[str] | None = None) -> int:
    args = parse_args(sys.argv[1:] if argv is None else argv)
    if args.execute:
        raise ContractError("--execute is disabled: a later authorized E3 execution phase is required")
    plan = build_plan(args.snapshot, args.fixed_mask, args.expected_fixed_mask_sha256, args.output_root)
    write_dry_run(plan, args.output_root)
    print(f"E3_FUNCTIONAL_DRY_RUN_PASS snapshot={args.snapshot} output_root={Path(args.output_root).resolve()}")
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except ContractError as error:
        print(f"E3_FUNCTIONAL_DRY_RUN_REJECTED: {error}", file=sys.stderr)
        raise SystemExit(2)
