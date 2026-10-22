# DATE2026 Priority Sensitivity — Final Consolidated Report

## Authoritative handoff

This report freezes the simulator-only, group-level priority-sensitivity study. It covers directional 2x2, `Rs=2`, `Cs=2`, `m=1`, and `maximumGroupBorrowedSpares=3`, using V2 sequential selection. The compared policies are baseline `R,L,RB,B` and alternative `R,RB,L,B`, where `R`, `L`, `RB`, and `B` mean `RELEASE_ONLY`, `LOCAL`, `RELEASE_AND_BORROW`, and `BORROW_ONLY`.

Only the ordering of `LOCAL` and `RELEASE_AND_BORROW` changes. Fault generation, candidate universe, ConfigID/PatternID semantics, transfer legality, and simulator repair semantics do not. This is not a device-level global-CAM study, and it must not be mixed with hierarchical-device results.

N3 was not evaluated because the frozen N3 shared Model-B2 analyzer does not provide the same executable `Rs=Cs=3` priority mechanism.

## Closed phases

| Phase | Status |
| --- | --- |
| P0 worktree | COMPLETE |
| P1 contract and baseline equivalence | COMPLETE |
| P2 quick 1k | COMPLETE |
| P3 analysis | COMPLETE |
| P3.5 witness | COMPLETE |
| P4D equivalence forensics | COMPLETE |
| P4A 10k | COMPLETE |
| P4B 100k quantitative analysis | COMPLETE |
| P4B-specific first witness | `NOT_AVAILABLE_FROM_AGGREGATE_ARTIFACTS` — non-blocking |

P1 established that explicit baseline policy reproduces canonical `directional_v2_early` for N2/F8, seed 20261001, 1,000 groups with zero mismatches across repairability, decisions, ConfigIDs, PatternIDs, and ledger fields. Paired P2 corpus and candidate-universe identities then passed at all four frozen fault points.

## Configuration provenance lesson

P4D found that an early streaming runner and witness replayer hard-coded `maximumGroupBorrowedSpares=1` while the frozen CLI default was `3`. This `STREAMING_BUG` / `CONFIGURATION_MISMATCH` changed legality, but not simulator semantics. The corrected value is `3`; post-correction four-point 1k canonical-versus-streaming equivalence and F20 10k common-metric equivalence both passed. The earlier failed validation is retained as provenance, not discarded.

## Replicated repairability evidence

Each row compares policies on a paired, independently seeded corpus.

| Point | 1k delta pp | 10k delta pp | 100k delta pp | Replication classification |
| --- | ---: | ---: | ---: | --- |
| F12 | 0.000 | 0.000 | 0.000 | `ZERO_EFFECT_REPRODUCED` |
| F16 | +0.100 | +0.030 | +0.065 | `POSITIVE_DIRECTION_REPRODUCED` |
| F20 | +0.500 | +0.240 | +0.300 | `POSITIVE_DIRECTION_REPRODUCED` |

The three independent corpus sizes support directional replication, not an exact effect-size convergence claim.

### P2 quick 1k — seed 20261001

| Point | Baseline | Alternative | Delta pp | Base-only | Alt-only | Decision changes |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| F8 | 100.0% | 100.0% | +0.0 | 0 | 0 | 0 |
| F12 | 100.0% | 100.0% | +0.0 | 0 | 0 | 125 |
| F16 | 95.0% | 95.1% | +0.1 | 0 | 1 | 30 |
| F20 | 82.9% | 83.4% | +0.5 | 0 | 5 | 109 |

### P4A pilot 10k — seed 20261002

| Point | Both | Base-only | Alt-only | Both-fail | Baseline | Alternative | Delta pp | Decision changes |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| F8 | 10,000 | 0 | 0 | 0 | 100.00% | 100.00% | +0.00 | 0 |
| F12 | 10,000 | 0 | 0 | 0 | 100.00% | 100.00% | +0.00 | 1,037 |
| F16 | 9,491 | 0 | 3 | 506 | 94.91% | 94.94% | +0.03 | 313 |
| F20 | 7,977 | 16 | 40 | 1,967 | 79.93% | 80.17% | +0.24 | 976 |

### P4B formal 100k — seed 20261003

F8 was not run by design because the 1k and 10k independent corpora had already reproduced the intended negative-control behavior.

| Point | Both repair | Base-only | Alt-only | Both fail | Baseline | Alternative | Delta pp | Net alternative gain | Decision changes |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| F12 | 100,000 | 0 | 0 | 0 | 100.000% | 100.000% | +0.000 | 0 | 11,461 |
| F16 | 95,299 | 0 | 65 | 4,636 | 95.299% | 95.364% | +0.065 | +65 | 3,030 |
| F20 | 80,284 | 80 | 380 | 19,256 | 80.364% | 80.664% | +0.300 | +300 | 9,828 |

