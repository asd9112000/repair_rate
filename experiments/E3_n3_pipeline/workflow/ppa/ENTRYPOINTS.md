# E3 P6/P7 entrypoint registry

All commands are run from the delivery repository. `<new-runtime-root>` must
be a fresh direct child of `/home/asd9112000/DATE2026_HANDOFF_RUNS/E3/`.

| Purpose | Exact command location | Status |
| --- | --- | --- |
| Current-environment synthesis preparation | `e3_p6_p7_dc_runner.py` with the full `--dry-run` command in [README: Current-environment synthesis preparation](README.md#current-environment-synthesis-preparation) | Enabled; P6/P7 and 10/15/20/25 ns only; no DC dispatch |
| Controlled synthesis execution | `e3_p6_p7_dc_runner.py` with the full `--execute` command in [README: Controlled current-environment synthesis execution](README.md#controlled-current-environment-synthesis-execution) | Phase 28 completed P6/P7 × 10/15/20/25 ns; current-environment-only |
| Current-report adaptation | `e3_p6_p7_current_adapter.py` command in [README: Case-local report adapter and preserved-report re-comparison](README.md#case-local-report-adapter-and-preserved-report-re-comparison) | Phase 33 re-parses retained reports into a fresh review root; only direct-bound timing fields receive `ns` |
| PPA comparison | `e3_p6_p7_oracle.py compare` command in [README: Compare a future current-run table](README.md#compare-a-future-current-run-table) | Timing fields are exact-comparison eligible, but historical-equivalent PPA remains unresolved |

The candidate `slow.db` is not a delivery artifact. Its required SHA-256,
the fixed wrapper, report contract, output-root guard, and historical-equivalence
boundary are specified in the linked workflow README.

The delivery-local rows above are authoritative. The retained
`docs/reference/canonical_DC_prompt.md` is historical reference material only;
its legacy commands do not authorize or replace an E3 execution entrypoint.
See `docs/EDA_DC_REFERENCE.md` and the Phase 34 closure record.
