#!/usr/bin/env python3
"""Fail-closed dry-run planner for future E3 P6/P7 current-environment DC."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import sys
from pathlib import Path
from typing import Any


REPOSITORY_ROOT = Path(__file__).resolve().parents[4]
E3_ROOT = REPOSITORY_ROOT / "experiments/E3_n3_pipeline"
CONFIG_PATH = Path(__file__).with_name("e3_p6_p7_synthesis_cases.json")
APPROVED_RUNTIME_ROOT = Path("/home/asd9112000/DATE2026_HANDOFF_RUNS/E3").resolve()


class ValidationError(RuntimeError):
    """Raised when an unreviewed future synthesis request is rejected."""


def sha256_file(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as source:
        for chunk in iter(lambda: source.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def under(path: Path, parent: Path) -> bool:
    try:
        path.resolve().relative_to(parent.resolve())
        return True
    except ValueError:
        return False


def load_config() -> dict[str, Any]:
    with CONFIG_PATH.open(encoding="utf-8") as source:
        return json.load(source)


def resolve_repository_path(value: str) -> Path:
    candidate = (REPOSITORY_ROOT / value).resolve()
    if not under(candidate, REPOSITORY_ROOT):
        raise ValidationError("repository input escapes delivery root: " + value)
    return candidate


def validate_case(case_id: str, timing_target_ns: int, snapshot_root_text: str) -> tuple[dict[str, Any], dict[str, Any], Path]:
    config = load_config()
    if case_id not in config["cases"]:
        raise ValidationError("unsupported case; only P6 and P7 are allowed")
    if timing_target_ns not in config["timing_targets_ns"]:
        raise ValidationError("unsupported timing target")
    case = config["cases"][case_id]
    expected_root = resolve_repository_path(case["snapshot_root"])
    requested_root = Path(snapshot_root_text).resolve()
    if requested_root != expected_root or not under(requested_root, E3_ROOT):
        raise ValidationError("snapshot root is not the reviewed delivery-local case root")
    return config, case, expected_root


def validate_source_closure(snapshot_root: Path) -> list[dict[str, Any]]:
    hashes_path = snapshot_root / "provenance/SOURCE_SHA256.csv"
    order_path = snapshot_root / "provenance/SOURCE_MANIFEST.csv"
    if not hashes_path.is_file() or not order_path.is_file():
        raise ValidationError("missing source closure manifest")
    with hashes_path.open(newline="", encoding="utf-8") as source:
        hashes = list(csv.DictReader(source))
    with order_path.open(newline="", encoding="utf-8") as source:
        ordered = list(csv.DictReader(source))
    if len(hashes) != 8 or len(ordered) != 8:
        raise ValidationError("reviewed E3 source closure must contain exactly eight files")
    if [row["relative_path"] for row in hashes] != [row["relative_path"] for row in ordered]:
        raise ValidationError("source hash and ordered source manifests disagree")
    rows = []
    for index, row in enumerate(hashes, start=1):
        path = (snapshot_root / row["relative_path"]).resolve()
        if not under(path, snapshot_root) or not path.is_file():
            raise ValidationError("source closure member is missing or escapes snapshot")
        if path.stat().st_size != int(row["size_bytes"]) or sha256_file(path) != row["sha256"]:
            raise ValidationError("source closure SHA-256 mismatch: " + str(path))
        rows.append({"order": index, "relative_path": row["relative_path"], "delivery_path": str(path),
                     "size_bytes": int(row["size_bytes"]), "sha256": row["sha256"]})
    return rows


def validate_tcl(case: dict[str, Any]) -> Path:
    tcl = resolve_repository_path(case["tcl"])
    if not tcl.is_file() or not under(tcl, E3_ROOT):
        raise ValidationError("reconstructed Tcl is missing or outside E3")
    if sha256_file(tcl) != case["tcl_sha256"]:
        raise ValidationError("reconstructed Tcl SHA-256 mismatch")
    return tcl


def validate_library(library_text: str, expected_hash: str, config: dict[str, Any]) -> Path:
    if expected_hash != config["expected_library_sha256"]:
        raise ValidationError("expected candidate-library SHA-256 differs from reviewed value")
    library = Path(library_text).resolve()
    if library.name != "slow.db" or not library.is_file():
        raise ValidationError("candidate library must be a readable slow.db file")
    if sha256_file(library) != expected_hash:
        raise ValidationError("candidate-library SHA-256 mismatch")
    return library


def validate_output_root(output_text: str) -> Path:
    output = Path(output_text).resolve()
    if output.parent != APPROVED_RUNTIME_ROOT or output == APPROVED_RUNTIME_ROOT:
        raise ValidationError("output root must be a new direct child of the approved E3 runtime root")
    if output.exists() or under(output, E3_ROOT) or under(E3_ROOT, output):
        raise ValidationError("output root exists or overlaps delivery source/evidence")
    return output


def build_plan(case_id: str, timing_target_ns: int, snapshot_root_text: str,
               library_text: str, expected_hash: str, output_text: str) -> dict[str, Any]:
    config, case, snapshot_root = validate_case(case_id, timing_target_ns, snapshot_root_text)
    sources = validate_source_closure(snapshot_root)
    tcl = validate_tcl(case)
    library = validate_library(library_text, expected_hash, config)
    output = validate_output_root(output_text)
    reports = output / "reports"
    launcher = output / "invoke_approved_dc.csh"
    runtime_tcl = output / "run_current_environment_dc.tcl"
    vector = ["tcsh", "-f", str(launcher), str(runtime_tcl)]
    return {
        "schema": "DATE2026_E3_P6_P7_SYNTHESIS_DRY_RUN_PLAN_V1",
        "mode": "DRY_RUN_ONLY", "eda_executed": False, "case": case_id,
        "timing_target_ns": timing_target_ns, "top_module": case["top_module"],
        "snapshot_root": str(snapshot_root), "source_closure": sources,
        "reconstructed_tcl": {"delivery_path": str(tcl), "sha256": case["tcl_sha256"],
                              "status": "RECONSTRUCTED_REPRODUCTION_INPUT"},
        "candidate_library": {"path": str(library), "sha256": expected_hash,
                              "historical_binary_identity": "UNRESOLVED"},
        "fixed_wrapper": config["wrapper"], "output_root": str(output),
        "expected_reports": [str(reports / name) for name in config["reports"]],
        "adapter_output": str(output / "current_result_table.json"),
        "fixed_subprocess": {"argv": vector, "shell": False, "status": "NOT_DISPATCHED"},
        "historical_equivalent_reproduction": "UNRESOLVED",
    }


def write_dry_run(plan: dict[str, Any]) -> None:
    output = Path(plan["output_root"])
    APPROVED_RUNTIME_ROOT.mkdir(parents=True, exist_ok=True)
    output.mkdir(parents=False, exist_ok=False)
    (output / "source_closure.json").write_text(json.dumps(plan["source_closure"], indent=2) + "\n", encoding="utf-8")
    (output / "dry_run_plan.json").write_text(json.dumps(plan, indent=2) + "\n", encoding="utf-8")
    (output / "dry_run.status").write_text("STATUS=DRY_RUN_COMPLETE\nEDA_EXECUTED=NO\n", encoding="utf-8")


def parse_args(argv: list[str]) -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--case", required=True)
    parser.add_argument("--timing-target-ns", required=True, type=int)
    parser.add_argument("--snapshot-root", required=True)
    parser.add_argument("--candidate-library", required=True)
    parser.add_argument("--expected-library-sha256", required=True)
    parser.add_argument("--output-root", required=True)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--dry-run", action="store_true")
    mode.add_argument("--execute", action="store_true")
    return parser.parse_args(argv)


def main(argv: list[str] | None = None) -> int:
    args = parse_args(sys.argv[1:] if argv is None else argv)
    if args.execute:
        print("E3_P6_P7_CONTROLLED_EXECUTION_NOT_ENABLED", file=sys.stderr)
        return 2
    plan = build_plan(args.case, args.timing_target_ns, args.snapshot_root,
                      args.candidate_library, args.expected_library_sha256, args.output_root)
    write_dry_run(plan)
    print("E3_P6_P7_SYNTHESIS_DRY_RUN_PASS case=" + args.case + " target_ns=" + str(args.timing_target_ns))
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except ValidationError as error:
        print("E3_P6_P7_RUNNER_REJECTED: " + str(error), file=sys.stderr)
        raise SystemExit(2)
