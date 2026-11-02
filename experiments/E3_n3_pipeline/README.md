# E3 — N3 pipeline-depth historical evidence

## Status

`PRIMARY_HISTORICAL_RESULT_WITH_RECONSTRUCTED_EXECUTION_INPUTS`

E3 retains versioned P0/P5/P6/P7 N3 pipeline-depth source snapshots, the hash-verified historical fixed-mask input, and bounded P6/P7 historical timing evidence. This import preserves evidence; it does not execute, reproduce, or validate E3.

## Retained source and evidence boundary

- P0/P5/P6/P7 are separately retained versioned source snapshots.
- P5/P6/P7 Tcl files are `RECONSTRUCTED_REPRODUCTION_INPUT`, not historical original runners.
- The fixed-mask input is a hash-verified historical input with 24 direct retained testbench consumers.
- P6/P7 summaries are retained tracked historical evidence.
- P6/P7 raw reports are retained byte-for-byte as `HASH_LOCKED_RAW_REPORT_PROVENANCE_UNRESOLVED`; they are not execution-validated oracle data.

## Execution and comparison boundary

No delivery-local runner, functional build contract, parser/comparator, or qualified synthesis environment has been established. The E3 execution entry point and comparison entry point are both `DOCUMENTATION_GAP`. P0/P5 execution comparison remains `NOT_COMPARED`.

See [status](STATUS.md), [import inventory](metadata/IMPORT_INVENTORY.csv), and [provenance](metadata/PROVENANCE.md).
