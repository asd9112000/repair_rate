"""Focused tests for the E0 provenance-aware comparison boundary."""
import csv
import hashlib
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path


SCRIPT = Path(__file__).resolve().parents[1] / "scripts" / "compare_e0_1k.py"
SPEC = importlib.util.spec_from_file_location("compare_e0_1k", SCRIPT)
COMPARE = importlib.util.module_from_spec(SPEC)
assert SPEC.loader is not None
SPEC.loader.exec_module(COMPARE)


class ProvenanceAwareComparisonTests(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.root = Path(self.temporary.name)
        self.expected = self.root / "expected"
        self.generated = self.root / "generated"
        self.delivery = self.root / "delivery" / "data" / "raw" / "6case_1k"
        self.inventory = self.root / "inventory.csv"
        self.sidecar_relative = Path("n2/raw/n2_f8/local/paired_policy_results_v1.csv")
        self.sidecar = self.delivery / self.sidecar_relative
        self.sidecar.parent.mkdir(parents=True)
        self.sidecar.write_bytes(b"frozen raw sidecar\n")
        with self.inventory.open("w", newline="", encoding="utf-8") as target:
            writer = csv.DictWriter(target, fieldnames=["relative_path", "size_bytes", "sha256"])
            writer.writeheader()
            writer.writerow({"relative_path": self.sidecar_relative.as_posix(),
                             "size_bytes": self.sidecar.stat().st_size,
                             "sha256": hashlib.sha256(self.sidecar.read_bytes()).hexdigest()})

    def tearDown(self):
        self.temporary.cleanup()

    def write_csv_pair(self, actual_sidecar=None, numerical_value="1.0", generated_fields=None):
        expected_fields = ["metric", "source_sidecar"]
        generated_fields = generated_fields or expected_fields
        expected_path = self.expected / "n2/data/result.csv"
        generated_path = self.generated / "n2/data/result.csv"
        expected_path.parent.mkdir(parents=True, exist_ok=True)
        generated_path.parent.mkdir(parents=True, exist_ok=True)
        historical = "/historical/tmp/date2026/6case_1k/" + self.sidecar_relative.as_posix()
        actual = str(actual_sidecar or self.sidecar)
        with expected_path.open("w", newline="", encoding="utf-8") as target:
            writer = csv.DictWriter(target, fieldnames=expected_fields)
            writer.writeheader()
            writer.writerow({"metric": "1.0", "source_sidecar": historical})
        with generated_path.open("w", newline="", encoding="utf-8") as target:
            writer = csv.DictWriter(target, fieldnames=generated_fields)
            writer.writeheader()
            row = {"metric": numerical_value, "source_sidecar": actual}
            writer.writerow({key: row[key] for key in generated_fields})

    def rows(self):
        return COMPARE.compare_roots(self.expected, self.generated, self.delivery, self.inventory)

    def table(self):
        return next(row for row in self.rows() if row["category"] == "table")

    def test_approved_provenance_path_passes_normalized_comparison(self):
        self.write_csv_pair()
        row = self.table()
        self.assertEqual("FAIL", row["strict_status"])
        self.assertEqual("PASS", row["normalized_status"])
        self.assertEqual("PASS", row["mapping_status"])

    def test_approved_json_input_root_passes_normalized_comparison(self):
        expected_path = self.expected / "n2/analysis_manifest.json"
        generated_path = self.generated / "n2/analysis_manifest.json"
        expected_path.parent.mkdir(parents=True, exist_ok=True)
        generated_path.parent.mkdir(parents=True, exist_ok=True)
        expected_path.write_text(
            '{"input_root":"/historical/tmp/date2026/6case_1k/n2","value":1}\n', encoding="utf-8")
        generated_path.write_text(json.dumps({"input_root": str(self.delivery / "n2"), "value": 1}) + "\n",
                                  encoding="utf-8")
        row = self.table()
        self.assertEqual("FAIL", row["strict_status"])
        self.assertEqual("PASS", row["normalized_status"])
        self.assertEqual("PASS", row["mapping_status"])

    def test_changed_numerical_value_fails(self):
        self.write_csv_pair(numerical_value="1.1")
        row = self.table()
        self.assertEqual("FAIL", row["normalized_status"])
        self.assertIn("non-provenance", row["reason"])

    def test_unmapped_provenance_path_fails(self):
        self.write_csv_pair(actual_sidecar=self.delivery / "n2/raw/not-in-inventory.csv")
        row = self.table()
        self.assertEqual("FAIL", row["normalized_status"])
        self.assertEqual("FAIL", row["mapping_status"])

    def test_missing_data_fails(self):
        self.write_csv_pair()
        (self.generated / "n2/data/result.csv").unlink()
        row = self.table()
        self.assertEqual("FAIL", row["normalized_status"])
        self.assertIn("missing", row["reason"])

    def test_schema_change_fails(self):
        self.write_csv_pair(generated_fields=["metric"])
        row = self.table()
        self.assertEqual("FAIL", row["normalized_status"])
        self.assertIn("schema", row["reason"])


if __name__ == "__main__":
    unittest.main()
