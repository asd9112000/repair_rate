# Phase 22 current-environment E3 functional execution record

## Scope and immutable inputs

Phase 22 invoked the controlled delivery-local runner exactly once each for
P0, P5, P6, and P7. The retained source snapshot identities were `c56e0d6`,
`f08a536`, `89c7114`, and `a581d09`, respectively. Each invocation verified
its retained source closure and the fixed-mask input before dispatch:

`experiments/E3_n3_pipeline/shared_data/N3_RC_GROUP_FIXED_MASK_EQUIVALENCE.csv`

SHA-256: `82015c82a1b6053b027c28cd7ccea108f2934ffbaeb9ded1cd4d79ba48a32d61`.

The observed toolchain was Verilator 4.028 (2020-02-06) and GCC 9.4.0. All
runtime material is isolated under
`/home/asd9112000/DATE2026_HANDOFF_RUNS/E3/functional_p0_p5_p6_p7/`.

## Observed result

`E3_CURRENT_ENV_FUNCTIONAL_EXECUTION_STATUS = FAIL`.

| Snapshot | Runner result | Observed stop point |
| --- | --- | --- |
| P0 | FAIL | Verilator rejected fixed producer argument `--binary` as an invalid option. |
| P5 | FAIL | Verilator rejected fixed producer argument `--binary` as an invalid option. |
| P6 | FAIL | Verilator rejected fixed producer argument `--binary` as an invalid option. |
| P7 | FAIL | Verilator rejected fixed producer argument `--binary` as an invalid option. |

The controlled runner wrote pre-build closure, fixed-mask, generated-header,
and exact-argv evidence for every case. The first producer command failed with
exit status 1 in every case. No generated header, binary, simulation output, or
runner completion marker was produced. No command parameter was changed and no
snapshot was rerun after observing the failure.

This is a current-environment tool-version compatibility failure, not evidence
of a retained RTL, fixed-mask, or historical-result mismatch. A future,
separately authorized phase may review a Verilator-4.028-compatible controlled
producer contract before attempting a new execution root.

## Comparison and provenance boundary

This attempted execution does not establish historical-equivalent functional
reproduction. P0/P5 historical functional comparison remains `NOT_COMPARED`;
P6/P7 raw-report comparison remains `NOT_IMPLEMENTED`. No DC synthesis,
PPA parser/comparison, or historical report comparison ran.
