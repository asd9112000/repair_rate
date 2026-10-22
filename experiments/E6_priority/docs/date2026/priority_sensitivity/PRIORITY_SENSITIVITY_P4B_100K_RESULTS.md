# DATE2026 Priority Sensitivity — P4B 100k Results

## Scope and status

This is an analysis-only closure of the completed user-managed P4B run. No simulation, RTL, DC, commit, push, tag, or merge was performed for this analysis.

The quantitative P4B analysis is complete. Overall status is **PARTIAL** only because the aggregate streaming artifacts do not retain the case IDs and native traces needed to extract the requested *P4B-first* witnesses; replaying them would violate the no-new-simulation constraint. This does not affect the paired aggregate counts or their exact tests.

| Item | Value |
| --- | --- |
| Output root | `results/date2026/priority_sensitivity/formal_100k` |
| Completion marker | `STATUS=COMPLETE`, `POINTS=F12,F16,F20` |
| Cases per point | 100,000 |
| Seed | 20261003 |
| Configuration | RS=2, CS=2, m=1, `maximumGroupBorrowedSpares=3` |
| Baseline priority | `R,L,RB,B` |
| Alternative priority | `R,RB,L,B` |
| Formal exposure status | `priority_exposed=NOT_USED_FOR_FORMAL_INFERENCE` |

Every F12/F16/F20 completion file reports `STATUS=COMPLETE` and `CASES_COMPLETED=100000`. The root run manifest fixes the configuration above.

## Paired repairability results

`BOTH_REPAIR_SAME_DECISION = BOTH_REPAIR - BOTH_REPAIR_DIFFERENT_DECISION`. The decision-change rate is conditional on `BOTH_REPAIR`; it is not an exposure-rate estimate.

| Point | Both repair | Baseline-only (b) | Alternative-only (c) | Both fail | Baseline repairable | Alternative repairable | Baseline rate | Alternative rate | Delta | Net alternative gain | Same decision | Different decision | Decision-change rate |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| F12 | 100,000 | 0 | 0 | 0 | 100,000 | 100,000 | 100.000% | 100.000% | +0.000 pp | 0 | 88,539 | 11,461 | 11.461000% |
| F16 | 95,299 | 0 | 65 | 4,636 | 95,299 | 95,364 | 95.299% | 95.364% | +0.065 pp | 65 | 92,269 | 3,030 | 3.179467% |
| F20 | 80,284 | 80 | 380 | 19,256 | 80,364 | 80,664 | 80.364% | 80.664% | +0.300 pp | 300 | 70,456 | 9,828 | 12.241543% |

Machine-readable paired results: `results/date2026/priority_sensitivity/formal_100k/paired_summary.csv`.

## Exact paired tests

The primary repairability test is the exact two-sided McNemar test, equivalently the exact two-sided binomial test over the discordant pairs `b+c`, under `P(baseline-only)=P(alternative-only)=0.5`. No unpaired proportion test is used as the primary test. Holm adjustment is across F12/F16/F20. F12 has no discordant pairs, so its raw test is not applicable; it is assigned the administrative value 1 only for the three-family Holm procedure.

| Point | b | c | Discordant pairs | Raw exact p-value | Holm-adjusted p-value |
| --- | ---: | ---: | ---: | ---: | ---: |
| F12 | 0 | 0 | 0 | N/A | 1 |
| F16 | 0 | 65 | 65 | 5.421010862427522e-20 | 1.084202172485504e-19 |
| F20 | 80 | 380 | 460 | 8.378249457907488e-48 | 2.513474837372246e-47 |

The significance results establish direction under the paired design; they do not establish large practical effects. The respective estimated effects are 0.065 pp and 0.300 pp for F16 and F20. Machine-readable tests: `results/date2026/priority_sensitivity/formal_100k/statistical_tests.csv`.

## Action and resource sensitivity

Action order is `RELEASE_ONLY, LOCAL, RELEASE_AND_BORROW, BORROW_ONLY`. Donor identity/distribution and row/column resource breakdown are not exported by the P4B summary and are therefore `N/A`.

