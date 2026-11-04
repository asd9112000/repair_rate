# Phase 33 P6/P7 timing-unit re-comparison

Phase 33 changed only the delivery-local current-report adapter/comparison
contract and re-parsed retained Phase 28 reports. It did not run DC,
synthesis, simulation, Verilator, Make, or compilation.

Phase 32 design-bound DC evidence establishes `Time_unit = 1.0e-09
Second(ns)` and directly binds only the current QoR sections for `wns_ns`,
`tns_ns`, and `critical_delay_ns`. These three fields are now emitted as `ns`
only when their exact source section parses and are strict exact-comparison
eligible. No tolerance was introduced.

The eight Phase 28 report triples were SHA-256 reverified and re-parsed into
the fresh external root
`/home/asd9112000/DATE2026_HANDOFF_RUNS/E3/p6_p7_timing_unit_recompare/`.
The retained historical oracle was re-parsed and eight fresh field-level
comparison reports were written there. Aggregate results are
`EXACT_MATCH=0`, `EXACT_MISMATCH=0`, `UNIT_MISMATCH=40`,
`TOLERANCE_REQUIRED=0`, `ENVIRONMENT_UNRESOLVED=80`, and
`NOT_COMPARED=1800`.

The 80 environment-unresolved outcomes include the 24 timing records: their
units now agree, but compatible historical/current environment identity has
not been established. The 40 unit mismatches are the five unresolved fields
at each P6/P7 × 10/15/20/25 ns point: `cell_area_um2`, `comb_area_um2`,
`seq_area_um2`, `ge`, and `total_cells`. This remains no numerical PPA PASS
and does not establish historical-equivalent PPA.

The external audit hash inventory and re-comparison status record are under
`/home/asd9112000/DATE2026_HANDOFF_AUDIT/phases/DeliveryPhase33/`.
