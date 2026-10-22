# E6 source-version decision

## Decision

`E6_SOURCE_VERSION_DECISION = 116FD0_EXACT`

The source closure selected for the portable E6 build is the exact Git tree at
`116fd0f57074491f6371f2e70a0565cd1594050e`.

## What produced the authoritative 100k result

The authoritative formal 100k execution was launched from the historical
priority worktree while its Git `HEAD` was
`4ff99047712246936571153e5403826f5c008f77`.  Its preserved
`run_manifest.txt` records that `HEAD`, the absolute historical worktree,
`PriorityStreamingRunner`, seed `20261003`, fault points `F12,F16,F20`, and
`100000` groups per point.  The two preserved historical runner scripts also
assert `4ff990...`.

That `HEAD` is an execution-state assertion, not the complete source version:
at `4ff990...` `PriorityStreamingRunner.cpp` does not exist, and the six
priority-relevant source/build files differ from the following commit.  The
execution therefore used an uncommitted priority source state in that
historical worktree.  It must not be labelled `4FF990_EXACT`.

Commit `116fd0...` has parent `4ff990...` and records the final priority
source, runner, build target, scripts, evidence, and report.  The frozen
source SHA256 values recorded in
`experiments/E6_priority/docs/date2026/priority_sensitivity/PRIORITY_SENSITIVITY_PROVENANCE.md`
match the bytes at `116fd0...` for all six version-sensitive implementation
files:

| Path | SHA256 at `116fd0...` | Frozen provenance value |
|---|---|---|
| `DynamicSpareSharing.cpp` | `43274d025a6881b4d4a0501a3b7c5a087d44cc81b8bd1efee6e24f4762df554a` | match |
| `PriorityStreamingRunner.cpp` | `afaab82e7eaa3eb396109bc853a91bd5f2eceae91f3b521991ae747d7d9d5d9f` | match |
| `inc/SimulationConfig.hpp` | `51bc459faa4ae1a1b3f5ee9ab9e8c6ba39e12f4df4d5b9e2e3b026bf8d2cd646` | match |
| `src/DynamicCsvReporter.cpp` | `4af22654d66f1bace814b9df629e2de7c8235cdf02b7150d4f601545d9e3ed87` | match |
| `src/DynamicRepairSimulator.cpp` | `ba7924be898e2469d76ff59293b6c1fbddfbad02485d01bbc0d4bfbcfc1ce4a5` | match |
| `src/SimulationConfig.cpp` | `278c7f39d6e593960d62a35d4acecd4893bb9d3886fa3b70e1edbd5620af13c1` | match |

Thus the evidence proves the authoritative 100k result used the final source
bytes frozen by `116fd0...`, although the historical process had not committed
them at the moment represented by `4ff990...`.  The complete staged closure is
an archive of the coherent `116fd0...` tree, not a hybrid assembled from the
handoff root.

## Historical-to-portable mapping

| Item | Identity | Treatment in staging |
|---|---|---|
| Historical p4a/p4b runners | scripts that assert `4ff990...` and hard-code the old worktree | copied byte-for-byte under `scripts/historical/`; never invoked by portable reproduction |
| Authoritative source closure | exact `116fd0...` tree | copied with SHA256 inventory |
| Portable p4a/p4b runners | H2point6 review artifact | explicitly reconstructed wrappers; build only staged bytes and write beneath `$DATE2026_HANDOFF_RUNS/G5/` |

No execution, compilation, synthesis, or repair-rate experiment was performed
to make this decision.
