#!/usr/bin/env python3
"""Focused dry-run-only tests for the P6/P7 DC runner and parser adapter."""

from __future__ import annotations

import importlib
import json
import sys
import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace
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

    def cli_arguments(self, case, target, output, mode):
        return ["--case", case, "--timing-target-ns", str(target),
                "--snapshot-root", str(RUNNER.E3_ROOT / "snapshots" / case),
                "--candidate-library", LIBRARY, "--expected-library-sha256", LIBRARY_SHA256,
                "--output-root", str(self.runtime / output), mode]

    def test_each_case_and_allowed_target_writes_dry_run_only(self):
        for case in ("P6", "P7"):
            for target in (10, 15, 20, 25):
                with self.subTest(case=case, target=target):
                    plan = RUNNER.build_plan(*self.arguments(case, target, case + str(target)))
                    RUNNER.write_dry_run(plan)
                    root = self.runtime / (case + str(target))
                    self.assertEqual(json.loads((root / "dry_run_plan.json").read_text())["mode"], "DRY_RUN_ONLY")
                    self.assertIn("EDA_EXECUTED=NO", (root / "dry_run.status").read_text())

    def test_dry_run_never_dispatches_subprocess(self):
        with patch.object(RUNNER.subprocess, "run") as dispatch:
            self.assertEqual(RUNNER.main(self.cli_arguments("P6", 20, "dry-no-dispatch", "--dry-run")), 0)
        dispatch.assert_not_called()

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

    def test_each_case_target_execute_dispatches_only_fixed_wrapper(self):
        with patch.object(RUNNER.subprocess, "run", return_value=SimpleNamespace(returncode=0)) as dispatch:
            for case in ("P6", "P7"):
                for target in (10, 15, 20, 25):
                    with self.subTest(case=case, target=target):
                        name = "execute-" + case + str(target)
                        self.assertEqual(RUNNER.main(self.cli_arguments(case, target, name, "--execute")), 0)
                        root = self.runtime / name
                        call = dispatch.call_args
                        self.assertEqual(call.args[0], [RUNNER.FIXED_TCSH, "-f",
                                                        str(root / "invoke_approved_dc.csh"),
                                                        str(root / "run_current_environment_dc.tcl")])
                        self.assertEqual(call.kwargs, {"cwd": str(root), "shell": False, "check": False})
                        self.assertIn("source /cad/synopsys/CIC/synthesis.cshrc",
                                      (root / "invoke_approved_dc.csh").read_text())
                        generated_tcl = (root / "run_current_environment_dc.tcl").read_text()
                        self.assertNotIn("write_file", generated_tcl)
                        self.assertEqual(generated_tcl.count("redirect -file"), 3)
                        self.assertEqual([str(root / "reports" / name) for name in
                                          ("qos.rpt", "timing.rpt", "constraints.rpt")],
                                         json.loads((root / "execution_plan.json").read_text())["expected_reports"])
                        self.assertIn("EDA_EXECUTED=YES", (root / "execute.status").read_text())
        self.assertEqual(dispatch.call_count, 8)

    def test_invalid_execute_requests_are_rejected_before_dispatch(self):
        invalid = [
            self.cli_arguments("P0", 20, "bad-p0", "--execute"),
            self.cli_arguments("P6", 12, "bad-target", "--execute"),
            self.cli_arguments("P6", 20, "../escape", "--execute"),
        ]
        with patch.object(RUNNER.subprocess, "run") as dispatch:
            for arguments in invalid:
                with self.assertRaises(RUNNER.ValidationError):
                    RUNNER.main(arguments)
        dispatch.assert_not_called()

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
        by_name = {record["field_name"]: record for record in table["records"]}
        for field_name in ("wns_ns", "tns_ns", "critical_delay_ns"):
            self.assertEqual(by_name[field_name]["unit"], "ns")
            self.assertEqual(by_name[field_name]["parse_status"], "PARSED")
        for field_name in ("cell_area_um2", "comb_area_um2", "seq_area_um2", "ge", "total_cells"):
            self.assertIsNone(by_name[field_name]["unit"])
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

    def test_timing_units_require_exact_evidenced_qor_sections(self):
        cases = {
            "missing": ("Design WNS:", "Design Window:", ("wns_ns", "tns_ns")),
            "malformed": ("Critical Path Length:", "Critical Path Length: unknown #", ("critical_delay_ns",)),
            "different": ("Critical Path Length:", "Critical Path Length alternative:", ("critical_delay_ns",)),
        }
        for name, (old, new, blocked) in cases.items():
            root = self.runtime / ("qor-" + name)
            self.make_reports(root)
            qos = root / "reports" / "qos.rpt"
            qos.write_text(qos.read_text().replace(old, new))
            table = ADAPTER.build_current_table("P6", 20, str(root))
            by_name = {record["field_name"]: record for record in table["records"]}
            for field_name in blocked:
                with self.subTest(case=name, field_name=field_name):
                    self.assertIsNone(by_name[field_name]["unit"])
                    self.assertEqual(by_name[field_name]["parse_status"], "CURRENT_VALUE_UNAVAILABLE")

    def test_recomparison_output_is_separate_and_contained(self):
        source = self.runtime / "source"
        self.make_reports(source)
        review = self.runtime / "p6_p7_timing_unit_recompare"
        review.mkdir()
        destination = review / "P6_20ns"
        self.assertEqual(ADAPTER.main(["--case", "P6", "--timing-target-ns", "20",
                                       "--source-report-root", str(source),
                                       "--output-root", str(destination)]), 0)
        self.assertTrue((destination / "current_result_table.json").is_file())
        self.assertFalse((source / "current_result_table.json").exists())
        with self.assertRaises(RUNNER.ValidationError):
            ADAPTER.validate_recomparison_output_root("P6", 20, source,
                                                       str(self.runtime / "escape" / "P6_20ns"))


if __name__ == "__main__":
    unittest.main()
