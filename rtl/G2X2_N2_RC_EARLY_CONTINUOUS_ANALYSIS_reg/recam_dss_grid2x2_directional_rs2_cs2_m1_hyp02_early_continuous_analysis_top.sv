`default_nettype none

// EARLY continuous-analysis wrapper.  The four captured state banks isolate
// analysis lifetime from BIST completion and expose raw state generations.
module recam_dss_grid2x2_directional_rs2_cs2_m1_hyp02_early_continuous_analysis_top #(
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
    output logic [3:0] solution_ready_o,
    output logic [3:0] solution_failed_o,
    output logic solution_ready_pulse_o,
    output logic solution_commit_valid_o,
    output logic [1:0] solution_sa_o,
    output logic [2:0] solution_config_o,
    output logic [3:0] solution_pattern_o,
    output logic [64:0] solution_line_address_flat_o,
    output logic [4:0] solution_line_is_row_o,
    output logic [4:0] solution_line_valid_o,
    output logic done_o,
    output logic group_repairable_o,
    output logic [1:0] failure_position_o
);
    logic [1:0] scan_sa;
    logic [1:0] scan_slot;
    logic [2:0] scan_config;
    logic scan_active;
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
    logic [1:0] selected_state_sa;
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
        selected_state_sa = scan_active ? scan_sa : solution_sa_o;
        analyzer_pivot_valid = pivot_valid_q[selected_state_sa];
        analyzer_pivot_rows = pivot_rows_q[selected_state_sa];
        analyzer_pivot_cols = pivot_cols_q[selected_state_sa];
        analyzer_row_gt1 = row_gt1_q[selected_state_sa];
        analyzer_row_gt2 = row_gt2_q[selected_state_sa];
        analyzer_row_gt3 = row_gt3_q[selected_state_sa];
        analyzer_col_gt1 = col_gt1_q[selected_state_sa];
        analyzer_col_gt2 = col_gt2_q[selected_state_sa];
        analyzer_col_gt3 = col_gt3_q[selected_state_sa];
        analyzer_hybrid_valid = hybrid_valid_q[selected_state_sa];
        analyzer_hybrid_pointer = hybrid_pointer_q[selected_state_sa];
        analyzer_hybrid_descriptor = hybrid_descriptor_q[selected_state_sa];
        analyzer_hybrid_differing = hybrid_differing_q[selected_state_sa];
        analyzer_conventional_overflow = conventional_overflow_q[selected_state_sa];
    end

    recam_dss_grid2x2_directional_rs2_cs2_m1_hyp02_early_continuous_analysis_core core (
        .clk_i(clk_i), .rst_ni(rst_ni), .state_update_i(state_update_i),
        .state_sa_i(state_sa_i), .sa_bist_done_i(sa_bist_done_i),
        .candidate_valid_i(solution_valid && repairable),
        .candidate_pattern_id_i(candidate_pattern), .scan_active_o(scan_active),
        .scan_sa_o(scan_sa), .scan_slot_o(scan_slot), .scan_config_id_o(scan_config),
        .solution_ready_o(solution_ready_o), .solution_failed_o(solution_failed_o),
        .solution_commit_o(solution_commit_valid_o), .solution_sa_o(solution_sa_o),
        .solution_config_o(solution_config_o), .solution_pattern_o(solution_pattern_o),
        .solution_ready_pulse_o(solution_ready_pulse_o), .done_o(done_o),
        .group_repairable_o(group_repairable_o), .failure_position_o(failure_position_o)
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
        .hybrid_descriptor_i(analyzer_hybrid_descriptor),
        .hybrid_differing_flat_i(analyzer_hybrid_differing),
        .conventional_overflow_i(analyzer_conventional_overflow), .candidate_valid_o(),
        .pattern_id_o(candidate_pattern), .solution_valid_o(solution_valid),
        .repairable_o(repairable), .dictionary_overflow_o()
    );

    dss_early_selected_address_mux #(
        .ROW_ADDR_W(ROW_ADDR_W), .PHYS_COL_ADDR_W(PHYS_COL_ADDR_W)
    ) selected_address_mux (
        .selected_config_i(solution_config_o), .selected_pattern_id_i(solution_pattern_o),
        .pivot_rows_flat_i(analyzer_pivot_rows), .pivot_cols_flat_i(analyzer_pivot_cols),
        .solution_line_address_flat_o(solution_line_address_flat_o),
        .solution_line_is_row_o(solution_line_is_row_o), .solution_line_valid_o(solution_line_valid_o)
    );
endmodule

`default_nettype wire
