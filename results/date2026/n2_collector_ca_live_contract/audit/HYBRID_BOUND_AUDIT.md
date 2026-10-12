# Hybrid bound audit

| Item | Finding | Evidence |
| --- | --- | --- |
| Final input width | 7 Hybrid slots | `rtl/recam/recam_shared_config_analyzer.sv` |
| Origin | old 3R2C/2R3C role-union envelope | `docs_verilog/PHASE3B_ANALYZER_INTERFACE.md`, `H2_RS3_CS3_M1_HARDWARE_SIZING.md` |
| Formula | `3(2-1)+2(3-1)=7` | same sources |
| Universal collector proof | no | `S1GA2C_HISTORICAL_V2_CAPACITY_CONTRACT_RECONCILIATION.md` CE-C2 |
| Reachable counterexample | Config-2 sees H0..H8 (nine records) | S1GA2C sections 7, 12--16 |

```text
SEVEN_HYBRID_BOUND_PROOF: PARTIAL
EXISTING_11_TO_7_TRANSFORM: NO
```
