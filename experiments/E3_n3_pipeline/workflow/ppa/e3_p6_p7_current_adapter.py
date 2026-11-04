#!/usr/bin/env python3
"""Adapt future case-local P6/P7 DC reports into the Phase 24 table schema."""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import sys
from pathlib import Path
from typing import Any

from e3_p6_p7_dc_runner import APPROVED_RUNTIME_ROOT, ValidationError, under


CONTRACT_PATH = Path(__file__).with_name("e3_p6_p7_oracle_contract.json")
REPORT_NAMES = ("qos.rpt", "timing.rpt", "constraints.rpt")
TIMING_UNIT_BINDINGS = {
    # Phase 32 design-bound DC evidence: report_units declares ns, and these
    # exact QoR sections are the adapter's directly evidenced timing bindings.
    "wns_ns": ("Design WNS", "ns"),
    "tns_ns": ("Design TNS", "ns"),
    "critical_delay_ns": ("Critical Path Length", "ns"),
}
QOR_MAPPING = {
    **TIMING_UNIT_BINDINGS,
    "setup_violations": ("No. of Violating Paths", "count"),
    "cell_area_um2": ("Cell Area", None),
    "comb_area_um2": ("Combinational Area", None),
    "comb_cells": ("Combinational Cell Count", "count"),
    "seq_cells": ("Sequential Cell Count", "count"),
    "max_transition_violations": ("Max Trans Violations", "count"),
    "max_cap_violations": ("Max Cap Violations", "count"),
    "max_fanout_violations": ("Max Fanout Violations", "count"),
}


