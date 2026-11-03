# Phase 26 P6/P7 synthesis runner and adapter: dry-run only

## Delivered, bounded entry points

The delivery-local preparation runner is
`workflow/ppa/e3_p6_p7_dc_runner.py`. Its only enabled operation is
`--dry-run` for P6 or P7 at an allowlisted 10, 15, 20, or 25 ns target. The
exact runnable command is documented in `workflow/ppa/README.md` under
"Current-environment synthesis preparation: dry-run only".

Before it creates a fresh direct child under
`/home/asd9112000/DATE2026_HANDOFF_RUNS/E3/`, the runner verifies the exact
ordered eight-file source closure, reconstructed Tcl SHA-256, and the
caller-supplied `slow.db` SHA-256
`b6b66f1561df55c2b1880bf541baa0b5f5c49734be858e7765fdfb49aa30400e`. It
uses only the fixed wrapper `/cad/synopsys/CIC/synthesis.cshrc` in its future
shell-free fixed argument vector. Callers cannot override the wrapper, Tcl,
source list, command, tool, or shell fragment.

The output plan names the only allowed future reports:
`reports/qos.rpt`, `reports/timing.rpt`, and `reports/constraints.rpt`.
Dry-run writes plan/guard/status records only; it executes no DC subprocess
and creates no report, netlist, DDC, SDC, or generated result.

`--execute` is deliberately fail-closed with
`E3_P6_P7_CONTROLLED_EXECUTION_NOT_ENABLED`. Controlled execution must be
enabled by a separately reviewed change.

## Future report adaptation and comparison

`workflow/ppa/e3_p6_p7_current_adapter.py` consumes only the three
runner-defined reports in an approved case-local external root and writes
`current_result_table.json`. It preserves report paths and SHA-256 values,
case/period field identity, direct parsed values, explicit units where
available, parse status, and `environment_identity=UNRESOLVED`. Missing
direct values stay `CURRENT_VALUE_UNAVAILABLE`; none are inferred.

The compatible comparison entry point remains
`workflow/ppa/e3_p6_p7_oracle.py compare`, with its exact command in
`workflow/ppa/README.md` under "Compare a future current-run table".
Successful parsing or numerical equality would not establish
historical-equivalent PPA: historical tool/library identity and raw-report
provenance remain unresolved.

## Validation boundary

Focused mocked tests cover P6/P7 × four targets, all specified guard rejects,
fixed shell-free argv, fail-closed execute behavior, report-adapter success and
rejection paths, and Phase 24 comparator compatibility. The recorded Phase 26
dry-runs write plans for all eight allowed case/target pairs with
`EDA_EXECUTED=NO`. No DC, synthesis, Verilator, Make, C++ compilation, or
simulation was invoked by this phase.
