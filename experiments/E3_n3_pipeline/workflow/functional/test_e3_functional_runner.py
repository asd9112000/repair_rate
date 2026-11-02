#!/usr/bin/env python3
"""Focused contract tests; they never invoke a build, simulator, or EDA tool."""

from __future__ import annotations

import importlib.util
import json
import tempfile
import unittest
from pathlib import Path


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

    def test_all_supported_snapshots_resolve_hash_verified_closures(self) -> None:
        expected = {"P0": 7, "P5": 8, "P6": 8, "P7": 8}
        for snapshot, count in expected.items():
            with self.subTest(snapshot=snapshot):
                plan, _ = self.request(snapshot, snapshot)
                self.assertEqual(len(plan["source_closure"]), count)
                self.assertEqual(plan["fixed_mask"]["sha256"], MASK_HASH)
                self.assertEqual(plan["generated_header_contract"]["status"], "GENERATED_BUILD_OUTPUT_NOT_CREATED")

    def test_dry_run_writes_only_case_local_plan(self) -> None:
        plan, output = self.request("P6")
        RUNNER.write_dry_run(plan, str(output))
        self.assertEqual(json.loads((output / "dry_run_plan.json").read_text())["snapshot"], "P6")
        self.assertFalse((RUNNER.E3_ROOT / "generated_headers").exists())

    def test_unsupported_snapshot_and_bad_mask_are_rejected(self) -> None:
        with self.assertRaisesRegex(RUNNER.ContractError, "unsupported snapshot"):
            self.request("P99")
        with self.assertRaisesRegex(RUNNER.ContractError, "SHA-256"):
            RUNNER.build_plan("P0", str(MASK), "0" * 64, str(RUNNER.APPROVED_RUNTIME_ROOT / "bad"))
        with self.assertRaisesRegex(RUNNER.ContractError, "fixed-mask input"):
            RUNNER.build_plan("P0", str(MASK.with_name("missing.csv")), MASK_HASH, str(RUNNER.APPROVED_RUNTIME_ROOT / "bad2"))

    def test_external_and_existing_output_roots_are_rejected(self) -> None:
        with self.assertRaisesRegex(RUNNER.ContractError, "runtime output root"):
            RUNNER.build_plan("P0", str(MASK), MASK_HASH, self.tempdir.name)
        existing = RUNNER.APPROVED_RUNTIME_ROOT / "existing"
        existing.mkdir()
        with self.assertRaisesRegex(RUNNER.ContractError, "already exists"):
            RUNNER.build_plan("P0", str(MASK), MASK_HASH, str(existing))

    def test_execute_is_fail_closed_without_build_invocation(self) -> None:
        with self.assertRaisesRegex(RUNNER.ContractError, "later authorized"):
            RUNNER.main(["--snapshot", "P0", "--fixed-mask", str(MASK),
                         "--expected-fixed-mask-sha256", MASK_HASH,
                         "--output-root", str(RUNNER.APPROVED_RUNTIME_ROOT / "execute"), "--execute"])

    def test_plan_marks_every_future_command_not_executed(self) -> None:
        plan, _ = self.request("P7")
        self.assertTrue(all(step["status"] == "NOT_EXECUTED"
                            for step in plan["expected_build_command_sequence"]))
        self.assertNotIn("subprocess.", RUNNER_PATH.read_text(encoding="utf-8"))


if __name__ == "__main__":
    unittest.main()
