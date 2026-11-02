#!/usr/bin/env python3
"""Focused E3 runner tests using intercepted subprocess calls only."""

from __future__ import annotations

import importlib.util
import json
import io
import tempfile
import unittest
from contextlib import redirect_stderr
from pathlib import Path
from unittest.mock import patch


RUNNER_PATH = Path(__file__).with_name("e3_functional_runner.py")
SPEC = importlib.util.spec_from_file_location("e3_functional_runner", RUNNER_PATH)
assert SPEC and SPEC.loader
RUNNER = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(RUNNER)
MASK = RUNNER.E3_ROOT / "shared_data/N3_RC_GROUP_FIXED_MASK_EQUIVALENCE.csv"
MASK_HASH = "82015c82a1b6053b027c28cd7ccea108f2934ffbaeb9ded1cd4d79ba48a32d61"


class E3FunctionalRunnerTests(unittest.TestCase):
    def setUp(self) -> None:
        self.tempdir = tempfile.TemporaryDirectory()
        self.original_runtime_root = RUNNER.APPROVED_RUNTIME_ROOT
        RUNNER.APPROVED_RUNTIME_ROOT = Path(self.tempdir.name) / "approved"
        RUNNER.APPROVED_RUNTIME_ROOT.mkdir()

    def tearDown(self) -> None:
        RUNNER.APPROVED_RUNTIME_ROOT = self.original_runtime_root
        self.tempdir.cleanup()

    def request(self, snapshot: str, name: str = "case") -> tuple[dict, Path]:
        output = RUNNER.APPROVED_RUNTIME_ROOT / name
        plan = RUNNER.build_plan(snapshot, str(MASK), MASK_HASH, str(output))
        return plan, output

    def test_all_supported_snapshots_produce_hash_verified_execution_plans(self) -> None:
        expected = {"P0": 7, "P5": 8, "P6": 8, "P7": 8}
        for snapshot, count in expected.items():
            with self.subTest(snapshot=snapshot):
                plan, output = self.request(snapshot, snapshot)
                self.assertEqual(len(plan["source_closure"]), count)
                self.assertEqual(plan["fixed_mask"]["sha256"], MASK_HASH)
                self.assertEqual(plan["generated_header_contract"]["status"], "GENERATED_BUILD_OUTPUT_NOT_CREATED")
                self.assertTrue(all(under_path["delivery_path"].startswith(str(RUNNER.E3_ROOT))
                                    for under_path in plan["functional_cpp_inputs"]))
                self.assertTrue(RUNNER.under(Path(plan["generated_header_contract"]["expected_output_root"]), output))
                commands = plan["expected_build_command_sequence"]
                producer = commands[0]["argv"]
                required = ["--cc", "--sv", "--top-module", "--Mdir", "--exe", "-CFLAGS"]
                self.assertEqual(producer[0], "verilator")
                self.assertNotIn("--binary", producer)
                self.assertEqual([producer.index(option) for option in required],
                                 sorted(producer.index(option) for option in required))
                self.assertEqual(commands[1]["argv"][0], "/usr/bin/make")
                self.assertEqual(commands[1]["argv"][-1], "Vrecam_dss_n3_rc_group_live_state_top.mk")
                self.assertTrue(RUNNER.under(Path(commands[1]["argv"][3]), output))
                self.assertEqual(commands[2]["argv"][0], str(output / "generated_headers/verilator/Vrecam_dss_n3_rc_group_live_state_top"))

    def test_dry_run_never_invokes_build_command(self) -> None:
        plan, output = self.request("P6")
        with patch.object(RUNNER.subprocess, "run") as fake_run:
            RUNNER.write_dry_run(plan, str(output))
        fake_run.assert_not_called()
        self.assertEqual(json.loads((output / "dry_run_plan.json").read_text())["snapshot"], "P6")
        self.assertFalse((output / "generated_headers").exists())
        self.assertFalse((RUNNER.E3_ROOT / "generated_headers").exists())

    def test_execute_uses_intercepted_fixed_argument_vectors_and_shell_false(self) -> None:
        plan, output = self.request("P7")
        calls = []

        def fake_run(argv, **kwargs):
            calls.append((argv, kwargs))
            return object()

        with patch.object(RUNNER.subprocess, "run", side_effect=fake_run):
            RUNNER.execute_plan(plan, str(output))
        self.assertEqual(len(calls), 3)
        self.assertEqual(calls[0][0], plan["expected_build_command_sequence"][0]["argv"])
        self.assertEqual(calls[1][0], plan["expected_build_command_sequence"][1]["argv"])
        self.assertTrue(all(isinstance(argv, list) for argv, _ in calls))
        self.assertTrue(all(kwargs["shell"] is False and kwargs["check"] is True for _, kwargs in calls))
        self.assertEqual(json.loads((output / "PRE_BUILD_EVIDENCE.json").read_text())["snapshot"], "P7")
        self.assertEqual(sha := RUNNER.sha256_file(output / RUNNER.MASK_STAGING_RELATIVE), MASK_HASH)
        self.assertEqual(sha, MASK_HASH)

    def test_each_execute_case_prepares_exact_mdir_parent_before_verilator(self) -> None:
        for snapshot in ("P0", "P5", "P6", "P7"):
            with self.subTest(snapshot=snapshot):
                plan, output = self.request(snapshot, "execute-" + snapshot)
                mdir = Path(plan["generated_header_contract"]["expected_output_root"])
                expected_parent = output / "generated_headers"

                def fake_run(argv, **kwargs):
                    self.assertTrue(expected_parent.is_dir())
                    self.assertEqual(mdir.parent, expected_parent)
                    self.assertFalse(mdir.exists())
                    self.assertTrue(RUNNER.under(expected_parent, output))
                    return object()

                with patch.object(RUNNER.subprocess, "run", side_effect=fake_run):
                    RUNNER.execute_plan(plan, str(output))
                self.assertTrue(expected_parent.is_dir())
                self.assertFalse(mdir.exists())

    def test_missing_generated_header_producer_contract_rejects_before_dispatch(self) -> None:
        plan, output = self.request("P0")
        plan["generated_header_contract"]["producer"] = ""
        with patch.object(RUNNER.subprocess, "run") as fake_run:
            with self.assertRaisesRegex(RUNNER.ContractError, "missing declared generated-header producer"):
                RUNNER.execute_plan(plan, str(output))
        fake_run.assert_not_called()

    def test_unsupported_snapshot_and_fixed_mask_guards_reject(self) -> None:
        with self.assertRaisesRegex(RUNNER.ContractError, "unsupported snapshot"):
            self.request("P99")
        with self.assertRaisesRegex(RUNNER.ContractError, "SHA-256"):
            RUNNER.build_plan("P0", str(MASK), "0" * 64, str(RUNNER.APPROVED_RUNTIME_ROOT / "bad"))
        with self.assertRaisesRegex(RUNNER.ContractError, "fixed-mask input"):
            RUNNER.build_plan("P0", str(MASK.with_name("missing.csv")), MASK_HASH, str(RUNNER.APPROVED_RUNTIME_ROOT / "bad2"))
        e1_asset = RUNNER.REPOSITORY_ROOT / "experiments/E1_n2_6plus1"
        with self.assertRaisesRegex(RUNNER.ContractError, "fixed-mask input"):
            RUNNER.build_plan("P0", str(e1_asset), MASK_HASH, str(RUNNER.APPROVED_RUNTIME_ROOT / "e1"))

    def test_output_isolation_and_command_overrides_reject(self) -> None:
        with self.assertRaisesRegex(RUNNER.ContractError, "runtime output root"):
            RUNNER.build_plan("P0", str(MASK), MASK_HASH, self.tempdir.name)
        existing = RUNNER.APPROVED_RUNTIME_ROOT / "existing"
        existing.mkdir()
        with self.assertRaisesRegex(RUNNER.ContractError, "already exists"):
            RUNNER.build_plan("P0", str(MASK), MASK_HASH, str(existing))
        with redirect_stderr(io.StringIO()):
            with self.assertRaises(SystemExit):
                RUNNER.parse_args(["--snapshot", "P0", "--fixed-mask", str(MASK),
                                   "--expected-fixed-mask-sha256", MASK_HASH,
                                   "--output-root", str(RUNNER.APPROVED_RUNTIME_ROOT / "override"),
                                   "--dry-run", "--verilator", "/tmp/not-approved"])
            with self.assertRaises(SystemExit):
                RUNNER.parse_args(["--snapshot", "P0", "--fixed-mask", str(MASK),
                                   "--expected-fixed-mask-sha256", MASK_HASH,
                                   "--output-root", str(RUNNER.APPROVED_RUNTIME_ROOT / "make-override"),
                                   "--dry-run", "--make", "/tmp/not-approved"])


if __name__ == "__main__":
    unittest.main()
