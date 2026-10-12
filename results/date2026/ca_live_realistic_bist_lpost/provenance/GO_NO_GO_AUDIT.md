# CA-LIVE realistic-BIST Lpost Go/No-Go audit

## Disposition

```text
PHASE: DATE2026-CA-LIVE-REALISTIC-BIST-LPOST
BIST_SCHEDULE_PROVENANCE: PASS
BIST_MODEL_HAS_CA_LIVE_STATE_UPDATE_EQUIVALENT: NO
BIST_TO_STATE_UPDATE_BRIDGE: NONE
REALISTIC_BIST_LPOST: BLOCKED_BY_MISSING_BIST_TO_STATE_UPDATE_BRIDGE
```

No adapter, inferred one-cycle bridge, simulator change, or CA-LIVE RTL change
was made.  Consequently no phase corpus or latency statistics exist under this
result root.

## Preserved previous BIST-overlap evidence

| Field | Preserved evidence |
| --- | --- |
| Previous script/runner | `T1DateLatencyExperiment.cpp`; Make target `t1_date_latency_experiment_b` |
| Previous report | `docs/dss_execution/T1_DATE2026_GROUP_LATENCY_FORMAL_RESULTS.md` |
| Previous result root | `results/date2026/t1_group_latency` |
| Frozen commit | `8d29c71070f61227010aa4a74ff8ac0a0291af84` (`checkpoint: freeze canonical work before naming cleanup`) |
| Scenario / seed | `E0L_DATE_2X2_LATENCY_V1` / `20260914` |
| Timing model | `inc/BistOverlapTimingModel.hpp`, `src/BistOverlapTimingModel.cpp` |

The retained 1M summary is historical provisional-candidate evidence only:
`998446/1000000` fully hidden (`99.8446%`), mean exposed latency `0.003884`
cycles, and mean hidden slack `2859.315087` cycles.  It is not an Lpost
measurement and is not reused as one here.

The historical full raw 1M CSV cited by the frozen report,
`results/date2026/t1_group_latency/raw/formal_1m_groups.csv`, is not present in
the current checkout.  Its frozen recorded SHA-256 is
`784e1771cff947b90082576fb5798942c771b313a6e0cb1b7df9db7d1d210ba3`.
This availability limitation is not the primary blocker: the semantic bridge is
absent even with the preserved runner, model, report, and summaries.

## Audited BIST schedule

The historical timing contract is a completed-word serial sweep, A -> B -> C
-> D, with starts `0/16384/32768/49152`, completions
`16384/32768/49152/65536`, and group BIST completion at cycle `65536`.  It
uses 512 rows, 8192 physical columns, and a 256-bit word (32 words per row).
Its `FaultArrivalEvent` is derived from an accepted physical BIST fault and the
model derives retained-controller candidate readiness after four sweep edges.

`BistOverlapTimingModel` explicitly does not evaluate repair candidates,
allocate ledger resources, construct final-policy analyzer state, or integrate
with `HierarchicalRECAM`.  Its output is provisional candidate readiness, not
Final CA-LIVE `done_o` or solution readiness.

## Final CA-LIVE policy boundary

The canonical Final N2 CA-LIVE wrappers accept an already captured analyzer
state via `state_update_i` and `state_sa_i`.  They expose no raw BIST
accepted-fault input or BIST schedule; their externally supplied
`test_done_valid_i` is a policy-gating input, not a proven fault-to-state
collector transition.  Their contract measures from the registered accepted
state-generation update to solution ready.  The raw fault-to-state-update edge
is explicitly not implemented by these wrappers.

Audited frozen files and SHA-256 values:

| Final CA-LIVE file | SHA-256 |
| --- | --- |
| `rtl/G2X2_N2_RC_EARLY_CONTINUOUS_ANALYSIS_LIVE_STATE_reg/recam_dss_grid2x2_directional_rs2_cs2_m1_hyp02_early_live_state_core.sv` | `ad9abfbe5ee2ed31b63d0bcc46998a002bceae48360e684c300f02a27cd563b6` |
| `rtl/G2X2_N2_RC_EARLY_CONTINUOUS_ANALYSIS_LIVE_STATE_reg/recam_dss_grid2x2_directional_rs2_cs2_m1_hyp02_early_live_state_top.sv` | `706e90b26b98a90f3b26951932755eb80d2007092e0861f0339782fc80722adc` |
| `rtl/G2X2_N2_RC_GROUP_CONTINUOUS_ANALYSIS_LIVE_STATE_reg/recam_dss_hyp02_static_global_live_state_core.sv` | `745cf6a87a94ba82a658d1252ecdf2f69f6f007de5740803afd9719c5779bb90` |
| `rtl/G2X2_N2_RC_GROUP_CONTINUOUS_ANALYSIS_LIVE_STATE_reg/recam_dss_hyp02_static_global_live_state_top.sv` | `d2ddfeda78f9c3eaf6054a1c38ff2e50220bf5669f18928535bb4fbf6e6f29cf` |

These agree with `dss_latency/N2_CONTINUOUS_ANALYSIS/provenance/CA_LIVE_SOURCE_FREEZE.md`.

## Why the bridge is absent

1. The historical event is raw BIST fault arrival followed by retained
   candidate readiness; the Final CA-LIVE origin is an accepted analyzer-state
   generation update.
2. The historical model has no final-policy analyzer-state image or policy
   candidate payload to drive `state_sa_i` and `state_update_i`.
3. Historical candidate readiness is explicitly distinct from final solution
   readiness, final ledger resolution, and final commit.

Creating a timing-only one-cycle mapping would invent precisely the temporal
and data provenance the phase is intended to establish.  It is therefore
forbidden, rather than a permissible test harness simplification.

## Execution record

| Planned item | Status |
| --- | --- |
| Case-A direct CA-LIVE state-update schedule | Not found |
| Case-B BIST/fault to CA-LIVE state bridge | Not found |
| 100-case smoke | `NOT_RUN` |
| 10k validation | `NOT_RUN` |
| 100k formal corpus | `NOT_RUN` |
| Final CA-LIVE RTL modification | `NOT_MADE` |
