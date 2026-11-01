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
