# E1 Tier A dry-run runner

`run_tier_a_dc.py` is a bounded planning tool for only `RECAM_N2`, `G2X2_RC_EARLY_CA_LIVE`, and `G2X2_RC_GROUP_CA_LIVE`, all at 20 ns. It validates the content-verified source closure and writes a non-executable plan, source hashes, candidate-library hash, clock/constraint summary, and non-secret environment summary to a new case-isolated external output directory.

Example (run separately with a new output directory for every case):

```bash
python3 experiments/E1_n2_6plus1/tier_a/scripts/run_tier_a_dc.py \
  --case RECAM_N2 \
  --source-snapshot-root "$PWD/experiments/E1_n2_6plus1/tier_a/snapshot" \
  --candidate-liberty "$SLOW_DB" \
  --output-root /home/asd9112000/DATE2026_HANDOFF_RUNS/E1/<new-case-directory> \
  --clock-ns 20.0 --dry-run
```

`--execute` is a narrowly bounded Phase 10.1 path: it requires `--expected-library-sha256`, only uses the fixed Phase 9 wrapper, writes immutable pre-launch evidence, and invokes its fixed argument vector without shell expansion. It must be separately authorized before use. A dry-run and parser tests are not DC synthesis, PPA reproduction, current-EDA validation, Tier B validation, or Tier C latency validation. The currently observed candidate library hash is `b6b66f1561df55c2b1880bf541baa0b5f5c49734be858e7765fdfb49aa30400e`; historical binary identity remains unresolved.

Future execution needs DC and non-secret license availability, library/tool identity capture, output isolation under `DATE2026_HANDOFF_RUNS/E1`, and an approved PPA comparison decision. Execution example adds `--expected-library-sha256 "$SLOW_DB_SHA256" --execute` in place of `--dry-run`. `tier_a_ppa.py` parses supported DC QoR/timing reports and emits machine-readable comparison rows without inventing tolerance.


## Controlled 20 ns execution

This is an authorized interface description, not an authorization to run it. The only valid case IDs are `RECAM_N2`, `G2X2_RC_EARLY_CA_LIVE`, and `G2X2_RC_GROUP_CA_LIVE`; all are restricted to 20 ns. Before an authorized run, provide a readable regular candidate library and independently verify its SHA-256. The approved DC wrapper `/cad/synopsys/CIC/synthesis.cshrc` must be readable/executable and `tcsh` available. The runner uses that fixed wrapper and does not accept an alternative wrapper.

Run from the delivery repository. `SLOW_DB` and `SLOW_DB_SHA256` must name the approved candidate library and its verified 64-hex-character SHA-256. `--output-root` must be a new, case-isolated directory below `/home/asd9112000/DATE2026_HANDOFF_RUNS/E1`; its parent must already exist and be writable.

```bash
python3 experiments/E1_n2_6plus1/tier_a/scripts/run_tier_a_dc.py \
  --case RECAM_N2 \
  --source-snapshot-root "$PWD/experiments/E1_n2_6plus1/tier_a/snapshot" \
  --candidate-liberty "$SLOW_DB" \
  --expected-library-sha256 "$SLOW_DB_SHA256" \
  --output-root /home/asd9112000/DATE2026_HANDOFF_RUNS/E1/<new-case-directory> \
  --clock-ns 20.0 --execute
```

The runner writes case-local generated reports and launch evidence only beneath that external output root. A successful execution is current-environment evidence of a content-verified source snapshot; it does not by itself reproduce historical PPA, establish historical library/tool identity, validate Tier B, or validate Tier C.

## PPA parser and comparison interface

The parser is `experiments/E1_n2_6plus1/tier_a/scripts/tier_a_ppa.py`. It requires a DC QoR report, a DC timing report, NAND2 reference area, and a new output path below `/home/asd9112000/DATE2026_HANDOFF_RUNS/E1`. The `compare` form additionally requires a reviewed case ID and the retained historical oracle at `experiments/E1_n2_6plus1/tier_a/snapshot/dss_latency/N2_CONTINUOUS_ANALYSIS/seven_case_20ns/N2_SEVEN_CASE_20NS_PPA.csv`.

```bash
python3 experiments/E1_n2_6plus1/tier_a/scripts/tier_a_ppa.py parse \
  --qor "$RUN_ROOT/qos.rpt" --timing "$RUN_ROOT/timing.rpt" \
  --nand2-area 9.979200 --output "$RUN_ROOT/<new-parse-output>.json"

python3 experiments/E1_n2_6plus1/tier_a/scripts/tier_a_ppa.py compare \
  --case RECAM_N2 --qor "$RUN_ROOT/qos.rpt" --timing "$RUN_ROOT/timing.rpt" \
  --nand2-area 9.979200 \
  --oracle experiments/E1_n2_6plus1/tier_a/snapshot/dss_latency/N2_CONTINUOUS_ANALYSIS/seven_case_20ns/N2_SEVEN_CASE_20NS_PPA.csv \
  --output "$RUN_ROOT/<new-compare-output>.json"
```

`parse` writes one JSON object whose field values carry `value`, `unit`, `source_report`, and `parser_version`. `compare` writes a JSON list with `case`, `field`, `historical_value`, `actual_value`, `unit`, `rule`, `result`, `outcome`, and `evidence`. The Phase 10.2 field-level CSV is a separate reconciliation record: `CURRENT_RUN_RECORDED` means a current run was recorded; `OBSERVED_EXACT_MATCH` and `OBSERVED_DIFFERENCE` describe the observed numeric relation; `ENVIRONMENT_UNRESOLVED` means historical environment identity is incomplete; and `TOLERANCE_UNRESOLVED` means no approved acceptance tolerance exists (including derived GE). Numerical equality does not establish historical-equivalent reproduction.
