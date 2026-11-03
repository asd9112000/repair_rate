#!/usr/bin/env python3
"""Focused dry-run-only tests for the P6/P7 DC runner and parser adapter."""

from __future__ import annotations

import importlib
import json
import shutil
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch


WORKFLOW = Path(__file__).resolve().parent
sys.path.insert(0, str(WORKFLOW))
RUNNER = importlib.import_module("e3_p6_p7_dc_runner")
ADAPTER = importlib.import_module("e3_p6_p7_current_adapter")
ORACLE = importlib.import_module("e3_p6_p7_oracle")
LIBRARY = "/cad/std_libraries/CBDK_TSMC018_Arm_f1.0/CIC/SynopsysDC/db/slow.db"
LIBRARY_SHA256 = "b6b66f1561df55c2b1880bf541baa0b5f5c49734be858e7765fdfb49aa30400e"


class E3P6P7DCRunnerTests(unittest.TestCase):
    def setUp(self):
        self.tempdir = tempfile.TemporaryDirectory()
        self.runtime = Path(self.tempdir.name) / "E3"
        self.runtime.mkdir()
        self.original_runner_root = RUNNER.APPROVED_RUNTIME_ROOT
        self.original_adapter_root = ADAPTER.APPROVED_RUNTIME_ROOT
        RUNNER.APPROVED_RUNTIME_ROOT = self.runtime.resolve()
        ADAPTER.APPROVED_RUNTIME_ROOT = self.runtime.resolve()

    def tearDown(self):
        RUNNER.APPROVED_RUNTIME_ROOT = self.original_runner_root
        ADAPTER.APPROVED_RUNTIME_ROOT = self.original_adapter_root
        self.tempdir.cleanup()

    def arguments(self, case="P6", target=20, output="case", expected_hash=LIBRARY_SHA256):
        return (case, target, str(RUNNER.E3_ROOT / "snapshots" / case), LIBRARY,
                expected_hash, str(self.runtime / output))

    def test_each_case_and_allowed_target_writes_dry_run_only(self):
        for case in ("P6", "P7"):
            for target in (10, 15, 20, 25):
                with self.subTest(case=case, target=target):
                    plan = RUNNER.build_plan(*self.arguments(case, target, case + str(target)))
                    RUNNER.write_dry_run(plan)
                    root = self.runtime / (case + str(target))
                    self.assertEqual(json.loads((root / "dry_run_plan.json").read_text())["mode"], "DRY_RUN_ONLY")
                    self.assertIn("EDA_EXECUTED=NO", (root / "dry_run.status").read_text())

    def test_unsupported_cases_and_target_are_rejected(self):
        for case in ("P0", "P5", "UNKNOWN"):
            with self.subTest(case=case):
                with self.assertRaises(RUNNER.ValidationError):
                    RUNNER.build_plan(*self.arguments(case, 20, "bad" + case))
        with self.assertRaises(RUNNER.ValidationError):
            RUNNER.build_plan(*self.arguments("P6", 12, "bad-target"))

    def test_source_and_tcl_hash_mismatch_are_rejected(self):
        real_hash = RUNNER.sha256_file
        with patch.object(RUNNER, "sha256_file", side_effect=lambda path: "0" * 64 if str(path).endswith(".sv") else real_hash(path)):
            with self.assertRaises(RUNNER.ValidationError):
                RUNNER.build_plan(*self.arguments(output="bad-source"))
        with patch.object(RUNNER, "sha256_file", side_effect=lambda path: "0" * 64 if str(path).endswith(".tcl") else real_hash(path)):
            with self.assertRaises(RUNNER.ValidationError):
                RUNNER.build_plan(*self.arguments(output="bad-tcl"))

    def test_library_output_wrapper_and_injection_guards(self):
        with self.assertRaises(RUNNER.ValidationError):
            RUNNER.build_plan(*self.arguments(expected_hash="0" * 64))
        with self.assertRaises(RUNNER.ValidationError):
            RUNNER.build_plan(*self.arguments(output="../escape"))
        with self.assertRaises(SystemExit):
            RUNNER.parse_args(["--case", "P6", "--timing-target-ns", "20", "--snapshot-root", "x",
                               "--candidate-library", "x", "--expected-library-sha256", "x",
                               "--output-root", "x", "--wrapper", "injected", "--dry-run"])
        with self.assertRaises(RUNNER.ValidationError):
            RUNNER.build_plan(*self.arguments(case="P6;injected", output="injected"))

    def test_fixed_shell_free_argv_and_execute_fail_closed(self):
        plan = RUNNER.build_plan(*self.arguments(output="fixed"))
        self.assertEqual(plan["fixed_subprocess"]["argv"][:2], ["tcsh", "-f"])
        self.assertFalse(plan["fixed_subprocess"]["shell"])
        self.assertEqual(RUNNER.main(["--case", "P6", "--timing-target-ns", "20",
                                      "--snapshot-root", str(RUNNER.E3_ROOT / "snapshots/P6"),
                                      "--candidate-library", LIBRARY, "--expected-library-sha256", LIBRARY_SHA256,
                                      "--output-root", str(self.runtime / "no-execute"), "--execute"]), 2)
        self.assertFalse((self.runtime / "no-execute").exists())

    def make_reports(self, root: Path, malformed=False, missing=False):
        reports = root / "reports"
        reports.mkdir(parents=True)
        fixture = WORKFLOW / "testdata/current_reports"
        for name in ("qos.rpt", "timing.rpt", "constraints.rpt"):
            if missing and name == "timing.rpt":
                continue
            text = (fixture / name).read_text()
            if malformed and name == "qos.rpt":
                text = "not a QoR report\n"
            (reports / name).write_text(text)

    def test_adapter_success_missing_malformed_and_comparator_compatibility(self):
        root = self.runtime / "adapter"
        self.make_reports(root)
        table = ADAPTER.build_current_table("P6", 20, str(root))
        self.assertEqual(len(table["records"]), 15)
        self.assertTrue(all(record["environment_identity"] == "UNRESOLVED" for record in table["records"]))
        output = ADAPTER.write_table(root, table)
        self.assertTrue(output.is_file())
        current = next(record for record in table["records"] if record["field_name"] == "comb_cells")
        historical = dict(current)
        historical["environment_identity"] = "RESOLVED"
        report = ORACLE.compare_tables({"records": [historical]}, {"records": [current]})
        self.assertEqual(report["outcomes"][0]["status"], "ENVIRONMENT_UNRESOLVED")
        for label, kwargs in (("missing", {"missing": True}), ("malformed", {"malformed": True})):
            invalid = self.runtime / label
            self.make_reports(invalid, **kwargs)
            with self.subTest(label=label), self.assertRaises(RUNNER.ValidationError):
                ADAPTER.build_current_table("P7", 20, str(invalid))


if __name__ == "__main__":
    unittest.main()
