`default_nettype none

// GROUP-CA-LIVE policy top with one direct live analyzer projection.
module recam_dss_n3_rc_group_live_state_top #(
    parameter integer ROW_ADDR_W = 9,
    parameter integer PHYS_COL_ADDR_W = 13,
    parameter integer WORD_COL_ADDR_W = 5,
    parameter integer HYBRID_LINE_ADDR_W = 13,
    parameter integer HYBRID_ENTRIES = 17
) (
    input  logic clk_i,
    input  logic rst_ni,
    input  logic state_update_i,
    input  logic [1:0] state_sa_i,
    input  logic test_done_valid_i,
    input  logic [1:0] test_done_sa_i,
    input  logic [6:0] pivot_valid_i,
    input  logic [7*ROW_ADDR_W-1:0] pivot_rows_flat_i,
    input  logic [7*PHYS_COL_ADDR_W-1:0] pivot_cols_flat_i,
    input  logic [6:0] row_gt1_i,
    input  logic [6:0] row_gt2_i,
    input  logic [6:0] row_gt3_i,
    input  logic [6:0] col_gt1_i,
    input  logic [6:0] col_gt2_i,
    input  logic [6:0] col_gt3_i,
    input  logic [6:0] row_gt4_i,
    input  logic [6:0] col_gt4_i,
    input  logic [HYBRID_ENTRIES-1:0] hybrid_valid_i,
    input  logic [HYBRID_ENTRIES*3-1:0] hybrid_pointer_flat_i,
    input  logic [HYBRID_ENTRIES-1:0] hybrid_descriptor_i,
    input  logic [HYBRID_ENTRIES*HYBRID_LINE_ADDR_W-1:0] hybrid_differing_flat_i,
    input  logic conventional_overflow_i,
    output logic scan_active_o,
    output logic [1:0] active_sa_o,
    output logic [1:0] scan_slot_o,
    output logic [2:0] scan_config_o,
    output logic [3:0] sa_result_frozen_o,
    output logic solution_ready_o,
    output logic [111:0] candidate_store_image_o,
    output logic group_repairable_o,
    output logic [3:0] sa_commit_valid_o,
    output logic [11:0] ledger_released_borrower_o,
    output logic [11:0] selected_config_flat_o,
    output logic [23:0] selected_pattern_flat_o,
    output logic [7:0] selected_donor_flat_o,
    output logic [3:0] borrow_flat_o,
    output logic [3:0] release_flat_o,
    output logic [363:0] final_repair_address_flat_o,
    output logic [27:0] final_repair_is_row_flat_o,
    output logic [27:0] final_repair_line_valid_flat_o
);
    logic pipeline_result_valid;
    logic [1:0] pipeline_result_sa;
    logic [1:0] pipeline_result_slot;
    logic pipeline_result_repairable;
    logic [5:0] pipeline_result_pattern;
    logic candidate_commit;
    logic [1:0] candidate_commit_sa;
    logic [1:0] candidate_commit_slot;
    logic active_state_update;
    logic [2:0] config_rows;
    logic [2:0] config_cols;
    logic config_transpose;

    assign active_state_update = state_update_i && (state_sa_i == active_sa_o);

    recam_dss_n3_rc_group_live_state_core core (
        .clk_i(clk_i), .rst_ni(rst_ni), .state_update_i(state_update_i),
        .state_sa_i(state_sa_i), .test_done_valid_i(test_done_valid_i),
        .test_done_sa_i(test_done_sa_i),
        .pipeline_result_valid_i(pipeline_result_valid),
        .pipeline_result_sa_i(pipeline_result_sa), .pipeline_result_slot_i(pipeline_result_slot),
        .pipeline_result_repairable_i(pipeline_result_repairable),
        .pipeline_result_pattern_id_i(pipeline_result_pattern), .scan_active_o(scan_active_o),
        .active_sa_o(active_sa_o), .scan_slot_o(scan_slot_o),
        .scan_config_id_o(scan_config_o), .sa_result_frozen_o(sa_result_frozen_o),
        .solution_ready_o(solution_ready_o),
        .candidate_store_image_o(candidate_store_image_o),
        .group_repairable_o(group_repairable_o), .sa_commit_valid_o(sa_commit_valid_o),
        .ledger_released_borrower_o(ledger_released_borrower_o),
        .selected_config_flat_o(selected_config_flat_o),
        .selected_pattern_flat_o(selected_pattern_flat_o),
        .selected_donor_flat_o(selected_donor_flat_o), .borrow_flat_o(borrow_flat_o),
        .release_flat_o(release_flat_o), .candidate_commit_o(candidate_commit),
        .candidate_commit_sa_o(candidate_commit_sa), .candidate_commit_slot_o(candidate_commit_slot)
    );

    dss_n3_rc_group_slot_decode analyzer_config (
        .sa_i(active_sa_o), .slot_i(scan_slot_o), .valid_o(),
        .config_id_o(), .row_count_o(config_rows), .col_count_o(config_cols),
        .canonical_class_o(), .transpose_o(config_transpose), .action_o(),
        .release_required_o(), .borrow_required_o()
    );

    recam_n3_rc_fixed_mask_analyzer_pipeline analyzer_pipeline (
        .clk_i(clk_i), .rst_ni(rst_ni), .flush_i(active_state_update),
        .launch_valid_i(scan_active_o && !active_state_update),
        .launch_sa_i(active_sa_o), .launch_slot_i(scan_slot_o),
        .row_count_i(config_rows), .col_count_i(config_cols), .transpose_i(config_transpose), .pivot_valid_i(pivot_valid_i),
        .pivot_rows_flat_i(pivot_rows_flat_i), .pivot_cols_flat_i(pivot_cols_flat_i),
        .row_gt1_i(row_gt1_i), .row_gt2_i(row_gt2_i), .row_gt3_i(row_gt3_i), .row_gt4_i(row_gt4_i),
        .col_gt1_i(col_gt1_i), .col_gt2_i(col_gt2_i), .col_gt3_i(col_gt3_i), .col_gt4_i(col_gt4_i),
        .hybrid_valid_i(hybrid_valid_i), .hybrid_pointer_flat_i(hybrid_pointer_flat_i),
        .hybrid_descriptor_i(hybrid_descriptor_i),
        .hybrid_differing_flat_i(hybrid_differing_flat_i),
        .conventional_overflow_i(conventional_overflow_i),
        .result_valid_o(pipeline_result_valid), .result_sa_o(pipeline_result_sa),
        .result_slot_o(pipeline_result_slot), .result_repairable_o(pipeline_result_repairable),
        .result_pattern_id_o(pipeline_result_pattern)
    );

    dss_n3_rc_group_pivot_address_regs #(
        .ROW_ADDR_W(ROW_ADDR_W), .PHYS_COL_ADDR_W(PHYS_COL_ADDR_W), .PIVOT_SLOTS(7)
    ) pivot_address_regs (
        .clk_i(clk_i), .rst_ni(rst_ni),
        .capture_enable_i(candidate_commit && (candidate_commit_slot == 2'd3)),
        .capture_sa_i(candidate_commit_sa), .pivot_rows_flat_i(pivot_rows_flat_i),
        .pivot_cols_flat_i(pivot_cols_flat_i), .group_commit_valid_i(sa_commit_valid_o),
        .selected_config_flat_i(selected_config_flat_o),
        .selected_pattern_flat_i(selected_pattern_flat_o),
        .final_repair_address_flat_o(final_repair_address_flat_o),
        .final_repair_is_row_flat_o(final_repair_is_row_flat_o),
        .final_repair_line_valid_flat_o(final_repair_line_valid_flat_o)
    );
endmodule

`default_nettype wire
