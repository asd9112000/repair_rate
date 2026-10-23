# E6 Priority Sensitivity

## Status and scope

**Overall E6 status: IMPORTED_UNVALIDATED.** E6 is a simulator-only,
group-level N2 G2X2 directional experiment; it is not production RTL,
synthesis evidence, or a cross-family repair-rate comparison. Its frozen
configuration is `RS=CS=2`, shared `m=1`, and
`maxGroupBorrowedSpares=3`. The baseline priority is `R,L,RB,B`; the
alternative is `R,RB,L,B`.

**Specific completed gate: `G5_P2_COMPATIBLE_1K=PASS`.** The delivery
snapshot reproduced the four documented P2-compatible 1k paired tuples
(F8/F12/F16/F20) with seed `20261001`. This narrow result does not validate
10k/100k scope, RTL, synthesis, or any cross-family comparison. See
[`E6_G5_P2_1K.md`](../../docs/validation/E6_G5_P2_1K.md).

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
symlinks. Those are static or dry-run evidence only. The specific G5 P2
1k replay subsequently verified the 78-row source inventory, built
`priority_streaming_b` from this delivery tree, and compared the four
completed outputs with delivery-local expected evidence. Its exact scope and
limitations are in [`E6_G5_P2_1K.md`](../../docs/validation/E6_G5_P2_1K.md).

Toolchain details recorded for the P2-compatible replay do not automatically
cover future configurations. Any future replay must identify its exact
commands, environment, runtime inputs, output root, and scope before it can
claim validation.
