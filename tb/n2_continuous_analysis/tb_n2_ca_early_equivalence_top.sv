`default_nettype none

module tb_n2_ca_early_equivalence_top (
    input logic clk_i, input logic rst_ni, input logic canonical_start_i,
    input logic ca_state_update_i, input logic [1:0] ca_state_sa_i,
    input logic [63:0] candidate_image_lo_i, input logic [15:0] candidate_image_hi_i,
    output logic canonical_done_o, output logic canonical_repairable_o,
    output logic [3:0] canonical_commit_mask_o, output logic [11:0] canonical_config_flat_o,
    output logic [15:0] canonical_pattern_flat_o, output logic ca_done_o,
    output logic ca_repairable_o, output logic [3:0] ca_commit_mask_o,
    output logic [11:0] ca_config_flat_o, output logic [15:0] ca_pattern_flat_o,
    output logic ca_scan_active_o, output logic ca_ready_pulse_o, output logic [1:0] ca_scan_sa_o,
    output logic [1:0] ca_scan_slot_o
);
    logic [79:0] image;
    logic [1:0] canonical_sa, canonical_slot, ca_scan_sa, ca_scan_slot;
    logic [2:0] canonical_config, ca_config;
    logic [3:0] canonical_pattern, ca_pattern;
    logic canonical_commit, ca_commit;
    logic canonical_valid, ca_valid;
    function automatic logic valid_at(input logic [79:0] data, input logic [1:0] sa, input logic [1:0] slot);
        logic [6:0] offset;
        begin offset = (({5'b0, sa} << 2) + {5'b0, slot}) * 5; valid_at = data[offset]; end
    endfunction
    function automatic logic [3:0] pattern_at(input logic [79:0] data, input logic [1:0] sa, input logic [1:0] slot);
        logic [6:0] offset;
        begin offset = (({5'b0, sa} << 2) + {5'b0, slot}) * 5; pattern_at = data[offset + 1 +: 4]; end
    endfunction
    assign image = {candidate_image_hi_i, candidate_image_lo_i};
    assign canonical_valid = valid_at(image, canonical_sa, canonical_slot);
    assign canonical_pattern = pattern_at(image, canonical_sa, canonical_slot);
    assign ca_valid = valid_at(image, ca_scan_sa, ca_scan_slot);
    assign ca_pattern = pattern_at(image, ca_scan_sa, ca_scan_slot);
    assign ca_scan_sa_o = ca_scan_sa;
    assign ca_scan_slot_o = ca_scan_slot;

    recam_dss_grid2x2_directional_rs2_cs2_m1_hyp02_early_noscratch_core canonical (
        .clk_i(clk_i), .rst_ni(rst_ni), .start_i(canonical_start_i), .candidate_valid_i(canonical_valid),
        .current_sa_o(canonical_sa), .current_slot_o(canonical_slot), .current_config_id_o(canonical_config),
        .selected_commit_o(canonical_commit), .busy_o(), .done_o(canonical_done_o),
        .group_repairable_o(canonical_repairable_o), .failure_position_o()
    );
    recam_dss_grid2x2_directional_rs2_cs2_m1_hyp02_early_continuous_analysis_core ca (
        .clk_i(clk_i), .rst_ni(rst_ni), .state_update_i(ca_state_update_i), .state_sa_i(ca_state_sa_i),
        .sa_bist_done_i(4'hf), .candidate_valid_i(ca_valid), .candidate_pattern_id_i(ca_pattern),
        .scan_active_o(ca_scan_active_o), .scan_sa_o(ca_scan_sa), .scan_slot_o(ca_scan_slot),
        .scan_config_id_o(ca_config), .solution_ready_o(), .solution_failed_o(), .solution_commit_o(ca_commit),
        .solution_sa_o(), .solution_config_o(), .solution_pattern_o(), .solution_ready_pulse_o(ca_ready_pulse_o),
        .done_o(ca_done_o), .group_repairable_o(ca_repairable_o), .failure_position_o()
    );
    always_ff @(posedge clk_i) begin
        if (!rst_ni) begin
            canonical_commit_mask_o <= '0; canonical_config_flat_o <= '0; canonical_pattern_flat_o <= '0;
            ca_commit_mask_o <= '0; ca_config_flat_o <= '0; ca_pattern_flat_o <= '0;
        end else begin
            if (canonical_commit) begin
                canonical_commit_mask_o[canonical_sa] <= 1'b1;
                canonical_config_flat_o[canonical_sa*3 +: 3] <= canonical_config;
                canonical_pattern_flat_o[canonical_sa*4 +: 4] <= canonical_pattern;
            end
            if (ca_commit) begin
                ca_commit_mask_o[ca.solution_sa_o] <= 1'b1;
                ca_config_flat_o[ca.solution_sa_o*3 +: 3] <= ca.solution_config_o;
                ca_pattern_flat_o[ca.solution_sa_o*4 +: 4] <= ca.solution_pattern_o;
            end
        end
    end
endmodule

`default_nettype wire
