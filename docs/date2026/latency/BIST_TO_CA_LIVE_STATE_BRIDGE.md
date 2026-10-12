# DATE2026 BIST to Final CA-LIVE state-update bridge

## 1. Why realistic `L_post` was blocked

The previous realistic-BIST audit correctly stopped because a historical T1
provisional-candidate-ready event is not a Final CA-LIVE
`state_update_i` event.  T1 uses `BistOverlapTimingModel`, whose stated scope
is retained-controller candidate readiness; it neither constructs the Final
policy analyzer image nor emits Final solution readiness.

This phase audited the current canonical tree for an existing, validated path:

```text
accepted BIST fault stream
-> collector/analyzer state
-> 272-bit Final CA-LIVE projection
-> state_update_i accepted edge
```

The result is partial infrastructure, not a closed bridge:

```text
EXISTING_BIST_TO_CA_LIVE_BRIDGE: PARTIAL
STATE_BRIDGE_SEMANTICS: OPEN
STATE_BRIDGE_TIMING: OPEN
REALISTIC_BIST_LPOST: STILL_BLOCKED
```

The follow-on collector contract audit is authoritative for the precise
11-Hybrid versus 7-Hybrid incompatibility, test-image provenance, and missing
event/cycle rule: [N2 collector to CA-LIVE state contract](N2_COLLECTOR_TO_CA_LIVE_STATE_CONTRACT.md).
It establishes that no lossless existing 11-to-7 transform or independent
fault-set-to-Final-state oracle exists, so this report's `OPEN` semantics and
timing statuses remain unchanged.

## 2. Final CA-LIVE state-update contract

`dss_final/CURRENT_N2_CANONICAL.md` selects
`rtl/*_CONTINUOUS_ANALYSIS_LIVE_STATE_reg` as the Final N2 CA-LIVE working
family.  Both G2X2 RC EARLY and GROUP tops have the identical live analyzer
projection.  The projection is carried as individual ports, not as a packed
RTL port.

```text
CA_LIVE_STATE_UPDATE_WIDTH: 272 bits (analyzer projection)
CA_LIVE_UPDATE_CONTROL: state_update_i[0], state_sa_i[1:0]
CA_LIVE_TEST_DONE_CONTROL: test_done_valid_i[0], test_done_sa_i[1:0]
STATE_IMAGE_FIELD_CONTRACT: PASS
```

| Field | Bits | Source semantic |
| --- | ---: | --- |
| `pivot_valid_i` | 5 | compact Address-CAM pivot prefix |
| `pivot_rows_flat_i` | 45 | five 9-bit physical row addresses |
| `pivot_cols_flat_i` | 65 | five 13-bit physical column addresses |
| `row_gt1_i`, `row_gt2_i`, `row_gt3_i` | 15 | per-pivot row threshold relations |
| `col_gt1_i`, `col_gt2_i`, `col_gt3_i` | 15 | per-pivot column threshold relations |
| `hybrid_valid_i` | 7 | compact Hybrid-record prefix |
| `hybrid_pointer_flat_i` | 21 | seven 3-bit pivot pointers |
| `hybrid_descriptor_i` | 7 | descriptor `0`: same pivot row/differing column; `1`: same pivot column/differing row |
| `hybrid_differing_flat_i` | 91 | seven 13-bit differing addresses; a row is zero-extended |
| `conventional_overflow_i` | 1 | sticky collector overflow qualification |
| **Total** | **272** | active-SA analyzer image |

The 13-bit physical-column and differing-address fields are mandatory; the
historical 204-bit representation must not be substituted.

On a rising edge, an update naming the active SA has priority over any old
generation result.  It suppresses old candidate acceptance/commit (and GROUP
old candidate-map write), clears latest-result completion, and restarts at the
first canonical configuration.  The post-update projection is evaluated on a
subsequent scan edge.  A `test_done_valid_i` pulse is a separate policy-gating
input; it is not a raw BIST collector interface.

## 3. Pre-CA-LIVE collector and fault representation

The repository contains these relevant representations:

| Representation | Existing source | Available content | Boundary finding |
| --- | --- | --- | --- |
| BIST packet / physical fault | `FaultAddress` | 9-bit row, 13-bit physical cell column, SA identity; word-mask decode | physical fault source only |
| Accepted fault timeline | `DssBistFaultTimeline` | sorted `AcceptedFaultEvent`, model-derived completed-word cycle, per-SA/group test-done | no collector mutation or CA-LIVE image |
| Shared collector model | `SharedCollectorRecam` | greedy pivots, row/column counts, Hybrid records, buffer faults, overflow | internal state, no Final CA-LIVE projection/export |
| Directional analyzer DTO | `DirectionalMultiConfigAnalyzer` | pivot payload, greedy pivot sequence, count vectors, per-config logical analysis | no complete Hybrid payload or update event |
| Policy test snapshots | `tb/n2_policy_decision_latency` and CA-LIVE harnesses | synthetically generated legal 272-bit images | not derived from accepted BIST faults |