| Point | Policy | Release only | Local | Release and borrow | Borrow only | Total borrowed | Total released |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| F12 | Baseline | 388,271 | 11,579 | 150 | 0 | 150 | 388,421 |
| F12 | Alternative | 388,271 | 118 | 11,611 | 0 | 11,611 | 399,882 |
| F16 | Baseline | 374,803 | 11,410 | 1,051 | 8,035 | 9,085 | 375,854 |
| F16 | Alternative | 374,803 | 8,263 | 4,206 | 8,092 | 12,267 | 379,009 |
| F20 | Baseline | 355,310 | 21,910 | 927 | 2,217 | 3,107 | 356,237 |
| F20 | Alternative | 355,310 | 9,108 | 13,774 | 2,472 | 13,825 | 369,084 |

These verified aggregates show a large resource/action reallocation even where repairability is unchanged (F12). `priority_exposed` values (F12=0, F16=33, F20=1,041) remain diagnostic fields only and are **not used for formal inference**, denominators, or exposure rates. Machine-readable action/resource data: `results/date2026/priority_sensitivity/formal_100k/action_resource_summary.csv`.

## P4A 10k comparison and research questions

| Point | P4A result | P4B result | Direction classification | Interpretation |
| --- | --- | --- | --- | --- |
| F12 | b=0, c=0, +0.00 pp, 1,037 decision changes | b=0, c=0, +0.000 pp, 11,461 decision changes | `ZERO_EFFECT_REPRODUCED` | Repairability remains invariant while solution/resource selection changes. |
| F16 | b=0, c=3, +0.03 pp, 313 decision changes | b=0, c=65, +0.065 pp, 3,030 decision changes | `POSITIVE_DIRECTION_REPRODUCED` | Positive repairability sensitivity is confirmed at the onset point. |
| F20 | b=16, c=40, +0.24 pp, 976 decision changes | b=80, c=380, +0.300 pp, 9,828 decision changes | `POSITIVE_DIRECTION_REPRODUCED` | Positive repairability sensitivity is confirmed and larger than F16. |

**Q1 — F12:** Yes. Repairability is exactly unchanged, while 11.461% of jointly repairable cases take a different decision and total borrowed resources increase from 150 to 11,611 under the alternative priority.

**Q2 — F16:** Yes. The paired result is directionally one-sided in the observed discordance (65 alternative-only versus zero baseline-only), has a 0.065 pp gain, and remains significant after Holm adjustment. This confirms an onset at this evaluated operating point, without extrapolating beyond it.

**Q3 — F20:** Yes. The alternative has 380 alternative-only versus 80 baseline-only outcomes, a net gain of 300 cases (+0.300 pp), and an extremely small Holm-adjusted paired p-value. This is a more evident positive repairability sensitivity than F16, while its absolute effect still remains modest.

## Witness evidence boundary

The P4B streaming output preserves checkpoints and aggregate summaries, but no per-case paired records, case IDs, or native traces. Therefore it cannot identify the first F16/F20 alternative-only or baseline-only P4B case, nor a P4B-specific representative F12 different-decision/resource-change case. The existing P3.5 quick-run native witnesses under `results/date2026/priority_sensitivity/witnesses/` are retained as historical trace evidence, including an F16 alternative-only witness and F12 decision/resource witnesses, but are not relabeled as P4B witnesses. No replayer was run in this analysis-only closure. The exact inventory is in `results/date2026/priority_sensitivity/formal_100k/witness_inventory.csv`.

## Runtime

| Point | Elapsed seconds | Groups/sec |
| --- | ---: | ---: |
| F12 | 114 | 877.192982 |
| F16 | 106 | 943.396226 |
| F20 | 97 | 1030.927835 |
| Total | 317 (5m17s) | 946.372240 aggregate |

## Final classification and paper interpretation

| Point | Class | Reason |
| --- | --- | --- |
| F12 | Class B | Repairability-invariant, but decision/resource selection is materially priority-sensitive. |
| F16 | Class C | Paired evidence confirms a positive repairability sensitivity at small magnitude. |
| F20 | Class C | Paired evidence confirms a stronger positive repairability sensitivity, also at modest absolute magnitude. |

`PRIORITY_SENSITIVITY_CLASS: C`

For the N2, directional 2x2, m=1 study scope, priority order is not merely an allocation-policy presentation choice: it changes allocation before it changes repairability (F12), and it changes paired repairability near the evaluated F16/F20 operating points. This conclusion is architecture- and configuration-specific; it does not normalize or compare against other simulator families.
