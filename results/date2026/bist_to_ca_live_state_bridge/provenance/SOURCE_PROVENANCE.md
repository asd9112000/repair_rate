# Source provenance

## Canonical policy destination

- Pointer: `dss_final/CURRENT_N2_CANONICAL.md`
- EARLY top/core:
  `rtl/G2X2_N2_RC_EARLY_CONTINUOUS_ANALYSIS_LIVE_STATE_reg/`
- GROUP top/core:
  `rtl/G2X2_N2_RC_GROUP_CONTINUOUS_ANALYSIS_LIVE_STATE_reg/`
- Payload/scheduling contracts:
  `dss_latency/N2_CONTINUOUS_ANALYSIS/N2_CA_LIVE_ANALYZER_WIDTH_PROVENANCE.md`
  and `LIVE_STATE_INTERFACE_SCHEDULING_CONTRACT.md`

## BIST source and schedule

- `inc/FaultAddress.hpp`, `src/FaultAddress.cpp`: physical fault decode and
  `SerialBistSchedule`.
- `inc/DssBistFaultTimeline.hpp`, `src/DssBistFaultTimeline.cpp`: model-derived
  completed-word accepted-fault timeline.
- `tests/fault_address_bist_test.cpp`: directed BIST packet and A->B->C->D
  schedule coverage.
- Historical runner: `T1DateLatencyExperiment.cpp`, Make target
  `t1_date_latency_experiment_b`, freeze commit
  `8d29c71070f61227010aa4a74ff8ac0a0291af84`, seed `20260914`.

## Collector/analyzer candidates rejected as an exact bridge

- `SharedCollectorRecam` holds an internal state and permits eleven reachable
  Hybrid records; it does not export Final CA-LIVE's seven-entry projection.
- `DirectionalMultiConfigAnalyzer` exposes pivot/count and per-config DTOs,
  but does not export the full live Hybrid payload or a state-update edge.
- CA-LIVE validation harnesses generate/directly drive policy images; they do
  not derive those images from BIST accepted-fault streams.

The mismatch is semantic, not merely a missing file or utility function.
