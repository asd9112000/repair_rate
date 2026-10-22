# E6 Priority Sensitivity

## Status and scope

**IMPORTED_UNVALIDATED.** E6 is a simulator-only, group-level N2 G2X2
directional experiment; it is not production RTL, synthesis evidence, or a
cross-family repair-rate comparison. Its frozen configuration is `RS=CS=2`,
shared `m=1`, and `maxGroupBorrowedSpares=3`. The baseline priority is
`R,L,RB,B`; the alternative is `R,RB,L,B`.

## Imported material

- The source/build closure is rooted here: `Makefile`,
  `DynamicSpareSharing.cpp`, `PriorityStreamingRunner.cpp`, `inc/`, and
  `src/`.
- The preserved historical runners are under `scripts/historical/`. They keep
  their historical absolute worktree reference and are evidence only.
- The two self-locating runners directly under `scripts/` are explicitly
  `RECONSTRUCTED_PORTABLE_RUNNER` wrappers. They use this imported tree and
  require `DATE2026_HANDOFF_RUNS` for future output outside Git.
- Selected historical 100k evidence is under `results/date2026/` and
  `docs/date2026/`. It remains historical evidence, not a new delivery run.
- The standalone provenance record is
  `manifests/DELIVERY_IMPORT_MANIFEST.csv`; imported frozen provenance inputs
  remain under `provenance/`.

The historical 100k execution HEAD was
`4ff99047712246936571153e5403826f5c008f77`. The coherent imported source
snapshot is `116fd0f57074491f6371f2e70a0565cd1594050e`. The former is an
execution-state record, not an evidence artifact commit. The six selected
historical source hashes support the frozen provenance decision; they do not
independently record execution-time hashes for every closure dependency.

## Static evidence and validation boundary

Historical H2.6 records report hash-verified source inventory, include-closure
inspection, a dry-Make review, portable-runner static checks, and no staging
symlinks. Those are static or dry-run evidence only. This delivery phase
rechecked all imported source/evidence size, SHA256, and mode values, but did
not run `make`, compile, link, simulate, or execute G5 replay.

Tool and library versions for a future replay are `TO_BE_VERIFIED`. A future
G5 plan must identify the exact commands, environment, runtime inputs, and
output root before it can claim validation.
