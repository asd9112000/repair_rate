# DATE2026 G2X2 N2 RC GROUP FSDB demo

This is a short behavioral demonstration, not a fault-collector or repair-rate validation. Artifacts are in `/tmp`; copy this directory to durable storage if needed.

## Provenance

- Repository HEAD `45a140f18326583a14673dada55d752a2d22bc98`, branch `integration/date2026-directional-canonical-v1`.
- Archive top `dss_final/G2X2_N2_RC_GROUP_reg/src/recam_dss_hyp02_static_global_top.sv`, SHA-256 `9ea139f981255f82eec18d78d591cfe9658b1a284cf351636e6d2296bc2ffbf2`.
- `original_source_manifest.txt` is the supplied functional closure. `sources.f` uses the corresponding archived sources in package-first order, except the pivot-register module described below. `source_sha256.txt` records the archived sources; `copy_sha256.txt` records the actual replacement.
- VCS rejects the original pivot-register module because shared loop variables `sa` and `slot` are assigned in both `always_ff` and `always_comb` (see `vcs_original_compile.log`). The independent `dss_group_pivot_address_regs_vcs_copy.sv` gives the combinational loop its own indices; `pivot_copy.diff` is the complete difference. No repository RTL was changed. This is an intended simulation-compatible index separation, not a formally proven equivalence; results use this copy and the unmodified exact-hash target top.
- `status_before.txt` and `status_after.txt` are identical; status is a path/status comparison, not a byte-by-byte audit of all pre-existing files.

## Input and protocol

The snapshot follows `pivots(1)` in `tb/recam/recam_shared_config_analyzer_test.cpp` (directed case): `pivot_valid_i=00001`, pivot rows `[10,11,12,13,14]`, physical columns `[100,101,102,103,104]` in slot 0 to 4 order. Only pivot 0 is valid: row 10 and physical column 100 are the meaningful fault-related pivot coordinates. Other addresses are deterministic inactive-slot values. All six row/column threshold masks are zero; all hybrid valid, pointer, descriptor and differing-address bits are zero; conventional overflow is zero. Prefix, unique-address and threshold constraints used by the existing policy test are satisfied. This is synthetic analyzer state; no particular raw physical fault set or collector execution is claimed.

The same held state is supplied as the controller schedules all four SAs. Clock period 20 ns; reset is released, then start is asserted for one cycle while idle. The test waits up to 32 cycles. The analyzer does not implement BIST or raw fault collection.

## Observed result and validity

At `done_o` after 17 counted cycles: `group_repairable_o=1`, `sa_commit_valid_o=f`, `selected_config_flat_o=000`, `selected_pattern_flat_o=1111`, `final_repair_line_valid_flat_o=7bdef`, `final_repair_is_row_flat_o=6318c`. Each SA has valid slots 0–3: columns 100 and 101, rows 12 and 13; slot 4 is invalid. Slot 0 covers the synthetic pivot column 100. Other valid line slots reflect the selected fixed-size configuration and captured inactive input values; do not call each one an independently established fault. Console output is `simulation.log`. The test checks completion, repairable, all four commit bits and a nonzero line-valid mask. The full exact output is **observed**, not a separately validated golden result.

Packing is from `dss_group_pivot_address_regs.sv` lines 120–140: for SA `s` and slot `j`, bit `s*5+j` is the line valid/type bit, and address is `[13*(s*5+j) +: 13]`. Type 1 is row (9-bit row zero-extended to 13); type 0 is a 13-bit physical column. ConfigID is `[3*s +: 3]`, PatternID `[4*s +: 4]`. Input row and column slices are `[9*j +: 9]` and `[13*j +: 13]`. Interpret a repair line only while its valid bit is asserted; capture alongside the terminal commit/done event. Config 0 and Pattern 1 decode to row mask 01100 and four active slots in the pivot-register implementation; the printed addresses follow directly from that decode and captured input values. This derivation does not independently prove selector correctness.

## Build, logs and display

`/usr/bin/tcsh`; site VCS `/usr/cad/synopsys/vcs/2023.12/bin/vcs` (V-2023.12); Verdi `/usr/cad/synopsys/verdi/2023.12/bin/verdi` and nWave from the same bin directory (V-2023.12). Successful compilation and simulation establish VCS license checkout for this run. Verdi GUI license checkout is not established.

`source_eda_tools.csh` uses `$<` for the menu and `q` calls `exit`, so no commands can follow `q` in that shell. `run.csh` sources the same site files as `std`, explicitly choosing installed VCS 2023.12 to match the FSDB dumper. Invoke through tcsh so the site scripts see an accepted `$0`:

```sh
cd /tmp/date2026_g2x2_rc_group_fsdb_demo_20261129
tcsh -f -c 'source ./run.csh' > rerun.log 2>&1
```

This overwrites `compile.log`, `simulation.log`, `simv`, build products and `group_demo.fsdb`; copy to a fresh directory and adjust the copy path in `sources.f` to preserve the existing result. `run_2023.log` records the successful run. `environment_first_attempt.log`, `sandbox_run.log`, `sandbox_compile.log`, and `vcs_original_compile.log` preserve prior failures. The first sandboxed compile could not connect to the site license server; the successful run was outside that restriction. The prior 2024.09 run and its newer-simulator FSDB warning are retained under `vcs_2024_attempt/`.

`group_demo.fsdb` is the waveform. `fsdb2vcd` readback succeeded (`fsdb_readback.log`, `group_demo_check.vcd`). An actual GUI launch was attempted with:

```sh
tcsh -f -c 'source /cad/synopsys/CIC/verdi.cshrc; verdi -ssf group_demo.fsdb'
```

It returned 1 with `invalidDisplay::xtInitialize::XtToolkitError::Can't open display:` because `DISPLAY` was empty (`verdi_open.log`); opening in Verdi and GUI license remain unverified. Use the command from a graphical session with the site environment and license available. No saved Verdi signal configuration was produced.

Suggested signal order, all under `tb_group_demo` unless qualified: (A) `clk_i`, `rst_ni`, `start_i`, `busy_o`, `done_o`; (B) `pivot_valid_i`, `pivot_rows_flat_i`, `pivot_cols_flat_i`, threshold masks, `hybrid_valid_i`, `conventional_overflow_i`; (C) `group_repairable_o`, `sa_commit_valid_o`, `selected_config_flat_o`, `selected_pattern_flat_o`, and optionally `dut.current_sa`, `dut.current_slot`, `dut.current_config`; (D) `final_repair_line_valid_flat_o`, `final_repair_is_row_flat_o`, `final_repair_address_flat_o`. Use the slices above and focus on SA0 first.
