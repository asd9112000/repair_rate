# DATE2026 Priority-Sensitivity P2 Quick Run

- Seed: `20261001`; groups per point: 1,000; generator: moderate imbalance / mixed spatial; topology: directional 2x2, `Rs=Cs=2`, `m=1`.
- Frozen DATE2026 N2 points reused exactly: F={8,12,16,20}.  N3 was inapplicable as recorded in the P1 contract.
- Paired corpus reproducibility: PASS.  Candidate universe reproducibility: PASS.

| Point | Baseline | Alternative | Delta pp | Both repair | Base only | Alt only | Both fail | Same / different decision |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| N2 F8 | 1000 | 1000 | 0.0 | 1000 | 0 | 0 | 0 | 1000 / 0 |
| N2 F12 | 1000 | 1000 | 0.0 | 1000 | 0 | 0 | 0 | 875 / 125 |
| N2 F16 | 950 | 951 | +0.1 | 950 | 0 | 1 | 49 | 920 / 30 |
| N2 F20 | 829 | 834 | +0.5 | 829 | 0 | 5 | 166 | 720 / 109 |

Across 4,000 paired groups: BOTH_REPAIR=3779, BASELINE_ONLY=0, ALTERNATIVE_ONLY=6, BOTH_FAIL=215, net alternative gain=6.  At least 264 cases (6.6%) were observably priority-exposed because their final decision changed; this is a lower bound, since the existing CSV does not export unselected simultaneous ledger-legal alternatives.

Per-case data: `results/date2026/priority_sensitivity/paired_cases.csv`; summary: `paired_summary.csv`.  Donor IDs are N/A because the standard group CSV reports aggregate borrow/lend counts but not selected donor identity.  Resource totals show borrowed row/column count (baseline/alternative): F8 0/0, F12 1/126, F16 90/122, F20 36/159.

Action-slot distributions (four SA decisions per group; `NONE` denotes unselected roles after first failure) are:

| Point | Baseline R/L/RB/B/NONE | Alternative R/L/RB/B/NONE |
|---|---|---|
| F8 | 4000/0/0/0/0 | 4000/0/0/0/0 |
| F12 | 3873/126/1/0/0 | 3873/1/126/0/0 |
| F16 | 3769/91/11/79/50 | 3769/60/42/80/49 |
| F20 | 3554/239/11/25/171 | 3554/91/161/28/166 |
