# DATE2026 BIST-schedule post-BIST latency sensitivity

## 1. Research question

Under the evaluated serial T1 BIST schedule, how much Final CA-LIVE policy
latency remains exposed after BIST completes?  This is a workload/schedule
latency model, not an end-to-end RTL latency measurement.

```text
PHASE: DATE2026-BIST-SCHEDULE-LPOST-SENSITIVITY
FORMAL_CORPUS: 100000
SEED: 20260914
T_BIST_END: 65536 cycles
SUMMARY_RECOMPUTE_MATCH: PASS
```

## 2. Why full collector coupling is not required for this model

This phase intentionally does not construct a Final 272-bit image and does
not claim an accepted fault has a measured `state_update_i` relation.  The
unresolved collector-to-Final-state contract remains out of scope.  Instead,
the validated accepted-fault timestamp is combined with explicit assumed
`D_update` values.

```text
END_TO_END_COLLECTOR_COUPLING: OUT_OF_SCOPE_FOR_THIS_LATENCY_MODEL
COLLECTOR_BRIDGE_IMPLEMENTED: NO
```

This does not alter the exact realistic-BIST CA-LIVE result, which remains
blocked by missing collector coupling.

## 3. Reused T1 BIST schedule

The schedule-only runner is `BistScheduleLpostSensitivity.cpp`; it uses
`DynamicFaultGenerator`, `SerialBistSchedule`, and `DssBistFaultTimeline`.
It does not instantiate or call `BistOverlapTimingModel`.

| Item | Reused contract |
| --- | --- |
| frozen T1 commit | `8d29c71070f61227010aa4a74ff8ac0a0291af84` |
| traversal | serial A → B → C → D |
| accepted-fault marker | completed BIST word at `Fault::c / 256` |
| SA completion | A=16384, B=32768, C=49152, D=65536 |
| group completion | 65536 |

The focused `fault_address_bist_test` passed before S0 and S1.  No historical
candidate-ready timestamp, ownership wait, catch-up latency, hidden slack, or
historical `L_post` value is consumed.

## 4. Final CA-LIVE policy latency inputs

| Policy | Input used | Interpretation |
| --- | ---: | --- |
| EARLY | 4 cycles | conservative policy upper bound; not an exact mean |
| GROUP | 5 cycles | fixed policy-side latency at the accepted policy boundary |

## 5. Definition of `G_fault`

For each group, `T_last_fault` is the maximum accepted-fault cycle in the
materialized T1 timeline, `T_BIST_end=65536`, and:

```text
G_fault = T_BIST_end - T_last_fault
```

All 100,000 cases satisfied `G_fault >= 0`.

| Metric | Value (cycles) |
| --- | ---: |
| min / mean / median | 0 / 2869.269760 / 2177 |
| p5 / p95 / p99 / max | 167 / 7940 / 10898 / 16308 |
| `G_fault = 0` | 52 (0.0520%) |
| `G_fault < 4` | 183 (0.1830%) |
| `G_fault < 5` | 217 (0.2170%) |
| `G_fault < 8` | 316 (0.3160%) |
| `G_fault >= 4` | 99,817 (99.8170%) |
| `G_fault >= 5` | 99,783 (99.7830%) |
| `G_fault >= 8` | 99,684 (99.6840%) |

## 6. Definition of `D_update`

`D_update` is a modeled additional delay from the last accepted-fault timing
marker to availability of corresponding policy-visible state.  It is a
collector/state-update delay sensitivity, **not** a measured collector latency.
The sweep is 0, 1, 2, 4, and 8 cycles.

## 7. Equations

```text
GROUP_L_post = max(0, D_update + 5 - G_fault)
EARLY_L_post_UB = max(0, D_update + 4 - G_fault)
```

The `D_update=0` rows are ideal-update schedule estimates, not hardware
measurements.

## 8. Corpus

S0 ran 100 groups and passed formula extraction plus raw-CSV recomputation.
S1 ran 100,000 groups.  The workload exactly matches the existing T1 formal
generator configuration:

| Parameter | Value |
| --- | --- |
| fault count | 28 fixed per group; Uniform allocation = 7 per SA |
| spatial model | Mixed: 20% local clustering; 30% same-line branch; remainder independent |
| geometry | 512 rows × 8192 physical columns; 256-bit word |
| topology/layout | directional Grid2x2; Rs=2, Cs=2, m=1 |
| traversal | serial A → B → C → D, one completed word/cycle |
| accepted-fault definition | every generated physical fault, assigned `SerialBistSchedule::arrivalCycle()` by `DssBistFaultTimeline` |

