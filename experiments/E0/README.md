# E0 — six-case static 1k reproduction inputs

## Scope and boundary

This delivery-local E0 package preserves the frozen group-level six-case static 1k raw corpus, its historical expected analysis/plot evidence, and the source closure required for a later G2 postprocess/plot reproduction. It is not device-level hierarchical evidence and must not be interpreted as device-wide CAM-reuse results. The import itself did not execute E0. Phase 5 subsequently recorded a delivery-local strict byte-exact **FAIL**; Phase 5.5 records a separately scoped provenance-aware **PASS**. See the [strict record](../../docs/validation/E0_G2_1K.md) and [provenance-aware record](../../docs/validation/E0_G2_1K_PROVENANCE_AWARE.md). Neither result is a device-level hierarchical claim.

## Local inputs

- Raw input: `data/raw/6case_1k/` with `data/manifests/6case_1k_sha256.csv` (1,061 path-relative hashes).
- Postprocess/analysis/plot scripts: delivery-root `scripts/` paths retained from the reviewed source closure.
- Expected evidence: `experiments/E0/sixcase_static/expected/` (51 CSV, 3 JSON, 366 figures).
- Package requirements: `requirements-plot.txt` records minimum pandas, matplotlib, and seaborn versions. Historical exact interpreter/package versions were not captured; capture them before G2.

## Documented G2 command

Choose a new, non-existing runtime root outside Git, then run from the delivery root:

```bash
run_root="$DATE2026_HANDOFF_RUNS/E0/6case_1k/G2_<timestamp>"
./scripts/run_date2026_group_postprocess.sh \
  --input-root data/raw/6case_1k \
  --output-root "$run_root/analysis" \
  --policy-set sixcase_static --n-list 2,3,4 --all

python3 experiments/E0/scripts/compare_e0_1k.py \
  --generated-root "$run_root/analysis/sixcase_static" \
  --report "$run_root/e0_comparison.csv"
```

The explicit input root is required because the historical default uses `tmp/date2026/6case_1k`. Generated output stays under `DATE2026_HANDOFF_RUNS`; it is not a delivery input and must never be committed.

## Comparison rules

The harness performs byte-exact comparison for each expected CSV/JSON file, matching the H1.5 expected-output freeze. It separately checks the expected figure path inventory. It deliberately reports image/PDF/SVG byte equality as `NOT_COMPARED`: renderer versions and metadata can vary. The exact CSV/JSON files are the defensible plotted-data oracle. Any table mismatch is a `FAIL`; no unrecorded numerical tolerance is invented. The comparator defaults to strict byte-exact acceptance. Its explicit `--acceptance-mode path-normalized` separately permits only verified JSON `input_root` and CSV `source_sidecar` provenance mappings; it still reports the strict result and rejects all other differences.

The generated root has `sixcase_static/n2|n3|n4|figures`; the expected root stores the corresponding `n2|n3|n4|figures` paths directly. The harness maps these roots by relative path. It never reads an old worktree or an audit directory.
