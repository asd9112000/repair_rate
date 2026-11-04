# E3 P6/P7 current-environment preparation, historical-evidence parser, and comparator

The V1 parser/comparator parses a bounded, delivery-local P6/P7 PPA oracle and
compares it to a parsed current-run table; it invokes no DC, Verilator, Make,
compiler, simulator, or historical script. The separately documented runner
below dispatches guarded current-environment DC execution. Phase 28 completed
the bounded P6/P7 current-environment scope; it did not establish historical
equivalence.

## Contract and retained-input boundary

The versioned contract is `e3_p6_p7_oracle_contract.json`.

- The parser selects eight hash-locked raw `qos.rpt` reports: four periods for
  P6 and four for P7. Each selected raw report is verified against
  `metadata/IMPORT_INVENTORY.csv` for size, SHA-256, and the exact
  `HASH_LOCKED_RAW_REPORT_PROVENANCE_UNRESOLVED` label.
- It also selects the tracked P6 and P7 timing-summary CSV files. The other
  five retained P6/P7 summary or latency artifacts remain retained evidence,
  but are outside this bounded PPA parser input set.
- Raw QoR values are preserved as parsed evidence but marked `NOT_COMPARED`:
  their report provenance and environment identity do not support a numerical
  PPA conclusion. No unit is assigned where a raw report did not state one.
- Tracked timing-summary fields define 11 `EXACT` fields and 4
  `TOLERANCE_REQUIRED` fields. Phase 32 directly established `Time_unit =
  1.0e-09 Second(ns)` and the exact QoR-section bindings for `wns_ns`,
  `tns_ns`, and `critical_delay_ns`; only those three timing fields use strict
  exact comparison. A missing compatible environment identity still produces
  `ENVIRONMENT_UNRESOLVED`; V1 never invents a tolerance.

Phase 28 ran the bounded current-environment P6/P7 synthesis scope. A
test-only fixture remains under `testdata/` solely to exercise the CLI; it is
not a current PPA result and must not be used as one.

## Current-environment synthesis preparation

`e3_p6_p7_dc_runner.py` is a fail-closed preparation entry point, not an
enabled synthesis command. It accepts only `P6` and `P7`, with clock targets
`10`, `15`, `20`, or `25` ns. Before it writes a plan, it rehashes the exact
ordered eight-file case closure, reconstructed Tcl, and caller-supplied
candidate `slow.db`; it permits only the fixed wrapper
`/cad/synopsys/CIC/synthesis.cshrc` and a fresh direct child of
`/home/asd9112000/DATE2026_HANDOFF_RUNS/E3/`.

Run from the delivery repository, replacing `P6`, `20`, and the fresh runtime
directory as required. The library location is an input to be hash-verified,
not retained delivery content.

```bash
SLOW_DB=/cad/std_libraries/CBDK_TSMC018_Arm_f1.0/CIC/SynopsysDC/db/slow.db
SLOW_DB_SHA256=b6b66f1561df55c2b1880bf541baa0b5f5c49734be858e7765fdfb49aa30400e
python3 experiments/E3_n3_pipeline/workflow/ppa/e3_p6_p7_dc_runner.py \
  --case P6 --timing-target-ns 20 \
  --snapshot-root experiments/E3_n3_pipeline/snapshots/P6 \
  --candidate-library "$SLOW_DB" --expected-library-sha256 "$SLOW_DB_SHA256" \
  --output-root /home/asd9112000/DATE2026_HANDOFF_RUNS/E3/<new-p6-20ns-root> \
  --dry-run
```

The dry-run writes only `source_closure.json`, `dry_run_plan.json`, and
`dry_run.status` beneath the new case-local external runtime root. The plan
names the future `reports/qos.rpt`, `reports/timing.rpt`, and
`reports/constraints.rpt` paths, but does not create them or dispatch a tool.

## Controlled current-environment synthesis execution

