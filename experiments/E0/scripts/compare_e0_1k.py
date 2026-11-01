#!/usr/bin/env python3
"""Compare E0 frozen evidence with delivery-local G2 output.

The strict result preserves the historical byte-for-byte criterion. The
path-normalized result may normalize only JSON ``$.input_root`` and CSV
``source_sidecar`` after delivery-local raw-input mapping is hash-verified.
"""
from __future__ import annotations

import argparse
import csv
import hashlib
import json
from pathlib import Path


FIGURE_SUFFIXES = {".png", ".pdf", ".svg"}
CSV_PROVENANCE_FIELD = "source_sidecar"
JSON_PROVENANCE_FIELD = "input_root"


def digest(path: Path) -> str:
    hasher = hashlib.sha256()
    with path.open("rb") as source:
        for block in iter(lambda: source.read(1024 * 1024), b""):
            hasher.update(block)
    return hasher.hexdigest()


def load_inventory(path: Path) -> dict[str, str]:
    with path.open(newline="", encoding="utf-8") as source:
        reader = csv.DictReader(source)
        required = {"relative_path", "size_bytes", "sha256"}
        if reader.fieldnames is None or set(reader.fieldnames) != required:
            raise ValueError("raw inventory schema must be relative_path,size_bytes,sha256")
        inventory = {}
        for row in reader:
            relative = row["relative_path"]
            if not relative or relative in inventory:
                raise ValueError(f"invalid or duplicate raw inventory path: {relative!r}")
            inventory[relative] = row["sha256"]
    return inventory


def path_tail_after_raw_root(historical: str, case: str) -> Path:
    """Return the explicit path below historical ``6case_1k`` for one case."""
    source = Path(historical)
    if not source.is_absolute():
        raise ValueError("historical provenance path is not absolute")
    matches = [index for index, part in enumerate(source.parts) if part == "6case_1k"]
    if len(matches) != 1:
        raise ValueError("historical provenance path lacks a unique 6case_1k root")
    tail = Path(*source.parts[matches[0] + 1:])
    if len(tail.parts) < 2 or tail.parts[0] != case:
        raise ValueError(f"historical provenance path does not map to case {case}")
    return tail


def verify_sidecar_mapping(historical: str, actual: str, case: str,
                           delivery_input_root: Path, inventory: dict[str, str]) -> tuple[bool, str]:
    try:
        tail = path_tail_after_raw_root(historical, case)
    except ValueError as error:
        return False, str(error)
    actual_path = Path(actual)
    expected_actual = delivery_input_root / tail
    if not actual_path.is_absolute() or actual_path != expected_actual:
        return False, f"actual sidecar is not exact delivery mapping: expected {expected_actual}"
    relative = tail.as_posix()
    expected_hash = inventory.get(relative)
    if expected_hash is None:
        return False, f"mapped sidecar has no raw inventory entry: {relative}"
    if not actual_path.is_file():
        return False, f"mapped sidecar is missing: {actual_path}"
    actual_hash = digest(actual_path)
    if actual_hash != expected_hash:
        return False, f"mapped sidecar SHA-256 mismatch: {relative}"
    return True, f"mapped {relative}; raw SHA-256={actual_hash}"


def verify_input_root_mapping(historical: object, actual: object, case: str,
                              delivery_input_root: Path) -> tuple[bool, str]:
    if not isinstance(historical, str) or not isinstance(actual, str):
        return False, "input_root is not a string"
    historical_path, actual_path = Path(historical), Path(actual)
    expected_actual = delivery_input_root / case
    if not historical_path.is_absolute() or historical_path.name != case:
        return False, f"historical input_root is not an absolute {case} path"
    if historical_path.parent.name != "6case_1k":
        return False, "historical input_root does not end below 6case_1k"
    if not actual_path.is_absolute() or actual_path != expected_actual:
        return False, f"actual input_root is not exact delivery mapping: expected {expected_actual}"
    if not actual_path.is_dir():
        return False, f"mapped delivery input_root is missing: {actual_path}"
    return True, f"mapped {historical_path} to {actual_path}"


