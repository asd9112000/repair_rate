# DATE2026 N2 latency milestone record

## Milestone status and organization snapshot

```text
PHASE: DATE2026-N2-LATENCY-EVIDENCE-FREEZE
PRE_ORGANIZATION_HEAD: 7fbfa5397030c5213a73ddd60cecf62754d2fbd2
WORKTREE_STATUS_BEFORE: DIRTY; unrelated R3, N3, scripts, notes, and earlier
  uncommitted DATE2026 evidence were present.  No unrelated path is staged,
  modified, or committed by this organization phase.
DELETE_EXISTING_LATENCY_FILES: NO
MOVE_EXISTING_LATENCY_FILES: NO
```

The complete evidence classification, historical boundary, blocked-provenance
records, and commit separation are maintained in
[LATENCY_EVIDENCE_INDEX.md](LATENCY_EVIDENCE_INDEX.md).  This milestone is the
authoritative paper-facing summary for the Final N2 latency evidence chain.

## Measurement hierarchy and boundary

```text
Final CA-LIVE policy-cycle latency
    -> conditional state-relative exposure
    -> T1 BIST schedule plus D_update sensitivity
    -> workload-based Lpost estimate
```

This chain does **not** include a measured accepted-fault to Final
`state_update_i` implementation.  Exact end-to-end collector timing is not
measured and is outside the current DATE latency scope.

## Level 1 — Final CA-LIVE policy latency

The Final N2 CA-LIVE policy boundary is closed by the 10,000 matched
state-image corpus:

| Policy population | N | min | mean | median | P95 | max | Units |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| EARLY, all group decisions | 10,000 | 1 | 1.433400 | 1 | 4 | 4 | cycles |
| EARLY, selected legal | 9,499 | 1 | 1.298031 | 1 | 3 | 4 | cycles |
| EARLY, unrepairable/full search | 501 | 4 | 4 | 4 | 4 | 4 | cycles |
| GROUP, final-SA | 10,000 | 5 | 5 | 5 | 5 | 5 | cycles |

The all-decision EARLY population is the Level-1 primary statistic.  Earlier
`1.31114` records retain their own selected-legal test population and are not
substituted for this matched state-relative corpus.

## Level 2 — Conditional state-relative exposure

The state-relative experiment begins when a current Final CA-LIVE state is
policy-visible; its `G_state` is a synthetic observation gap, not an RTL BIST
signal.

```text
EARLY: 100% zero additional post-BIST policy exposure by G_state=4
GROUP: 100% zero additional post-BIST policy exposure by G_state=5
```

This is policy-boundary evidence and does not measure collector timing.

## Level 3 — BIST-schedule workload exposure

The schedule-only model uses the accepted-fault timestamps from the frozen T1
serial BIST schedule with a deterministic 100,000-group corpus:

```text
seed: 20260914
T_BIST_end: 65536 cycles
G_fault mean / median: 2869.269760 / 2177 cycles
```

| D_update model | EARLY conservative Lpost UB mean | EARLY zero | GROUP Lpost mean | GROUP zero |
| ---: | ---: | ---: | ---: | ---: |
| 0 | 0.004820 | 99.8170% | 0.006990 | 99.7830% |
| 8 | 0.031600 | 99.5490% | 0.036420 | 99.5180% |

For every evaluated `D_update=0/1/2/4/8`, both the median and P95 are zero.
EARLY is a conservative four-cycle policy upper bound.  GROUP is the fixed
five-cycle policy latency plus the explicitly modeled `D_update`.

## Level 4 — exact end-to-end collector timing

```text
NOT MEASURED
OUT OF CURRENT DATE LATENCY SCOPE
```

The absence of this measurement is documented by the blocked bridge and
collector-contract audits.  It does not invalidate Levels 1--3, whose
boundaries are explicitly stated.

## Current paper-safe claim

> Under the evaluated serial BIST schedule, the final accepted fault has a
> median 2,177-cycle lead over BIST completion. Under the ideal
> immediate-update model, conservative EARLY post-BIST exposure averages
> 0.0048 cycles and GROUP averages 0.0070 cycles, with 99.82% and 99.78% of
> cases respectively requiring no additional policy cycles after BIST. With
> modeled update delays up to eight cycles, mean exposure remains below 0.04
> cycles and median/P95 remain zero.

This is a workload-based timing-model claim, not a measured collector delay or
RTL end-to-end BIST latency.

## Freeze decision

```text
N2_POLICY_LATENCY: CLOSED
N2_STATE_RELATIVE_EXPOSURE: CLOSED
N2_BIST_SCHEDULE_LPOST: CLOSED
EXACT_END_TO_END_COLLECTOR_LATENCY: OUT_OF_SCOPE_NOT_MEASURED
N2_LATENCY_MILESTONE: READY_TO_FREEZE
```
