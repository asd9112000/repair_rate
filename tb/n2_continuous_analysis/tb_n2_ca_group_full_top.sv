`default_nettype none

module tb_n2_ca_group_state_source (
    input logic [7:0] seed_i,
    output logic [4:0] pivot_valid_o,
    output logic [44:0] pivot_rows_o,
    output logic [64:0] pivot_cols_o,
    output logic [4:0] row_gt1_o, output logic [4:0] row_gt2_o, output logic [4:0] row_gt3_o,
    output logic [4:0] col_gt1_o, output logic [4:0] col_gt2_o, output logic [4:0] col_gt3_o,
    output logic [6:0] hybrid_valid_o, output logic [20:0] hybrid_pointer_o,
    output logic [6:0] hybrid_descriptor_o, output logic [90:0] hybrid_differing_o,
    output logic conventional_overflow_o
);
    always_comb begin
        pivot_valid_o = seed_i[4:0];
        pivot_rows_o = {5{{1'b0, seed_i}}};
        pivot_cols_o = {5{{5'b0, seed_i}}};
        row_gt1_o = {seed_i[4:1], seed_i[0]};
        row_gt2_o = {seed_i[3:0], seed_i[4]};
        row_gt3_o = {seed_i[2:0], seed_i[4:3]};
        col_gt1_o = {seed_i[0], seed_i[4:1]};
        col_gt2_o = {seed_i[1:0], seed_i[4:2]};
        col_gt3_o = {seed_i[2:0], seed_i[4:3]};
        hybrid_valid_o = seed_i[6:0];
        hybrid_pointer_o = '0;
        hybrid_descriptor_o = seed_i[6:0];
        hybrid_differing_o = '0;
        conventional_overflow_o = seed_i[7];
    end
endmodule

module tb_n2_ca_group_full_top (
    input logic clk_i, input logic rst_ni, input logic canonical_start_i,
    input logic ca_state_update_i, input logic [1:0] ca_state_sa_i,
    input logic [3:0] ca_bist_done_i, input logic [31:0] state_seed_flat_i,
    output logic canonical_done_o, output logic canonical_repairable_o,
    output logic [3:0] canonical_commit_o, output logic [11:0] canonical_config_o,
    output logic [15:0] canonical_pattern_o, output logic [7:0] canonical_donor_o,
    output logic [3:0] canonical_borrow_o, output logic [3:0] canonical_release_o,
    output logic [259:0] canonical_address_o, output logic [19:0] canonical_is_row_o,
    output logic [19:0] canonical_line_valid_o, output logic ca_ready_o,
    output logic ca_commit_o, output logic [3:0] ca_frozen_o, output logic ca_repairable_o,
    output logic [3:0] ca_sa_commit_o, output logic [11:0] ca_config_o,
    output logic [15:0] ca_pattern_o, output logic [7:0] ca_donor_o,
    output logic [3:0] ca_borrow_o, output logic [3:0] ca_release_o,
    output logic [259:0] ca_address_o, output logic [19:0] ca_is_row_o,
    output logic [19:0] ca_line_valid_o
);
    logic [1:0] canonical_sa;
    logic [7:0] canonical_seed, ca_input_seed;
    logic [4:0] cpv, capv; logic [44:0] cpr, capr; logic [64:0] cpc, capc;
    logic [4:0] cr1,cr2,cr3,cc1,cc2,cc3, ar1,ar2,ar3,ac1,ac2,ac3;
    logic [6:0] chv,chd,ahv,ahd; logic [20:0] chp,ahp; logic [90:0] chdf,ahdf;
    logic cov,aov;
    assign canonical_sa = canonical.core.collect_sa_q;
    assign canonical_seed = state_seed_flat_i[canonical_sa*8 +: 8];
    assign ca_input_seed = state_seed_flat_i[ca_state_sa_i*8 +: 8];
    tb_n2_ca_group_state_source canonical_source(.seed_i(canonical_seed),.pivot_valid_o(cpv),.pivot_rows_o(cpr),.pivot_cols_o(cpc),.row_gt1_o(cr1),.row_gt2_o(cr2),.row_gt3_o(cr3),.col_gt1_o(cc1),.col_gt2_o(cc2),.col_gt3_o(cc3),.hybrid_valid_o(chv),.hybrid_pointer_o(chp),.hybrid_descriptor_o(chd),.hybrid_differing_o(chdf),.conventional_overflow_o(cov));
    tb_n2_ca_group_state_source ca_source(.seed_i(ca_input_seed),.pivot_valid_o(capv),.pivot_rows_o(capr),.pivot_cols_o(capc),.row_gt1_o(ar1),.row_gt2_o(ar2),.row_gt3_o(ar3),.col_gt1_o(ac1),.col_gt2_o(ac2),.col_gt3_o(ac3),.hybrid_valid_o(ahv),.hybrid_pointer_o(ahp),.hybrid_descriptor_o(ahd),.hybrid_differing_o(ahdf),.conventional_overflow_o(aov));
    recam_dss_hyp02_static_global_top canonical(.clk_i(clk_i),.rst_ni(rst_ni),.start_i(canonical_start_i),.pivot_valid_i(cpv),.pivot_rows_flat_i(cpr),.pivot_cols_flat_i(cpc),.row_gt1_i(cr1),.row_gt2_i(cr2),.row_gt3_i(cr3),.col_gt1_i(cc1),.col_gt2_i(cc2),.col_gt3_i(cc3),.hybrid_valid_i(chv),.hybrid_pointer_flat_i(chp),.hybrid_descriptor_i(chd),.hybrid_differing_flat_i(chdf),.conventional_overflow_i(cov),.busy_o(),.done_o(canonical_done_o),.group_repairable_o(canonical_repairable_o),.sa_commit_valid_o(canonical_commit_o),.ledger_released_borrower_o(),.selected_config_flat_o(canonical_config_o),.selected_pattern_flat_o(canonical_pattern_o),.selected_donor_flat_o(canonical_donor_o),.borrow_flat_o(canonical_borrow_o),.release_flat_o(canonical_release_o),.failure_position_o(),.final_repair_address_flat_o(canonical_address_o),.final_repair_is_row_flat_o(canonical_is_row_o),.final_repair_line_valid_flat_o(canonical_line_valid_o));
    recam_dss_hyp02_static_global_continuous_analysis_top ca(.clk_i(clk_i),.rst_ni(rst_ni),.state_update_i(ca_state_update_i),.state_sa_i(ca_state_sa_i),.sa_bist_done_i(ca_bist_done_i),.pivot_valid_i(capv),.pivot_rows_flat_i(capr),.pivot_cols_flat_i(capc),.row_gt1_i(ar1),.row_gt2_i(ar2),.row_gt3_i(ar3),.col_gt1_i(ac1),.col_gt2_i(ac2),.col_gt3_i(ac3),.hybrid_valid_i(ahv),.hybrid_pointer_flat_i(ahp),.hybrid_descriptor_i(ahd),.hybrid_differing_flat_i(ahdf),.conventional_overflow_i(aov),.sa_result_frozen_o(ca_frozen_o),.solution_ready_o(ca_ready_o),.solution_commit_o(ca_commit_o),.group_repairable_o(ca_repairable_o),.sa_commit_valid_o(ca_sa_commit_o),.ledger_released_borrower_o(),.selected_config_flat_o(ca_config_o),.selected_pattern_flat_o(ca_pattern_o),.selected_donor_flat_o(ca_donor_o),.borrow_flat_o(ca_borrow_o),.release_flat_o(ca_release_o),.final_repair_address_flat_o(ca_address_o),.final_repair_is_row_flat_o(ca_is_row_o),.final_repair_line_valid_flat_o(ca_line_valid_o));
endmodule

`default_nettype wire