def table_row(relative: Path, expected: Path, actual: Path, delivery_input_root: Path,
              inventory: dict[str, str]) -> dict[str, str]:
    row = {
        "category": "table", "relative_path": relative.as_posix(),
        "strict_rule": "CSV_NAMED_FIELDS_EXACT_BYTES" if expected.suffix == ".csv" else "JSON_EXACT_BYTES",
        "strict_status": "FAIL", "normalized_rule": "NOT_APPLICABLE", "normalized_status": "FAIL",
        "mapping_status": "NOT_REQUIRED", "expected_sha256": digest(expected),
        "actual_sha256": digest(actual) if actual.is_file() else "", "provenance_locations": "", "reason": "",
    }
    if not actual.is_file():
        row["reason"] = "missing generated file"
        return row
    if row["expected_sha256"] == row["actual_sha256"]:
        row.update(strict_status="PASS", normalized_rule="BYTE_EXACT_IDENTITY", normalized_status="PASS",
                   reason="byte-exact identity")
        return row
    case = relative.parts[0] if relative.parts else ""
    if case not in {"n2", "n3", "n4"}:
        row["reason"] = "unexpected case path"
        return row
    if expected.suffix == ".json":
        row.update(normalized_rule="JSON_$.input_root_EXACT_REMAINDER", provenance_locations="$.input_root")
        try:
            expected_json = json.loads(expected.read_text(encoding="utf-8"))
            actual_json = json.loads(actual.read_text(encoding="utf-8"))
        except (OSError, UnicodeDecodeError, json.JSONDecodeError) as error:
            row["reason"] = f"JSON parsing failure: {error}"
            return row
        if not isinstance(expected_json, dict) or not isinstance(actual_json, dict):
            row["reason"] = "JSON document is not an object"
            return row
        if set(expected_json) != set(actual_json):
            row["reason"] = "JSON schema keys differ"
            return row
        differences = [key for key in expected_json if expected_json[key] != actual_json[key]]
        if differences != [JSON_PROVENANCE_FIELD]:
            row["reason"] = f"non-provenance JSON differences: {','.join(sorted(differences))}"
            return row
        mapped, detail = verify_input_root_mapping(expected_json[JSON_PROVENANCE_FIELD],
                                                    actual_json[JSON_PROVENANCE_FIELD], case, delivery_input_root)
        row.update(mapping_status="PASS" if mapped else "FAIL", reason=detail)
        if mapped:
            row["normalized_status"] = "PASS"
        return row
    row.update(normalized_rule="CSV_source_sidecar_EXACT_REMAINDER", provenance_locations="source_sidecar")
    try:
        with expected.open(newline="", encoding="utf-8") as source:
            expected_reader = csv.DictReader(source)
            expected_fields, expected_rows = expected_reader.fieldnames, list(expected_reader)
        with actual.open(newline="", encoding="utf-8") as source:
            actual_reader = csv.DictReader(source)
            actual_fields, actual_rows = actual_reader.fieldnames, list(actual_reader)
    except (OSError, UnicodeDecodeError, csv.Error) as error:
        row["reason"] = f"CSV parsing failure: {error}"
        return row
    if expected_fields is None or actual_fields is None or expected_fields != actual_fields:
        row["reason"] = "CSV schema columns or order differ"
        return row
    if CSV_PROVENANCE_FIELD not in expected_fields:
        row["reason"] = "CSV lacks approved source_sidecar field"
        return row
    if len(expected_rows) != len(actual_rows):
        row["reason"] = "CSV row count differs"
        return row
    mappings = []
    for index, (expected_row, actual_row) in enumerate(zip(expected_rows, actual_rows), start=2):
        changed = [field for field in expected_fields if expected_row[field] != actual_row[field]]
        if changed != [CSV_PROVENANCE_FIELD]:
            row["reason"] = f"row {index} has non-provenance differences: {','.join(changed)}"
            return row
        mapped, detail = verify_sidecar_mapping(expected_row[CSV_PROVENANCE_FIELD], actual_row[CSV_PROVENANCE_FIELD],
                                                case, delivery_input_root, inventory)
        if not mapped:
            row.update(mapping_status="FAIL", reason=f"row {index}: {detail}")
            return row
        mappings.append(detail)
    row.update(mapping_status="PASS", normalized_status="PASS",
               reason=f"{len(mappings)} provenance mappings verified; {mappings[0]}")
    return row


