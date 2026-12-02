`timescale 1ns/1ps
module tb_cam_update_demo;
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
  integer sa,slot,cycles;
  always #10 clk_i=~clk_i;
  recam_dss_hyp02_static_global_live_state_top dut (.*);
  initial begin
    $fsdbDumpfile("cam_update_demo.fsdb");
    $fsdbDumpvars(0,tb_cam_update_demo);
    repeat(2) @(negedge clk_i);
    rst_ni=1;
    // Demo event is not a DUT input. Snapshot is assigned separately one cycle later.
    @(negedge clk_i); demo_address_valid=1; demo_fault_sa=0; demo_fault_row=10; demo_fault_col=100;
    @(negedge clk_i); demo_address_valid=0;
    pivot_valid_i=5'b00001; pivot_rows_flat_i[0 +: 9]=9'd10; pivot_cols_flat_i[0 +: 13]=13'd100;
    state_sa_i=0; state_update_i=1;
    @(negedge clk_i); state_update_i=0;
    // Second distinct row and column are a second synthetic pivot.
    @(negedge clk_i); demo_address_valid=1; demo_fault_row=20; demo_fault_col=200;
    @(negedge clk_i); demo_address_valid=0;
    pivot_valid_i=5'b00011; pivot_rows_flat_i[9 +: 9]=9'd20; pivot_cols_flat_i[13 +: 13]=13'd200;
    state_update_i=1;
    @(negedge clk_i); state_update_i=0;
    @(negedge clk_i); test_done_sa_i=0; test_done_valid_i=1;
    @(negedge clk_i); test_done_valid_i=0;
    cycles=0;
    while (!sa_result_frozen_o[0] && cycles<20) begin @(negedge clk_i); cycles=cycles+1; end
    if (!sa_result_frozen_o[0]) $fatal(1,"SA0 freeze timeout");
    for(sa=1;sa<4;sa=sa+1) begin
      if (active_sa_o !== sa[1:0]) $fatal(1,"Wrong active SA");
      // Empty finalized snapshot for each other SA, held throughout its scan.
      pivot_valid_i=0; pivot_rows_flat_i=0; pivot_cols_flat_i=0;
      state_sa_i=sa[1:0]; test_done_sa_i=sa[1:0];
      state_update_i=1; test_done_valid_i=1;
      @(negedge clk_i); state_update_i=0; test_done_valid_i=0;
      cycles=0;
      while (!sa_result_frozen_o[sa] && cycles<20) begin @(negedge clk_i); cycles=cycles+1; end
      if (!sa_result_frozen_o[sa]) $fatal(1,"SA freeze timeout sa=%0d",sa);
    end
    cycles=0;
    while (!solution_ready_o && cycles<20) begin @(negedge clk_i); cycles=cycles+1; end
    if (!solution_ready_o) $fatal(1,"GROUP ready timeout");
    if (group_repairable_o !== 1'b1 || sa_commit_valid_o !== 4'hf) $fatal(1,"Unexpected GROUP failure");
    if ((final_repair_line_valid_flat_o & 20'h0001f)==0) $fatal(1,"SA0 has no valid lines");
    $display("READY repairable=%0d commit=%h config=%h pattern=%h line_valid=%h is_row=%h",group_repairable_o,sa_commit_valid_o,selected_config_flat_o,selected_pattern_flat_o,final_repair_line_valid_flat_o,final_repair_is_row_flat_o);
    for(sa=0;sa<4;sa=sa+1) for(slot=0;slot<5;slot=slot+1)
      if(final_repair_line_valid_flat_o[sa*5+slot])
        $display("SA=%0d slot=%0d is_row=%0d address=%0d",sa,slot,final_repair_is_row_flat_o[sa*5+slot],final_repair_address_flat_o[(sa*5+slot)*13 +: 13]);
    $display("CAM_UPDATE_DEMO PASS (outputs observed, not independently golden)");
    #40 $finish;
  end
  initial begin #4000; $fatal(1,"global timeout"); end
endmodule
