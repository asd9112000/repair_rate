# DATE2026 Priority Sensitivity — Provenance and Evidence Audit

## Frozen study identity

| Field | Value |
| --- | --- |
| Integrated base / pre-milestone HEAD | `4ff99047712246936571153e5403826f5c008f77` |
| Priority worktree | `/home/asd9112000/repair_rate_date2026_priority` |
| Branch | `experiment/date2026-priority-sensitivity` |
| P5 audit point | pre-milestone commit on the integrated base lineage |
| Topology | directional 2x2 |
| Rs / Cs / share m | 2 / 2 / 1 |
| Maximum group borrowed spares | 3 |
| Simulator scope | V2 sequential selection, group-level `DynamicSpareSharing` path |
| Baseline / alternative | `R,L,RB,B` / `R,RB,L,B` |
| N3 | Not evaluated: the frozen N3 shared Model-B2 analyzer has no equivalent executable Rs=Cs=3 priority mechanism. |

`R`, `L`, `RB`, and `B` mean `RELEASE_ONLY`, `LOCAL`, `RELEASE_AND_BORROW`, and `BORROW_ONLY`, respectively. The priority change only reorders `L` and `RB`; candidate generation, fault corpus, ConfigID, PatternID, and resource-legality semantics remain frozen.

## Executable and source provenance

The completed P4A/P4B manifests record the validated streaming runner hash `f5f06bc9f4536042dbacc67ace9beb2949a8970339b6d87942f78f7167b14068`. The following SHA-256 values identify the source snapshot included in this milestone:

| File | SHA-256 |
| --- | --- |
| `DynamicSpareSharing.cpp` | `43274d025a6881b4d4a0501a3b7c5a087d44cc81b8bd1efee6e24f4762df554a` |
| `PriorityStreamingRunner.cpp` | `afaab82e7eaa3eb396109bc853a91bd5f2eceae91f3b521991ae747d7d9d5d9f` |
| `inc/SimulationConfig.hpp` | `51bc459faa4ae1a1b3f5ee9ab9e8c6ba39e12f4df4d5b9e2e3b026bf8d2cd646` |
| `src/DynamicCsvReporter.cpp` | `4af22654d66f1bace814b9df629e2de7c8235cdf02b7150d4f601545d9e3ed87` |
| `src/DynamicRepairSimulator.cpp` | `ba7924be898e2469d76ff59293b6c1fbddfbad02485d01bbc0d4bfbcfc1ce4a5` |
| `src/SimulationConfig.cpp` | `278c7f39d6e593960d62a35d4acecd4893bb9d3886fa3b70e1edbd5620af13c1` |

## Corpus provenance

| Phase | Seed | Groups per point | Points |
| --- | ---: | ---: | --- |
| P2 quick | 20261001 | 1,000 | F8, F12, F16, F20 |
| P4A pilot | 20261002 | 10,000 | F8, F12, F16, F20 |
| P4B formal | 20261003 | 100,000 | F12, F16, F20 |

P4B F8 was not run by design: independent 1k and 10k corpora already reproduced its negative-control repairability result.

## P4D configuration correction history

The first streaming runner and witness replayer hard-coded `maximumGroupBorrowedSpares=1`, while the frozen CLI used the repository default `3`. This was a `STREAMING_BUG` / `CONFIGURATION_MISMATCH`, not a solver, generator, priority, candidate, ConfigID, PatternID, or ledger semantic change. At the incorrect value, a two-resource alternative selection for the frozen F16 case 77 became illegal.

The canonical configuration is `maximumGroupBorrowedSpares=3`. After the correction, four-point 1k canonical-versus-streaming equivalence passed, and F20 10k canonical-versus-streaming common repairability metrics passed. The failed attempt is retained as a provenance lesson rather than omitted.

`priority_exposed` is a legacy trace diagnostic and is `NOT_USED_FOR_FORMAL_INFERENCE`: a retained sequential trace stops at the selected action and cannot determine all pre-selection `L`/`RB` competition.

## Witness provenance

P3.5 has readable deterministic quick-corpus mechanism witnesses: an F16 alternative-only witness plus F12 decision-change and resource-change witnesses. They contain coordinates, candidate universe, ordered traces, ledger legality, and physical donor/borrower transfers.

P4B-specific first discordant-case witnesses are `NOT_AVAILABLE_FROM_AGGREGATE_ARTIFACTS`, which is non-blocking. The P4B streaming artifacts retain aggregate checkpoints and summaries but no per-case identities or native traces. Deterministic replay would be a new simulation and was intentionally not authorized. P3.5 witnesses are mechanism evidence only; P4B supplies independent-corpus magnitude and formal paired statistics.

## Final evidence audit

| Required check | Result | Evidence |
| --- | --- | --- |
| `P2_QUICK_DATA_MATCH` | PASS | `paired_summary.csv` matches P2 counts, rates, deltas, and decision changes. |
| `P4A_DATA_MATCH` | PASS | Four P4A `summary.csv` files match the final summary and P4A report. |
| `P4B_DATA_MATCH` | PASS | Three P4B `summary.csv` files match paired counts, rates, deltas, decisions, and runtime. |
| `STATISTICAL_TEST_FILES_MATCH` | PASS | P4B paired counts and exact/Holm values match `statistical_tests.csv`. |
| `ACTION_RESOURCE_FILES_MATCH` | PASS | P4B action/resource values match `action_resource_summary.csv`. |
| `WITNESS_PROVENANCE_MATCH` | PASS | P3.5 is distinguished from unavailable P4B-specific witnesses in the inventory. |
| `PRODUCTION_RTL_CHANGED` | NO | Priority changes are confined to simulator, runner, test, scripts, documentation, and results paths. |

`FINAL_PRIORITY_EVIDENCE_AUDIT: PASS`

## Scope audit

The final report limits claims to the evaluated N2 directional 2x2, Rs=Cs=2, m=1 configuration and distinguishes allocation sensitivity from repairability sensitivity. It makes no N3, all-topology, or universal-policy claim. F16 is described only as an evaluated/observed onset region.

`FINAL_SCOPE_AUDIT: PASS`
