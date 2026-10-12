# BIST-schedule post-BIST latency sensitivity

```text
PHASE: DATE2026-BIST-SCHEDULE-LPOST-SENSITIVITY
FORMAL_CORPUS: 100000
SEED: 20260914
T1_SCHEDULE_REUSE: PASS
T1_WORKLOAD_MATCH: PASS
SUMMARY_RECOMPUTE_MATCH: PASS
```

This is a workload-based timing sensitivity model using accepted-fault timing
and fixed Final CA-LIVE policy-cycle inputs.  It deliberately excludes
collector-to-state coupling and does not provide end-to-end RTL latency.
