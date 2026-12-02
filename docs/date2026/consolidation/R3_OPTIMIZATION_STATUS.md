# R3 optimization status

## Evidence found

The R3 formal manifest is complete for its archived scope: RS=CS=3, seven F points (8 through 32), nine policies, 100000 groups per point, master seed `20260922`, and 6.3 million policy evaluations. Its search contract is demand-equivalence canonicalization plus reversible A-to-B-to-C-to-D DFS with incremental-ledger legality pruning; it explicitly records no cutoff and no heuristic fallback.

The aggregate and paired-result outputs are present under `results/date2026/repair_rate/r3_formal_group/{aggregate,manifest}`. The original raw-root path in the manifest names the historical working root, and raw per-policy sidecars are not co-located in this canonical checkout. No R3 plot package was found with the archived aggregate.

| Question | Status |
| --- | --- |
| Optimization code and formal-search contract | COMPLETE for archived R3 scope |
| Archived formal aggregate | COMPLETE |
| Raw-sidecar availability in canonical checkout | PARTIAL / external historical root referenced |
| Final analysis/paper closure | PARTIAL |
| Plot closure | NOT_FOUND |

`R3_CLOSURE_RECOMMENDATION: R3_NEEDS_ANALYSIS_ONLY`

This means provenance reconciliation and final interpretation/plot closure may proceed without rerunning the formal sweep. It does not claim the archived RS=CS=3 scope substitutes for other architectures or for RTL-calibrated repairability.
