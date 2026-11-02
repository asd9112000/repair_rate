#!/usr/bin/env python3
"""Create bounded E1 Tier-A DC plans and run only the reviewed execution path."""
from __future__ import annotations
import argparse, csv, hashlib, json, os, platform, re, shutil, stat, subprocess, sys
from datetime import datetime, timezone
from pathlib import Path

RUNNER_VERSION = "E1_TIER_A_RUNNER_V2"
REPOSITORY_ROOT = Path(__file__).resolve().parents[5]
CONFIG_PATH = Path(__file__).resolve().parents[1] / "config" / "tier_a_cases.json"
APPROVED_RUNTIME_ROOT = Path("/home/asd9112000/DATE2026_HANDOFF_RUNS/E1").resolve()
DC_WRAPPER = Path("/cad/synopsys/CIC/synthesis.cshrc")
DC_RUN = subprocess.run

class ValidationError(ValueError): pass

def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as source:
        for block in iter(lambda: source.read(1024 * 1024), b""): digest.update(block)
    return digest.hexdigest()

def load_config() -> dict:
    with CONFIG_PATH.open(encoding="utf-8") as source: config = json.load(source)
    if not isinstance(config.get("cases"), dict): raise ValidationError("unsupported Tier-A case manifest")
    return config

def resolve_under_repository(value: str) -> Path:
    resolved = Path(value).expanduser().resolve()
    try: resolved.relative_to(REPOSITORY_ROOT.resolve())
    except ValueError as error: raise ValidationError("source snapshot root must be inside delivery repository") from error
    return resolved

def validate_output_root(value: str) -> Path:
    output = Path(value).expanduser().resolve()
    try: output.relative_to(APPROVED_RUNTIME_ROOT)
    except ValueError as error: raise ValidationError(f"output root must be below {APPROVED_RUNTIME_ROOT}") from error
    if output == APPROVED_RUNTIME_ROOT or output.exists(): raise ValidationError("output root must be a new case-isolated directory")
    if not output.parent.is_dir() or not os.access(output.parent, os.W_OK | os.X_OK): raise ValidationError("output-root parent is not writable")
    return output

def validate_case(case_id: str, snapshot_root: Path, clock_ns: str) -> tuple[dict, dict]:
    config = load_config()
    if case_id not in config["cases"]: raise ValidationError(f"unsupported Tier-A case ID: {case_id}")
    expected = (REPOSITORY_ROOT / config["source_snapshot_relative"]).resolve()
    if snapshot_root != expected: raise ValidationError("source snapshot root does not equal the reviewed delivery snapshot")
    if str(clock_ns) not in {"20", "20.0", "20.00"}: raise ValidationError("clock period is restricted to documented 20 ns scope")
    case = config["cases"]
    case = case[case_id]
    if not (snapshot_root / case["historical_tcl_relative"]).is_file(): raise ValidationError("retained constraint Tcl missing")
    for item in case["sources"]:
        source = snapshot_root / item["path"]
        if not source.is_file(): raise ValidationError(f"required source missing: {source}")
        if sha256(source) != item["sha256"]: raise ValidationError(f"source hash mismatch: {item['path']}")
    return config, case

def validate_library(path_text: str, expected_hash: str | None) -> tuple[Path, str]:
    library = Path(path_text).expanduser()
    if not library.is_file() or not stat.S_ISREG(library.stat().st_mode) or not os.access(library, os.R_OK): raise ValidationError("candidate Liberty path is not a readable regular file")
    actual = sha256(library)
    if expected_hash is not None:
        if not re.fullmatch(r"[0-9a-fA-F]{64}", expected_hash): raise ValidationError("expected library SHA-256 must be 64 hexadecimal characters")
        if actual.lower() != expected_hash.lower(): raise ValidationError("candidate Liberty SHA-256 does not match expected hash")
    return library.resolve(), actual

def validate_wrapper() -> Path:
    if not DC_WRAPPER.is_file() or not os.access(DC_WRAPPER, os.R_OK | os.X_OK): raise ValidationError("approved DC wrapper is unavailable or non-executable")
    if shutil.which("tcsh") is None: raise ValidationError("tcsh is unavailable for the approved DC wrapper")
    return DC_WRAPPER.resolve()

def write_json(path: Path, value: object) -> None: path.write_text(json.dumps(value, indent=2, sort_keys=True) + "\n", encoding="utf-8")

def source_rows(snapshot_root: Path, case: dict) -> list[dict]:
    return [{"order": index, "path": item["path"], "sha256": sha256(snapshot_root / item["path"]), "size_bytes": (snapshot_root / item["path"]).stat().st_size} for index, item in enumerate(case["sources"], start=1)]

