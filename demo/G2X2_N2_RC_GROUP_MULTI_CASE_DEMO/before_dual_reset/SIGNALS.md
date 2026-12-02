# Single simulation: five case instances

Top scope: tb_multi_case_demo.

Markers: demo_case_id (1..5), demo_selected_dut (0..4), demo_case_running, demo_case_done, demo_sa_id, demo_fault_index, demo_sa_fault_count, demo_group_fault_count, demo_total_fault_count.

Inputs: clk_i, rst_ni, demo_address_valid, demo_fault_row, demo_fault_col; pivot_valid_i, pivot_rows_flat_i, pivot_cols_flat_i; row_gt1_i/row_gt2_i/row_gt3_i, col_gt1_i/col_gt2_i/col_gt3_i; hybrid_valid_i, hybrid_pointer_flat_i, hybrid_descriptor_i, hybrid_differing_flat_i; state_update_i, state_sa_i, test_done_valid_i, test_done_sa_i.

The top-level output aliases select the current case instance: solution_ready_o, group_repairable_o, active_sa_o, scan_active_o, scan_slot_o, scan_config_o, sa_result_frozen_o, sa_commit_valid_o, selected_config_flat_o, selected_pattern_flat_o, final_repair_line_valid_flat_o, final_repair_is_row_flat_o, final_repair_address_flat_o.

Case 1 internal scope: case_duts[0].dut; case 2: case_duts[1].dut; ... case 5: case_duts[4].dut. Each has analyzer (matrix, dictionaries, candidates), core (state_q, frozen_q), core.candidate_store, core.static_selector and pivot_address_regs. All five instances share the one initial system reset; this is not a single hardware instance restarting five times.

SA s slot j: valid/type bit s*5+j, address [13*(s*5+j)+:13]; type 1 row, 0 physical column. ConfigID [3*s+:3], PatternID [4*s+:4].

Coverage errors remain real failures: coverage_error_count and total_coverage_errors. The wave contains completed input sequences and decisions, not independently verified successful repairs.
