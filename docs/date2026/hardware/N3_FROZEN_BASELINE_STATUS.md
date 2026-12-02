# N3 frozen baseline status

Frozen baseline: `G2X2_N3_RC_GROUP_CA_LIVE`, milestone `22a1186720d0092f5f40840e80c392b146aafb56`, merged through `65e6b5393024ea0cde1c9e90d15fbd346699adac`.

| Property | Verified status |
| --- | --- |
| Source freeze | PASS; seven production RTL hashes verified |
| Architecture | RS=3, CS=3, m=1; MAX_K=7; 17 Hybrid entries; PatternID width 6; four active SA configurations |
| Retained state | analyzer payload 524 b; GROUP candidate store 112 b; reconstruction 656 b; private pivot 616 b; metadata 40 b |
| Functional/oracle checks | COMPLETE; group-selector oracle 65536 masks / 0 mismatches, reconstruction oracle 0 mismatches |
| Policy latency | fixed 5 cycles; 10k GENERAL control histogram `5:10000` |
| 20 ns synthesis | COMPLETE, **setup failed** |
| Area / GE | 685591.004318 um2 / 68702.0006 |
| Comb / sequential area / cells | 640132.420814 / 45458.583504 um2 / 27448 |
| Timing | WNS -24.41 ns; TNS -2736.25 ns; critical path 44.23 ns; 119 setup-violating paths |
| Critical path | `core/active_sa_q_reg[1]` to candidate-store register, through decode/analyzer/candidate-store write cone |

The 10k GENERAL control result validates the controller/latency contract only. It is not a repair-rate experiment and must not be used as one.

`N3_20NS_CLOSED: NO`  
`N3_FROZEN_BASELINE_VALID: YES`
