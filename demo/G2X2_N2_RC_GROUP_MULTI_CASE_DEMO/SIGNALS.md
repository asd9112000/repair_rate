# Latest waveform: one DUT and two visible resets

Top scope tb_multi_case_demo:
- clk_i, rst (display-only, not connected), rst_ (actual active-low DUT reset).
- start_i: display-only BIST start marker, not connected to DUT; high for one clock period (80–100 ns) after startup rst deassertion. It pulses only once, not at inter-case resets.
- demo_case_id, demo_case_running, demo_case_done, demo_sa_id, demo_fault_index.
- demo_sa_fault_count, demo_group_fault_count, demo_total_fault_count.
- demo_address_valid, demo_fault_row, demo_fault_col (TB markers).
- state_update_i, state_sa_i, test_done_valid_i, test_done_sa_i.
- pivot_valid_i, pivot_rows_flat_i, pivot_cols_flat_i; row/column threshold masks; hybrid valid/pointer/descriptor/differing.
- scan_active_o, active_sa_o, scan_slot_o, scan_config_o, sa_result_frozen_o, solution_ready_o.
- group_repairable_o, sa_commit_valid_o, selected_config_flat_o, selected_pattern_flat_o.
- final_repair_line_valid_flat_o, final_repair_is_row_flat_o, final_repair_address_flat_o.
- coverage_error_count, total_coverage_errors (repair coverage still FAIL).

One actual circuit: dut.rst_ni is connected to rst_. Inspect dut.analyzer (matrix/dictionaries), dut.core, dut.core.candidate_store, dut.core.static_selector and dut.pivot_address_regs. The old case_duts[] hierarchy is only in historical backup FSDBs.

Both resets remain recorded. The one-time display marker is not evidence that the DUT ran five groups without real reset.
