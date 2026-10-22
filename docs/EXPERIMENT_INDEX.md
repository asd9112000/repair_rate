# DATE2026 Experiment Index

`PLANNED` is not `IMPORTED_UNVALIDATED`, and neither status is `VALIDATED`.
E6 has imported source, selected historical evidence, and provenance, but no
delivery-tree build, link, replay, or validation output.  E0--E5 contain no
imported experiment material.

| Unit | Frozen scope | Status |
| --- | --- | --- |
| E0 | Six-case static raw / analysis / plotting | PLANNED |
| E1 | N2 matched 6+1 hardware | PLANNED |
| E2 | Hardware-optimization ablation / RQ4 | PLANNED |
| E3 | N3 pipeline-depth | PLANNED |
| E4 | Latency | PLANNED |
| E5 | R3 formal repair rate | PLANNED |
| E6 | Priority sensitivity | IMPORTED_UNVALIDATED |

Future imports must name the unit, source commit, evidence commit, file-level
manifest, and validation state.  A historical result may support provenance,
but it does not become a newly validated delivery result merely by import.

For E6 locations, execution boundary, and the historical-versus-reconstructed
runner distinction, see
[E6 Priority Sensitivity](../experiments/E6_priority/README.md).
