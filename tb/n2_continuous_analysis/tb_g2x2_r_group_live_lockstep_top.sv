`default_nettype none

module tb_g2x2_r_group_live_lockstep_top (
    input logic clk_i, input logic rst_ni, input logic canonical_start_i,
    input logic state_update_i, input logic [1:0] state_sa_i,
    input logic test_done_valid_i, input logic [1:0] test_done_sa_i,
    input logic [59:0] candidate_image_i,
    output logic canonical_done_o, output logic canonical_repairable_o,
    output logic [11:0] canonical_config_o, output logic [15:0] canonical_pattern_o,
    output logic [7:0] canonical_donor_o, output logic [3:0] canonical_borrow_o,
    output logic [3:0] canonical_release_o, output logic live_ready_o,
    output logic [3:0] live_frozen_o, output logic [59:0] live_store_o,
    output logic live_repairable_o, output logic [11:0] live_config_o,
    output logic [15:0] live_pattern_o, output logic [7:0] live_donor_o,
    output logic [3:0] live_borrow_o, output logic [3:0] live_release_o,
    output logic live_scan_active_o, output logic [1:0] live_active_sa_o,
    output logic [1:0] live_scan_slot_o
);
    logic [1:0] canonical_sa, canonical_slot;
    logic canonical_valid, live_valid;
    logic [3:0] canonical_pattern, live_pattern;
    function automatic logic valid_at(input logic [59:0] image, input logic [1:0] sa, input logic [1:0] slot);
        valid_at = image[(sa * 2'd3 + slot) * 5];
    endfunction
    function automatic logic [3:0] pattern_at(input logic [59:0] image, input logic [1:0] sa, input logic [1:0] slot);
        pattern_at = image[(sa * 2'd3 + slot) * 5 + 1 +: 4];
    endfunction
    assign canonical_valid = valid_at(candidate_image_i, canonical_sa, canonical_slot);
    assign canonical_pattern = pattern_at(candidate_image_i, canonical_sa, canonical_slot);
    assign live_valid = valid_at(candidate_image_i, live_active_sa_o, live_scan_slot_o);
    assign live_pattern = pattern_at(candidate_image_i, live_active_sa_o, live_scan_slot_o);
    recam_dss_g2x2_r_static_global_core canonical (
        .clk_i(clk_i), .rst_ni(rst_ni), .start_i(canonical_start_i),
        .candidate_valid_i(canonical_valid), .candidate_pattern_id_i(canonical_pattern),
        .collection_active_o(), .allocation_active_o(), .current_sa_o(canonical_sa), .current_slot_o(canonical_slot),
        .current_config_id_o(), .candidate_store_image_o(), .busy_o(), .done_o(canonical_done_o),
        .group_repairable_o(canonical_repairable_o), .sa_commit_valid_o(), .ledger_released_borrower_o(),
        .selected_config_flat_o(canonical_config_o), .selected_pattern_flat_o(canonical_pattern_o),
        .selected_donor_flat_o(canonical_donor_o), .borrow_flat_o(canonical_borrow_o),
        .release_flat_o(canonical_release_o), .failure_position_o()
    );
    recam_dss_g2x2_r_static_global_live_state_core live (
        .clk_i(clk_i), .rst_ni(rst_ni), .state_update_i(state_update_i), .state_sa_i(state_sa_i),
        .test_done_valid_i(test_done_valid_i), .test_done_sa_i(test_done_sa_i), .candidate_valid_i(live_valid),
        .candidate_pattern_id_i(live_pattern), .scan_active_o(live_scan_active_o), .active_sa_o(live_active_sa_o),
        .scan_slot_o(live_scan_slot_o), .scan_config_id_o(), .sa_result_frozen_o(live_frozen_o),
        .solution_ready_o(live_ready_o), .candidate_store_image_o(live_store_o), .group_repairable_o(live_repairable_o),
        .sa_commit_valid_o(), .ledger_released_borrower_o(), .selected_config_flat_o(live_config_o),
        .selected_pattern_flat_o(live_pattern_o), .selected_donor_flat_o(live_donor_o),
        .borrow_flat_o(live_borrow_o), .release_flat_o(live_release_o), .failure_position_o()
    );
endmodule

`default_nettype wire
