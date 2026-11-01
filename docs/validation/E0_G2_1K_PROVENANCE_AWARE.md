# E0 G2 1k provenance-aware validation record

## Status: PATH-NORMALIZED PASS; strict byte-exact result remains FAIL

This record follows the Phase 5 strict validation record. It applies only to the delivery-local, group-level six-case static 1k postprocess/analysis/plot flow. It does not compare or validate device-level hierarchical results, E1--E6, a simulator workload, RTL, synthesis, 10k, or 100k experiments.

## Preserved strict result

`E0_G2_STRICT_BYTE_EXACT = FAIL` remains unchanged: the completed comparison has 40 PASS, 15 FAIL, and one NOT_COMPARED record. The 15 byte differences are three JSON `$.input_root` values and 12 CSV `source_sidecar` fields across 77 rows each. Historical expected files were not modified.

## Narrow path-normalized result

`E0_G2_PATH_NORMALIZED = PASS` for the documented scope. The updated comparator always reports strict and normalized results separately. It normalizes no free-form text: only JSON `$.input_root` and CSV `source_sidecar`, after requiring an exact full path mapping below `6case_1k` and an SHA-256 match of every mapped delivery-local sidecar against `data/manifests/6case_1k_sha256.csv`.

The completed Phase 5.5 report has 55 normalized PASS records, one NOT_COMPARED figure-content record, zero normalized FAIL records, and 15 PASS provenance mappings. All remaining JSON keys, CSV schema/column order, rows, and non-provenance values matched. The detailed mapping audit contains 927 schema/row-level entries (three JSON fields and 924 CSV cells).

## Entry point repair and execution

Phase 5's exit-126 root cause was imported mode `100644` on the documented dispatcher and both shell children it invokes directly. Their modes are now `100755`; their contents are unchanged. The documented entrypoint then completed with exit 0 using delivery-local `data/raw/6case_1k`, N=2/3/4, `sixcase_static`, and an external runtime root. It generated 54 CSV/JSON plus 366 figure files. The path-normalized comparator completed with exit 0.

The environment was Ubuntu 20.04.6 / Linux 5.15 x86_64, CPython 3.8.10, pandas 2.0.3, matplotlib 3.7.5, seaborn 0.13.2. `PYTHONDONTWRITEBYTECODE=1`, `MPLBACKEND=Agg`, and an external Matplotlib cache were used. Six focused comparator tests passed: approved CSV/JSON mapping; numerical change; unmapped path; missing data; and schema change.

## Limits

Figure path inventory is PASS (366 expected, 366 generated), but PNG/PDF/SVG content remains NOT_COMPARED because renderer metadata can vary. The normalized PASS is not visual equivalence. Runtime outputs remain outside Git.

Evidence: `/home/asd9112000/DATE2026_HANDOFF_AUDIT/phases/DeliveryPhase5point5` and `/home/asd9112000/DATE2026_HANDOFF_RUNS/E0/g2_6case_1k_phase5point5`.
