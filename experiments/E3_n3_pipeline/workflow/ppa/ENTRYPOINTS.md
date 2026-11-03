# E3 P6/P7 entrypoint registry

All commands are run from the delivery repository. `<new-runtime-root>` must
be a fresh direct child of `/home/asd9112000/DATE2026_HANDOFF_RUNS/E3/`.

| Purpose | Exact command location | Status |
| --- | --- | --- |
| Current-environment synthesis preparation | `e3_p6_p7_dc_runner.py` with the full `--dry-run` command in [README: Current-environment synthesis preparation](README.md#current-environment-synthesis-preparation) | Enabled; P6/P7 and 10/15/20/25 ns only; no DC dispatch |
| Controlled synthesis execution | `e3_p6_p7_dc_runner.py` with the full `--execute` command in [README: Controlled current-environment synthesis execution](README.md#controlled-current-environment-synthesis-execution) | Enabled only after all guards pass; not invoked by Phase 27; current-environment-only |
| Current-report adaptation | `e3_p6_p7_current_adapter.py` command in [README: Future case-local report adapter](README.md#future-case-local-report-adapter) | Ready only after separately authorized execution produces all three reports |
| PPA comparison | `e3_p6_p7_oracle.py compare` command in [README: Compare a future current-run table](README.md#compare-a-future-current-run-table) | Interface ready; historical-equivalent PPA unresolved |

The candidate `slow.db` is not a delivery artifact. Its required SHA-256,
the fixed wrapper, report contract, output-root guard, and historical-equivalence
boundary are specified in the linked workflow README.
