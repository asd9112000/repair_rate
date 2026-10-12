# DATE2026 N2 collector to CA-LIVE state contract

## 1. Problem statement

This audit asks whether an accepted physical BIST fault can be carried through
the repository's collector/analyzer models into the exact Final N2 CA-LIVE
state image, and at which edge that image must assert `state_update_i`.
It is an audit only: no simulation, RTL modification, or new reduction rule
was performed.

```text
PHASE: DATE2026-N2-COLLECTOR-CA-LIVE-CONTRACT
FINAL_CA_LIVE_TEST_IMAGE_SOURCE: C
FINAL_CA_LIVE_END_TO_END_COLLECTOR_COUPLING: NOT_PROVEN
SEMANTIC_BRIDGE_CONTRACT: NOT_PROVEN
```

`C` means that the Final-policy test closure supplies semantic state directly
or generates it from deterministic seeds/candidate images.  It is not a
criticism of the policy RTL: the frozen policy boundary deliberately leaves the
raw collector upstream.

## 2. Final 272-bit contract

`dss_final/CURRENT_N2_CANONICAL.md` selects
`rtl/*_CONTINUOUS_ANALYSIS_LIVE_STATE_reg`.  The source-freeze manifest is
`dss_latency/N2_CONTINUOUS_ANALYSIS/provenance/CA_LIVE_SOURCE_FREEZE.md`.
The active-SA projection is carried by individual ports, not a packed port.

| Field | Bits | Contract |
| --- | ---: | --- |
| `pivot_valid_i` | 5 | compact pivot prefix |
| `pivot_rows_flat_i` | 45 | five 9-bit rows |
| `pivot_cols_flat_i` | 65 | five 13-bit physical columns |
| six threshold masks | 30 | row/column relation counts |
| `hybrid_valid_i` | 7 | seven Hybrid slots |
| `hybrid_pointer_flat_i` | 21 | seven 3-bit pivot pointers |
| `hybrid_descriptor_i` | 7 | same-row/differing-column vs. same-column/differing-row |
| `hybrid_differing_flat_i` | 91 | seven 13-bit differing addresses; rows zero-extend |
| `conventional_overflow_i` | 1 | sticky overflow qualification |
| **Total** | **272** | one active-SA analyzer image |

The historical 204-bit boundary is not substitutable: the current physical
column and differing-address fields are 13 bits.  `state_update_i` and
`state_sa_i` select the image's policy update; `test_done_valid_i` and
`test_done_sa_i` are separate gating events.

## 3. Origin of the 7-Hybrid bound

The exact frozen input boundary is
`rtl/recam/recam_shared_config_analyzer.sv` (`HYBRID_ENTRIES=7`).
`docs_verilog/PHASE3B_ANALYZER_INTERFACE.md` and
`docs/dss_execution/H2_RS3_CS3_M1_HARDWARE_SIZING.md` derive seven as the
largest old 3R2C/2R3C role-union envelope:

```text
Rs(Cs-1) + Cs(Rs-1) = 3(2-1) + 2(3-1) = 7
```

Thus the classification is an historical analyzer-input-boundary /
role-union sizing assumption, not a demonstrated universal retained-collector
compression limit.

```text
SEVEN_HYBRID_BOUND_ORIGIN: historical frozen analyzer input boundary;
  maximum declared 3R2C/2R3C role-union envelope
SEVEN_HYBRID_BOUND_PROOF: PARTIAL
N2_HYBRID_BOUND_EVIDENCE: formula and interface are proven; their use as a
  lossless bound for the wider collector is disproven by source-reachable
  greater-than-seven views.
```

The decisive reconciliation in
`docs/dss_execution/S1GA2C_HISTORICAL_V2_CAPACITY_CONTRACT_RECONCILIATION.md`
documents a reachable Config-2 construction with three pivots and nine Hybrid
records (`H0..H8`) surviving its Must filter.  Therefore seven cannot be a
universal lossless view bound.

## 4. SharedCollectorRecam 11-Hybrid semantics

`inc/SharedCollectorRecam.hpp` defines
`kDirectionalSharedCollectorHybridEntries = 11` and
`src/SharedCollectorRecam.cpp` implements a greedy retained state:

- `SharedFaultState` owns pivots, insertion-ordered related Hybrid records,
  buffer faults, row/column counts, per-pivot counts, and overflow;
- a fault relates to the first matching pivot by row, otherwise by column;
- exceeded relation limits erase records of that pivot/relation kind;
- a twelfth retained Hybrid is rejected and sets overflow.

