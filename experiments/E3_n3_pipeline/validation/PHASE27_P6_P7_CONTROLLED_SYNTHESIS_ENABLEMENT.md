# Phase 27 P6/P7 controlled-synthesis enablement

## Enabled scope

`workflow/ppa/e3_p6_p7_dc_runner.py --execute` is enabled only for P6/P7 at
10, 15, 20, or 25 ns after it verifies the ordered eight-file closure,
case-specific reconstructed Tcl, candidate `slow.db` SHA-256
`b6b66f1561df55c2b1880bf541baa0b5f5c49734be858e7765fdfb49aa30400e`, and
a fresh direct child of `/home/asd9112000/DATE2026_HANDOFF_RUNS/E3/`.

The exact dry-run, execute, report-adapter, and oracle-comparison commands are
in `workflow/ppa/README.md`, indexed by `workflow/ppa/ENTRYPOINTS.md`.
The caller cannot supply a wrapper, Tcl, source list/root, executable,
environment setup file, output-path override, command, or shell fragment.
After guards pass, the runner emits only a case-local launcher, generated Tcl,
guard records, and the three parser-contract reports (`qos.rpt`, `timing.rpt`,
and `constraints.rpt`). Its fixed dispatch is `/usr/bin/tcsh -f
<case-local-launcher> <case-local-tcl>` with `shell=False`; the launcher uses
only `/cad/synopsys/CIC/synthesis.cshrc` and `dc_shell -no_gui -f`.

## Phase boundary

Phase 27 tested this path solely with mocked subprocess interception. It did
not invoke DC, synthesis, Verilator, Make, a compiler, or simulation; it
created no production runtime output or PPA result. A future successful
current-environment run would not establish historical raw-report provenance,
historical tool/library identity, or historical-equivalent PPA.
