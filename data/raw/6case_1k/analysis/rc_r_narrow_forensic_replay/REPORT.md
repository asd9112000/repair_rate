# DATE2026 RC_GROUP vs R_GROUP narrow forensic replay

Frozen `paired_corpus_v1.csv` was replayed directly; no fault corpus was regenerated and no sweep was run.  RC/R `group_id` and `sa_local_faults` are asserted equal before every point replay.

| N/F | R_ONLY | RC_ONLY |
|---|---:|---:|
| N2/F24 | 20 | 11 |
| N2/F28 | 20 | 9 |
| N2/F32 | 20 | 18 |
| N2/F36 | 20 | 11 |
| N3/F44 | 20 | 10 |
| N4/F40 | 3 | 1 |

## Replay gates

- REPLAYED_DISCORDANT_GROUPS: 163
- REPLAY_OUTCOME_MISMATCHES: 0
- SUCCESS_METADATA_MISMATCHES: 0
- STATIC_ORACLE_MISMATCHES: 0

## Root-cause classes

- COLUMN_RESOURCE_ADVANTAGE_RC: 49
- PER_SA_CONFIG_FEASIBILITY: 47
- ROW_RESOURCE_ADVANTAGE_R: 67

## Important diagnostic question answers

- RC_ONLY_NO: 11
- RC_ONLY_YES: 49
- R_ONLY_NO: 36
- R_ONLY_YES: 67

## RCA closure — existing 163-record forensic sample

### 1. Replay fidelity

| Gate | Result |
|---|---:|
| Replayed discordant records | 163 |
| RC/R frozen `group_id` + `sa_local_faults` alignment | PASS |
| Replay outcome mismatches | 0 |
| Successful ConfigID/PatternID metadata mismatches | 0 |
| Static-path oracle mismatches | 0 |

### 2. Cause × paired class

| Root cause | R_ONLY | RC_ONLY | Total |
|---|---:|---:|---:|
| `ROW_RESOURCE_ADVANTAGE_R` | 67 | 0 | 67 |
| `COLUMN_RESOURCE_ADVANTAGE_RC` | 0 | 49 | 49 |
| `PER_SA_CONFIG_FEASIBILITY` | 36 | 11 | 47 |
| **Total** | **103** | **60** | **163** |

The actual replay records therefore show complete concentration of row-resource
advantage in `R_ONLY` and column-resource advantage in `RC_ONLY`; this is not
an inference from the labels.

### 3. Cause × N/F_GROUP

Unlisted cause/class cells are zero. Fractions are within the listed N/F and
paired class, and apply only to this deterministic first-20-per-class replay
sample.

| N | F_GROUP | Paired class | Root cause | Count | Fraction |
|---:|---:|---|---|---:|---:|
| 2 | 24 | R_ONLY | ROW_RESOURCE_ADVANTAGE_R | 12 | 0.600 |
| 2 | 24 | R_ONLY | PER_SA_CONFIG_FEASIBILITY | 8 | 0.400 |
| 2 | 24 | RC_ONLY | COLUMN_RESOURCE_ADVANTAGE_RC | 11 | 1.000 |
| 2 | 28 | R_ONLY | ROW_RESOURCE_ADVANTAGE_R | 14 | 0.700 |
| 2 | 28 | R_ONLY | PER_SA_CONFIG_FEASIBILITY | 6 | 0.300 |
| 2 | 28 | RC_ONLY | COLUMN_RESOURCE_ADVANTAGE_RC | 8 | 0.889 |
| 2 | 28 | RC_ONLY | PER_SA_CONFIG_FEASIBILITY | 1 | 0.111 |
| 2 | 32 | R_ONLY | ROW_RESOURCE_ADVANTAGE_R | 13 | 0.650 |
| 2 | 32 | R_ONLY | PER_SA_CONFIG_FEASIBILITY | 7 | 0.350 |
| 2 | 32 | RC_ONLY | COLUMN_RESOURCE_ADVANTAGE_RC | 16 | 0.889 |
| 2 | 32 | RC_ONLY | PER_SA_CONFIG_FEASIBILITY | 2 | 0.111 |
| 2 | 36 | R_ONLY | ROW_RESOURCE_ADVANTAGE_R | 11 | 0.550 |
| 2 | 36 | R_ONLY | PER_SA_CONFIG_FEASIBILITY | 9 | 0.450 |
| 2 | 36 | RC_ONLY | COLUMN_RESOURCE_ADVANTAGE_RC | 8 | 0.727 |
| 2 | 36 | RC_ONLY | PER_SA_CONFIG_FEASIBILITY | 3 | 0.273 |
| 3 | 44 | R_ONLY | ROW_RESOURCE_ADVANTAGE_R | 15 | 0.750 |
| 3 | 44 | R_ONLY | PER_SA_CONFIG_FEASIBILITY | 5 | 0.250 |
| 3 | 44 | RC_ONLY | COLUMN_RESOURCE_ADVANTAGE_RC | 5 | 0.500 |
| 3 | 44 | RC_ONLY | PER_SA_CONFIG_FEASIBILITY | 5 | 0.500 |
| 4 | 40 | R_ONLY | ROW_RESOURCE_ADVANTAGE_R | 2 | 0.667 |
| 4 | 40 | R_ONLY | PER_SA_CONFIG_FEASIBILITY | 1 | 0.333 |
| 4 | 40 | RC_ONLY | COLUMN_RESOURCE_ADVANTAGE_RC | 1 | 1.000 |

