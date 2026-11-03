# E3 P6/P7 historical-evidence parser and comparator

This V1 workflow parses a bounded, delivery-local P6/P7 PPA oracle and
compares it to a future parsed current-run table. It is not a synthesis flow;
it invokes no DC, Verilator, Make, compiler, simulator, or historical script.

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

Only a future parser may produce `current_results.json`; this phase provides no
such production table.

```bash
python3 experiments/E3_n3_pipeline/workflow/ppa/e3_p6_p7_oracle.py compare \
  --historical-oracle /home/asd9112000/DATE2026_HANDOFF_RUNS/E3/<new-review-root>/p6_p7_oracle.json \
  --current-results /home/asd9112000/DATE2026_HANDOFF_RUNS/E3/<future-current-run>/current_results.json \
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
```
