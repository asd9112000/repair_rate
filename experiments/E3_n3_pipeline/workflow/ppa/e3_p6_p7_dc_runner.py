#!/usr/bin/env python3
"""Fail-closed dry-run planner for future E3 P6/P7 current-environment DC."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import os
import re
import subprocess
import sys
from pathlib import Path
from typing import Any


REPOSITORY_ROOT = Path(__file__).resolve().parents[4]
E3_ROOT = REPOSITORY_ROOT / "experiments/E3_n3_pipeline"
CONFIG_PATH = Path(__file__).with_name("e3_p6_p7_synthesis_cases.json")
APPROVED_RUNTIME_ROOT = Path("/home/asd9112000/DATE2026_HANDOFF_RUNS/E3").resolve()
FIXED_TCSH = "/usr/bin/tcsh"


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
    if not re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9._-]*", output.name):
        raise ValidationError("output-root child name contains unsupported characters")
    if output.exists() or under(output, E3_ROOT) or under(E3_ROOT, output):
        raise ValidationError("output root exists or overlaps delivery source/evidence")
    return output


def require_safe_tcl_path(path: Path, label: str) -> str:
    """Permit only literal paths that cannot add Tcl syntax to generated input."""
    text = str(path.resolve())
    if not re.fullmatch(r"/[A-Za-z0-9._/-]+", text):
        raise ValidationError(label + " contains unsupported Tcl path characters")
    return text


def build_plan(case_id: str, timing_target_ns: int, snapshot_root_text: str,
               library_text: str, expected_hash: str, output_text: str,
               mode: str = "DRY_RUN_ONLY") -> dict[str, Any]:
    if mode not in ("DRY_RUN_ONLY", "CONTROLLED_EXECUTION"):
        raise ValidationError("unsupported runner mode")
    config, case, snapshot_root = validate_case(case_id, timing_target_ns, snapshot_root_text)
    sources = validate_source_closure(snapshot_root)
    tcl = validate_tcl(case)
    library = validate_library(library_text, expected_hash, config)
    output = validate_output_root(output_text)
    require_safe_tcl_path(output, "output root")
    require_safe_tcl_path(tcl, "reconstructed Tcl")
    require_safe_tcl_path(library, "candidate library")
    for row in sources:
        require_safe_tcl_path(Path(row["delivery_path"]), "source path")
    reports = output / "reports"
    launcher = output / "invoke_approved_dc.csh"
    runtime_tcl = output / "run_current_environment_dc.tcl"
    vector = [FIXED_TCSH, "-f", str(launcher), str(runtime_tcl)]
    return {
        "schema": "DATE2026_E3_P6_P7_SYNTHESIS_RUNNER_PLAN_V2",
        "mode": mode, "eda_executed": False, "case": case_id,
        "timing_target_ns": timing_target_ns, "top_module": case["top_module"],
        "snapshot_root": str(snapshot_root), "source_closure": sources,
        "reconstructed_tcl": {"delivery_path": str(tcl), "sha256": case["tcl_sha256"],
                              "status": "RECONSTRUCTED_REPRODUCTION_INPUT"},
        "candidate_library": {"path": str(library), "sha256": expected_hash,
                              "historical_binary_identity": "UNRESOLVED"},
        "fixed_wrapper": config["wrapper"], "output_root": str(output),
        "expected_reports": [str(reports / name) for name in config["reports"]],
        "adapter_output": str(output / "current_result_table.json"),
        "fixed_subprocess": {"argv": vector, "shell": False,
                             "status": "NOT_DISPATCHED" if mode == "DRY_RUN_ONLY" else "READY_TO_DISPATCH"},
        "historical_equivalent_reproduction": "UNRESOLVED",
    }


def write_dry_run(plan: dict[str, Any]) -> None:
    if plan["mode"] != "DRY_RUN_ONLY":
        raise ValidationError("dry-run writer received a non-dry-run plan")
    output = Path(plan["output_root"])
    APPROVED_RUNTIME_ROOT.mkdir(parents=True, exist_ok=True)
    output.mkdir(parents=False, exist_ok=False)
    (output / "source_closure.json").write_text(json.dumps(plan["source_closure"], indent=2) + "\n", encoding="utf-8")
    (output / "dry_run_plan.json").write_text(json.dumps(plan, indent=2) + "\n", encoding="utf-8")
    (output / "dry_run.status").write_text("STATUS=DRY_RUN_COMPLETE\nEDA_EXECUTED=NO\n", encoding="utf-8")


def render_runtime_tcl(plan: dict[str, Any]) -> str:
    """Render a fixed report-only Tcl from previously verified inputs."""
    output = Path(plan["output_root"])
    report_dir = output / "reports"
    work_dir = output / "work"
    candidate_library = Path(plan["candidate_library"]["path"])
    paths = [
        (output, "output root"), (report_dir, "report directory"),
        (work_dir, "work directory"), (candidate_library, "candidate library"),
    ]
    source_paths = []
    for row in plan["source_closure"]:
        path = Path(row["delivery_path"])
        if not under(path, E3_ROOT):
            raise ValidationError("verified source path escapes delivery E3 root")
        paths.append((path, "source path"))
        source_paths.append(require_safe_tcl_path(path, "source path"))
    safe = {label: require_safe_tcl_path(path, label) for path, label in paths}
    source_lines = " ".join("{" + path + "}" for path in source_paths)
    return "\n".join([
        "# Generated by the delivery-local E3 P6/P7 controlled runner.",
        "# Reconstructed-flow inputs; not historical-original flow identity.",
        "set PERIOD_NS " + str(plan["timing_target_ns"]),
        "set design " + plan["top_module"],
        "set report_dir {" + safe["report directory"] + "}",
        "set work_dir {" + safe["work directory"] + "}",
        "set candidate_library {" + safe["candidate library"] + "}",
        "file mkdir $report_dir",
        "file mkdir $work_dir",
        "set_app_var search_path [list . [file dirname $candidate_library] /usr/cad/synopsys/synthesis/cur/libraries/syn /usr/cad/synopsys/synthesis/cur/dw]",
        "set_app_var target_library [list $candidate_library]",
        "set_app_var synthetic_library [list dw_foundation.sldb]",
        "set_app_var link_library [concat * $target_library $synthetic_library]",
        "define_design_lib WORK -path $work_dir",
        "set_app_var alib_library_analysis_path $work_dir",
        "set sources [list " + source_lines + "]",
        "foreach source_file $sources { if {![file exists $source_file]} { error \"missing declared source: $source_file\" } }",
        "analyze -format sverilog $sources",
        "elaborate $design",
        "if {![link]} { error \"Link failed for $design\" }",
        "uniquify",
        "set_operating_conditions -library slow slow",
        "set_wire_load_mode top",
        "set_wire_load_model -library slow -name tsmc18_wl10",
        "create_clock -name recam_clk -period $PERIOD_NS [get_ports clk_i]",
        "set_input_transition 0.5 [remove_from_collection [all_inputs] [get_ports clk_i]]",
        "set_input_delay -max 0.0 -clock recam_clk [remove_from_collection [all_inputs] [get_ports clk_i]]",
        "set_input_delay -min 0.0 -clock recam_clk [remove_from_collection [all_inputs] [get_ports clk_i]]",
        "set_output_delay -max 0.0 -clock recam_clk [all_outputs]",
        "set_output_delay -min 0.0 -clock recam_clk [all_outputs]",
        "set_load 0.05 [all_outputs]",
        "set_max_transition 3.0 [current_design]",
        "set_max_capacitance 0.15 [current_design]",
        "set_max_fanout 10 [current_design]",
        "compile -map_effort low",
        "redirect -file [file join $report_dir timing.rpt] {report_timing -delay_type max -max_paths 20 -input_pins}",
        "redirect -file [file join $report_dir constraints.rpt] {report_constraint -all_violators}",
        "redirect -file [file join $report_dir qos.rpt] {report_qor}",
        "quit",
        "",
    ])


def render_launcher(plan: dict[str, Any]) -> str:
    wrapper = plan["fixed_wrapper"]
    if wrapper != "/cad/synopsys/CIC/synthesis.cshrc":
        raise ValidationError("fixed wrapper differs from reviewed value")
    return "\n".join([
        "#!/usr/bin/tcsh -f",
        "if ($#argv != 1) then",
        "  exit 64",
        "endif",
        "source " + wrapper,
        "dc_shell -no_gui -f \"$argv[1]\"",
        "",
    ])


def write_execute_inputs(plan: dict[str, Any]) -> tuple[Path, Path]:
    """Create only guarded, case-local runner inputs before fixed dispatch."""
    if plan["mode"] != "CONTROLLED_EXECUTION":
        raise ValidationError("execute writer received a non-execution plan")
    output = Path(plan["output_root"]).resolve()
    if not under(output, APPROVED_RUNTIME_ROOT) or output.parent != APPROVED_RUNTIME_ROOT or output.exists():
        raise ValidationError("execution output root is not a fresh approved case-local root")
    APPROVED_RUNTIME_ROOT.mkdir(parents=True, exist_ok=True)
    output.mkdir(parents=False, exist_ok=False)
    reports = (output / "reports").resolve()
    launcher = (output / "invoke_approved_dc.csh").resolve()
    runtime_tcl = (output / "run_current_environment_dc.tcl").resolve()
    manifest = (output / "source_closure.json").resolve()
    execution_plan = (output / "execution_plan.json").resolve()
    for path in (reports, launcher, runtime_tcl, manifest, execution_plan):
        if not under(path, output):
            raise ValidationError("generated execution path escapes case-local output root")
    reports.mkdir()
    manifest.write_text(json.dumps(plan["source_closure"], indent=2) + "\n", encoding="utf-8")
    execution_plan.write_text(json.dumps(plan, indent=2) + "\n", encoding="utf-8")
    launcher.write_text(render_launcher(plan), encoding="utf-8")
    os.chmod(launcher, 0o700)
    runtime_tcl.write_text(render_runtime_tcl(plan), encoding="utf-8")
    return launcher, runtime_tcl


def dispatch_execute(plan: dict[str, Any]) -> int:
    """Dispatch the only allowed controlled-execution vector after guards."""
    launcher, runtime_tcl = write_execute_inputs(plan)
    output = Path(plan["output_root"]).resolve()
    argv = [FIXED_TCSH, "-f", str(launcher), str(runtime_tcl)]
    if argv != plan["fixed_subprocess"]["argv"] or plan["fixed_subprocess"]["shell"]:
        raise ValidationError("fixed subprocess contract changed before dispatch")
    result = subprocess.run(argv, cwd=str(output), shell=False, check=False)
    status = (output / "execute.status").resolve()
    if not under(status, output):
        raise ValidationError("execution status path escapes case-local output root")
    status.write_text("STATUS=CONTROLLED_EXECUTION_DISPATCHED\nEDA_EXECUTED=YES\nEXIT_CODE=" + str(result.returncode) + "\n", encoding="utf-8")
    return int(result.returncode)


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
    plan = build_plan(args.case, args.timing_target_ns, args.snapshot_root,
                      args.candidate_library, args.expected_library_sha256, args.output_root,
                      "CONTROLLED_EXECUTION" if args.execute else "DRY_RUN_ONLY")
    if args.dry_run:
        write_dry_run(plan)
        print("E3_P6_P7_SYNTHESIS_DRY_RUN_PASS case=" + args.case + " target_ns=" + str(args.timing_target_ns))
        return 0
    returncode = dispatch_execute(plan)
    print("E3_P6_P7_CONTROLLED_EXECUTION_DISPATCHED case=" + args.case + " target_ns=" + str(args.timing_target_ns))
    return returncode


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except ValidationError as error:
        print("E3_P6_P7_RUNNER_REJECTED: " + str(error), file=sys.stderr)
        raise SystemExit(2)
