# Phase 23 current-environment E3 functional execution retry

## Scope and immutable contract

Phase 23 invoked the delivery-local controlled runner exactly once each for
P0, P5, P6, and P7 with the Verilator-4.028-compatible `--cc --sv --exe`
producer contract. Source closures and the retained fixed-mask input were
verified before dispatch. The fixed mask remains:

`experiments/E3_n3_pipeline/shared_data/N3_RC_GROUP_FIXED_MASK_EQUIVALENCE.csv`

SHA-256: `82015c82a1b6053b027c28cd7ccea108f2934ffbaeb9ded1cd4d79ba48a32d61`.

The observed toolchain was Verilator 4.028, GNU Make 4.2.1, and GCC 9.4.0.
All runtime evidence is retained under
`/home/asd9112000/DATE2026_HANDOFF_RUNS/E3/functional_p0_p5_p6_p7_verilator_cc_retry/`.

## Observed result

`E3_CURRENT_ENV_FUNCTIONAL_EXECUTION_STATUS = FAIL`.

| Snapshot | Verilator | Make/C++ | Binary | Observed stop point |
| --- | --- | --- | --- | --- |
| P0 | FAIL | NOT_REACHED | NOT_REACHED | Could not write runtime-local `.../generated_headers/verilator/Vrecam_dss_n3_rc_group_live_state_top__Syms.cpp`. |
| P5 | FAIL | NOT_REACHED | NOT_REACHED | Same runtime-local generated-output directory failure. |
| P6 | FAIL | NOT_REACHED | NOT_REACHED | Same runtime-local generated-output directory failure. |
| P7 | FAIL | NOT_REACHED | NOT_REACHED | Same runtime-local generated-output directory failure. |

The retry passed the Phase 22 option-parser blocker: `--binary` was absent and
was not rejected. It then stopped because the runner created the case root but
did not create the parent of the configured `--Mdir` before invoking Verilator.
Verilator's local help specifies that parent directories must already exist.
No generated output, Makefile, C++ build product, binary, simulation output, or
runner completion marker was produced. No source, mask, compile flag, binary
argument, or snapshot was changed after observing this result.

The exact runner invocation, fixed argument vectors, hash-verified closure,
runtime-staged mask, combined inherited stdout/stderr, timestamps, and exit
status are retained per case. The current runner does not separately redirect
child streams, so the preserved runner stdout/stderr must not be attributed to
a later Make or binary stage that was not reached.

## Boundary

This failure does not revise the Phase 22 conclusion: `--binary` was rejected
before RTL elaboration. It also does not establish successful RTL elaboration
for this retry: the compatible command advanced to generated-output creation
but did not complete. P0/P5 historical functional comparison remains
`NOT_COMPARED`; P6/P7 raw-report comparison remains `NOT_IMPLEMENTED`; E3
historical-equivalent functional reproduction remains `UNRESOLVED`. No DC
synthesis or PPA parser/comparison ran.
