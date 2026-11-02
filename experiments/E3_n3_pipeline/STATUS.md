# E3 status

- Result classification: `PRIMARY_HISTORICAL_RESULT_WITH_RECONSTRUCTED_EXECUTION_INPUTS`.
- Functional runner entry point: `DOCUMENTED_EXECUTION_NOT_YET_RERUN`; see `workflow/functional/RUNNER.md`.
- Execution entry point: controlled `--execute` accepts only fixed repository-defined argument vectors and a new approved runtime root; no successful execution has completed.
- Current-environment functional execution: `FAIL` in Phase 22; Verilator 4.028 rejected the fixed `--binary` producer argument before build. See `validation/PHASE22_CURRENT_ENV_FUNCTIONAL_EXECUTION.md`.
- Compatibility patch: documented `--cc --sv --exe` plus runtime-local generated-Makefile contract; fake-subprocess tested only, no rerun yet.
- Current-environment functional retry: `FAIL` in Phase 23; Verilator could not write the configured runtime-local `--Mdir` because its parent was absent. See `validation/PHASE23_CURRENT_ENV_FUNCTIONAL_EXECUTION_RETRY.md`.
- Comparison entry point: `DOCUMENTATION_GAP`.
- Retained P5/P6/P7 Tcl flows: `RECONSTRUCTED_REPRODUCTION_INPUT`.
- P6/P7 parser/comparison contract: unimplemented.
- P0/P5 execution comparison: `NOT_COMPARED`.
- Future execution requires validation of the documented generated-header contract, a qualified current tool/library environment, external runtime-root contract, parser, and approved comparison contract.

No E3 reproduction or validation PASS is claimed by this evidence import.
