# DATE2026 Priority-Sensitivity P4D Differential Equivalence

## Target and finding

Target: seed `20261001`, N2/F16, case 77, frozen class `ALTERNATIVE_ONLY`.

Root cause: **streaming-runner configuration mismatch**.  The frozen CLI quick commands did not set `--max-borrows`, so they used the repository default `maximumGroupBorrowedSpares=3`.  The new streaming runner and the first witness replayer had hard-coded `1`.  That changed resource legality: the alternative case-77 selection, which borrows two resources, became unrepairable.

No solver, fault generation, priority, candidate, ConfigID, PatternID, or ledger algorithm was changed.  The streaming runner and witness configuration now use the frozen CLI value `3`.

## Evidence

- The canonical baseline and alternative F16 corpus records for case 77 are byte-identical; SHA-256 of their serialized record is `fe62856ca6ad7a1e292d6fb270571b93b74491127846028a89d1cd421f35e0ca`.
- `DynamicFaultGenerator::generate(runIndex)` seeds a fresh deterministic PRNG from `seed` and `runIndex`; direct case 77 generation is therefore independent of prior generated cases.  No process/global RNG, static mutable generator state, or cross-case generator state exists.
- Before the correction, streaming F16 reported alternative-only=0 and both-fail=50.  After correction it exactly reproduced the frozen result: both=950, baseline-only=0, alternative-only=1, both-fail=49.
- The corrected case-77 replayer reports alternative repairable with two borrowed resources.
- Corrected all-point 1k summaries reproduce the frozen paired classes: F8 `(1000,0,0,0)`, F12 `(1000,0,0,0)`, F16 `(950,0,1,49)`, F20 `(829,0,5,166)`.
- F20 10k common canonical metrics match the corrected streaming result: baseline repairable=8107, alternative repairable=8133, baseline rate=0.8107, alternative rate=0.8133, delta=+0.26 pp.

## State and exposure audit

The canonical CLI performs a no-sharing baseline reporting pass before its configured-policy pass.  A targeted case-77 replay with/without that prepass did not change the result once `max-borrows=3` was used; it is not the first divergence.

`priority_exposed` is currently **MISDEFINED for formal interpretation**.  It increments only when one retained ordered trace contains both L and RB marked candidate-feasible and ledger-legal.  Sequential first-legal selection stops tracing after its selected action, so a decision can change while neither trace retains both alternatives.  This explains F16 `decision_changes=30` with `priority_exposed=0`.  The metric is connected, but is an undercounting trace artifact; it must not be used as the requested formal exposure denominator without a separately versioned pre-selection legality probe.

## Decision

- Root-cause class: `STREAMING_BUG` (runner configuration, not simulator semantics).
- In-process streaming: accepted for the compared repairability/action/resource metrics after the corrected 1k and 10k gates.
- Separate-process orchestration: not required for this mismatch.
- Chunking: not tested; no long run authorized by this forensic phase.
- Candidate-universe differential: no candidate-generation divergence observed; the first divergence was max-borrow legality at selection.
