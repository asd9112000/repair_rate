`timescale 1ns/1ps
module tb_group_demo;
  reg clk_i=0, rst_ni=0, start_i=0;
  reg [4:0] pivot_valid_i=1;
  reg [44:0] pivot_rows_flat_i=0;
  reg [64:0] pivot_cols_flat_i=0;
  reg [4:0] row_gt1_i=0,row_gt2_i=0,row_gt3_i=0,col_gt1_i=0,col_gt2_i=0,col_gt3_i=0;
  reg [6:0] hybrid_valid_i=0,hybrid_descriptor_i=0;
  reg [20:0] hybrid_pointer_flat_i=0;
  reg [90:0] hybrid_differing_flat_i=0;
  reg conventional_overflow_i=0;
  wire busy_o,done_o,group_repairable_o;
  wire [3:0] sa_commit_valid_o,borrow_flat_o,release_flat_o;
  wire [11:0] ledger_released_borrower_o,selected_config_flat_o;
  wire [15:0] selected_pattern_flat_o;
  wire [7:0] selected_donor_flat_o;
  wire [1:0] failure_position_o;
  wire [259:0] final_repair_address_flat_o;
  wire [19:0] final_repair_is_row_flat_o,final_repair_line_valid_flat_o;
  integer cycle,sa,slot,idx;
  reg observed_done;
  always #10 clk_i=~clk_i;
  recam_dss_hyp02_static_global_top dut (.*);
  initial begin
    $fsdbDumpfile("group_demo.fsdb");
    $fsdbDumpvars(0,tb_group_demo);
    for (slot=0;slot<5;slot=slot+1) begin
      pivot_rows_flat_i[slot*9 +: 9]=10+slot;
      pivot_cols_flat_i[slot*13 +: 13]=100+slot;
    end
    repeat (2) @(negedge clk_i);
    rst_ni=1;
    @(negedge clk_i); start_i=1;
    @(negedge clk_i); start_i=0;
    observed_done=0;
    for (cycle=1;cycle<=32 && !observed_done;cycle=cycle+1) begin
      @(negedge clk_i);
      if (done_o) begin
        observed_done=1;
        $display("DONE cycle=%0d repairable=%0d commit=%h config=%h pattern=%h valid=%h is_row=%h",cycle,group_repairable_o,sa_commit_valid_o,selected_config_flat_o,selected_pattern_flat_o,final_repair_line_valid_flat_o,final_repair_is_row_flat_o);
        if (group_repairable_o !== 1'b1 || sa_commit_valid_o !== 4'hf) $fatal(1,"Unexpected unsuccessful group decision");
        for (sa=0;sa<4;sa=sa+1)
          for (slot=0;slot<5;slot=slot+1) begin
            idx=sa*5+slot;
            if (final_repair_line_valid_flat_o[idx])
              $display("SA=%0d slot=%0d is_row=%0d address=%0d",sa,slot,final_repair_is_row_flat_o[idx],final_repair_address_flat_o[idx*13 +: 13]);
          end
        if (final_repair_line_valid_flat_o === 20'b0) $fatal(1,"No valid repair line");
      end
    end
    if (!observed_done) $fatal(1,"Timeout waiting for done");
    $display("GROUP_DEMO PASS: observed outputs, not independent golden");
    #20 $finish;
  end
endmodule
