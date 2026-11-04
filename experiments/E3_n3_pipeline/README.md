# E3 — N3 pipeline-depth historical evidence

## Status

`PRIMARY_HISTORICAL_RESULT_WITH_RECONSTRUCTED_EXECUTION_INPUTS`

E3 retains versioned P0/P5/P6/P7 N3 pipeline-depth source snapshots, the
hash-verified historical fixed-mask input, and bounded P6/P7 historical timing
evidence. Delivery also records bounded current-environment functional and
P6/P7 synthesis execution; neither record establishes historical-equivalent
reproduction or PPA.

## Retained source and evidence boundary

- P0/P5/P6/P7 are separately retained versioned source snapshots.
- P5/P6/P7 Tcl files are `RECONSTRUCTED_REPRODUCTION_INPUT`, not historical original runners.
- The fixed-mask input is a hash-verified historical input with 24 direct retained testbench consumers.
- P6/P7 summaries are retained tracked historical evidence.
- P6/P7 raw reports are retained byte-for-byte as `HASH_LOCKED_RAW_REPORT_PROVENANCE_UNRESOLVED`; they are not execution-validated oracle data.

## Functional entry point

The repository-relative functional runner verifies a selected P0/P5/P6/P7
source closure and the fixed-mask hash before writing a case-local build plan.
Its controlled `--execute` path accepts only fixed repository-defined command
vectors and runtime-local outputs. The recorded Phase 23.2 current-environment
run completed its bounded functional build and simulation scope; see
[functional runner](workflow/functional/RUNNER.md).

The first controlled current-environment attempt is recorded as `FAIL`: the
installed Verilator 4.028 rejected the runner's fixed `--binary` producer
argument before generated output or simulation. See the
[Phase 22 validation record](validation/PHASE22_CURRENT_ENV_FUNCTIONAL_EXECUTION.md).

The runner uses the Verilator-4.028-compatible `--cc --sv --exe` producer plus
runtime-local generated Makefile contract. Phase 23.2 completed one controlled
current-environment functional run for each P0/P5/P6/P7 retained closure; see
[the Phase 23.2 validation record](validation/PHASE23POINT2_CURRENT_ENV_FUNCTIONAL_EXECUTION_MDIR_RETRY.md).

The Phase 23 retry is recorded as `FAIL`: the compatible producer passed the
former option-parser block but could not write its runtime-local generated
output because the runner had not created the `--Mdir` parent. See the
[Phase 23 validation record](validation/PHASE23_CURRENT_ENV_FUNCTIONAL_EXECUTION_RETRY.md).

## Execution and comparison boundary

The E3 functional entry point is `CURRENT_ENVIRONMENT_FUNCTIONAL_EXECUTION_PASS`
for the recorded P0/P5/P6/P7 fixed-contract run. This does not qualify a
historical-equivalent functional environment, synthesis environment, parser, or
comparator. P0/P5 execution comparison remains `NOT_COMPARED`. P6/P7 has a
delivery-local hash-verified parser/comparator interface and a fail-closed
current-environment synthesis runner; Phase 28 recorded P6/P7 DC execution and
field-level comparison without a numerical or historical-equivalent PPA claim; see [the P6/P7 workflow](workflow/ppa/README.md),
[Phase 24 validation](validation/PHASE24_P6_P7_ORACLE_PARSER_COMPARATOR.md), and
[Phase 28 validation](validation/PHASE28_P6_P7_CURRENT_ENVIRONMENT_SYNTHESIS.md).

The delivery-local execution interfaces are authoritative. The retained
[canonical DC reference](../../docs/reference/canonical_DC_prompt.md) is
historical reference material only; see [the DC-reference guide](../../docs/EDA_DC_REFERENCE.md)
and [the Phase 34 closure record](validation/PHASE34_CURRENT_ENVIRONMENT_CLOSURE_AND_HANDOFF.md).

See [status](STATUS.md), [import inventory](metadata/IMPORT_INVENTORY.csv), and [provenance](metadata/PROVENANCE.md).
