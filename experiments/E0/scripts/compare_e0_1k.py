#!/usr/bin/env python3
"""Compare E0 frozen expected outputs with a future delivery-local G2 run.

This utility never executes analysis or plotting.  It reads an already-created
runtime output root and local expected evidence, writes a CSV report, and exits
nonzero only for comparison FAIL records.  It has no old-worktree/audit input.
"""
from __future__ import annotations
import argparse, csv, hashlib
from pathlib import Path

FIGURE_SUFFIXES = {".png", ".pdf", ".svg"}

def digest(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as source:
        for block in iter(lambda: source.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()

def emit(rows, category, rel, rule, status, reason):
    rows.append({"category": category, "relative_path": str(rel), "rule": rule,
                 "status": status, "reason": reason})

def csv_header(path: Path) -> list[str]:
    with path.open(newline="", encoding="utf-8") as source:
        return list(csv.reader(source).__next__())

def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--generated-root", required=True, type=Path,
                        help="runtime analysis root ending in sixcase_static")
    parser.add_argument("--expected-root", type=Path,
                        default=Path(__file__).resolve().parents[1] / "sixcase_static" / "expected")
    parser.add_argument("--report", required=True, type=Path,
                        help="CSV report destination under the external runtime root")
    args = parser.parse_args()
    expected, generated = args.expected_root.resolve(), args.generated_root.resolve()
    rows = []
    if not expected.is_dir():
        emit(rows, "preflight", expected, "LOCAL_EXPECTED_ROOT", "FAIL", "missing expected root")
    if not generated.is_dir():
        emit(rows, "preflight", generated, "RUNTIME_GENERATED_ROOT", "FAIL", "missing generated root")
    if expected.is_dir() and generated.is_dir():
        table_files = sorted(p for p in expected.rglob("*") if p.is_file() and p.suffix in {".csv", ".json"})
        for source in table_files:
            rel, actual = source.relative_to(expected), generated / source.relative_to(expected)
            if not actual.is_file():
                emit(rows, "table", rel, "EXACT_BYTES", "FAIL", "missing generated file")
                continue
            if digest(source) == digest(actual):
                rule = "CSV_NAMED_FIELDS_EXACT_BYTES" if source.suffix == ".csv" else "JSON_EXACT_BYTES"
                detail = ",".join(csv_header(source)) if source.suffix == ".csv" else "JSON document"
                emit(rows, "table", rel, rule, "PASS", f"H1.5 byte freeze; named fields={detail}")
            else:
                # CSV/JSON field data are intentionally not accepted with an invented tolerance.
                if source.suffix == ".csv":
                    expected_fields, actual_fields = csv_header(source), csv_header(actual)
                    detail = ("named headers differ" if expected_fields != actual_fields
                              else "named headers match but exact field data bytes differ")
                    emit(rows, "table", rel, "CSV_NAMED_FIELDS_EXACT_BYTES", "FAIL", detail)
                else:
                    emit(rows, "table", rel, "JSON_EXACT_BYTES", "FAIL", "bytes differ; no alternate tolerance is authorized")
        expected_figures = {p.relative_to(expected) for p in expected.rglob("*") if p.is_file() and p.suffix.lower() in FIGURE_SUFFIXES}
        generated_figures = {p.relative_to(generated) for p in generated.rglob("*") if p.is_file() and p.suffix.lower() in FIGURE_SUFFIXES}
        missing, extra = sorted(expected_figures - generated_figures), sorted(generated_figures - expected_figures)
        emit(rows, "figure_inventory", "figures", "EXACT_PATH_SET", "PASS" if not missing and not extra else "FAIL",
             f"expected={len(expected_figures)} generated={len(generated_figures)} missing={len(missing)} extra={len(extra)}")
        emit(rows, "figure_content", "figures", "NO_IMAGE_OR_PDF_BYTE_EQUALITY", "NOT_COMPARED",
             "renderer/PDF metadata may vary; plotted-data equivalence is represented by exact table comparison")
    args.report.parent.mkdir(parents=True, exist_ok=True)
    with args.report.open("w", newline="", encoding="utf-8") as target:
        writer = csv.DictWriter(target, fieldnames=["category", "relative_path", "rule", "status", "reason"])
        writer.writeheader(); writer.writerows(rows)
    print(f"E0 comparison report: {args.report}")
    return 1 if any(row["status"] == "FAIL" for row in rows) else 0

if __name__ == "__main__":
    raise SystemExit(main())