The source comment explicitly states that eleven records are reachable and
that seven is a legacy analyzer input width, not collector capacity.  Hybrid
records retain a physical `Fault`, pivot index, and row-different descriptor;
order is observable because analysis iterates the retained vector.  They are
not declared redundant, superseded, or pre-canonicalized into an exported
Final image.

```text
SHARED_COLLECTOR_HYBRID_CAPACITY: 11
SHARED_COLLECTOR_HYBRID_SEMANTICS: greedy shared retained collector state,
  ordered and analyzed per request; not an exported Final CA-LIVE image
COLLECTOR_11_IS_SAME_ABSTRACTION_AS_CA_LIVE_7: NO
EXPECTED_TRANSFORMATION_STAGE: no implemented stage.  A valid future bridge
  would require an authoritative accepted-fault-to-Final-analyzer constructor,
  not arbitrary packing or truncation of collector records.
```

The historical Model-B2 RTL corroborates the distinction: its
`early_noscratch_top.sv` retains eleven and comments that seven was historical
standalone analyzer input capacity.

## 5. Whether 11 and 7 are the same abstraction

They are not.  The source reconciliation records historical allocated capacity
14, default-reachable capacity 11, and Config-local visible maxima of 8 or 9
for five ConfigIDs.  That collector has membership/Must behavior; the frozen
seven-slot analyzer receives seven untagged entries and has no corresponding
collector store or membership-filter stage.  A selected view of at most seven
may be encodable conditionally, but that does not define a complete per-SA
Final snapshot and cannot encode the documented nine-record view.

## 6. Existing transform/oracle audit

The C++ collector and analyzer paths were searched for Hybrid compaction,
deduplication, normalization, reduction, projection, and Final-state packing;
repository history was also searched for the relevant capacity declarations.
No implementation takes a wider collector state and emits the exact Final
five-pivot/seven-Hybrid/272-bit bundle.  The existing
`DirectionalMultiConfigAnalyzer` and `RECAMSolverAdapter` provide
configuration results/DTOs, not the complete Final Hybrid payload and no
policy-visible update event.

```text
EXISTING_11_TO_7_TRANSFORM: NO
FAULTSET_TO_FINAL_ANALYZER_STATE_ORACLE: NO
```

The test-source audit independently supports this boundary:

| Test family | Exact source evidence | Image origin | Classification |
| --- | --- | --- | --- |
| EARLY lockstep | `tb_n2_ca_live_early_lockstep.cpp:random_image()` and its top | random 16x5 candidate image | C, not a raw-fault image |
| GROUP full/lockstep | `tb_n2_ca_live_group_full_top.sv:tb_n2_ca_live_group_state_source` | 8-bit seed expanded into direct analyzer ports | C |
| directed/preemption | `tb_ca_live_{early,group}_directed.*`, `tb_n2_ca_live_*_directed.cpp` | direct policy controls and synthetic harness state | C |
| latency/equivalence/state-relative | `tb_ca_latency_*.cpp`, `tb_n2_ca_*_equivalence.*`, `tb_n2_ca_live_state_relative.*` | deterministic seeds/candidate images | C |
| policy decision latency | `tb_n2_policy_decision_latency.cpp:makeSnapshot()/driveSnapshot()` | constrained-random legal 272-bit semantic Snapshot | C |
| source-freeze verification | `CA_LIVE_SOURCE_FREEZE.md` | hashes the policy/test closure; it names no collector | C boundary preserved |

No audited Final N2 functional test is category A, B, D, or E.  None proves
the chain `physical fault set -> collector -> exact image -> state_update_i`.

The frozen functional source inventory is exhaustive for the Final N2
CA-LIVE closure named by `CA_LIVE_SOURCE_FREEZE.md`; every harness below is
therefore covered by classification C.

