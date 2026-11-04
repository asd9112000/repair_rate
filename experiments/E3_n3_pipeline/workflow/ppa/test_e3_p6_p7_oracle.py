#!/usr/bin/env python3
"""Focused tests for the bounded P6/P7 oracle parser and comparator."""

from __future__ import annotations

import copy
import importlib.util
import unittest
from pathlib import Path


WORKFLOW = Path(__file__).resolve().parent
SPEC = importlib.util.spec_from_file_location("e3_p6_p7_oracle", WORKFLOW / "e3_p6_p7_oracle.py")
ORACLE = importlib.util.module_from_spec(SPEC)
assert SPEC.loader is not None
SPEC.loader.exec_module(ORACLE)


def record(mode: str, value, unit="count", environment="RESOLVED", eligibility=None):
    return {
        "snapshot": "P6",
        "field_identity": "P6|period_ns=20|setup_violations",
        "field_name": "setup_violations",
        "normalized_value": value,
        "unit": unit,
        "environment_identity": environment,
        "comparison_eligibility": eligibility or mode,
        "comparison_mode": mode,
    }


class E3P6P7OracleTests(unittest.TestCase):
    def actual_oracle(self):
        return ORACLE.build_oracle(ORACLE.DEFAULT_INVENTORY, {"P6", "P7"})

    def test_p6_p7_actual_reports_parse_and_verify_hashes(self):
        table = self.actual_oracle()
        self.assertEqual(len(table["input_reports"]), 10)
        self.assertEqual(sum(item["report_type"] == "HASH_LOCKED_RAW_QOR_REPORT"
                             for item in table["input_reports"]), 8)
        self.assertEqual(sum(item["report_type"] == "TRACKED_TIMING_SUMMARY"
                             for item in table["input_reports"]), 2)
        self.assertTrue(any(item["snapshot"] == "P6" for item in table["records"]))
        self.assertTrue(any(item["snapshot"] == "P7" for item in table["records"]))
        record = next(item for item in table["records"] if item["field_name"] == "cell_area")
        self.assertEqual(record["parse_status"], "PARSED")
        self.assertTrue(record["source_report_sha256"])

    def test_missing_qor_field_is_recorded_without_inference(self):
        fixture = (WORKFLOW / "testdata/qor_minimal.rpt").read_text(encoding="utf-8")
        fixture = fixture.replace("Cell Area: 657220.138958\n", "")
        row = {"delivery_path": "experiments/E3_n3_pipeline/evidence/historical/P6/raw_reports/x/20ns/qos.rpt",
               "sha256": "fixture", "provenance_status": ORACLE.RAW_PROVENANCE}
        parsed = ORACLE.parse_qor_text(row, fixture)
        area = next(item for item in parsed if item["field_name"] == "cell_area")
        self.assertEqual(area["parse_status"], "MISSING_FIELD")
        self.assertIsNone(area["unit"])

    def test_malformed_qor_field_is_not_normalized(self):
        fixture = (WORKFLOW / "testdata/qor_minimal.rpt").read_text(encoding="utf-8")
        fixture = fixture.replace("Cell Area: 657220.138958", "Cell Area: unknown")
        row = {"delivery_path": "experiments/E3_n3_pipeline/evidence/historical/P7/raw_reports/x/20ns/qos.rpt",
               "sha256": "fixture", "provenance_status": ORACLE.RAW_PROVENANCE}
        parsed = ORACLE.parse_qor_text(row, fixture)
        area = next(item for item in parsed if item["field_name"] == "cell_area")
        self.assertEqual(area["parse_status"], "MALFORMED_FIELD")
        self.assertIsNone(area["normalized_value"])

    def test_sha256_mismatch_is_rejected(self):
        row = next(item for item in ORACLE.load_inventory(ORACLE.DEFAULT_INVENTORY)
                   if item["delivery_path"].endswith("P6/raw_reports/p6_authoritative_20ns/20ns/qos.rpt"))
        row["sha256"] = "0" * 64
        with self.assertRaises(ORACLE.ContractError):
            ORACLE.validate_inventory_member(row)

    def test_exact_match_and_mismatch(self):
        historical = {"records": [record("EXACT", 3)]}
        exact = ORACLE.compare_tables(historical, {"records": [record("EXACT", 3)]})
        mismatch = ORACLE.compare_tables(historical, {"records": [record("EXACT", 4)]})
        self.assertEqual(exact["outcomes"][0]["status"], "EXACT_MATCH")
        self.assertEqual(mismatch["outcomes"][0]["status"], "EXACT_MISMATCH")

    def test_timing_exact_match_and_mismatch_need_no_tolerance(self):
        historical = {"records": [record("EXACT", 1.25, "ns")]}
        exact = ORACLE.compare_tables(historical, {"records": [record("EXACT", 1.25, "ns")]})
        mismatch = ORACLE.compare_tables(historical, {"records": [record("EXACT", 1.26, "ns")]})
        self.assertEqual(exact["outcomes"][0]["status"], "EXACT_MATCH")
        self.assertEqual(mismatch["outcomes"][0]["status"], "EXACT_MISMATCH")
        contract = ORACLE.load_contract()
        for field_name in ("wns_ns", "tns_ns", "critical_delay_ns"):
            self.assertIn(field_name, contract["exact_fields"])
            self.assertNotIn(field_name, contract["tolerance_required_fields"])

    def test_unit_mismatch_precedes_numeric_comparison(self):
        historical = {"records": [record("EXACT", 3, "count")]}
        compared = ORACLE.compare_tables(historical, {"records": [record("EXACT", 3, "ns")]})
        self.assertEqual(compared["outcomes"][0]["status"], "UNIT_MISMATCH")

    def test_tolerance_required_is_not_invented(self):
        historical = {"records": [record("TOLERANCE_REQUIRED", 1.0, "ns")]}
        compared = ORACLE.compare_tables(historical, {"records": [record("TOLERANCE_REQUIRED", 1.0, "ns")]})
        self.assertEqual(compared["outcomes"][0]["status"], "TOLERANCE_REQUIRED")

    def test_environment_unresolved_blocks_conclusion(self):
        historical = {"records": [record("EXACT", 3, environment="UNRESOLVED")]}
        compared = ORACLE.compare_tables(historical, {"records": [record("EXACT", 3)]})
        self.assertEqual(compared["outcomes"][0]["status"], "ENVIRONMENT_UNRESOLVED")

    def test_not_compared_is_preserved(self):
        historical = {"records": [record("NOT_COMPARED", 3, eligibility="NOT_COMPARED")]}
        compared = ORACLE.compare_tables(historical, {"records": [record("NOT_COMPARED", 3)]})
        self.assertEqual(compared["outcomes"][0]["status"], "NOT_COMPARED")

    def test_unsupported_snapshot_is_rejected(self):
        with self.assertRaises(ORACLE.ContractError):
            ORACLE.select_inputs([], {"P0"}, ORACLE.load_contract())

    def test_unsupported_report_type_is_rejected_by_bounded_selection(self):
        inventory = ORACLE.load_inventory(ORACLE.DEFAULT_INVENTORY)
        altered = copy.deepcopy(inventory)
        raw = next(item for item in altered if item["delivery_path"].endswith("P6/raw_reports/p6_authoritative_20ns/20ns/qos.rpt"))
        raw["artifact_type"] = "UNSUPPORTED_REPORT_TYPE"
        with self.assertRaises(ORACLE.ContractError):
            ORACLE.select_inputs(altered, {"P6", "P7"}, ORACLE.load_contract())

    def test_output_inside_e3_tree_is_rejected(self):
        with self.assertRaises(ORACLE.ContractError):
            ORACLE.write_json(ORACLE.E3_ROOT / "e3_p6_p7_forbidden_output.json", {"records": []})


if __name__ == "__main__":
    unittest.main()
