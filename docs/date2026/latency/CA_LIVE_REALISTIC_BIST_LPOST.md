# DATE2026 realistic-BIST CA-LIVE post-BIST latency

## Phase status

```text
PHASE: DATE2026-CA-LIVE-REALISTIC-BIST-LPOST
STATUS: BLOCKED
REALISTIC_BIST_LPOST: BLOCKED_BY_MISSING_BIST_TO_STATE_UPDATE_BRIDGE
```

This is a Go/No-Go closure, not a new latency experiment.  No simulation was
started and Final CA-LIVE RTL was not changed.

## Research question and required provenance

The intended measurement was workload-weighted, system-visible Final CA-LIVE
post-BIST policy exposure.  Such a result needs a proven mapping from the
realistic serial BIST schedule and accepted fault/state evolution to the
registered Final CA-LIVE `state_update_i` and `state_sa_i` inputs.  It cannot
be formed by adding an assumed cycle between unrelated interfaces.

The audited prior source is the historical T1 provisional-candidate study:

| Item | Identity |
| --- | --- |
| Runner | `T1DateLatencyExperiment.cpp`, target `t1_date_latency_experiment_b` |
| Report | `docs/dss_execution/T1_DATE2026_GROUP_LATENCY_FORMAL_RESULTS.md` |
| Result root | `results/date2026/t1_group_latency` |
| Freeze commit | `8d29c71070f61227010aa4a74ff8ac0a0291af84` |
| Scenario / seed | `E0L_DATE_2X2_LATENCY_V1` / `20260914` |

The historical schedule is serial A -> B -> C -> D with starts
`0/16384/32768/49152` and group completion at `65536`.  This schedule
provenance passes.  Its historical 1M numerical summary remains a
provisional-candidate result and is not an Lpost result.

## Bridge audit

`BistOverlapTimingModel` consumes accepted BIST-fault timing and produces
retained-controller provisional candidate readiness.  It explicitly does not
construct final-policy analyzer state, perform final resource/ledger selection,
or emit Final CA-LIVE solution readiness.

Final N2 CA-LIVE starts instead at an already accepted registered analyzer-state
update.  The wrappers contain no raw accepted-fault collector or BIST schedule;
their externally supplied `test_done_valid_i` is policy gating, not a proven
fault-to-state collector transition.  Their documented raw fault-to-state-update
boundary is not implemented.

```text
BIST_SCHEDULE_PROVENANCE: PASS
BIST_MODEL_HAS_CA_LIVE_STATE_UPDATE_EQUIVALENT: NO
BIST_TO_STATE_UPDATE_BRIDGE: NONE
```

The full frozen audit, source hashes, and historical raw-artifact availability
note are recorded in
[`results/date2026/ca_live_realistic_bist_lpost/provenance/GO_NO_GO_AUDIT.md`](../../../results/date2026/ca_live_realistic_bist_lpost/provenance/GO_NO_GO_AUDIT.md).

## Corpus and metric disposition

| Requirement | Disposition |
| --- | --- |
| 100-case smoke | `NOT_RUN` |
| 10k validation | `NOT_RUN` |
| 100k formal corpus | `NOT_RUN` |
| Functional mismatch count | `N/A` |
| EARLY/GROUP policy mapping and fixed-cycle checks | `N/A for this phase` |
| `G_state` distribution | `N/A` |
| Workload-weighted `Lpost` distribution | `N/A` |
| Mean/median/P95/P99/max `Lpost` | `N/A` |
| Fully hidden fraction | `N/A` |
| Commit latency | `N/A` |

No value in this table may be filled from the historical T1 study or the
state-relative Final CA-LIVE characterization: their origins, state semantics,
and architecture families differ.

## Interpretation and next required decision

The available evidence supports the narrower direct-policy statement already
recorded for Final CA-LIVE state-relative latency.  It does not support a
workload-weighted realistic-BIST, system-visible policy-exposure distribution.
Paper or thesis text must therefore say that this result is **not established**,
not that the historical candidate-readiness tail is Final CA-LIVE Lpost.

Before this phase can proceed, an owner must define and verify either:

1. an existing direct Final CA-LIVE state-update schedule driven by the actual
   BIST model; or
2. a collector/state model that proves accepted BIST fault events produce the
   exact Final CA-LIVE state image and update event.

That is an architecture/contract decision, not an experiment-runner choice.
Until it exists, no 1M run is recommended and no synthetic adapter may be
introduced.

## Preservation and scope

The historical Phase4I evidence, the raw-fault interface-boundary block, and
the state-relative Final CA-LIVE experiment are preserved unchanged.  This
phase neither reinterprets their numerical results nor combines their
distributions.