def sha256_file(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as source:
        for chunk in iter(lambda: source.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def load_contract() -> dict[str, Any]:
    with CONTRACT_PATH.open(encoding="utf-8") as source:
        return json.load(source)


def validate_root(case: str, timing_target_ns: int, output_root_text: str) -> Path:
    if case not in ("P6", "P7") or timing_target_ns not in (10, 15, 20, 25):
        raise ValidationError("adapter accepts only P6/P7 and 10/15/20/25 ns")
    root = Path(output_root_text).resolve()
    if root.parent != APPROVED_RUNTIME_ROOT or not root.is_dir() or not under(root, APPROVED_RUNTIME_ROOT):
        raise ValidationError("adapter output root is not an approved case-local runtime directory")
    return root


def validate_recomparison_output_root(case: str, timing_target_ns: int,
                                      source_root: Path, output_root_text: str) -> Path:
    """Allow a fresh case table below one external review-root child only."""
    output_root = Path(output_root_text).resolve()
    if output_root == source_root:
        return output_root
    review_root = output_root.parent
    expected_name = case + "_" + str(timing_target_ns) + "ns"
    if (output_root.name != expected_name or review_root.parent != APPROVED_RUNTIME_ROOT
            or not review_root.is_dir() or not under(output_root, review_root)):
        raise ValidationError("adapter re-comparison output root is not an approved fresh case directory")
    return output_root


def validated_reports(root: Path) -> dict[str, dict[str, str]]:
    reports = {}
    for name in REPORT_NAMES:
        path = (root / "reports" / name).resolve()
        if not under(path, root) or not path.is_file():
            raise ValidationError("missing required case-local report: " + name)
        text = path.read_text(encoding="utf-8", errors="replace")
        expected = {"qos.rpt": "Report : qor", "timing.rpt": "Report : timing",
                    "constraints.rpt": "Report : constraint"}[name]
        if expected not in text:
            raise ValidationError("malformed required report: " + name)
        reports[name] = {"path": str(path), "sha256": sha256_file(path), "text": text}
    return reports


def value_from_qor(text: str, label: str, unit: str | None) -> tuple[str | None, Any]:
    if label == "Design WNS":
        match = re.search(r"Design\s+WNS:\s*([-+]?\d+(?:\.\d+)?)", text)
    elif label == "Design TNS":
        match = re.search(r"Design\s+WNS:\s*[-+]?\d+(?:\.\d+)?\s+TNS:\s*([-+]?\d+(?:\.\d+)?)", text)
    else:
        match = re.search(r"(?m)^\s*" + re.escape(label) + r":\s*([-+]?\d+(?:\.\d+)?)\s*$", text)
    if not match:
        return None, None
    raw = match.group(1)
    return raw, int(float(raw)) if unit == "count" else float(raw)


def build_current_table(case: str, timing_target_ns: int, output_root_text: str) -> dict[str, Any]:
    root = validate_root(case, timing_target_ns, output_root_text)
    reports = validated_reports(root)
    contract = load_contract()
    modes = {name: "EXACT" for name in contract["exact_fields"]}
    modes.update({name: "TOLERANCE_REQUIRED" for name in contract["tolerance_required_fields"]})
    fields = [*contract["exact_fields"], *contract["tolerance_required_fields"]]
    records = []
    for field_name in fields:
        label, unit = QOR_MAPPING.get(field_name, (None, None))
        raw, value = value_from_qor(reports["qos.rpt"]["text"], label, unit) if label else (None, None)
        record_unit = unit
        if field_name in TIMING_UNIT_BINDINGS and raw is None:
            record_unit = None
        records.append({
            "snapshot": case, "field_identity": case + "|period_ns=" + str(timing_target_ns) + "|" + field_name,
            "source_report_path": reports["qos.rpt"]["path"], "source_report_sha256": reports["qos.rpt"]["sha256"],
            "field_name": field_name, "raw_source_text": (label + "=" + raw) if raw is not None else None,
            "normalized_value": value, "unit": record_unit,
            "parse_status": "PARSED" if raw is not None else "CURRENT_VALUE_UNAVAILABLE",
            "provenance_status": "CURRENT_ENVIRONMENT_RESULT_NOT_YET_VALIDATED",
            "comparison_eligibility": modes[field_name], "comparison_mode": modes[field_name],
            "environment_identity": "UNRESOLVED",
        })
    return {"schema": "DATE2026_E3_P6_P7_CURRENT_RESULT_TABLE", "contract_version": contract["version"],
            "case": case, "timing_target_ns": timing_target_ns, "environment_identity": "UNRESOLVED",
            "report_inventory": [{"name": name, "path": item["path"], "sha256": item["sha256"]}
                                 for name, item in reports.items()], "records": records}


def write_table(root: Path, table: dict[str, Any]) -> Path:
    output = (root / "current_result_table.json").resolve()
    if not under(output, root) or output.exists():
        raise ValidationError("refusing adapter output outside or over an existing case-local table")
    if root.exists():
        if not root.is_dir():
            raise ValidationError("adapter output root is not a directory")
    else:
        root.mkdir(parents=True, exist_ok=False)
    output.write_text(json.dumps(table, indent=2) + "\n", encoding="utf-8")
    return output


def parse_args(argv: list[str]) -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--case", required=True)
    parser.add_argument("--timing-target-ns", required=True, type=int)
    parser.add_argument("--output-root", required=True)
    parser.add_argument("--source-report-root",
                        help="existing approved case-local root supplying the three reports")
    return parser.parse_args(argv)


def main(argv: list[str] | None = None) -> int:
    args = parse_args(sys.argv[1:] if argv is None else argv)
    source_root_text = args.source_report_root or args.output_root
    source_root = validate_root(args.case, args.timing_target_ns, source_root_text)
    output_root = validate_recomparison_output_root(args.case, args.timing_target_ns,
                                                    source_root, args.output_root)
    table = build_current_table(args.case, args.timing_target_ns, str(source_root))
    output = write_table(output_root, table)
    print("E3_P6_P7_CURRENT_ADAPTER_PASS output=" + str(output))
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except ValidationError as error:
        print("E3_P6_P7_CURRENT_ADAPTER_REJECTED: " + str(error), file=sys.stderr)
        raise SystemExit(2)