`ROW_RESOURCE_ADVANTAGE_R` is not confined to the N=2 transition points: it
is present at N=3/F44 (15 cases) and N=4/F40 (2 of 3 R_ONLY cases), although
the N=4 sample is intentionally small.

### 4. PER_SA_CONFIG_FEASIBILITY (47 cases)

| Breakdown | Count |
|---|---:|
| R_ONLY | 36 |
| RC_ONLY | 11 |
| Primary SA A | 0 |
| Primary SA B | 23 |
| Primary SA C | 24 |
| Primary SA D | 0 |
| Primary SA unavailable | 0 |

| N/F | R_ONLY: B/C | RC_ONLY: B/C |
|---|---:|---:|
| N2/F24 | 3 / 5 | 0 / 0 |
| N2/F28 | 5 / 1 | 0 / 1 |
| N2/F32 | 4 / 3 | 1 / 1 |
| N2/F36 | 6 / 3 | 1 / 2 |
| N3/F44 | 1 / 4 | 1 / 4 |
| N4/F40 | 1 / 0 | 0 / 0 |

The stored `root_cause_detail` fields provide the first divergent action and
capacity, so this is not `NOT_AVAILABLE`. For R_ONLY cases the winning R-side
configuration was `RELEASE 1R2C` rather than RC `2R1C` in 24 cases, or one of
the recorded row/column tradeoffs (`2R3C` vs `3R2C`, `3R4C` vs `4R3C`, or
`RELEASE_BORROW 2R2C` vs `3R1C`) in 12 cases. RC_ONLY cases similarly used
`RELEASE 2R1C` vs R `1R2C` (5), `3R2C` vs `2R3C` (3), or the recorded
release-borrow alternatives (3). These are per-SA candidate-feasibility
tradeoffs, not a new static-path legality class.

### 5. Coverage and conclusion

```text
ROOT_CAUSE_COVERAGE = 67 + 49 + 47 = 163 / 163
UNCLASSIFIED = 0
PATH_PRIORITY_EFFECT = NOT_OBSERVED
EXTRA_RESOURCE_LEGALITY_EFFECT = NOT_OBSERVED
RESOURCE_TYPE_HYPOTHESIS = SUPPORTED (within this forensic sample)
```

RC and all-row sharing expose different spare types to local-repair
bottlenecks. R_GROUP wins cases whose limiting SA can use additional row
capacity, while RC_GROUP wins cases where directional column capacity is
useful. The small aggregate difference at individual operating points is
therefore the net effect of opposing resource-type advantages, not universal
superiority of either sharing type.

Limitations: this closure covers only the deterministic ascending first 20
members of each discordant class (all members when fewer), at six already
selected N/F points. It establishes no population-wide ranking, makes no
claim outside this frozen corpus, and does not replace an exhaustive replay.

**RC-vs-R RCA is closed.**