## Decision and resource sensitivity

Decision-change denominators are explicit: F12 is 11,461 / 100,000 total groups = 11.461%; F16 is 3,030 / 95,299 `BOTH_REPAIR` groups = 3.179%; and F20 is 9,828 / 80,284 `BOTH_REPAIR` groups = 12.242%. Total-group and `BOTH_REPAIR` denominators are not interchanged.

| P4B point | Key baseline → alternative action/resource shift |
| --- | --- |
| F12 | `LOCAL` 11,579 → 118; `RELEASE_AND_BORROW` 150 → 11,611; borrowed resources 150 → 11,611 (delta +11,461). |
| F16 | Borrowed resources 9,085 → 12,267 (delta +3,182). |
| F20 | Borrowed resources 3,107 → 13,825 (delta +10,718). |

Donor identity/distribution and row/column resource breakdown are `N/A`: they are not exported in the validated permanent P4B aggregates. `priority_exposed` is `NOT_USED_FOR_FORMAL_INFERENCE`; sequential traces stop at selection and cannot establish all pre-selection `L`/`RB` competition, so it is not used as a denominator or exposure rate.

## Paired statistics and effect magnitude

The primary test is exact two-sided McNemar, equivalently an exact two-sided binomial test over paired discordances `b + c`, where `b=BASELINE_ONLY` and `c=ALTERNATIVE_ONLY`. No unpaired proportion test is used as primary evidence. Holm correction covers F12/F16/F20.

| Point | Discordant | b | c | Raw exact p | Holm-adjusted p |
| --- | ---: | ---: | ---: | ---: | ---: |
| F12 | 0 | 0 | 0 | N/A | 1, administrative only |
| F16 | 65 | 0 | 65 | 5.421e-20 | 1.084e-19 |
| F20 | 460 | 80 | 380 | 8.378e-48 | 2.513e-47 |

The effect magnitude, discordant-pair count, and replication direction are interpreted before p-values. F16's +0.065 pp effect is small despite strong paired evidence. F20's +0.300 pp effect is larger than F16's but remains modest in absolute percentage points.

F20 has both 80 baseline-only and 380 alternative-only repairs. The alternative therefore has a positive net repairability gain, but neither ordering strictly dominates the other because each has unique successful repairs.

## Mechanism evidence and formal-evidence boundary

P3.5 provides native readable mechanism witnesses from the deterministic quick corpus: F16 alternative-only, and F12 decision-change/resource-change cases. They include SA/row/column coordinates, candidate universe, ordered policy traces, ledger legality, and donor/borrower physical-line transfers.

P4B is the independent 100k corpus for formal magnitude and paired statistics. Its aggregate-only files cannot identify the first F16/F20 discordant case or a P4B-specific representative decision/resource case. These witnesses are therefore unavailable and non-blocking; no replay was performed. P3.5 mechanism witnesses are not represented as P4B samples.

## Final interpretation and limitations

- **F12 — Class B:** repairability is invariant, while decision and resource allocation change strongly.
- **F16 — Class C:** a small, reproducible positive repairability sensitivity appears in this evaluated/observed onset region; the study does not assign a mathematical boundary.
- **F20 — Class C:** positive repairability sensitivity is stronger than F16, while its absolute magnitude remains modest.

`PRIORITY_SENSITIVITY_CLASS: C`

Reordering `LOCAL` and `RELEASE_AND_BORROW` changes solution selection and shared-resource consumption even when both policies repair every group. As the evaluated fault load approaches the local repair-capacity boundary, those allocation differences can propagate into final repairability differences. This is configuration-specific and is consistent with, rather than proof of, the broader DSS capacity-boundary interpretation. It makes no claim beyond the evaluated topology, policy mechanism, or N2 configuration.

## Runtime and permanent artifacts

| P4B point | Elapsed | Groups/sec |
| --- | ---: | ---: |
| F12 | 114 s | 877.193 |
| F16 | 106 s | 943.396 |
| F20 | 97 s | 1030.928 |
| Total | 317 s (5 min 17 sec) | 946.372 aggregate |

The final machine-readable aggregation is `results/date2026/priority_sensitivity/PRIORITY_SENSITIVITY_FINAL_SUMMARY.csv`. Raw per-phase outputs remain preserved. Provenance and audit details are in `PRIORITY_SENSITIVITY_PROVENANCE.md`.
