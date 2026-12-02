All waveform names below are under tb_multi_case_demo. This is a recommended arrangement, not a saved or GUI-tested Verdi signal configuration.

A. Markers/reset: demo_case_id, demo_case_running, demo_case_done, clk_i, rst_ni.
B. Testbench events (not DUT fault ports): demo_sa_id, demo_fault_index, demo_address_valid, demo_fault_sa, demo_fault_row, demo_fault_col.
C. Restricted TB-model projection / actual DUT inputs: pivot_valid_i, pivot_rows_flat_i, pivot_cols_flat_i, row_gt1_i, row_gt2_i, row_gt3_i, col_gt1_i, col_gt2_i, col_gt3_i, hybrid_valid_i, hybrid_pointer_flat_i, hybrid_descriptor_i, hybrid_differing_flat_i, conventional_overflow_i.
D. Protocol: state_update_i, state_sa_i, test_done_valid_i, test_done_sa_i.
E. Scan/decision: scan_active_o, active_sa_o, scan_slot_o, scan_config_o, sa_result_frozen_o, solution_ready_o, group_repairable_o, selected_config_flat_o, selected_pattern_flat_o; immediate DUT internals dut.active_state_update, dut.candidate_pattern, dut.solution_valid, dut.repairable.
F. Repair: sa_commit_valid_o, final_repair_line_valid_flat_o, final_repair_is_row_flat_o, final_repair_address_flat_o.

SA s, slot j: output valid/type bit = s*5+j; address slice = [13*(s*5+j)+:13]. Type 1 is row (9-bit zero extension), type 0 physical column. Per-SA ConfigID [3*s+:3], PatternID [4*s+:4]. Input slot j row [9*j+:9], column [13*j+:13]. Display decimal on address slices and hex on masks.

Full hierarchy is now recorded. Expand dut.analyzer to inspect matrix, row_dictionary, col_dictionary, candidate_valid_o, pattern_id_o, solution_valid_o, repairable_o. Expand dut.core for state_q, scan_slot_q, frozen_q; dut.core.candidate_store for store_q and write controls; dut.core.static_selector for selection logic; dut.pivot_address_regs for pivot_row_q and pivot_col_q. Matrix/dictionary/pivot arrays were confirmed by FSDB readback. Reopen the current multi_case_demo.fsdb; before_full_hierarchy contains the old shallow waveform.

Current per-SA 12–14-fault replay: add demo_sa_fault_count, demo_group_fault_count, coverage_error_count. Hybrid fields and row threshold masks now change according to actual software-collector prefixes. Open per_sa_cases/case_1 through case_5 FSDBs separately; these are independent single-initial-reset simulations. Coverage mismatches are real failed checks, not successful repairs.
