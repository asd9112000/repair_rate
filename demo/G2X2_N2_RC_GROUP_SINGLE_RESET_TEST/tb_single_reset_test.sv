`timescale 1ns/1ps
module tb_single_reset_test;
  reg clk_i=0, rst_ni=0;
  reg demo_address_valid=0;
  reg [1:0] demo_fault_sa=0;
  reg [8:0] demo_fault_row=0;
  reg [12:0] demo_fault_col=0;
  reg state_update_i=0;
  reg [1:0] state_sa_i=0;
  reg test_done_valid_i=0;
  reg [1:0] test_done_sa_i=0;
  reg [4:0] pivot_valid_i=0;
  reg [44:0] pivot_rows_flat_i=0;
  reg [64:0] pivot_cols_flat_i=0;
  reg [4:0] row_gt1_i=0,row_gt2_i=0,row_gt3_i=0;
  reg [4:0] col_gt1_i=0,col_gt2_i=0,col_gt3_i=0;
  reg [6:0] hybrid_valid_i=0,hybrid_descriptor_i=0;
  reg [20:0] hybrid_pointer_flat_i=0;
  reg [90:0] hybrid_differing_flat_i=0;
  reg conventional_overflow_i=0;
  wire scan_active_o,solution_ready_o,group_repairable_o;
  wire [1:0] active_sa_o,scan_slot_o;
  wire [2:0] scan_config_o;
  wire [3:0] sa_result_frozen_o,sa_commit_valid_o,borrow_flat_o,release_flat_o;
  wire [79:0] candidate_store_image_o;
  wire [11:0] ledger_released_borrower_o,selected_config_flat_o;
  wire [15:0] selected_pattern_flat_o;
  wire [7:0] selected_donor_flat_o;
  wire [259:0] final_repair_address_flat_o;
  wire [19:0] final_repair_is_row_flat_o,final_repair_line_valid_flat_o;
  integer sa,slot,cycles,probe;
  reg [2:0] demo_phase=0;
  reg [259:0] saved_address;
  reg [19:0] saved_valid,saved_type;
  reg [11:0] saved_config;
  reg [15:0] saved_pattern;
  reg [79:0] saved_candidates;
  always #10 clk_i=~clk_i;
  recam_dss_hyp02_static_global_live_state_top dut (.*);
  initial begin
    $fsdbDumpfile("single_reset_test.fsdb");
    // Record all hierarchy levels, including analyzer and unpacked memories.
    $fsdbDumpvars(0,tb_single_reset_test,"+all");
    $fsdbDumpMDA(0,tb_single_reset_test);
    // The only reset assertion in this test is initial rst_ni=0.
    repeat(3) @(negedge clk_i);
    rst_ni=1; demo_phase=1;
    for(sa=0;sa<4;sa=sa+1) begin
      if(active_sa_o !== sa[1:0]) $fatal(1,"Wrong first-group active SA");
      pivot_valid_i=1; pivot_rows_flat_i=10+sa; pivot_cols_flat_i=100+sa;
      state_sa_i=sa;test_done_sa_i=sa;state_update_i=1;test_done_valid_i=1;
      @(negedge clk_i);state_update_i=0;test_done_valid_i=0;
      cycles=0;
      while(!sa_result_frozen_o[sa] && cycles<24) begin @(negedge clk_i);cycles=cycles+1;end
      if(!sa_result_frozen_o[sa]) $fatal(1,"First group SA timeout");
    end
    cycles=0;
    while(!solution_ready_o && cycles<24) begin @(negedge clk_i);cycles=cycles+1;end
    if(solution_ready_o !== 1 || group_repairable_o !== 1 || sa_commit_valid_o !== 4'hf)
      $fatal(1,"First group failed");
    saved_address=final_repair_address_flat_o;
    saved_valid=final_repair_line_valid_flat_o;saved_type=final_repair_is_row_flat_o;
    saved_config=selected_config_flat_o;saved_pattern=selected_pattern_flat_o;
    saved_candidates=candidate_store_image_o;
    $display("FIRST_GROUP PASS ready=%b repairable=%b commit=%h config=%h pattern=%h",solution_ready_o,group_repairable_o,sa_commit_valid_o,selected_config_flat_o,selected_pattern_flat_o);
    // Probe both a new group's SA0 and the terminal active SA3, so the observation
    // distinguishes terminal-state hold from merely a mismatched SA identity.
    for(probe=0;probe<2;probe=probe+1) begin
      @(negedge clk_i);demo_phase=2+probe;
      pivot_valid_i=1;pivot_rows_flat_i=90+probe;pivot_cols_flat_i=900+probe;
      state_sa_i=(probe==0)?0:3;test_done_sa_i=state_sa_i;
      state_update_i=1;test_done_valid_i=1;
      @(negedge clk_i);state_update_i=0;test_done_valid_i=0;
      for(cycles=0;cycles<32;cycles=cycles+1) begin
        @(negedge clk_i);
        if({solution_ready_o,group_repairable_o,sa_commit_valid_o,sa_result_frozen_o,active_sa_o,scan_active_o}
           !== {1'b1,1'b1,4'hf,4'hf,2'd3,1'b0}) $fatal(1,"Terminal control unexpectedly changed");
        if({final_repair_address_flat_o,final_repair_line_valid_flat_o,final_repair_is_row_flat_o,
            selected_config_flat_o,selected_pattern_flat_o,candidate_store_image_o}
           !== {saved_address,saved_valid,saved_type,saved_config,saved_pattern,saved_candidates})
          $fatal(1,"Terminal result changed without reset");
      end
      $display("NO_RESET_REUSE probe_sa=%0d observed_cycles=32 scan_started=0 old_ready=1 old_result_unchanged=1",(probe==0)?0:3);
    end
    demo_phase=4;
    $display("SINGLE_RESET_TEST PASS: one reset supports first full group; second group does not restart");
    #40;$finish;
  end
  initial begin #5000;$fatal(1,"Test timeout");end
endmodule
