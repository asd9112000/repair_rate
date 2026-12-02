`default_nettype none

// Drives the frozen post-snapshot core and the CA core from one explicit
// four-SA candidate image.  This isolates policy equivalence from analyzer RTL.
module tb_n2_ca_group_equivalence_top (
    input  logic clk_i,
    input  logic rst_ni,
    input  logic canonical_start_i,
    input  logic ca_state_update_i,
    input  logic [1:0] ca_state_sa_i,
    input  logic [63:0] candidate_image_lo_i,
    input  logic [15:0] candidate_image_hi_i,
    output logic canonical_done_o,
    output logic canonical_repairable_o,
    output logic [11:0] canonical_config_o,
    output logic [15:0] canonical_pattern_o,
    output logic [7:0] canonical_donor_o,
    output logic [3:0] canonical_borrow_o,
    output logic [3:0] canonical_release_o,
    output logic ca_ready_o,
    output logic [3:0] ca_frozen_o,
    output logic ca_repairable_o,
    output logic [11:0] ca_config_o,
    output logic [15:0] ca_pattern_o,
    output logic [7:0] ca_donor_o,
    output logic [3:0] ca_borrow_o,
    output logic [3:0] ca_release_o,
    output logic [1:0] ca_scan_sa_o,
    output logic [1:0] ca_scan_slot_o
);
    logic [79:0] candidate_image;
    logic [1:0] canonical_sa;
    logic [1:0] canonical_slot;
    logic [2:0] canonical_config_unused;
    logic canonical_candidate_valid;
    logic [3:0] canonical_pattern;
    logic [1:0] ca_scan_sa;
    logic [1:0] ca_scan_slot;
    logic [2:0] ca_scan_config_unused;
    logic ca_candidate_valid;
    logic [3:0] ca_pattern;

    function automatic logic image_valid(input logic [79:0] image, input logic [1:0] sa, input logic [1:0] slot);
        logic [6:0] offset;
        begin
            offset = (({5'b0, sa} << 2) + {5'b0, slot}) * 5;
            image_valid = image[offset];
        end
    endfunction
    function automatic logic [3:0] image_pattern(input logic [79:0] image, input logic [1:0] sa, input logic [1:0] slot);
        logic [6:0] offset;
        begin
            offset = (({5'b0, sa} << 2) + {5'b0, slot}) * 5;
            image_pattern = image[offset + 1 +: 4];
        end
    endfunction

    assign candidate_image = {candidate_image_hi_i, candidate_image_lo_i};
    assign canonical_candidate_valid = image_valid(candidate_image, canonical_sa, canonical_slot);
    assign canonical_pattern = image_pattern(candidate_image, canonical_sa, canonical_slot);
    assign ca_candidate_valid = image_valid(candidate_image, ca_scan_sa, ca_scan_slot);
    assign ca_pattern = image_pattern(candidate_image, ca_scan_sa, ca_scan_slot);
    assign ca_scan_sa_o = ca_scan_sa;
    assign ca_scan_slot_o = ca_scan_slot;

    recam_dss_hyp02_static_global_core canonical (
        .clk_i(clk_i), .rst_ni(rst_ni), .start_i(canonical_start_i),
        .candidate_valid_i(canonical_candidate_valid), .candidate_pattern_id_i(canonical_pattern),
        .collection_active_o(), .allocation_active_o(), .current_sa_o(canonical_sa),
        .current_slot_o(canonical_slot), .current_config_id_o(canonical_config_unused),
        .candidate_store_image_o(), .busy_o(), .done_o(canonical_done_o),
        .group_repairable_o(canonical_repairable_o), .sa_commit_valid_o(),
        .ledger_released_borrower_o(), .selected_config_flat_o(canonical_config_o),
        .selected_pattern_flat_o(canonical_pattern_o), .selected_donor_flat_o(canonical_donor_o),
        .borrow_flat_o(canonical_borrow_o), .release_flat_o(canonical_release_o), .failure_position_o()
    );

    recam_dss_hyp02_static_global_continuous_analysis_core ca (
        .clk_i(clk_i), .rst_ni(rst_ni), .state_update_i(ca_state_update_i), .state_sa_i(ca_state_sa_i),
        .sa_bist_done_i(4'hf), .candidate_valid_i(ca_candidate_valid), .candidate_pattern_id_i(ca_pattern),
        .scan_active_o(), .scan_sa_o(ca_scan_sa), .scan_slot_o(ca_scan_slot),
        .scan_config_id_o(ca_scan_config_unused), .sa_result_frozen_o(ca_frozen_o),
        .solution_ready_o(ca_ready_o), .solution_commit_o(), .candidate_store_image_o(),
        .group_repairable_o(ca_repairable_o), .sa_commit_valid_o(), .ledger_released_borrower_o(),
        .selected_config_flat_o(ca_config_o), .selected_pattern_flat_o(ca_pattern_o),
        .selected_donor_flat_o(ca_donor_o), .borrow_flat_o(ca_borrow_o), .release_flat_o(ca_release_o)
    );
endmodule

`default_nettype wire
