# Simulator-to-RTL priority compatibility audit

## Scope

The frozen simulator paired study compares `baseline=R,L,RB,B` with `alternative=R,RB,L,B` for the directional 2x2 V2 policy (`RS=2`, `CS=2`, `m=1`, maximum group borrowed spares 3). It is a simulator sensitivity experiment, not evidence that every hardware package has a selectable alternative priority.

## Six CA-LIVE implementations

| CA-LIVE case | Implementation selection behavior | Baseline-order relation | Applicability of P4 priority result |
| --- | --- | --- | --- |
| RC EARLY | `priority_rank_q` maps ranks to slots `1,0,3,2`; release slots 1/3, borrow slots 2/3 | exact hard-coded `R,L,RB,B` | direct policy-family match |
| G2X2 R EARLY | same rank-to-slot map `1,0,3,2` | hard-coded `R,L,RB,B` slot ordering | controller ordering matches; topology is row-only |
| L1X4 R EARLY | same rank-to-slot map, with topology-specific slot restrictions | hard-coded slot order, not the full directional borrowing topology | partial only |
| RC GROUP | scans/retains slots then performs deferred static GROUP decision | not an immediate sequential priority selector | not directly applicable |
| G2X2 R GROUP | scans/retains slots then deferred static GROUP decision | not an immediate sequential priority selector | not directly applicable |
| L1X4 R GROUP | scans/retains slots then deferred static GROUP decision | not an immediate sequential priority selector | not directly applicable |

The rank map is visible in the EARLY core sources, e.g. `rtl/G2X2_N2_RC_EARLY_CONTINUOUS_ANALYSIS_LIVE_STATE_reg/recam_dss_grid2x2_directional_rs2_cs2_m1_hyp02_early_live_state_core.sv` lines 47--51. The six frozen production sources expose no existing priority parameter for choosing the alternative order.

## Audit conclusion

`RTL_PRIORITY_PARAMETERIZABLE_EXISTING: NO`  
`SIMULATOR_RTL_PRIORITY_ALIGNMENT: PARTIAL`  
`FROZEN_HARDWARE_VALIDITY: QUALIFIED`

The qualification is an interpretation boundary, not a defect in the frozen hardware: CA-LIVE EARLY and GROUP are deliberately different policy implementations. Frozen N2/N3 PPA and latency results remain valid for their recorded RTL; the P4 repairability effect must not be generalized to the GROUP selector or the 1x4 topology.

## Decision

**Option A selected: keep frozen CA-LIVE hardware unchanged.** No full hardware re-synthesis is required merely to report the simulator sensitivity. If a future paper claims hardware realization of the alternative priority, the minimum authorized experiment should be an isolated G2X2 RC EARLY variant with an updated policy/oracle, directed priority witnesses, functional equivalence checks, and one representative 20 ns synthesis. It must not be presented as a six-case replacement without separate authorization.