```text
T1_SCHEDULE_REUSE: PASS
T1_WORKLOAD_MATCH: PASS
```

## 9. Final-fault SA distribution

| SA | Count | Percentage |
| --- | ---: | ---: |
| A | 0 | 0.000% |
| B | 0 | 0.000% |
| C | 0 | 0.000% |
| D | 100,000 | 100.000% |
| NO_ACCEPTED_FAULT | 0 | 0.000% |

This is expected for the frozen Uniform workload because every SA has seven
generated faults and D is scanned last.  Variation in `G_fault` comes from
the final D fault's physical BIST word position.

## 10. `D_update` sensitivity

| D_update | EARLY mean Lpost UB | EARLY median | EARLY P95 | EARLY zero % | GROUP mean Lpost | GROUP median | GROUP P95 | GROUP zero % |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0.004820 | 0 | 0 | 99.817% | 0.006990 | 0 | 0 | 99.783% |
| 1 | 0.006990 | 0 | 0 | 99.783% | 0.009510 | 0 | 0 | 99.748% |
| 2 | 0.009510 | 0 | 0 | 99.748% | 0.012330 | 0 | 0 | 99.718% |
| 4 | 0.015490 | 0 | 0 | 99.684% | 0.018990 | 0 | 0 | 99.650% |
| 8 | 0.031600 | 0 | 0 | 99.549% | 0.036420 | 0 | 0 | 99.518% |

The corresponding maxima are EARLY/GROUP = 4/5, 5/6, 6/7, 8/9, and 12/13
cycles for `D_update` = 0/1/2/4/8.  The raw histogram records the specified
EARLY bins 0–4/5+ and GROUP bins 0–5/6+.

Complete per-row statistics (all P99 values are zero):

| D_update | EARLY min / mean / median / P95 / P99 / max / zero % | GROUP min / mean / median / P95 / P99 / max / zero % |
|---:|---|---|
| 0 | 0 / 0.004820 / 0 / 0 / 0 / 4 / 99.817% | 0 / 0.006990 / 0 / 0 / 0 / 5 / 99.783% |
| 1 | 0 / 0.006990 / 0 / 0 / 0 / 5 / 99.783% | 0 / 0.009510 / 0 / 0 / 0 / 6 / 99.748% |
| 2 | 0 / 0.009510 / 0 / 0 / 0 / 6 / 99.748% | 0 / 0.012330 / 0 / 0 / 0 / 7 / 99.718% |
| 4 | 0 / 0.015490 / 0 / 0 / 0 / 8 / 99.684% | 0 / 0.018990 / 0 / 0 / 0 / 9 / 99.650% |
| 8 | 0 / 0.031600 / 0 / 0 / 0 / 12 / 99.549% | 0 / 0.036420 / 0 / 0 / 0 / 13 / 99.518% |

## 11. EARLY conservative upper bound

EARLY assigns four policy cycles to every group although the verified policy
latency can be 1–4 cycles.  Every EARLY result above is therefore a
conservative upper-bound post-BIST exposure, not an exact EARLY mean.

## 12. GROUP result

GROUP uses the fixed five-cycle Final CA-LIVE policy boundary.  For each
explicit `D_update` assumption, its schedule exposure is exact for this
model.  It is still not an end-to-end RTL-measured BIST latency.

## 13. Limitations

- No collector, 11→7 reduction, 272-bit state image, or `state_update_i`
  interface was introduced.
- `D_update` is a sensitivity parameter, not a measured implementation delay.
- The workload has fixed positive faults in every SA; its final-fault-SA
  distribution must not be generalized to another fault-count model.
- No synthesis, PPA, or Final CA-LIVE RTL simulation was run.

## 14. Paper/PPT-safe claims

Under the evaluated serial BIST schedule, most policy computation is hidden
before BIST completion.  With the ideal immediate-update schedule estimate
(`D_update=0`), mean post-BIST exposure is 0.004820 cycles for the
conservative EARLY bound and 0.006990 cycles for GROUP.

Define near-zero mean as at most **0.05 cycles**.  Both policies remain below
this threshold through the modeled `D_update=8` point (EARLY 0.031600;
GROUP 0.036420):

```text
NEAR_ZERO_MEAN_ROBUST: YES
MEDIAN_ZERO_FOR_ALL_D_UPDATE: YES
P95_ZERO_FOR_ALL_D_UPDATE: YES
```

These are workload-based schedule-model statements, not measured collector or
RTL end-to-end latency claims.
