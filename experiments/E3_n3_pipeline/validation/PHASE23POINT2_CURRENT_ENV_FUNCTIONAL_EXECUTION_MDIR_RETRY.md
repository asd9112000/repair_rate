# Phase 23.2 current-environment E3 functional Mdir retry

## Scope and immutable inputs

Phase 23.2 invoked the delivery-local controlled functional runner exactly once
for P0, P5, P6, and P7 with the repository-defined `verilator --cc --sv --exe`
producer and case-local `--Mdir` contract. The exact entry point and fixed
arguments are documented in `workflow/functional/RUNNER.md`.

Before dispatch, all four retained `provenance/SOURCE_SHA256.csv` closures and
the delivery-local fixed-mask input passed the runner's SHA-256 validation. The
fixed mask was:

`experiments/E3_n3_pipeline/shared_data/N3_RC_GROUP_FIXED_MASK_EQUIVALENCE.csv`

SHA-256: `82015c82a1b6053b027c28cd7ccea108f2934ffbaeb9ded1cd4d79ba48a32d61`.

The current toolchain was Verilator 4.028, GNU Make 4.2.1, and g++ 9.4.0.
All generated headers, generated Makefiles, object files, binaries, runner
plans, staged fixed masks, and combined runner output remain only below the
fresh external runtime root:

`/home/asd9112000/DATE2026_HANDOFF_RUNS/E3/functional_p0_p5_p6_p7_verilator_mdir_retry/`

## Observed current-environment result

`E3_CURRENT_ENV_FUNCTIONAL_EXECUTION_STATUS = PASS`.

| Snapshot | Verilator | Runtime-local Make/C++ | Binary | Functional result |
| --- | --- | --- | --- | --- |
| P0 | PASS | PASS | PASS | 1000-vector lockstep PASS; `mismatches=0`. |
| P5 | PASS | PASS | PASS | 1000-vector lockstep PASS; `mismatches=0`. |
| P6 | PASS | PASS | PASS | 1000-vector lockstep PASS; `mismatches=0`. |
| P7 | PASS | PASS | PASS | 1000-vector lockstep PASS; `mismatches=0`. |

For every case, the runner created exactly the case-local
`generated_headers` parent before Verilator. Verilator then created the
configured `generated_headers/verilator` Mdir, including the generated top
header and Makefile. The runner used the fixed runtime-local Make invocation
and the fixed binary invocation with argument `1000`; each case wrote its
`EXECUTION_DISPATCH.json` marker after all three commands returned successfully.
No `--binary` producer option was used.

## Interpretation boundary

This is current-environment functional evidence only. It does not establish
historical-equivalent reproduction, source-identity equivalence beyond the
retained hash-verified closures, timing, area, PPA, or synthesis validation.
P0/P5 historical functional comparison remains `NOT_COMPARED`. P6/P7 raw
report parser/comparison remains `NOT_IMPLEMENTED`. Historical-equivalent
functional reproduction remains `UNRESOLVED`. No DC synthesis or PPA parser or
comparison ran in this phase.
