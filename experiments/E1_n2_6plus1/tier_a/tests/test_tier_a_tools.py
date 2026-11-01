import importlib.util, json, tempfile, unittest
from pathlib import Path
ROOT=Path(__file__).resolve().parents[4]
TIER=ROOT/"experiments/E1_n2_6plus1/tier_a"
def load(name,path):
 spec=importlib.util.spec_from_file_location(name,path); module=importlib.util.module_from_spec(spec); assert spec.loader; spec.loader.exec_module(module); return module
RUNNER=load("tier_runner",TIER/"scripts/run_tier_a_dc.py")
PPA=load("tier_ppa",TIER/"scripts/tier_a_ppa.py")
class TierAToolTests(unittest.TestCase):
 def setUp(self): self.fixture=TIER/"tests/fixtures"; self.snapshot=ROOT/"experiments/E1_n2_6plus1/tier_a/snapshot"
 def test_all_cases_have_hash_verified_static_closure(self):
  for case in ("RECAM_N2","G2X2_RC_EARLY_CA_LIVE","G2X2_RC_GROUP_CA_LIVE"):
   _,entry=RUNNER.validate_case(case,self.snapshot,"20.0"); self.assertTrue(entry["sources"])
 def test_invalid_case_and_output_path_are_rejected(self):
  with self.assertRaises(RUNNER.ValidationError): RUNNER.validate_case("TIER_B",self.snapshot,"20.0")
  with self.assertRaises(RUNNER.ValidationError): RUNNER.validate_output_root("/tmp/not-approved")
  with self.assertRaises(PPA.ParseError): PPA.validate_output_path(Path("/tmp/not-approved-parser.json"))
 def test_matching_and_changed_exact_comparisons(self):
  parsed=PPA.parse_reports(self.fixture/"qor_valid.rpt",self.fixture/"timing_valid.rpt","9.9792")
  oracle=PPA.load_oracle(self.snapshot/"dss_latency/N2_CONTINUOUS_ANALYSIS/seven_case_20ns/N2_SEVEN_CASE_20NS_PPA.csv","G2X2_RC_EARLY_CA_LIVE")
  rows=PPA.compare_case("G2X2_RC_EARLY_CA_LIVE",parsed,oracle,True)
  self.assertEqual("EXACT_MATCH",next(row for row in rows if row["field"]=="cell_area_um2")["result"])
  parsed["cell_area_um2"]["value"]="1.0"
  rows=PPA.compare_case("G2X2_RC_EARLY_CA_LIVE",parsed,oracle,True)
  self.assertEqual("VALUE_MISMATCH",next(row for row in rows if row["field"]=="cell_area_um2")["result"])
 def test_parse_error_tolerance_and_historical_identity_are_explicit(self):
  with self.assertRaises(PPA.ParseError): PPA.parse_reports(self.fixture/"qor_missing_area.rpt",self.fixture/"timing_valid.rpt","9.9792")
  self.assertEqual(("TOLERANCE_REQUIRED","UNRESOLVED"),PPA.compare_value("1","2","TOLERANCE_REQUIRED",True))
  self.assertEqual(("ENVIRONMENT_UNRESOLVED","UNRESOLVED"),PPA.compare_value("1","1","EXACT",False))
  self.assertEqual(("NOT_COMPARED","UNRESOLVED"),PPA.compare_value("x","y","NOT_COMPARED",False))
if __name__=="__main__": unittest.main()
