# Phase 28 P6/P7 current-environment synthesis

All eight guarded P6/P7 × 10/15/20/25 ns points completed once with runner,
adapter, and comparator exit status `0`. Each fresh direct-child runtime root
contains nonempty `qos.rpt`, `timing.rpt`, and `constraints.rpt`, plus its
hash-recorded `current_result_table.json` and field-level comparison report.

The wrapper-selected current environment was Ubuntu 20.04.6, Linux
5.15.0-126-generic, tcsh 6.21.00, and Synopsys 2024.09-sp2. The candidate
`slow.db` target size was 5,331,344 bytes and its SHA-256 was
`b6b66f1561df55c2b1880bf541baa0b5f5c49734be858e7765fdfb49aa30400e`.

Across eight comparison reports: `EXACT_MATCH=0`, `EXACT_MISMATCH=0`,
`TOLERANCE_REQUIRED=0`, `ENVIRONMENT_UNRESOLVED=56`, `UNIT_MISMATCH=64`, and
`NOT_COMPARED=1800`. These outcomes do not supply a numerical PPA PASS.
Historical raw-report provenance is
`HASH_LOCKED_RAW_REPORT_PROVENANCE_UNRESOLVED`; reconstructed Tcl remains
`RECONSTRUCTED_REPRODUCTION_INPUT`; historical-equivalent PPA remains
`UNRESOLVED`.