def compare_roots(expected_root: Path, generated_root: Path, delivery_input_root: Path,
                  inventory_path: Path) -> list[dict[str, str]]:
    rows = []
    if not expected_root.is_dir() or not generated_root.is_dir():
        missing = "expected" if not expected_root.is_dir() else "generated"
        return [{"category": "preflight", "relative_path": missing, "strict_rule": "ROOT_PRESENT",
                 "strict_status": "FAIL", "normalized_rule": "ROOT_PRESENT", "normalized_status": "FAIL",
                 "mapping_status": "NOT_RUN", "expected_sha256": "", "actual_sha256": "",
                 "provenance_locations": "", "reason": f"missing {missing} root"}]
    try:
        inventory = load_inventory(inventory_path)
    except (OSError, UnicodeDecodeError, ValueError, csv.Error) as error:
        return [{"category": "preflight", "relative_path": str(inventory_path), "strict_rule": "RAW_INVENTORY",
                 "strict_status": "FAIL", "normalized_rule": "RAW_INVENTORY", "normalized_status": "FAIL",
                 "mapping_status": "FAIL", "expected_sha256": "", "actual_sha256": "",
                 "provenance_locations": "", "reason": f"raw inventory unavailable: {error}"}]
    tables = sorted(path for path in expected_root.rglob("*") if path.is_file() and path.suffix in {".csv", ".json"})
    for expected in tables:
        relative = expected.relative_to(expected_root)
        rows.append(table_row(relative, expected, generated_root / relative, delivery_input_root, inventory))
    expected_figures = {path.relative_to(expected_root) for path in expected_root.rglob("*")
                        if path.is_file() and path.suffix.lower() in FIGURE_SUFFIXES}
    generated_figures = {path.relative_to(generated_root) for path in generated_root.rglob("*")
                         if path.is_file() and path.suffix.lower() in FIGURE_SUFFIXES}
    missing, extra = sorted(expected_figures - generated_figures), sorted(generated_figures - expected_figures)
    inventory_status = "PASS" if not missing and not extra else "FAIL"
    rows.append({"category": "figure_inventory", "relative_path": "figures", "strict_rule": "EXACT_PATH_SET",
                 "strict_status": inventory_status, "normalized_rule": "EXACT_PATH_SET",
                 "normalized_status": inventory_status, "mapping_status": "NOT_APPLICABLE", "expected_sha256": "",
                 "actual_sha256": "", "provenance_locations": "",
                 "reason": f"expected={len(expected_figures)} generated={len(generated_figures)} missing={len(missing)} extra={len(extra)}"})
    rows.append({"category": "figure_content", "relative_path": "figures",
                 "strict_rule": "NO_IMAGE_OR_PDF_BYTE_EQUALITY", "strict_status": "NOT_COMPARED",
                 "normalized_rule": "NO_IMAGE_OR_PDF_BYTE_EQUALITY", "normalized_status": "NOT_COMPARED",
                 "mapping_status": "NOT_APPLICABLE", "expected_sha256": "", "actual_sha256": "",
                 "provenance_locations": "", "reason": "renderer/PDF metadata may vary; table comparison is plotted-data evidence"})
    return rows


def write_report(path: Path, rows: list[dict[str, str]]) -> None:
    fields = ["category", "relative_path", "strict_rule", "strict_status", "normalized_rule",
              "normalized_status", "mapping_status", "expected_sha256", "actual_sha256",
              "provenance_locations", "reason"]
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as target:
        writer = csv.DictWriter(target, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)


def has_failure(rows: list[dict[str, str]], acceptance_mode: str) -> bool:
    field = "strict_status" if acceptance_mode == "strict" else "normalized_status"
    return any(row[field] == "FAIL" for row in rows)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--generated-root", required=True, type=Path,
                        help="runtime analysis root ending in sixcase_static")
    parser.add_argument("--expected-root", type=Path,
                        default=Path(__file__).resolve().parents[1] / "sixcase_static" / "expected")
    parser.add_argument("--delivery-input-root", type=Path,
                        default=Path(__file__).resolve().parents[3] / "data" / "raw" / "6case_1k")
    parser.add_argument("--raw-inventory", type=Path,
                        default=Path(__file__).resolve().parents[3] / "data" / "manifests" / "6case_1k_sha256.csv")
    parser.add_argument("--acceptance-mode", choices=("strict", "path-normalized"), default="strict",
                        help="exit criterion; report always contains both outcomes")
    parser.add_argument("--report", required=True, type=Path,
                        help="CSV report destination under an external runtime root")
    args = parser.parse_args()
    rows = compare_roots(args.expected_root.resolve(), args.generated_root.resolve(),
                         args.delivery_input_root.resolve(), args.raw_inventory.resolve())
    write_report(args.report, rows)
    print(f"E0 comparison report: {args.report}")
    return 1 if has_failure(rows, args.acceptance_mode) else 0


if __name__ == "__main__":
    raise SystemExit(main())
