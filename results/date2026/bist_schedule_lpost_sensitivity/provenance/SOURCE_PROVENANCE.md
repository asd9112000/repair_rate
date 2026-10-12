# Source provenance

| Role | Source |
| --- | --- |
| schedule-only runner | `BistScheduleLpostSensitivity.cpp` |
| frozen T1 workload reference | `T1DateLatencyExperiment.cpp:frozenDateConfig()` |
| deterministic fault generator | `src/DynamicFaultGenerator.cpp` |
| serial word schedule | `inc/FaultAddress.hpp`, `src/FaultAddress.cpp` |
| accepted-fault materialization | `inc/DssBistFaultTimeline.hpp`, `src/DssBistFaultTimeline.cpp` |
| schedule test | `tests/fault_address_bist_test.cpp` |
| policy inputs | Final CA-LIVE latency closure, 4-cycle EARLY upper bound and fixed 5-cycle GROUP boundary |

Excluded by design: `BistOverlapTimingModel`, historical candidate readiness,
collector projection, 272-bit state images, and Final CA-LIVE RTL execution.
