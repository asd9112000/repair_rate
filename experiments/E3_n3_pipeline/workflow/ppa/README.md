# E3 P6/P7 current-environment preparation, historical-evidence parser, and comparator

The V1 parser/comparator parses a bounded, delivery-local P6/P7 PPA oracle and
compares it to a future parsed current-run table; it invokes no DC, Verilator,
Make, compiler, simulator, or historical script. The separately documented
runner below can dispatch guarded current-environment DC execution, but this
Phase 27 enablement does not invoke it.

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
- Tracked timing-summary fields define 8 `EXACT` fields and 7
  `TOLERANCE_REQUIRED` fields. A missing compatible environment identity
  produces `ENVIRONMENT_UNRESOLVED`; V1 never invents a tolerance.

P6/P7 current-environment synthesis has not been run. A test-only fixture is
kept under `testdata/` solely to exercise the CLI; it is not a current PPA
result and must not be used as one.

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

Phase 27 enables this guarded execution path but does **not** invoke it. A
future execution remains current-environment-only: it does not establish
historical raw-report provenance, historical tool/library identity, or
historical-equivalent PPA.

Neither the Phase 27 enablement nor its dry-run validates a DC environment,
reproduces historical PPA, resolves the historical tool/library identity, or
permits a numerical historical-equivalence claim.

## Future case-local report adapter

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

The repository-local [P6/P7 entrypoint registry](ENTRYPOINTS.md) indexes the
exact dry-run, intentionally-rejected execution, adapter, and comparison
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

The future runner adapter above produces the compatible
`current_result_table.json`; this phase has no production current table.

```bash
python3 experiments/E3_n3_pipeline/workflow/ppa/e3_p6_p7_oracle.py compare \
  --historical-oracle /home/asd9112000/DATE2026_HANDOFF_RUNS/E3/<new-review-root>/p6_p7_oracle.json \
  --current-results /home/asd9112000/DATE2026_HANDOFF_RUNS/E3/<future-current-run>/current_result_table.json \
  --output /home/asd9112000/DATE2026_HANDOFF_RUNS/E3/<new-review-root>/p6_p7_comparison.json
```

Records match only by snapshot plus explicit field identity. Numeric comparison
requires identical explicit units. Possible conclusion statuses are
`EXACT_MATCH`, `EXACT_MISMATCH`, `UNIT_MISMATCH`, `TOLERANCE_REQUIRED`,
`ENVIRONMENT_UNRESOLVED`, and `NOT_COMPARED`. Parser success, value equality,
raw-report provenance, and historical-equivalent reproduction remain separate.

## Focused tests

```bash
PYTHONDONTWRITEBYTECODE=1 python3 \
  experiments/E3_n3_pipeline/workflow/ppa/test_e3_p6_p7_oracle.py
PYTHONDONTWRITEBYTECODE=1 python3 \
  experiments/E3_n3_pipeline/workflow/ppa/test_e3_p6_p7_dc_runner.py
```