def write_common_records(output: Path, case_id: str, config: dict, case: dict, snapshot_root: Path, library: Path, library_hash: str, mode: str) -> list[dict]:
    rows = source_rows(snapshot_root, case)
    with (output / "file_list_manifest.csv").open("w", newline="", encoding="utf-8") as target:
        writer = csv.DictWriter(target, fieldnames=["order", "path", "sha256", "size_bytes"]); writer.writeheader(); writer.writerows(rows)
    write_json(output / "source_hashes.json", {"case": case_id, "sources": rows})
    write_json(output / "environment_summary.json", {"runner_version": RUNNER_VERSION, "platform": platform.platform(), "dc_shell_on_path": bool(os.environ.get("PATH") and any((Path(part) / "dc_shell").is_file() for part in os.environ["PATH"].split(os.pathsep))), "license_environment_present": {name: bool(os.environ.get(name)) for name in ("SNPSLMD_LICENSE_FILE", "LM_LICENSE_FILE")}, "candidate_library": {"path": str(library), "size_bytes": library.stat().st_size, "sha256": library_hash, "historical_binary_identity": "UNRESOLVED"}, "source_manifest_version": config.get("manifest_version", "UNVERSIONED"), "mode": mode})
    return rows

def create_dry_run(case_id: str, snapshot_root: Path, library: Path, output: Path, clock_ns: str) -> None:
    library, library_hash = validate_library(str(library), None)
    config, case = validate_case(case_id, snapshot_root, clock_ns)
    output.mkdir(); write_common_records(output, case_id, config, case, snapshot_root, library, library_hash, "DRY_RUN_ONLY")
    write_json(output / "command_plan.json", {"runner_version": RUNNER_VERSION, "phase_mode": "DRY_RUN_ONLY", "execution_permitted": False, "case": case_id, "top_module": case["top_module"], "source_snapshot_root": str(snapshot_root), "historical_tcl_reference": case["historical_tcl_relative"], "clock": case["clock"], "requested_clock_ns": str(clock_ns), "constraint_profile": case["constraint_profile"], "planned_command": ["dc_shell", "-f", "<delivery-local-tcl-to-be-authorized>"], "note": "Non-executable dry-run plan; no EDA invocation."})
    (output / "dry_run.status").write_text("STATUS=DRY_RUN_COMPLETE\nEDA_EXECUTED=NO\n", encoding="utf-8")

def tcl_quote(value: Path | str) -> str:
    text = str(value)
    if any(character in text for character in "\n\r[]{};$\\\""): raise ValidationError("unsafe path for generated Tcl")
    return "{" + text + "}"

def write_execution_tcl(output: Path, case: dict, snapshot_root: Path, library: Path, clock_ns: str) -> Path:
    sources=" ".join(tcl_quote(snapshot_root / item["path"]) for item in case["sources"])
    tcl=output / "run_current_environment_dc.tcl"; clock=case["clock"]
    clock_command=f"create_clock -name {clock['name']} -period {clock_ns} [get_ports {clock['port']}]" if clock["port"] else f"create_clock -name {clock['name']} -period {clock_ns}"
    inputs=f"[remove_from_collection [all_inputs] [get_ports {clock['port']}]]" if clock["port"] else "[all_inputs]"
    tcl.write_text(f"""# Generated case-local current-environment DC script. No snapshot is modified.
set design {case['top_module']}
set report_dir {tcl_quote(output)}
set work_dir {tcl_quote(output / 'work')}
set netlist_dir {tcl_quote(output / 'netlist')}
set candidate_library {tcl_quote(library)}
file mkdir $report_dir
file mkdir $work_dir
file mkdir $netlist_dir
set_app_var search_path [list [file dirname $candidate_library]]
set_app_var target_library [list [file tail $candidate_library]]
set_app_var synthetic_library [list dw_foundation.sldb]
set_app_var link_library [concat * $target_library $synthetic_library]
define_design_lib WORK -path $work_dir
set_app_var alib_library_analysis_path $work_dir
analyze -format sverilog [list {sources}]
elaborate $design
if {{![link]}} {{ error \"Link failed for $design\" }}
uniquify
set_operating_conditions -library slow slow
set_wire_load_mode top
set_wire_load_model -library slow -name tsmc18_wl10
redirect -file [file join $report_dir check_design_before_compile.rpt] {{check_design}}
{clock_command}
set_input_transition 0.5 {inputs}
set_input_delay -max 0.0 -clock {clock['name']} {inputs}
set_input_delay -min 0.0 -clock {clock['name']} {inputs}
set_output_delay -max 0.0 -clock {clock['name']} [all_outputs]
set_output_delay -min 0.0 -clock {clock['name']} [all_outputs]
set_load 0.05 [all_outputs]
set_max_transition 3.0 [current_design]
set_max_capacitance 0.15 [current_design]
set_max_fanout 10 [current_design]
compile -map_effort low
redirect -file [file join $report_dir check_design_after_compile.rpt] {{check_design}}
redirect -file [file join $report_dir area.rpt] {{report_area -hierarchy}}
redirect -file [file join $report_dir references.rpt] {{report_reference -hierarchy}}
redirect -file [file join $report_dir timing.rpt] {{report_timing -delay_type max -max_paths 10 -input_pins}}
redirect -file [file join $report_dir constraints.rpt] {{report_constraint -all_violators}}
redirect -file [file join $report_dir qos.rpt] {{report_qor}}
redirect -file [file join $report_dir cells.rpt] {{report_cell}}
write_file -format verilog -hierarchy -output [file join $netlist_dir ${{design}}_SYN.v]
write_file -format ddc -hierarchy -output [file join $netlist_dir ${{design}}_SYN.ddc]
write_sdc [file join $netlist_dir ${{design}}_SYN.sdc]
quit
""",encoding="utf-8")
    return tcl

