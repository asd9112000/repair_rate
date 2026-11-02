#!/usr/bin/env python3
"""Plan or run one bounded, delivery-local E3 functional build."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import shutil
import subprocess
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


def load_functional_inputs(snapshot: str, case: dict[str, Any]) -> list[dict[str, Any]]:
    snapshot_root = E3_ROOT / "snapshots" / snapshot
    relative_paths = [case["functional_testbench"], *case["cpp_support_sources"]]
    inputs = []
    for raw_path in relative_paths:
        relative = Path(raw_path)
        source = (snapshot_root / relative).resolve()
        if not under(source, snapshot_root) or not source.is_file():
            raise ContractError(f"missing approved functional input: {raw_path}")
        inputs.append({"relative_path": str(relative), "size_bytes": source.stat().st_size,
                       "sha256": sha256_file(source), "delivery_path": str(source)})
    return inputs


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
    functional_inputs = load_functional_inputs(snapshot, case)
    consumers = fixed_mask_consumers(snapshot)
    generated_root = runtime_root / "generated_headers" / "verilator"
    mask_staging = runtime_root / MASK_STAGING_RELATIVE
    rtl_paths = [entry["delivery_path"] for entry in closure]
    cpp_paths = [entry["delivery_path"] for entry in functional_inputs]
    producer = config["functional_producer"]
    snapshot_root = E3_ROOT / "snapshots" / snapshot
    include_directory = (snapshot_root / case["cpp_include_directory"]).resolve()
    if not include_directory.is_dir() or not under(include_directory, snapshot_root):
        raise ContractError(f"missing approved C++ include directory: {include_directory}")
    compile_flags = " ".join([f"-I{include_directory}", *producer["fixed_compile_flags"]])
    makefile_name = f"V{case['top_module']}.mk"
    verilator_argv = [
        producer["verilator_executable"], *producer["verilator_mode_arguments"], "--top-module",
        case["top_module"], "--Mdir", str(generated_root), *rtl_paths, "--exe", *cpp_paths,
        "-CFLAGS", compile_flags,
    ]
    binary_path = generated_root / f"V{case['top_module']}"
    make_argv = [producer["make_executable"], *producer["make_arguments"], "-C",
                 str(generated_root), "-f", makefile_name]
    return {
        "schema": "DATE2026_E3_FUNCTIONAL_EXECUTION_PLAN_V2",
        "mode": "CONTROLLED_EXECUTION_READY", "snapshot": snapshot,
        "top_module": case["top_module"], "historical_source_commit": case["source_commit"],
        "source_manifest": str(manifest), "source_closure": closure,
        "functional_cpp_inputs": functional_inputs,
        "fixed_mask": {"delivery_path": str(mask_path), "sha256": expected_mask_sha256,
                       "staged_runtime_path": str(mask_staging),
                       "direct_retained_consumer_count": config["fixed_mask"]["direct_retained_consumer_count"]},
        "generated_header_contract": {
            "status": "GENERATED_BUILD_OUTPUT_NOT_CREATED",
            "retained_input": False,
            "producer": "controlled repository-defined Verilator --cc --sv --exe argv",
            "producer_inputs": closure + functional_inputs,
            "expected_output_root": str(generated_root),
            "generated_makefile": str(generated_root / makefile_name),
            "expected_headers": [f"V{case['top_module']}.h"],
            "consumer_source_files": consumers,
            "validation_required": "A later execution phase must verify generated model/header names, C++ build result, and functional output before any result claim."
        },
        "non_secret_environment_requirements": [
            "A qualified Verilator installation reachable as the fixed `verilator` command.",
            "The C++17 compiler selected by that qualified Verilator installation.",
            "An empty case-local runtime output directory under the approved runtime root.",
            "No historical worktree path, EDA library, generated artifact, tool override, or shell override may be used as an input."
        ],
        "expected_runtime_outputs": [str(generated_root), str(generated_root / makefile_name), str(mask_staging), str(binary_path),
                                     str(runtime_root / "EXECUTION_DISPATCH.json")],
        "expected_build_command_sequence": [
            {"status": "NOT_EXECUTED", "tool": "verilator", "cwd": str(runtime_root / "input_staging"),
             "argv": verilator_argv},
            {"status": "NOT_EXECUTED", "tool": "generated_makefile", "cwd": str(runtime_root / "input_staging"),
             "argv": make_argv},
            {"status": "NOT_EXECUTED", "tool": "simulation_binary", "cwd": str(runtime_root / "input_staging"),
             "argv": [str(binary_path), *producer["run_arguments"]]},
        ],
        "execution_boundary": "Only --execute dispatches these fixed argv vectors with shell=False. This phase does not dispatch them; fake subprocess tests only."
    }


def write_common_evidence(plan: dict[str, Any], output_root: str, plan_name: str, status: str) -> Path:
    root = Path(output_root).resolve()
    APPROVED_RUNTIME_ROOT.mkdir(parents=True, exist_ok=True)
    root.mkdir(parents=False, exist_ok=False)
    (root / "source_closure.json").write_text(json.dumps(plan["source_closure"], indent=2) + "\n", encoding="utf-8")
    (root / "functional_cpp_inputs.json").write_text(json.dumps(plan["functional_cpp_inputs"], indent=2) + "\n", encoding="utf-8")
    (root / "fixed_mask.json").write_text(json.dumps(plan["fixed_mask"], indent=2) + "\n", encoding="utf-8")
    (root / "generated_header_contract.json").write_text(json.dumps(plan["generated_header_contract"], indent=2) + "\n", encoding="utf-8")
    (root / plan_name).write_text(json.dumps(plan, indent=2) + "\n", encoding="utf-8")
    (root / "STATUS.txt").write_text(status + "\n", encoding="utf-8")
    return root


def write_dry_run(plan: dict[str, Any], output_root: str) -> None:
    write_common_evidence(plan, output_root, "dry_run_plan.json", "DOCUMENTED_EXECUTION_NOT_YET_RUN\nNO_BUILD_OR_SIMULATION_EXECUTED")


def prepare_generated_header_parent(plan: dict[str, Any], root: Path) -> Path:
    """Create only the case-local parent required by the configured --Mdir."""
    configured_mdir = Path(plan["generated_header_contract"]["expected_output_root"]).resolve()
    expected_mdir = (root / "generated_headers" / "verilator").resolve()
    if configured_mdir != expected_mdir or not under(configured_mdir, root):
        raise ContractError("generated-header output is not constrained to the case runtime root")
    parent = configured_mdir.parent
    if parent != (root / "generated_headers").resolve() or not under(parent, root):
        raise ContractError("generated-header parent escapes the case runtime root")
    if configured_mdir.exists() or parent.exists():
        raise ContractError("generated-header runtime path unexpectedly exists before Verilator dispatch")
    parent.mkdir()
    return parent


def validate_execution_contract(plan: dict[str, Any], output_root: str) -> None:
    """Reject a malformed or caller-modified plan before it can dispatch tools."""
    root = Path(output_root).resolve()
    generated_root = root / "generated_headers" / "verilator"
    contract = plan.get("generated_header_contract", {})
    if contract.get("producer") != "controlled repository-defined Verilator --cc --sv --exe argv":
        raise ContractError("missing declared generated-header producer contract")
    if Path(contract.get("expected_output_root", "")).resolve() != generated_root:
        raise ContractError("generated-header output is not constrained to the case runtime root")
    if Path(plan.get("fixed_mask", {}).get("staged_runtime_path", "")).resolve() != root / MASK_STAGING_RELATIVE:
        raise ContractError("fixed-mask staging path is not constrained to the case runtime root")
    producer_inputs = contract.get("producer_inputs", [])
    if not producer_inputs or any(not under(Path(item.get("delivery_path", "")), E3_ROOT) for item in producer_inputs):
        raise ContractError("unapproved source input in generated-header producer contract")
    commands = plan.get("expected_build_command_sequence", [])
    if len(commands) != 3 or commands[0].get("argv", [None])[0] != "verilator":
        raise ContractError("missing fixed Verilator command definition")
    verilator_argv = commands[0]["argv"]
    required_options = ["--cc", "--sv", "--top-module", "--Mdir", "--exe", "-CFLAGS"]
    if any(option not in verilator_argv for option in required_options) or "--binary" in verilator_argv:
        raise ContractError("invalid fixed Verilator compatibility command definition")
    if [verilator_argv.index(option) for option in required_options] != sorted(verilator_argv.index(option) for option in required_options):
        raise ContractError("invalid fixed Verilator compatibility option ordering")
    if commands[1].get("argv", [None])[0] != "/usr/bin/make" or commands[1]["argv"][-1] != f"V{plan.get('top_module', '')}.mk":
        raise ContractError("missing runtime-local generated-Makefile command definition")
    if commands[2].get("argv", [None])[0] != str(generated_root / f"V{plan.get('top_module', '')}"):
        raise ContractError("missing fixed simulation command definition")
    for command in commands:
        if not isinstance(command.get("argv"), list) or not under(Path(command.get("cwd", "")), root):
            raise ContractError("invalid command vector or command working directory")


def execute_plan(plan: dict[str, Any], output_root: str) -> None:
    """Dispatch fixed commands only after immutable pre-build evidence is written."""
    validate_execution_contract(plan, output_root)
    root = write_common_evidence(plan, output_root, "execution_plan.json", "PRE_BUILD_EVIDENCE_RECORDED")
    prepare_generated_header_parent(plan, root)
    staged_mask = root / MASK_STAGING_RELATIVE
    staged_mask.parent.mkdir(parents=True, exist_ok=False)
    shutil.copyfile(plan["fixed_mask"]["delivery_path"], staged_mask)
    if sha256_file(staged_mask) != plan["fixed_mask"]["sha256"]:
        raise ContractError("runtime-staged fixed-mask hash mismatch")
    (root / "PRE_BUILD_EVIDENCE.json").write_text(json.dumps({
        "snapshot": plan["snapshot"], "fixed_mask_staged_sha256": sha256_file(staged_mask),
        "commands_recorded_before_dispatch": plan["expected_build_command_sequence"],
    }, indent=2) + "\n", encoding="utf-8")
    for command in plan["expected_build_command_sequence"]:
        subprocess.run(command["argv"], cwd=command["cwd"], check=True, shell=False)
    (root / "EXECUTION_DISPATCH.json").write_text(json.dumps({
        "status": "FIXED_COMMANDS_DISPATCHED_RESULT_VALIDATION_PENDING",
        "commands": plan["expected_build_command_sequence"],
    }, indent=2) + "\n", encoding="utf-8")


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
    plan = build_plan(args.snapshot, args.fixed_mask, args.expected_fixed_mask_sha256, args.output_root)
    if args.execute:
        execute_plan(plan, args.output_root)
        print(f"E3_FUNCTIONAL_EXECUTION_DISPATCHED snapshot={args.snapshot} output_root={Path(args.output_root).resolve()}")
    else:
        write_dry_run(plan, args.output_root)
        print(f"E3_FUNCTIONAL_DRY_RUN_PASS snapshot={args.snapshot} output_root={Path(args.output_root).resolve()}")
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except ContractError as error:
        print(f"E3_FUNCTIONAL_RUNNER_REJECTED: {error}", file=sys.stderr)
        raise SystemExit(2)
