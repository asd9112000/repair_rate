# DATE2026 Experiment Index

`PLANNED` is not `IMPORTED_UNVALIDATED`, and neither status is generally
`VALIDATED`. E6 has imported source, selected historical evidence, and
provenance; its documented P2-compatible 1k gate is separately recorded below.
E0--E5 contain no imported experiment material.

| Unit | Frozen scope | Status |
| --- | --- | --- |
| E0 | Six-case static raw / analysis / plotting | PLANNED |
| E1 | N2 matched 6+1 hardware | Seven physical RTL case trees retained: Tier A current-environment synthesis recorded; Tier B has eight postdated candidate closures, evidence-only/source identity unresolved and execution-ineligible; Tier C excluded; historical equivalence unresolved |
| E2 | Hardware-optimization ablation / RQ4 | PLANNED |
| E3 | N3 pipeline-depth | PLANNED |
| E4 | Latency | PLANNED |
| E5 | R3 formal repair rate | PLANNED |
| E6 | Priority sensitivity | IMPORTED_UNVALIDATED; G5_P2_COMPATIBLE_1K=PASS (narrow scope) |

Future imports must name the unit, source commit, evidence commit, file-level
manifest, and validation state.  A historical result may support provenance,
but it does not become a newly validated delivery result merely by import.

For E6 locations, execution boundary, and the historical-versus-reconstructed
runner distinction, see
[E6 Priority Sensitivity](../experiments/E6_priority/README.md). The exact
completed 1k replay scope, evidence, and limitations are recorded in
[`E6_G5_P2_1K.md`](validation/E6_G5_P2_1K.md).
