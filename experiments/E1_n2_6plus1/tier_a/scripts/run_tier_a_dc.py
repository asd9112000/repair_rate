#!/usr/bin/env python3
"""Create a bounded E1 Tier-A DC command plan; Phase 8 never invokes DC."""
from __future__ import annotations
import argparse, csv, hashlib, json, os, platform, sys
from pathlib import Path

RUNNER_VERSION = "E1_TIER_A_RUNNER_V1"
REPOSITORY_ROOT = Path(__file__).resolve().parents[4]
CONFIG_PATH = Path(__file__).resolve().parents[1] / "config" / "tier_a_cases.json"
APPROVED_RUNTIME_ROOT = Path("/home/asd9112000/DATE2026_HANDOFF_RUNS/E1").resolve()

class ValidationError(ValueError): pass

def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as source:
        for block in iter(lambda: source.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()

def load_config() -> dict:
    with CONFIG_PATH.open(encoding="utf-8") as source:
        config = json.load(source)
    if config.get("manifest_version") != RUNNER_VERSION or not isinstance(config.get("cases"), dict):
        raise ValidationError("unsupported Tier-A case manifest")
    return config

def resolve_under_repository(value: str) -> Path:
    resolved = Path(value).expanduser().resolve()
    try:
        resolved.relative_to(REPOSITORY_ROOT.resolve())
    except ValueError as error:
        raise ValidationError("source snapshot root must be inside delivery repository") from error
    return resolved

def validate_output_root(value: str) -> Path:
    output = Path(value).expanduser().resolve()
    try:
        output.relative_to(APPROVED_RUNTIME_ROOT)
    except ValueError as error:
        raise ValidationError(f"output root must be below {APPROVED_RUNTIME_ROOT}") from error
    if output == APPROVED_RUNTIME_ROOT or output.exists():
        raise ValidationError("output root must be a new case-isolated directory")
    parent = output.parent
    if not parent.is_dir() or not os.access(parent, os.W_OK | os.X_OK):
        raise ValidationError("output-root parent is not writable")
    return output

def validate_case(case_id: str, snapshot_root: Path, clock_ns: str) -> tuple[dict, dict]:
    config = load_config()
    if case_id not in config["cases"]:
        raise ValidationError(f"unsupported Tier-A case ID: {case_id}")
    expected = (REPOSITORY_ROOT / config["source_snapshot_relative"]).resolve()
    if snapshot_root != expected:
        raise ValidationError("source snapshot root does not equal the reviewed delivery snapshot")
    if str(clock_ns) not in {"20", "20.0", "20.00"}:
        raise ValidationError("clock period is restricted to documented 20 ns scope")
    case = config["cases"][case_id]
    tcl = snapshot_root / case["historical_tcl_relative"]
    if not tcl.is_file():
        raise ValidationError(f"retained constraint Tcl missing: {tcl}")
    for item in case["sources"]:
        source = snapshot_root / item["path"]
        if not source.is_file():
            raise ValidationError(f"required source missing: {source}")
        actual = sha256(source)
        if actual != item["sha256"]:
            raise ValidationError(f"source hash mismatch: {item['path']}")
    return config, case

def write_json(path: Path, value: object) -> None:
    path.write_text(json.dumps(value, indent=2, sort_keys=True) + "\n", encoding="utf-8")

def create_dry_run(case_id: str, snapshot_root: Path, library: Path, output: Path, clock_ns: str) -> None:
    if not library.is_file() or not os.access(library, os.R_OK):
        raise ValidationError("candidate Liberty path is not a readable file")
    config, case = validate_case(case_id, snapshot_root, clock_ns)
    library_resolved = library.resolve()
    output.mkdir()
    source_rows = []
    for index, item in enumerate(case["sources"], start=1):
        source = snapshot_root / item["path"]
        source_rows.append({"order": index, "path": item["path"], "sha256": sha256(source), "size_bytes": source.stat().st_size})
    with (output / "file_list_manifest.csv").open("w", newline="", encoding="utf-8") as target:
        writer = csv.DictWriter(target, fieldnames=["order", "path", "sha256", "size_bytes"])
        writer.writeheader(); writer.writerows(source_rows)
    write_json(output / "source_hashes.json", {"case": case_id, "sources": source_rows})
    plan = {
        "runner_version": RUNNER_VERSION, "phase_mode": "DRY_RUN_ONLY", "execution_permitted": False,
        "case": case_id, "top_module": case["top_module"], "source_snapshot_root": str(snapshot_root),
        "historical_tcl_reference": case["historical_tcl_relative"], "clock": case["clock"],
        "requested_clock_ns": str(clock_ns), "constraint_profile": case["constraint_profile"],
        "planned_command": ["dc_shell", "-f", "<delivery-local-tcl-to-be-authorized>"],
        "note": "Command is a non-executable future plan. This runner never invokes EDA in Phase 8."
    }
    write_json(output / "command_plan.json", plan)
    write_json(output / "environment_summary.json", {
        "runner_version": RUNNER_VERSION, "platform": platform.platform(),
        "dc_shell_on_path": bool(os.environ.get("PATH") and any((Path(part) / "dc_shell").is_file() for part in os.environ["PATH"].split(os.pathsep))),
        "license_environment_present": {name: bool(os.environ.get(name)) for name in ("SNPSLMD_LICENSE_FILE", "LM_LICENSE_FILE")},
        "candidate_library": {"path": str(library_resolved), "size_bytes": library_resolved.stat().st_size, "sha256": sha256(library_resolved), "historical_binary_identity": "UNRESOLVED"},
        "source_manifest_version": config["manifest_version"]
    })
    (output / "dry_run.status").write_text("STATUS=DRY_RUN_COMPLETE\nEDA_EXECUTED=NO\n", encoding="utf-8")

def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--case", required=True)
    parser.add_argument("--source-snapshot-root", required=True)
    parser.add_argument("--candidate-liberty", required=True)
    parser.add_argument("--output-root", required=True)
    parser.add_argument("--clock-ns", required=True)
    modes = parser.add_mutually_exclusive_group(required=True)
    modes.add_argument("--dry-run", action="store_true")
    modes.add_argument("--execute", action="store_true")
    args = parser.parse_args()
    if args.execute:
        parser.error("--execute is disabled in Phase 8; only --dry-run is supported")
    try:
        snapshot = resolve_under_repository(args.source_snapshot_root)
        output = validate_output_root(args.output_root)
        create_dry_run(args.case, snapshot, Path(args.candidate_liberty), output, args.clock_ns)
    except ValidationError as error:
        print(f"ERROR: {error}", file=sys.stderr)
        return 2
    print(f"Tier-A dry-run plan: {output}")
    return 0
if __name__ == "__main__": raise SystemExit(main())
