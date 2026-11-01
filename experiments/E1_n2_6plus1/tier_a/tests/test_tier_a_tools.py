import copy
import hashlib
import importlib.util
import json
import tempfile
import unittest
import sys
from pathlib import Path
from types import SimpleNamespace
from unittest import mock

ROOT=Path(__file__).resolve().parents[4]
TIER=ROOT/"experiments/E1_n2_6plus1/tier_a"
def load(name,path):
 spec=importlib.util.spec_from_file_location(name,path); module=importlib.util.module_from_spec(spec); assert spec.loader; spec.loader.exec_module(module); return module
RUNNER=load("tier_runner",TIER/"scripts/run_tier_a_dc.py")
PPA=load("tier_ppa",TIER/"scripts/tier_a_ppa.py")
CASES=("RECAM_N2","G2X2_RC_EARLY_CA_LIVE","G2X2_RC_GROUP_CA_LIVE")
class TierAToolTests(unittest.TestCase):
 def setUp(self):
  self.fixture=TIER/"tests/fixtures"; self.snapshot=ROOT/"experiments/E1_n2_6plus1/tier_a/snapshot"; self.temp=tempfile.TemporaryDirectory(); self.root=Path(self.temp.name)
  self.runtime=self.root/"runtime"; self.runtime.mkdir(); self.library=self.root/"candidate.db"; self.library.write_bytes(b"candidate library fixture\n"); self.library_hash=hashlib.sha256(self.library.read_bytes()).hexdigest()
  self.wrapper=self.root/"approved_wrapper.csh"; self.wrapper.write_text("#!/bin/csh -f\n",encoding="utf-8"); self.wrapper.chmod(0o700)
  self.old_runtime,self.old_wrapper=RUNNER.APPROVED_RUNTIME_ROOT,RUNNER.DC_WRAPPER; RUNNER.APPROVED_RUNTIME_ROOT=self.runtime; RUNNER.DC_WRAPPER=self.wrapper
 def tearDown(self): RUNNER.APPROVED_RUNTIME_ROOT,RUNNER.DC_WRAPPER=self.old_runtime,self.old_wrapper; self.temp.cleanup()
 def test_all_cases_have_hash_verified_static_closure(self):
  for case in CASES:
   _,entry=RUNNER.validate_case(case,self.snapshot,"20.0"); self.assertTrue(entry["sources"])
 def test_dry_run_does_not_invoke_wrapper(self):
  with mock.patch.object(RUNNER,"DC_RUN",side_effect=AssertionError("wrapper must not run")):
   RUNNER.create_dry_run("RECAM_N2",self.snapshot,self.library,self.runtime/"dry", "20.0")
  self.assertIn("EDA_EXECUTED=NO",(self.runtime/"dry/dry_run.status").read_text())
 def test_each_case_creates_hash_preserving_execution_plan_without_dc(self):
  calls=[]
  def fake_run(vector,**kwargs): calls.append((vector,kwargs)); return SimpleNamespace(returncode=0)
  with mock.patch.object(RUNNER.shutil,"which",return_value="/usr/bin/tcsh"), mock.patch.object(RUNNER,"DC_RUN",side_effect=fake_run):
   for case in CASES: self.assertEqual(0,RUNNER.create_execution(case,self.snapshot,str(self.library),self.library_hash,self.runtime/case,"20.0"))
  self.assertEqual(3,len(calls))
  for case in CASES:
   root=self.runtime/case; evidence=json.loads((root/"pre_launch_evidence.json").read_text())
   self.assertEqual(self.library_hash,evidence["candidate_library"]["sha256"]); self.assertEqual(case,evidence["case"]); self.assertEqual(0o444,(root/"pre_launch_evidence.json").stat().st_mode & 0o777)
  for vector,kwargs in calls:
   self.assertEqual(["tcsh","-f"],vector[:2]); self.assertFalse(kwargs["shell"])
 def test_invalid_inputs_and_injection_are_rejected(self):
  with self.assertRaises(RUNNER.ValidationError): RUNNER.validate_case("TIER_B",self.snapshot,"20.0")
  with self.assertRaises(RUNNER.ValidationError): RUNNER.validate_case("RECAM_N2",self.snapshot,"19.9")
  with self.assertRaises(RUNNER.ValidationError): RUNNER.validate_output_root("/tmp/not-approved")
  with self.assertRaises(RUNNER.ValidationError): RUNNER.create_execution("RECAM_N2",self.snapshot,str(self.library),"0"*64,self.runtime/"wrong_hash","20.0")
  existing=self.runtime/"existing"; existing.mkdir()
  with self.assertRaises(RUNNER.ValidationError): RUNNER.validate_output_root(str(existing))
  with self.assertRaises(RUNNER.ValidationError): RUNNER.tcl_quote("unsafe;command")
  argv=["runner","--case","RECAM_N2","--source-snapshot-root",str(self.snapshot),"--candidate-liberty",str(self.library),"--output-root",str(self.runtime/"override"),"--clock-ns","20.0","--dry-run","--wrapper","/tmp/evil"]
  with mock.patch.object(sys,"argv",argv):
   with self.assertRaises(SystemExit): RUNNER.main()
 def test_missing_source_and_non_regular_library_are_rejected(self):
  config=copy.deepcopy(RUNNER.load_config()); config["cases"]["RECAM_N2"]["sources"][0]["path"]="missing.sv"
  with mock.patch.object(RUNNER,"load_config",return_value=config):
   with self.assertRaises(RUNNER.ValidationError): RUNNER.validate_case("RECAM_N2",self.snapshot,"20.0")
  with self.assertRaises(RUNNER.ValidationError): RUNNER.validate_library(str(self.root),self.library_hash)
 def test_matching_and_changed_exact_comparisons(self):
  parsed=PPA.parse_reports(self.fixture/"qor_valid.rpt",self.fixture/"timing_valid.rpt","9.9792")
  oracle=PPA.load_oracle(self.snapshot/"dss_latency/N2_CONTINUOUS_ANALYSIS/seven_case_20ns/N2_SEVEN_CASE_20NS_PPA.csv","G2X2_RC_EARLY_CA_LIVE")
  rows=PPA.compare_case("G2X2_RC_EARLY_CA_LIVE",parsed,oracle,True); self.assertEqual("EXACT_MATCH",next(row for row in rows if row["field"]=="cell_area_um2")["result"])
  parsed["cell_area_um2"]["value"]="1.0"; rows=PPA.compare_case("G2X2_RC_EARLY_CA_LIVE",parsed,oracle,True); self.assertEqual("VALUE_MISMATCH",next(row for row in rows if row["field"]=="cell_area_um2")["result"])
 def test_parse_error_tolerance_and_historical_identity_are_explicit(self):
  with self.assertRaises(PPA.ParseError): PPA.parse_reports(self.fixture/"qor_missing_area.rpt",self.fixture/"timing_valid.rpt","9.9792")
  self.assertEqual(("TOLERANCE_REQUIRED","UNRESOLVED"),PPA.compare_value("1","2","TOLERANCE_REQUIRED",True)); self.assertEqual(("ENVIRONMENT_UNRESOLVED","UNRESOLVED"),PPA.compare_value("1","1","EXACT",False)); self.assertEqual(("NOT_COMPARED","UNRESOLVED"),PPA.compare_value("x","y","NOT_COMPARED",False))
if __name__=="__main__": unittest.main()