The same fully guarded command enables controlled execution when `--execute`
replaces `--dry-run`:

```bash
python3 experiments/E3_n3_pipeline/workflow/ppa/e3_p6_p7_dc_runner.py \
  --case P6 --timing-target-ns 20 \
  --snapshot-root experiments/E3_n3_pipeline/snapshots/P6 \
  --candidate-library "$SLOW_DB" --expected-library-sha256 "$SLOW_DB_SHA256" \
  --output-root /home/asd9112000/DATE2026_HANDOFF_RUNS/E3/<new-p6-20ns-root> \
  --execute
```

After every guard succeeds, the runner creates a case-local launcher and a
generated runtime Tcl under the fresh external output root, then dispatches
only `/usr/bin/tcsh -f <case-local launcher> <case-local Tcl>` with
`shell=False`. The launcher sources only the fixed
`/cad/synopsys/CIC/synthesis.cshrc` and invokes `dc_shell -no_gui -f`; no
caller-controlled wrapper, Tcl, source list, executable, environment setup
file, command fragment, shell fragment, or report destination reaches the
subprocess. The runtime Tcl emits only the parser contract reports
`reports/qos.rpt`, `reports/timing.rpt`, and `reports/constraints.rpt`; it
does not write a netlist, DDC, or SDC.

Phase 28 completed the eight P6/P7 × 10/15/20/25 ns guarded runs. They remain
current-environment-only and do not establish
historical raw-report provenance, historical tool/library identity, or
historical-equivalent PPA.

The recorded current-environment run does not reproduce historical PPA, resolve
historical tool/library identity, or permit a numerical historical-equivalence claim.

## Case-local report adapter and preserved-report re-comparison

After a separately authorized current-environment run creates all three
runner-defined reports, use the adapter to make the Phase 24 current-result
table. It rejects missing/malformed reports and paths outside the approved
case-local runtime root; it never fills a value that is absent from direct
report text.

```bash
python3 experiments/E3_n3_pipeline/workflow/ppa/e3_p6_p7_current_adapter.py \
  --case P6 --timing-target-ns 20 \
  --output-root /home/asd9112000/DATE2026_HANDOFF_RUNS/E3/<new-p6-20ns-root>
```

The adapter writes `current_result_table.json` in that same external root.
All 15 Phase 24 contract fields retain `environment_identity=UNRESOLVED`
unless separately supported by compatible environment evidence.

To re-parse retained reports without changing their Phase 28 runtime root,
provide its direct-child root as `--source-report-root` and use a fresh
case-named child below one fresh external review root. This is an adapter-only
operation; it does not dispatch DC or alter the three source reports.

```bash
python3 experiments/E3_n3_pipeline/workflow/ppa/e3_p6_p7_current_adapter.py \
  --case P6 --timing-target-ns 20 \
  --source-report-root /home/asd9112000/DATE2026_HANDOFF_RUNS/E3/p6_p7_current_env_synthesis_P6_20ns \
  --output-root /home/asd9112000/DATE2026_HANDOFF_RUNS/E3/p6_p7_timing_unit_recompare/P6_20ns
```

The timing fields `wns_ns`, `tns_ns`, and `critical_delay_ns` receive `ns`
only when their exact Phase-32-evidenced QoR section parses. `cell_area_um2`,
`comb_area_um2`, `seq_area_um2`, `ge`, and `total_cells` remain unresolved;
the adapter does not infer units from historical evidence.

Phase 33 used this command for all eight retained Phase 28 roots and wrote
fresh tables under
`/home/asd9112000/DATE2026_HANDOFF_RUNS/E3/p6_p7_timing_unit_recompare/`.
It then ran the parser and comparator as follows (replace `P6_20ns` with the
matching case/period directory):