```text
PRE_CA_LIVE_STATE_REPRESENTATION:
physical FaultGroup plus model-derived AcceptedFaultEvent timing; separate
software collector/analyzer DTOs and synthetic policy-test snapshots.

PRE_CA_LIVE_STATE_IS_SUFFICIENT_TO_BUILD_FINAL_IMAGE: PARTIAL
```

The critical incompatibility is explicit in `SharedCollectorRecam`: its
retained directional collector permits eleven reachable Hybrid records, while
the Final N2 CA-LIVE contract accepts seven.  No current source proves a
seven-record selection/reduction rule that preserves the Final policy image,
including full physical-column fidelity and overflow meaning.  Its internal
`SharedFaultState` also is not exported as a 272-bit CA-LIVE image.

## 4. Existing bridge audit

No source, testbench, or history record was found that connects accepted BIST
fault events to the Final CA-LIVE `state_update_i` edge with the exact 272-bit
payload.  The closest components are deliberately separate:

- `SerialBistSchedule` and `DssBistFaultTimeline` establish BIST traversal
  and model-derived acceptance timing only.
- `SharedCollectorRecam` and `DirectionalMultiConfigAnalyzer` are C++ repair
  models; neither emits the final live-state port bundle.
- Final CA-LIVE lockstep/full-top tests consume synthetic candidate images or
  synthetic seed-derived analyzer projections.  They validate policy behavior
  after a supplied update; they do not validate raw-fault collection.
- The historical alternate collector RTL has `fault_valid_i && fault_ready_o`
  behavior, but the existing schedule documentation classifies it as not
  directly comparable to the frozen final-policy boundary.

Therefore no production-independent evaluation helper was implemented.  An
implementation would need to decide the eleven-to-seven Hybrid reduction and
the exact emission condition; neither is authorized by current validated
semantics.

```text
BRIDGE_IMPLEMENTED: NO
BRIDGE_SOURCE: N/A
```

## 5. State-image construction and equivalence evidence

The field-level destination contract is unambiguous, but a source-to-destination
transformation is not.  The requested directed cases and 10,000 random cases
cannot establish equivalence without first inventing the missing collector
projection rule.  Running them against a newly chosen rule would test that new
rule, not reuse an existing validated bridge.

```text
STATE_IMAGE_EQUIVALENCE_CASES: 0
STATE_IMAGE_MISMATCHES: N/A
STATE_IMAGE_EQUIVALENCE: NOT_RUN
```

The result-root CSV records this as an intentionally unrun gate rather than a
zero-mismatch result.

## 6. Timing bridge evidence

`DssBistFaultTimeline` assigns each physical fault a completed-word cycle from
`SerialBistSchedule::arrivalCycle()`.  It is expressly reporting/model-derived
and has no collector ready/backpressure or state-mutation event.  The C++
collector/analyzer paths accept a complete fault vector and expose no cycle at
which a Final CA-LIVE image becomes policy-visible.

```text
COLLECTOR_TO_STATE_UPDATE_CYCLES: UNPROVEN
BIST_TO_STATE_TIMING: UNPROVEN
```

No one-cycle adapter, candidate-ready timestamp, or policy latency was used as
a substitute for the missing update timestamp.

## 7. T1 BIST schedule reuse assessment

```text
T1_BIST_SCHEDULE_REUSABLE: YES
```

The reusable component is the independently validated physical BIST schedule:
serial A -> B -> C -> D, completed-word fault acceptance,
`Fault::c / 256` word timing, starts `0/16384/32768/49152`, and completions
`16384/32768/49152/65536`.  `T1DateLatencyExperiment` and the current
`DssBistFaultTimeline` both use `SerialBistSchedule`; the latter is covered by
`tests/fault_address_bist_test.cpp`.

Nonreusable components are T1 retained-controller generation/candidate-ready
timestamps, ownership waits, candidate catchup, hidden slack, and provisional
post-BIST latency.  None is a Final CA-LIVE state-update event.

## 8. Remaining blocker and next authorized experiment

The remaining requirement is a validated collector interface/contract that:

1. consumes accepted physical BIST faults in order and defines duplicate,
   overflow, pivot, Hybrid, and full 13-bit-address treatment;
2. exposes a compact seven-record Final N2 analyzer projection with an exact
   relationship to any wider internal collector state; and
3. defines the rising edge at which that image is presented with
   `state_update_i` to the active Final CA-LIVE policy top.

Only after that contract exists may a bridge helper be implemented and its
directed plus 10,000-case equivalence gates run.  Only after semantic
equivalence and timing both close may the separate 10-case end-to-end bridge
smoke be authorized.  The realistic-BIST 100/10k/100k `L_post` experiments
remain unauthorized.

## 9. Preservation

No Final CA-LIVE RTL, CA-LIVE semantics, Phase4I artifact, historical T1
source, or historical result was changed.  This report does not reinterpret
historical candidate-readiness or state-relative policy measurements as a
workload-weighted system-visible `L_post` result.
