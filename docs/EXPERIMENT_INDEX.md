# DATE2026 Experiment Index

`PLANNED` is not `IMPORTED_UNVALIDATED`, and neither status is generally
`VALIDATED`. E6 has imported source, selected historical evidence, and
provenance; its documented P2-compatible 1k gate is separately recorded below.
E0 and E3--E5 contain no imported experiment material. E2 retains a bounded noncanonical ablation source/evidence package only.

| Unit | Frozen scope | Status |
| --- | --- | --- |
| E0 | Six-case static raw / analysis / plotting | PLANNED |
| E1 | N2 matched 6+1 hardware | Tier A is the primary delivery-local result set: content-verified snapshots and current-environment 20 ns synthesis recorded; 33 observed numeric matches do not resolve historical equivalence. Tier B retains eight postdated candidate closures as supporting historical evidence only, source identity unresolved and execution-ineligible; Tier C excluded. See experiments/E1_n2_6plus1/README.md and STATUS.md. |
| E2 | Hardware-optimization ablation / RQ4 | IMPORTED_UNVALIDATED; EVIDENCE_RETENTION_ONLY; noncanonical G2X2 N2 pre-optimization ablation, not delivery-executable |
| E3 | N3 pipeline-depth | PRIMARY_HISTORICAL_RESULT_WITH_RECONSTRUCTED_EXECUTION_INPUTS; versioned P0/P5/P6/P7 sources, fixed-mask input, P6/P7 evidence retained; Phase 22 FAIL: Verilator 4.028 rejected `--binary` before RTL elaboration; Phase 23 compatible-contract retry FAIL: runtime-local `--Mdir` parent absent before generated output; Phase 23.2 current-environment functional run PASS: P0/P5/P6/P7 completed Verilator, runtime-local Make/C++, and 1000-vector binaries. Phase 24 adds a hash-verified P6/P7 historical-evidence parser/comparator interface only. Phase 26 adds a fail-closed P6/P7 10/15/20/25 ns synthesis dry-run planner and future report adapter; DC execution remains deliberately disabled. Raw-report provenance, historical-equivalent PPA, and a current PPA table remain unresolved. P0/P5 execution comparison remains NOT_COMPARED. See experiments/E3_n3_pipeline/README.md, STATUS.md, workflow/functional/RUNNER.md, workflow/ppa/README.md, validation/PHASE23POINT2_CURRENT_ENV_FUNCTIONAL_EXECUTION_MDIR_RETRY.md, validation/PHASE24_P6_P7_ORACLE_PARSER_COMPARATOR.md, and validation/PHASE26_P6_P7_SYNTHESIS_RUNNER_DRY_RUN.md. |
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

For E2 retention scope, historical-oracle boundary, and entry-point limitations, see [E2 Optimization Ablation](../experiments/E2_hardware_optimization/README.md).
