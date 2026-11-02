#!/usr/bin/env python3
"""Parse supported DC QoR/timing reports and compare Tier-A fields conservatively."""
from __future__ import annotations
import argparse, csv, json, re
from decimal import Decimal
from pathlib import Path
PARSER_VERSION="E1_TIER_A_PPA_PARSER_V1"
APPROVED_RUNTIME_ROOT=Path("/home/asd9112000/DATE2026_HANDOFF_RUNS/E1").resolve()
class ParseError(ValueError): pass

def validate_output_path(path: Path) -> Path:
    resolved=path.expanduser().resolve()
    try: resolved.relative_to(APPROVED_RUNTIME_ROOT)
    except ValueError as error: raise ParseError(f"output must be below {APPROVED_RUNTIME_ROOT}") from error
    if resolved.exists(): raise ParseError("output path must not already exist")
    if not resolved.parent.is_dir(): raise ParseError("output parent must already exist")
    return resolved

def _text(path: Path, marker: str) -> str:
    text=path.read_text(encoding="utf-8")
    if marker not in text: raise ParseError(f"unsupported report schema: missing {marker!r} in {path}")
    return text

def _number(text: str, label: str) -> str:
    match=re.search(r"^\s*"+re.escape(label)+r"\s*:\s*(-?\d+(?:\.\d+)?)\s*$", text, re.MULTILINE)
    if not match: raise ParseError(f"missing required field: {label}")
    return match.group(1)

def parse_reports(qor_path: Path, timing_path: Path, nand2_area: str) -> dict:
    qor=_text(qor_path,"Report : qor"); timing=_text(timing_path,"Report : timing")
    fields={
      "target_period_ns":(_number(qor,"Critical Path Clk Period"),"ns",qor_path),
      "cell_area_um2":(_number(qor,"Cell Area"),"um^2",qor_path),
      "leaf_cell_count":(_number(qor,"Leaf Cell Count"),"cells",qor_path),
      "combinational_cell_count":(_number(qor,"Combinational Cell Count"),"cells",qor_path),
      "sequential_cell_count":(_number(qor,"Sequential Cell Count"),"cells",qor_path),
      "critical_path_slack_ns":(_number(qor,"Critical Path Slack"),"ns",qor_path),
      "design_tns_ns":(_number(qor,"Total Negative Slack"),"ns",qor_path),
      "no_violating_paths":(_number(qor,"No. of Violating Paths"),"count",qor_path),
    }
    design=re.search(r"Design\s+WNS:\s*(-?\d+(?:\.\d+)?)\s+TNS:\s*(-?\d+(?:\.\d+)?)\s+Number of Violating Paths:\s*(\d+)",qor)
    if not design: raise ParseError("missing required field: Design WNS/TNS")
    fields["design_wns_ns"]=(design.group(1),"ns",qor_path)
    fields["design_tns_ns"]=(design.group(2),"ns",qor_path)
    fields["no_violating_paths"]=(design.group(3),"count",qor_path)
    arrival=re.search(r"^\s*data arrival time\s+(-?\d+(?:\.\d+)?)",timing,re.MULTILINE)
    if not arrival: raise ParseError("missing required field: data arrival time")
    fields["critical_path_ns"]=(arrival.group(1),"ns",timing_path)
    try: fields["ge"]=(str((Decimal(fields["cell_area_um2"][0])/Decimal(nand2_area)).quantize(Decimal("0.0001"))),"GE",qor_path)
    except Exception as error: raise ParseError("invalid NAND2 reference area") from error
    return {name:{"value":value,"unit":unit,"source_report":str(path),"parser_version":PARSER_VERSION} for name,(value,unit,path) in fields.items()}

def load_oracle(path: Path, case: str) -> dict:
    with path.open(newline="",encoding="utf-8") as source:
        rows=list(csv.DictReader(source))
    row=next((item for item in rows if item.get("case")==case),None)
    if not row: raise ParseError(f"historical oracle lacks case: {case}")
    return row

def compare_value(expected: str, actual: str, rule: str, environment_resolved: bool) -> tuple[str,str]:
    if rule=="NOT_COMPARED": return "NOT_COMPARED","UNRESOLVED"
    if rule=="TOLERANCE_REQUIRED": return "TOLERANCE_REQUIRED","UNRESOLVED"
    if not environment_resolved: return "ENVIRONMENT_UNRESOLVED","UNRESOLVED"
    return ("EXACT_MATCH","PASS") if Decimal(expected)==Decimal(actual) else ("VALUE_MISMATCH","FAIL")

def compare_case(case: str, parsed: dict, oracle: dict, environment_resolved: bool=False) -> list[dict]:
    mapping={"target_period_ns":("20.00","EXACT"),"cell_area_um2":(oracle["area_um2"],"EXACT"),"ge":(oracle["ge"],"TOLERANCE_REQUIRED"),"leaf_cell_count":(oracle["total_cells"],"EXACT"),"combinational_cell_count":(oracle["comb_cells"],"EXACT"),"sequential_cell_count":(oracle["seq_cells"],"EXACT"),"critical_path_ns":(oracle["critical_path_ns"],"EXACT"),"critical_path_slack_ns":(oracle["wns_ns"],"EXACT"),"design_wns_ns":("0.00","EXACT"),"design_tns_ns":(oracle["tns_ns"],"EXACT"),"no_violating_paths":("0","EXACT"),"library_identity":("HISTORICAL_BINARY_IDENTITY_UNKNOWN","NOT_COMPARED")}
    rows=[]
    for field,(expected,rule) in mapping.items():
        if field=="library_identity": actual="CURRENT_CANDIDATE_ONLY"; evidence="runtime library metadata"
        else:
            if field not in parsed: raise ParseError(f"parsed result missing required field: {field}")
            actual=parsed[field]["value"]; evidence=parsed[field]["source_report"]
        result,outcome=compare_value(expected,actual,rule,environment_resolved)
        rows.append({"case":case,"field":field,"historical_value":expected,"actual_value":actual,"unit":parsed.get(field,{}).get("unit","identity"),"rule":rule,"result":result,"outcome":outcome,"evidence":evidence})
    return rows

def main() -> int:
    parser=argparse.ArgumentParser(description=__doc__); sub=parser.add_subparsers(dest="command",required=True)
    p=sub.add_parser("parse"); p.add_argument("--qor",type=Path,required=True);p.add_argument("--timing",type=Path,required=True);p.add_argument("--nand2-area",required=True);p.add_argument("--output",type=Path,required=True)
    c=sub.add_parser("compare"); c.add_argument("--case",required=True);c.add_argument("--qor",type=Path,required=True);c.add_argument("--timing",type=Path,required=True);c.add_argument("--nand2-area",required=True);c.add_argument("--oracle",type=Path,required=True);c.add_argument("--environment-identity-resolved",action="store_true");c.add_argument("--output",type=Path,required=True)
    args=parser.parse_args()
    try:
      parsed=parse_reports(args.qor,args.timing,args.nand2_area)
      payload=parsed if args.command=="parse" else compare_case(args.case,parsed,load_oracle(args.oracle,args.case),args.environment_identity_resolved)
      output=validate_output_path(args.output);output.write_text(json.dumps(payload,indent=2)+"\n",encoding="utf-8")
    except (OSError,ParseError,KeyError,ValueError) as error:
      print(f"ERROR: {error}",file=__import__('sys').stderr);return 2
    return 0
if __name__=="__main__": raise SystemExit(main())