| Final policy family | Frozen functional source files | Why it is C |
| --- | --- | --- |
| EARLY | `tb_n2_ca_live_early_lockstep_top.sv`, `tb_n2_ca_live_early_lockstep.cpp`, `tb_n2_ca_live_early_directed.cpp` | candidate-image randomization or direct directed controls; no `Fault`/collector producer |
| GROUP | `tb_n2_ca_live_group_lockstep_top.sv`, `tb_n2_ca_live_group_lockstep.cpp`, `tb_n2_ca_live_group_directed.cpp`, `tb_n2_ca_live_group_full_top.sv`, `tb_n2_ca_live_group_full_top.cpp` | seed-expanded direct port state or direct controls; no `Fault`/collector producer |
| CA support/latency | `tb_ca_latency_early.cpp`, `tb_ca_latency_group.cpp`, `tb_n2_ca_{early,group}_equivalence.{cpp,sv}`, `tb_n2_ca_group_full_top.{cpp,sv}`, `tb_n2_ca_live_state_relative.{cpp,sv}`, `ca_live_state_relative_recompute.cpp` | deterministic candidate/seed/state-relative replay, rather than a physical-fault image constructor |
| policy latency | `tb_n2_policy_decision_latency_top.sv`, `tb_n2_policy_decision_latency.cpp` | `makeSnapshot()` constructs a legal semantic Snapshot and `driveSnapshot()` writes direct ports |

## 7. Selected semantic bridge

No bridge is selected or implemented.  Selecting first seven, last seven,
or a deduplicated subset would invent both the reduction semantics and Hybrid
ordering.  It would also fail to preserve documented greater-than-seven
source states.

```text
BRIDGE_IMPLEMENTED: NO
BRIDGE_SOURCE: N/A
```

## 8. Equivalence validation

The directed set and 10,000-state corpus are intentionally not run.  Without
an independent authoritative Final-state oracle, any newly written comparison
would only compare a new rule against itself.  No numerical `L_post` output
was created.

```text
STATE_IMAGE_CASES: 0
STATE_IMAGE_MISMATCHES: N/A
STATE_IMAGE_EQUIVALENCE: NOT_RUN
COLLECTOR_GT7_CASES: NOT_RUN
FINAL_HYBRID_EQ7_CASES: NOT_RUN
WIDE_COLUMN_CASES: NOT_RUN
OVERFLOW_CASES: NOT_RUN
```

The nonzero historical counterexample is evidence of incompatibility, not
bridge-equivalence coverage.

## 9. Update-event rule

The Final CA-LIVE RTL proves behavior *after* an active-SA update: the update
wins over candidate/commit activity, suppresses old-generation results and
GROUP map writes, and restarts the configuration scan.  It does not include a
raw collector nor define which collector mutation emits `state_update_i`.

```text
CA_LIVE_UPDATE_EVENT_RULE: NOT_DEFINED_AT_COLLECTOR_BOUNDARY
UNCHANGED_IMAGE_UPDATE_BEHAVIOR: NOT_PROVEN
STATE_UPDATE_EVENT_RULE_STATUS: OPEN
```

In particular, there is no evidence whether a fault that leaves a canonical
image unchanged still pulses the policy update.

## 10. Cycle timing rule

`DssBistFaultTimeline` supplies completed-word accepted-fault timing, but no
clocked collector-to-policy adapter.  The C++ collector consumes a full fault
vector and provides no policy-visible cycle.  Therefore an accepted event at
cycle C must not be assumed to update at C+1.

```text
STATE_UPDATE_CYCLE_CONTRACT: UNPROVEN
COLLECTOR_TO_STATE_UPDATE_CYCLES: UNPROVEN
STATE_UPDATE_CYCLE_TIMING: OPEN
```

## 11. T1 integration plan

The reusable T1 components remain the serial `A -> B -> C -> D` traversal,
physical `Fault::c / 256` completed-word mapping, and SA completions
16384/32768/49152/65536.  Candidate-ready timestamps, ownership waits,
catch-up latency, hidden slack, and provisional `L_post` remain non-reusable.

Once an authoritative state constructor and event/cycle contract exist, the
future bridge must map each accepted event in T1 order to a full 272-bit image
and its proven update edge.  Only then may the authorized 10-case smoke and
later 100/10k/100k realistic-BIST study run.

```text
T1_BIST_SCHEDULE_REUSABLE: YES
T1_TO_STATE_UPDATE_MAPPING: OPEN; requires the missing image and cycle
  contracts
```

## 12. Remaining blocker

```text
STATE_IMAGE_SEMANTICS: OPEN
REALISTIC_BIST_LPOST: STILL_BLOCKED
```

The exact blocker is the absence of an authoritative, lossless accepted-fault
to Final-272-bit constructor.  The 11-record collector and seven-slot Final
analyzer are incompatible at the documented abstraction boundary, and no
existing source defines the event or timing adaptor.  No RTL, CA-LIVE
semantics, Phase4I artifact, or T1 source changed in this audit.
