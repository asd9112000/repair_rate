#!/usr/bin/env python3
"""Parse and compare the bounded E3 P6/P7 historical PPA evidence contract."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import re
import sys
from pathlib import Path
from typing import Any, Iterable


REPOSITORY_ROOT = Path(__file__).resolve().parents[4]
E3_ROOT = REPOSITORY_ROOT / "experiments/E3_n3_pipeline"
DEFAULT_INVENTORY = E3_ROOT / "metadata/IMPORT_INVENTORY.csv"
CONTRACT_PATH = Path(__file__).with_name("e3_p6_p7_oracle_contract.json")
SUPPORTED_SNAPSHOTS = {"P6", "P7"}
RAW_PROVENANCE = "HASH_LOCKED_RAW_REPORT_PROVENANCE_UNRESOLVED"


class ContractError(RuntimeError):
    """Raised for an input that does not satisfy the bounded comparison contract."""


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


def load_contract() -> dict[str, Any]:
    with CONTRACT_PATH.open(encoding="utf-8") as source:
        return json.load(source)


def load_inventory(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as source:
        rows = []
        for row in csv.DictReader(source):
            row["delivery_path"] = row["proposed_delivery_destination"]
            row["artifact_type"] = row["group"]
            row["provenance_status"] = row["provenance_label"]
            rows.append(row)
        return rows


def snapshot_for_path(delivery_path: str) -> str:
    match = re.search(r"/historical/(P[67])/", delivery_path)
    if not match:
        raise ContractError("inventory path is not a P6/P7 historical-evidence path: " + delivery_path)
    return match.group(1)


def report_period_ns(delivery_path: str) -> str | None:
    match = re.search(r"/(10|15|20|25)ns/", delivery_path)
    return match.group(1) if match else None


def select_inputs(inventory: Iterable[dict[str, str]], snapshots: set[str],
                  contract: dict[str, Any]) -> tuple[list[dict[str, str]], list[dict[str, str]]]:
    if not snapshots or not snapshots.issubset(SUPPORTED_SNAPSHOTS):
        raise ContractError("unsupported snapshot selection; only P6 and P7 are accepted")
    raw_selector = contract["raw_report_selector"]
    summaries = set(contract["tracked_summary_selector"]["filenames"])
    raw_inputs: list[dict[str, str]] = []
    summary_inputs: list[dict[str, str]] = []
    for row in inventory:
        path = row["delivery_path"]
        try:
            snapshot = snapshot_for_path(path)
        except ContractError:
            continue
        if snapshot not in snapshots:
            continue
        if (row["artifact_type"] == raw_selector["artifact_type"]
                and Path(path).name == raw_selector["filename"]):
            if row["provenance_status"] != raw_selector["provenance_status"]:
                raise ContractError("raw report provenance label differs: " + path)
            raw_inputs.append(row)
        if (row["artifact_type"] == "TRACKED_SUMMARY_EVIDENCE"
                and Path(path).name in summaries):
            if row["provenance_status"] != contract["tracked_summary_selector"]["provenance_status"]:
                raise ContractError("tracked summary provenance label differs: " + path)
            summary_inputs.append(row)
    raw_inputs.sort(key=lambda row: row["delivery_path"])
    summary_inputs.sort(key=lambda row: row["delivery_path"])
    if len(raw_inputs) != 4 * len(snapshots) or len(summary_inputs) != len(snapshots):
        raise ContractError("bounded P6/P7 parser input inventory is incomplete")
    return raw_inputs, summary_inputs


def validate_inventory_member(row: dict[str, str]) -> Path:
    path = (REPOSITORY_ROOT / row["delivery_path"]).resolve()
    if not path.is_file():
        raise ContractError("missing selected report: " + row["delivery_path"])
    if path.stat().st_size != int(row["size_bytes"]):
        raise ContractError("selected report size mismatch: " + row["delivery_path"])
    if sha256_file(path) != row["sha256"]:
        raise ContractError("selected report SHA-256 mismatch: " + row["delivery_path"])
    return path


def source_descriptor(row: dict[str, str], report_type: str, supplies: list[str]) -> dict[str, Any]:
    return {"snapshot": snapshot_for_path(row["delivery_path"]), "source_report_path": row["delivery_path"],
            "source_report_sha256": row["sha256"], "source_report_size_bytes": int(row["size_bytes"]),
            "report_type": report_type, "supplies": supplies, "provenance_status": row["provenance_status"]}


def raw_record(snapshot: str, row: dict[str, str], field_name: str, raw_text: str | None,
               value: Any, unit: str | None, status: str, eligibility: str,
               comparison_mode: str, scope: str) -> dict[str, Any]:
    return {"snapshot": snapshot, "field_identity": snapshot + "|" + scope + "|" + field_name,
            "source_report_path": row["delivery_path"], "source_report_sha256": row["sha256"],
            "field_name": field_name, "raw_source_text": raw_text, "normalized_value": value,
            "unit": unit, "parse_status": status, "provenance_status": row["provenance_status"],
            "comparison_eligibility": eligibility, "comparison_mode": comparison_mode,
            "environment_identity": "UNRESOLVED"}


RAW_QOR_FIELDS = (
    ("critical_path_length", "Critical Path Length", None),
    ("critical_path_slack", "Critical Path Slack", None),
    ("critical_path_clk_period", "Critical Path Clk Period", None),
    ("total_negative_slack", "Total Negative Slack", None),
    ("violating_paths", "No. of Violating Paths", "count"),
    ("leaf_cell_count", "Leaf Cell Count", "count"),
    ("combinational_cell_count", "Combinational Cell Count", "count"),
    ("sequential_cell_count", "Sequential Cell Count", "count"),
    ("cell_area", "Cell Area", None), ("design_area", "Design Area", None),
    ("max_transition_violations", "Max Trans Violations", "count"),
    ("max_cap_violations", "Max Cap Violations", "count"),
    ("max_fanout_violations", "Max Fanout Violations", "count"),
)


def parse_qor(row: dict[str, str]) -> list[dict[str, Any]]:
    path = validate_inventory_member(row)
    return parse_qor_text(row, path.read_text(encoding="utf-8", errors="replace"))


def parse_qor_text(row: dict[str, str], text: str) -> list[dict[str, Any]]:
    snapshot = snapshot_for_path(row["delivery_path"])
    period = report_period_ns(row["delivery_path"])
    scope = "period_ns=" + period if period else "period_ns=UNSPECIFIED"
    records: list[dict[str, Any]] = []
    for field_name, label, explicit_unit in RAW_QOR_FIELDS:
        source_line = re.search(r"(?m)^\s*" + re.escape(label) + r":\s*(.+?)\s*$", text)
        match = re.search(r"(?m)^\s*" + re.escape(label) + r":\s*([-+]?\d+(?:\.\d+)?)\s*$", text)
        if not match:
            records.append(raw_record(snapshot, row, field_name,
                                      source_line.group(0) if source_line else None, None, explicit_unit,
                                      "MALFORMED_FIELD" if source_line else "MISSING_FIELD",
                                      "NOT_COMPARED", "NOT_COMPARED", scope))
        else:
            raw_value = match.group(1)
            value: Any = int(float(raw_value)) if explicit_unit == "count" else float(raw_value)
            records.append(raw_record(snapshot, row, field_name, match.group(0), value, explicit_unit,
                                      "PARSED", "NOT_COMPARED", "NOT_COMPARED", scope))
    for field_name, label in (("design_name", "Design"), ("tool_version", "Version")):
        match = re.search(r"(?m)^\s*" + re.escape(label) + r"\s*:\s*(.+?)\s*$", text)
        records.append(raw_record(snapshot, row, field_name, match.group(0) if match else None,
                                  match.group(1) if match else None, None,
                                  "PARSED" if match else "MISSING_FIELD", "NOT_COMPARED",
                                  "NOT_COMPARED", scope))
    return records


SUMMARY_FIELD_UNITS = {
    "setup_status": None, "wns_ns": "ns", "tns_ns": "ns", "critical_delay_ns": "ns",
    "setup_violations": "count", "cell_area_um2": "um2", "ge": "GE",
    "comb_area_um2": "um2", "seq_area_um2": "um2", "comb_cells": "count",
    "seq_cells": "count", "total_cells": "count", "max_transition_violations": "count",
    "max_cap_violations": "count", "max_fanout_violations": "count",
}


def parse_timing_summary(row: dict[str, str], contract: dict[str, Any]) -> list[dict[str, Any]]:
    path = validate_inventory_member(row)
    snapshot = snapshot_for_path(row["delivery_path"])
    exact_fields = set(contract["exact_fields"])
    tolerance_fields = set(contract["tolerance_required_fields"])
    records: list[dict[str, Any]] = []
    with path.open(newline="", encoding="utf-8") as source:
        for csv_row in csv.DictReader(source):
            period = csv_row.get("period_ns")
            if not period:
                raise ContractError("timing summary is missing period_ns: " + row["delivery_path"])
            scope = "period_ns=" + period
            for field_name, unit in SUMMARY_FIELD_UNITS.items():
                raw_value = csv_row.get(field_name)
                if raw_value in (None, ""):
                    records.append(raw_record(snapshot, row, field_name, None, None, unit,
                                              "MISSING_FIELD", "NOT_COMPARED", "NOT_COMPARED", scope))
                    continue
                mode = "EXACT" if field_name in exact_fields else (
                    "TOLERANCE_REQUIRED" if field_name in tolerance_fields else "NOT_COMPARED")
                if field_name == "setup_status":
                    value: Any = raw_value
                elif unit == "count":
                    value = int(raw_value)
                else:
                    value = float(raw_value)
                records.append(raw_record(snapshot, row, field_name, field_name + "=" + raw_value,
                                          value, unit, "PARSED", mode, mode, scope))
    return records


def build_oracle(inventory_path: Path, snapshots: set[str]) -> dict[str, Any]:
    contract = load_contract()
    raw_rows, summary_rows = select_inputs(load_inventory(inventory_path), snapshots, contract)
    records: list[dict[str, Any]] = []
    reports: list[dict[str, Any]] = []
    for row in raw_rows:
        reports.append(source_descriptor(row, "HASH_LOCKED_RAW_QOR_REPORT",
                                         ["area", "timing", "gate_count", "metadata"]))
        records.extend(parse_qor(row))
    for row in summary_rows:
        reports.append(source_descriptor(row, "TRACKED_TIMING_SUMMARY",
                                         ["area", "timing", "gate_count", "metadata"]))
        records.extend(parse_timing_summary(row, contract))
    return {"schema": "DATE2026_E3_P6_P7_PARSED_ORACLE_TABLE", "contract_version": contract["version"],
            "historical_environment_identity": "UNRESOLVED", "raw_report_provenance_status": RAW_PROVENANCE,
            "input_reports": reports, "records": records}


def validate_table(table: dict[str, Any], table_name: str) -> list[dict[str, Any]]:
    records = table.get("records")
    if not isinstance(records, list):
        raise ContractError(table_name + " table has no records list")
    for record in records:
        if record.get("snapshot") not in SUPPORTED_SNAPSHOTS:
            raise ContractError(table_name + " table has unsupported snapshot")
        if not record.get("field_identity") or not record.get("field_name"):
            raise ContractError(table_name + " table has no explicit field identity")
    return records


def compare_tables(historical: dict[str, Any], current: dict[str, Any]) -> dict[str, Any]:
    historical_records = validate_table(historical, "historical")
    current_index = {record["field_identity"]: record for record in validate_table(current, "current")}
    outcomes: list[dict[str, Any]] = []
    for oracle in historical_records:
        outcome = {"snapshot": oracle["snapshot"], "field_identity": oracle["field_identity"],
                   "field_name": oracle["field_name"], "historical_value": oracle.get("normalized_value"),
                   "current_value": None, "status": None, "reason": None}
        if oracle.get("comparison_eligibility") == "NOT_COMPARED":
            outcome.update(status="NOT_COMPARED", reason="field is outside the P6/P7 PPA comparison contract")
        else:
            candidate = current_index.get(oracle["field_identity"])
            if candidate is None:
                outcome.update(status="NOT_COMPARED", reason="current result has no matching explicit field identity")
            else:
                outcome["current_value"] = candidate.get("normalized_value")
                if oracle.get("unit") != candidate.get("unit"):
                    outcome.update(status="UNIT_MISMATCH", reason="numeric comparison requires identical explicit units")
                elif (oracle.get("environment_identity") != "RESOLVED"
                      or candidate.get("environment_identity") != "RESOLVED"):
                    outcome.update(status="ENVIRONMENT_UNRESOLVED",
                                   reason="historical or current environment identity is insufficient")
                elif oracle.get("comparison_mode") == "TOLERANCE_REQUIRED":
                    outcome.update(status="TOLERANCE_REQUIRED", reason="contract defines no numerical tolerance")
                elif oracle.get("comparison_mode") == "EXACT":
                    outcome.update(status="EXACT_MATCH" if oracle.get("normalized_value") == candidate.get("normalized_value")
                                   else "EXACT_MISMATCH", reason="exact comparison permitted by contract")
                else:
                    outcome.update(status="NOT_COMPARED", reason="field has no comparison mode")
        outcomes.append(outcome)
    counts: dict[str, int] = {}
    for outcome in outcomes:
        counts[outcome["status"]] = counts.get(outcome["status"], 0) + 1
    return {"schema": "DATE2026_E3_P6_P7_COMPARISON_REPORT", "contract_version": "V1",
            "outcomes": outcomes, "status_counts": counts}


def write_json(path: Path, value: dict[str, Any]) -> None:
    if under(path, E3_ROOT):
        raise ContractError("parser/comparator output must not overwrite delivery-local E3 inputs")
    if path.exists():
        raise ContractError("refusing to overwrite an existing parser/comparator output: " + str(path))
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(value, indent=2) + "\n", encoding="utf-8")


def parse_command(args: argparse.Namespace) -> int:
    oracle = build_oracle(Path(args.inventory), set(args.snapshot))
    write_json(Path(args.output), oracle)
    print("E3_P6_P7_ORACLE_PARSE_PASS records=" + str(len(oracle["records"])))
    return 0


def compare_command(args: argparse.Namespace) -> int:
    with Path(args.historical_oracle).open(encoding="utf-8") as source:
        historical = json.load(source)
    with Path(args.current_results).open(encoding="utf-8") as source:
        current = json.load(source)
    report = compare_tables(historical, current)
    write_json(Path(args.output), report)
    print("E3_P6_P7_COMPARISON_REPORT_WRITTEN outcomes=" + str(len(report["outcomes"])))
    return 0


def parse_args(argv: list[str]) -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)
    parse = commands.add_parser("parse", help="parse the bounded P6/P7 historical oracle")
    parse.add_argument("--inventory", default=str(DEFAULT_INVENTORY))
    parse.add_argument("--snapshot", action="append", choices=sorted(SUPPORTED_SNAPSHOTS), default=None,
                       help="repeat for a subset; default is P6 and P7")
    parse.add_argument("--output", required=True)
    compare = commands.add_parser("compare", help="compare a future current-result table")
    compare.add_argument("--historical-oracle", required=True)
    compare.add_argument("--current-results", required=True)
    compare.add_argument("--output", required=True)
    return parser.parse_args(argv)


def main(argv: list[str] | None = None) -> int:
    args = parse_args(sys.argv[1:] if argv is None else argv)
    if args.command == "parse":
        if args.snapshot is None:
            args.snapshot = sorted(SUPPORTED_SNAPSHOTS)
        return parse_command(args)
    return compare_command(args)


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except ContractError as error:
        print("E3_P6_P7_ORACLE_REJECTED: " + str(error), file=sys.stderr)
        raise SystemExit(2)
