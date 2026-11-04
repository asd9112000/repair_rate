# E3 status

- Result classification: `PRIMARY_HISTORICAL_RESULT_WITH_RECONSTRUCTED_EXECUTION_INPUTS`.
- Functional runner entry point: `CURRENT_ENVIRONMENT_FUNCTIONAL_EXECUTION_PASS`; see `workflow/functional/RUNNER.md` and `validation/PHASE23POINT2_CURRENT_ENV_FUNCTIONAL_EXECUTION_MDIR_RETRY.md`.
- Execution entry point: controlled `--execute` accepts only fixed repository-defined argument vectors and a new approved runtime root; one P0/P5/P6/P7 current-environment run completed successfully in Phase 23.2.
- Current-environment functional execution: `FAIL` in Phase 22; Verilator 4.028 rejected the fixed `--binary` producer argument before build. See `validation/PHASE22_CURRENT_ENV_FUNCTIONAL_EXECUTION.md`.
- Compatibility patch: documented `--cc --sv --exe` plus runtime-local generated-Makefile contract; the Phase 23.1 parent-preparation patch was followed by the successful Phase 23.2 current-environment run.
- Current-environment functional retry: `PASS` in Phase 23.2; all P0/P5/P6/P7 cases completed Verilator generation, runtime-local Make/C++ build, and the 1000-vector binary lockstep run. See `validation/PHASE23POINT2_CURRENT_ENV_FUNCTIONAL_EXECUTION_MDIR_RETRY.md`.
- P6/P7 synthesis entry point: `CONTROLLED_EXECUTION_ENABLED`; it supports
  only P6/P7 at 10/15/20/25 ns, rehashes the reviewed closure/Tcl/candidate
  library, requires a fresh approved external runtime root, and dispatches
  only the fixed shell-free wrapper argv after all guards pass. Phase 28
  completed all eight points; see `workflow/ppa/README.md` and
  `validation/PHASE28_P6_P7_CURRENT_ENVIRONMENT_SYNTHESIS.md`.
- P6/P7 comparison entry point: `PARSER_COMPARATOR_INTERFACE_READY`; the
  runner-defined report adapter is ready, but no current PPA result table
  exists. See `workflow/ppa/README.md`.
- P6/P7 current-environment PPA comparison: no numerical PASS; all outcomes
  remain environment/unit gated or excluded, and historical-equivalent PPA is
  `UNRESOLVED`.
- Retained P5/P6/P7 Tcl flows: `RECONSTRUCTED_REPRODUCTION_INPUT`.
- P6/P7 parser/comparison contract: V1 delivery-local hash-verified interface
  implemented; raw-report provenance remains unresolved and current PPA
  comparison remains not run.
- P0/P5 execution comparison: `NOT_COMPARED`.
- Future execution requires validation of the documented generated-header contract, a qualified current tool/library environment, external runtime-root contract, parser, and approved comparison contract.

This current-environment functional PASS is not a claim of historical-equivalent
reproduction, PPA validation, timing, area, synthesis, or raw-report comparison.