```bash
python3 experiments/E3_n3_pipeline/workflow/ppa/e3_p6_p7_oracle.py parse \
  --inventory experiments/E3_n3_pipeline/metadata/IMPORT_INVENTORY.csv \
  --output /home/asd9112000/DATE2026_HANDOFF_RUNS/E3/p6_p7_timing_unit_recompare/p6_p7_oracle.json
python3 experiments/E3_n3_pipeline/workflow/ppa/e3_p6_p7_oracle.py compare \
  --historical-oracle /home/asd9112000/DATE2026_HANDOFF_RUNS/E3/p6_p7_timing_unit_recompare/p6_p7_oracle.json \
  --current-results /home/asd9112000/DATE2026_HANDOFF_RUNS/E3/p6_p7_timing_unit_recompare/P6_20ns/current_result_table.json \
  --output /home/asd9112000/DATE2026_HANDOFF_RUNS/E3/p6_p7_timing_unit_recompare/P6_20ns/p6_p7_comparison.json
```

The repository-local [P6/P7 entrypoint registry](ENTRYPOINTS.md) indexes the
exact dry-run, controlled execution, adapter, and comparison
command locations.

## Parse retained historical evidence

Run from the delivery repository. Write output only below a fresh external
runtime or review root, never into retained evidence or source snapshots:

```bash
python3 experiments/E3_n3_pipeline/workflow/ppa/e3_p6_p7_oracle.py parse \
  --inventory experiments/E3_n3_pipeline/metadata/IMPORT_INVENTORY.csv \
  --output /home/asd9112000/DATE2026_HANDOFF_RUNS/E3/<new-review-root>/p6_p7_oracle.json
```

The output is `DATE2026_E3_P6_P7_PARSED_ORACLE_TABLE`. Every record preserves
snapshot, source path and SHA-256, raw text or direct parsed value, explicit
unit when supplied, parse status, provenance, comparison eligibility, and
field identity.

## Compare a future current-run table

The adapter produces the compatible `current_result_table.json`; Phase 33
retained fresh re-comparison tables below its external review root without
altering Phase 28 outputs.

```bash
python3 experiments/E3_n3_pipeline/workflow/ppa/e3_p6_p7_oracle.py compare \
  --historical-oracle /home/asd9112000/DATE2026_HANDOFF_RUNS/E3/<new-review-root>/p6_p7_oracle.json \
  --current-results /home/asd9112000/DATE2026_HANDOFF_RUNS/E3/<future-current-run>/current_result_table.json \
  --output /home/asd9112000/DATE2026_HANDOFF_RUNS/E3/<new-review-root>/p6_p7_comparison.json
```

Records match only by snapshot plus explicit field identity. Numeric comparison
requires identical explicit units. The three directly evidenced timing fields
are exact-comparison eligible, while unresolved area, GE, and count fields
remain unit-blocked. Possible conclusion statuses are
`EXACT_MATCH`, `EXACT_MISMATCH`, `UNIT_MISMATCH`, `TOLERANCE_REQUIRED`,
`ENVIRONMENT_UNRESOLVED`, and `NOT_COMPARED`. Parser success, value equality,
raw-report provenance, and historical-equivalent reproduction remain separate.

## Handoff reference boundary

The commands in this README and [the entrypoint registry](ENTRYPOINTS.md) are
the authoritative delivery-local P6/P7 interface. The retained
`docs/reference/canonical_DC_prompt.md` is historical reference material only;
its legacy paths and canonical scripts do not override the fixed wrapper,
candidate-library SHA-256, or runtime-output-root guards described here. See
`docs/EDA_DC_REFERENCE.md` and the Phase 34 closure record.

## Focused tests

```bash
PYTHONDONTWRITEBYTECODE=1 python3 \
  experiments/E3_n3_pipeline/workflow/ppa/test_e3_p6_p7_oracle.py
PYTHONDONTWRITEBYTECODE=1 python3 \
  experiments/E3_n3_pipeline/workflow/ppa/test_e3_p6_p7_dc_runner.py
```
