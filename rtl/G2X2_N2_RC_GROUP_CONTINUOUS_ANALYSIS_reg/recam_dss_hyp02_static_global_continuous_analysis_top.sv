`default_nettype none

// GROUP continuous-analysis wrapper with one retained analyzer-state bank per SA.
module recam_dss_hyp02_static_global_continuous_analysis_top #(
    parameter integer ROW_ADDR_W = 9,
    parameter integer PHYS_COL_ADDR_W = 13,
    parameter integer WORD_COL_ADDR_W = 5,
    parameter integer HYBRID_LINE_ADDR_W = 13,
    parameter integer HYBRID_ENTRIES = 7
) (
    input  logic clk_i,
    input  logic rst_ni,
    input  logic state_update_i,
    input  logic [1:0] state_sa_i,
    input  logic [3:0] sa_bist_done_i,
    input  logic [4:0] pivot_valid_i,
    input  logic [5*ROW_ADDR_W-1:0] pivot_rows_flat_i,
    input  logic [5*PHYS_COL_ADDR_W-1:0] pivot_cols_flat_i,
    input  logic [4:0] row_gt1_i,
    input  logic [4:0] row_gt2_i,
    input  logic [4:0] row_gt3_i,
    input  logic [4:0] col_gt1_i,
    input  logic [4:0] col_gt2_i,
    input  logic [4:0] col_gt3_i,
    input  logic [HYBRID_ENTRIES-1:0] hybrid_valid_i,
    input  logic [HYBRID_ENTRIES*3-1:0] hybrid_pointer_flat_i,
    input  logic [HYBRID_ENTRIES-1:0] hybrid_descriptor_i,
    input  logic [HYBRID_ENTRIES*HYBRID_LINE_ADDR_W-1:0] hybrid_differing_flat_i,
    input  logic conventional_overflow_i,
    output logic [3:0] sa_result_frozen_o,
    output logic solution_ready_o,
    output logic solution_commit_o,
    output logic group_repairable_o,
    output logic [3:0] sa_commit_valid_o,
    output logic [11:0] ledger_released_borrower_o,
    output logic [11:0] selected_config_flat_o,
    output logic [15:0] selected_pattern_flat_o,
    output logic [7:0] selected_donor_flat_o,
    output logic [3:0] borrow_flat_o,
    output logic [3:0] release_flat_o,
    output logic [259:0] final_repair_address_flat_o,
    output logic [19:0] final_repair_is_row_flat_o,
    output logic [19:0] final_repair_line_valid_flat_o
);
    logic scan_active;
    logic [1:0] scan_sa;
    logic [1:0] scan_slot;
    logic [2:0] scan_config;
    logic [3:0] candidate_pattern;
    logic solution_valid;
    logic repairable;
    logic [4:0] pivot_valid_q [0:3];
    logic [5*ROW_ADDR_W-1:0] pivot_rows_q [0:3];
    logic [5*PHYS_COL_ADDR_W-1:0] pivot_cols_q [0:3];
    logic [4:0] row_gt1_q [0:3];
    logic [4:0] row_gt2_q [0:3];
    logic [4:0] row_gt3_q [0:3];
    logic [4:0] col_gt1_q [0:3];
    logic [4:0] col_gt2_q [0:3];
    logic [4:0] col_gt3_q [0:3];
    logic [HYBRID_ENTRIES-1:0] hybrid_valid_q [0:3];
    logic [HYBRID_ENTRIES*3-1:0] hybrid_pointer_q [0:3];
    logic [HYBRID_ENTRIES-1:0] hybrid_descriptor_q [0:3];
    logic [HYBRID_ENTRIES*HYBRID_LINE_ADDR_W-1:0] hybrid_differing_q [0:3];
    logic conventional_overflow_q [0:3];
    logic [4:0] analyzer_pivot_valid;
    logic [5*ROW_ADDR_W-1:0] analyzer_pivot_rows;
    logic [5*PHYS_COL_ADDR_W-1:0] analyzer_pivot_cols;
    logic [4:0] analyzer_row_gt1;
    logic [4:0] analyzer_row_gt2;
    logic [4:0] analyzer_row_gt3;
    logic [4:0] analyzer_col_gt1;
    logic [4:0] analyzer_col_gt2;
    logic [4:0] analyzer_col_gt3;
    logic [HYBRID_ENTRIES-1:0] analyzer_hybrid_valid;
    logic [HYBRID_ENTRIES*3-1:0] analyzer_hybrid_pointer;
    logic [HYBRID_ENTRIES-1:0] analyzer_hybrid_descriptor;
    logic [HYBRID_ENTRIES*HYBRID_LINE_ADDR_W-1:0] analyzer_hybrid_differing;
    logic analyzer_conventional_overflow;

    always_ff @(posedge clk_i) begin
        if (state_update_i) begin
            pivot_valid_q[state_sa_i] <= pivot_valid_i;
            pivot_rows_q[state_sa_i] <= pivot_rows_flat_i;
            pivot_cols_q[state_sa_i] <= pivot_cols_flat_i;
            row_gt1_q[state_sa_i] <= row_gt1_i;
            row_gt2_q[state_sa_i] <= row_gt2_i;
            row_gt3_q[state_sa_i] <= row_gt3_i;
            col_gt1_q[state_sa_i] <= col_gt1_i;
            col_gt2_q[state_sa_i] <= col_gt2_i;
            col_gt3_q[state_sa_i] <= col_gt3_i;
            hybrid_valid_q[state_sa_i] <= hybrid_valid_i;
            hybrid_pointer_q[state_sa_i] <= hybrid_pointer_flat_i;
            hybrid_descriptor_q[state_sa_i] <= hybrid_descriptor_i;
            hybrid_differing_q[state_sa_i] <= hybrid_differing_flat_i;
            conventional_overflow_q[state_sa_i] <= conventional_overflow_i;
        end
    end

    always_comb begin
        analyzer_pivot_valid = pivot_valid_q[scan_sa];
        analyzer_pivot_rows = pivot_rows_q[scan_sa];
        analyzer_pivot_cols = pivot_cols_q[scan_sa];
        analyzer_row_gt1 = row_gt1_q[scan_sa];
        analyzer_row_gt2 = row_gt2_q[scan_sa];
        analyzer_row_gt3 = row_gt3_q[scan_sa];
        analyzer_col_gt1 = col_gt1_q[scan_sa];
        analyzer_col_gt2 = col_gt2_q[scan_sa];
        analyzer_col_gt3 = col_gt3_q[scan_sa];
        analyzer_hybrid_valid = hybrid_valid_q[scan_sa];
        analyzer_hybrid_pointer = hybrid_pointer_q[scan_sa];
        analyzer_hybrid_descriptor = hybrid_descriptor_q[scan_sa];
        analyzer_hybrid_differing = hybrid_differing_q[scan_sa];
        analyzer_conventional_overflow = conventional_overflow_q[scan_sa];
    end

    recam_dss_hyp02_static_global_continuous_analysis_core core (
        .clk_i(clk_i), .rst_ni(rst_ni), .state_update_i(state_update_i), .state_sa_i(state_sa_i),
        .sa_bist_done_i(sa_bist_done_i), .candidate_valid_i(solution_valid && repairable),
        .candidate_pattern_id_i(candidate_pattern), .scan_active_o(scan_active), .scan_sa_o(scan_sa),
        .scan_slot_o(scan_slot), .scan_config_id_o(scan_config), .sa_result_frozen_o(sa_result_frozen_o),
        .solution_ready_o(solution_ready_o), .solution_commit_o(solution_commit_o),
        .candidate_store_image_o(), .group_repairable_o(group_repairable_o),
        .sa_commit_valid_o(sa_commit_valid_o), .ledger_released_borrower_o(ledger_released_borrower_o),
        .selected_config_flat_o(selected_config_flat_o), .selected_pattern_flat_o(selected_pattern_flat_o),
        .selected_donor_flat_o(selected_donor_flat_o), .borrow_flat_o(borrow_flat_o), .release_flat_o(release_flat_o)
    );

    recam_shared_config_analyzer #(
        .ROW_ADDR_W(ROW_ADDR_W), .PHYS_COL_ADDR_W(PHYS_COL_ADDR_W),
        .WORD_COL_ADDR_W(WORD_COL_ADDR_W), .HYBRID_LINE_ADDR_W(HYBRID_LINE_ADDR_W),
        .HYBRID_ENTRIES(HYBRID_ENTRIES)
    ) analyzer (
        .config_id_i(scan_config), .pivot_valid_i(analyzer_pivot_valid),
        .pivot_rows_flat_i(analyzer_pivot_rows), .pivot_cols_flat_i(analyzer_pivot_cols),
        .row_gt1_i(analyzer_row_gt1), .row_gt2_i(analyzer_row_gt2), .row_gt3_i(analyzer_row_gt3),
        .col_gt1_i(analyzer_col_gt1), .col_gt2_i(analyzer_col_gt2), .col_gt3_i(analyzer_col_gt3),
        .hybrid_valid_i(analyzer_hybrid_valid), .hybrid_pointer_flat_i(analyzer_hybrid_pointer),
        .hybrid_descriptor_i(analyzer_hybrid_descriptor), .hybrid_differing_flat_i(analyzer_hybrid_differing),
        .conventional_overflow_i(analyzer_conventional_overflow), .candidate_valid_o(),
        .pattern_id_o(candidate_pattern), .solution_valid_o(solution_valid), .repairable_o(repairable),
        .dictionary_overflow_o()
    );

    dss_group_pivot_address_regs #(
        .ROW_ADDR_W(ROW_ADDR_W), .PHYS_COL_ADDR_W(PHYS_COL_ADDR_W)
    ) pivot_address_regs (
        .clk_i(clk_i), .rst_ni(rst_ni), .capture_enable_i(scan_active && scan_slot == 2'd3),
        .capture_sa_i(scan_sa), .pivot_rows_flat_i(analyzer_pivot_rows), .pivot_cols_flat_i(analyzer_pivot_cols),
        .group_commit_valid_i(sa_commit_valid_o), .selected_config_flat_i(selected_config_flat_o),
        .selected_pattern_flat_i(selected_pattern_flat_o), .final_repair_address_flat_o(final_repair_address_flat_o),
        .final_repair_is_row_flat_o(final_repair_is_row_flat_o),
        .final_repair_line_valid_flat_o(final_repair_line_valid_flat_o)
    );
endmodule

`default_nettype wire
