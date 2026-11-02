# E3 provenance boundary

This package retains 128 source/input closure members, including one hash-verified historical fixed-mask input; seven tracked P6/P7 summary artifacts; and 39 P6/P7 raw reports.

All 39 raw reports carry `HASH_LOCKED_RAW_REPORT_PROVENANCE_UNRESOLVED`. Their original bytes and source-root identities are hash-locked in the import inventory, but a committed producing-result manifest has not been established. They are historical evidence, not immutable execution oracle data.

P0/P5/P6/P7 source snapshots are versioned. P5/P6/P7 Tcl files are reconstructed reproduction inputs and not historical original runners. E3 remains a primary historical result; parser/comparison closure is unimplemented and P0/P5 execution comparison is `NOT_COMPARED`.