def write_launcher(output: Path) -> Path:
    launcher=output / "invoke_approved_dc.csh"; launcher.write_text(f"#!/bin/csh -f\nsource {DC_WRAPPER}\nexec dc_shell -f \"$1\"\n",encoding="utf-8"); launcher.chmod(0o700); return launcher

def create_execution(case_id: str, snapshot_root: Path, library_text: str, expected_hash: str, output: Path, clock_ns: str) -> int:
    library, library_hash=validate_library(library_text, expected_hash); wrapper=validate_wrapper(); config, case=validate_case(case_id, snapshot_root, clock_ns)
    output.mkdir(); rows=write_common_records(output,case_id,config,case,snapshot_root,library,library_hash,"EXECUTE"); tcl=write_execution_tcl(output,case,snapshot_root,library,clock_ns); launcher=write_launcher(output)
    vector=["tcsh","-f",str(launcher),str(tcl)]; start=datetime.now(timezone.utc).isoformat()
    evidence={"runner_version":RUNNER_VERSION,"parser_version":"E1_TIER_A_PPA_PARSER_V1","case":case_id,"clock_ns":str(clock_ns),"candidate_library":{"path":str(library),"sha256":library_hash},"dc_wrapper":str(wrapper),"source_hashes":rows,"invocation_argument_vector":vector,"start_timestamp_utc":start,"historical_equivalent_reproduction":"UNRESOLVED","permitted_claim":f"Current-environment synthesis of a content-verified source snapshot using the recorded candidate library hash {library_hash}."}
    evidence_path=output / "pre_launch_evidence.json"; write_json(evidence_path,evidence); evidence_path.chmod(0o444)
    write_json(output / "command_plan.json", {"phase_mode":"EXECUTE","execution_permitted":True,"argument_vector":vector,"tcl_sha256":sha256(tcl),"launcher_sha256":sha256(launcher)})
    with (output / "dc_stdout.log").open("w",encoding="utf-8") as stdout, (output / "dc_stderr.log").open("w",encoding="utf-8") as stderr: completed=DC_RUN(vector,stdout=stdout,stderr=stderr,check=False,shell=False)
    write_json(output / "execution_status.json", {"start_timestamp_utc":start,"end_timestamp_utc":datetime.now(timezone.utc).isoformat(),"exit_status":completed.returncode,"stdout":"dc_stdout.log","stderr":"dc_stderr.log","tcl":"run_current_environment_dc.tcl","pre_launch_evidence_sha256":sha256(evidence_path)})
    return completed.returncode

def main() -> int:
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--case",required=True); parser.add_argument("--source-snapshot-root",required=True); parser.add_argument("--candidate-liberty",required=True); parser.add_argument("--output-root",required=True); parser.add_argument("--clock-ns",required=True); parser.add_argument("--expected-library-sha256",help="required for --execute")
    modes=parser.add_mutually_exclusive_group(required=True); modes.add_argument("--dry-run",action="store_true"); modes.add_argument("--execute",action="store_true")
    args=parser.parse_args()
    try:
        snapshot=resolve_under_repository(args.source_snapshot_root); output=validate_output_root(args.output_root)
        if args.dry_run: create_dry_run(args.case,snapshot,Path(args.candidate_liberty),output,args.clock_ns); print(f"Tier-A dry-run plan: {output}"); return 0
        if not args.expected_library_sha256: raise ValidationError("--expected-library-sha256 is required for --execute")
        result=create_execution(args.case,snapshot,args.candidate_liberty,args.expected_library_sha256,output,args.clock_ns); print(f"Tier-A execution completed with exit status {result}: {output}"); return result
    except ValidationError as error: print(f"ERROR: {error}",file=sys.stderr); return 2
if __name__=="__main__": raise SystemExit(main())
