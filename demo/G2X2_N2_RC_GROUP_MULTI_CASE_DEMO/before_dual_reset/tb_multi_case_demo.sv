`timescale 1ns/1ps
module tb_multi_case_demo;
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
  integer sa,slot,cycles,k,j,n,case_no,completed_cases=0;
  integer results_fd,events_fd;
  integer selected_case=0,first_case=1,last_case=5,expected_cases=5;
  integer demo_group_fault_count=0,demo_sa_fault_count=0,coverage_error_count=0;
  integer total_coverage_errors=0,demo_total_fault_count=0;
  reg [271:0] case_projection[0:4];
  wire [2:0] demo_selected_dut;
  reg [293:0] snapshot_mem[0:279];
  reg covered;
  reg [2:0] demo_case_id=0;
  reg [1:0] demo_sa_id=0;
  reg [3:0] demo_fault_index=0;
  reg demo_case_running=0,demo_case_done=0;
  assign demo_selected_dut=(demo_case_id==0)?3'd0:(demo_case_id-3'd1);

  function automatic integer fault_count(input integer c,input integer s);
    case(c)
      1: case(s) 0:fault_count=12; 1:fault_count=13; 2:fault_count=14; 3:fault_count=12; endcase
      2: case(s) 0:fault_count=14; 1:fault_count=12; 2:fault_count=13; 3:fault_count=14; endcase
      3: case(s) 0:fault_count=13; 1:fault_count=14; 2:fault_count=12; 3:fault_count=13; endcase
      4: case(s) 0:fault_count=12; 1:fault_count=14; 2:fault_count=13; 3:fault_count=12; endcase
      5: case(s) 0:fault_count=14; 1:fault_count=13; 2:fault_count=14; 3:fault_count=13; endcase
      default: fault_count=0;
    endcase
  endfunction
  function automatic integer fault_row(input integer c,input integer s,input integer f);
    fault_row=c*40+s*6+(f%2);
  endfunction
  function automatic integer fault_col(input integer c,input integer s,input integer f);
    fault_col=c*1000+s*100+f*3+1;
  endfunction
  task automatic clear_projection;
    begin
      pivot_valid_i=0; pivot_rows_flat_i=0; pivot_cols_flat_i=0;
      row_gt1_i=0;row_gt2_i=0;row_gt3_i=0;col_gt1_i=0;col_gt2_i=0;col_gt3_i=0;
      hybrid_valid_i=0;hybrid_descriptor_i=0;hybrid_pointer_flat_i=0;hybrid_differing_flat_i=0;
      conventional_overflow_i=0;
    end
  endtask
  always #10 clk_i=~clk_i;
  // Five independent instances share one initial reset; each processes one group.
  wire case_scan_active_o[0:4];
  assign scan_active_o=case_scan_active_o[demo_selected_dut];
  wire [1:0] case_active_sa_o[0:4];
  assign active_sa_o=case_active_sa_o[demo_selected_dut];
  wire [1:0] case_scan_slot_o[0:4];
  assign scan_slot_o=case_scan_slot_o[demo_selected_dut];
  wire [2:0] case_scan_config_o[0:4];
  assign scan_config_o=case_scan_config_o[demo_selected_dut];
  wire [3:0] case_sa_result_frozen_o[0:4];
  assign sa_result_frozen_o=case_sa_result_frozen_o[demo_selected_dut];
  wire case_solution_ready_o[0:4];
  assign solution_ready_o=case_solution_ready_o[demo_selected_dut];
  wire [79:0] case_candidate_store_image_o[0:4];
  assign candidate_store_image_o=case_candidate_store_image_o[demo_selected_dut];
  wire case_group_repairable_o[0:4];
  assign group_repairable_o=case_group_repairable_o[demo_selected_dut];
  wire [3:0] case_sa_commit_valid_o[0:4];
  assign sa_commit_valid_o=case_sa_commit_valid_o[demo_selected_dut];
  wire [11:0] case_ledger_released_borrower_o[0:4];
  assign ledger_released_borrower_o=case_ledger_released_borrower_o[demo_selected_dut];
  wire [11:0] case_selected_config_flat_o[0:4];
  assign selected_config_flat_o=case_selected_config_flat_o[demo_selected_dut];
  wire [15:0] case_selected_pattern_flat_o[0:4];
  assign selected_pattern_flat_o=case_selected_pattern_flat_o[demo_selected_dut];
  wire [7:0] case_selected_donor_flat_o[0:4];
  assign selected_donor_flat_o=case_selected_donor_flat_o[demo_selected_dut];
  wire [3:0] case_borrow_flat_o[0:4];
  assign borrow_flat_o=case_borrow_flat_o[demo_selected_dut];
  wire [3:0] case_release_flat_o[0:4];
  assign release_flat_o=case_release_flat_o[demo_selected_dut];
  wire [259:0] case_final_repair_address_flat_o[0:4];
  assign final_repair_address_flat_o=case_final_repair_address_flat_o[demo_selected_dut];
  wire [19:0] case_final_repair_is_row_flat_o[0:4];
  assign final_repair_is_row_flat_o=case_final_repair_is_row_flat_o[demo_selected_dut];
  wire [19:0] case_final_repair_line_valid_flat_o[0:4];
  assign final_repair_line_valid_flat_o=case_final_repair_line_valid_flat_o[demo_selected_dut];
  genvar case_index;
  generate for(case_index=0;case_index<5;case_index=case_index+1) begin : case_duts
    wire [4:0] pivot_valid_i;
    wire [44:0] pivot_rows_flat_i;
    wire [64:0] pivot_cols_flat_i;
    wire [4:0] row_gt1_i;
    wire [4:0] row_gt2_i;
    wire [4:0] row_gt3_i;
    wire [4:0] col_gt1_i;
    wire [4:0] col_gt2_i;
    wire [4:0] col_gt3_i;
    wire [6:0] hybrid_valid_i;
    wire [20:0] hybrid_pointer_flat_i;
    wire [6:0] hybrid_descriptor_i;
    wire [90:0] hybrid_differing_flat_i;
    wire conventional_overflow_i;
    assign {pivot_valid_i,pivot_rows_flat_i,pivot_cols_flat_i,row_gt1_i,row_gt2_i,row_gt3_i,col_gt1_i,col_gt2_i,col_gt3_i,hybrid_valid_i,hybrid_pointer_flat_i,hybrid_descriptor_i,hybrid_differing_flat_i,conventional_overflow_i}=case_projection[case_index];
    wire selected_case_update=state_update_i && demo_case_running && (demo_case_id==case_index+1);
    wire selected_case_done=test_done_valid_i && demo_case_running && (demo_case_id==case_index+1);
    recam_dss_hyp02_static_global_live_state_top dut (
      .clk_i(clk_i),
      .rst_ni(rst_ni),
      .state_update_i(selected_case_update),
      .state_sa_i(state_sa_i),
      .test_done_valid_i(selected_case_done),
      .test_done_sa_i(test_done_sa_i),
      .pivot_valid_i(pivot_valid_i),
      .pivot_rows_flat_i(pivot_rows_flat_i),
      .pivot_cols_flat_i(pivot_cols_flat_i),
      .row_gt1_i(row_gt1_i),
      .row_gt2_i(row_gt2_i),
      .row_gt3_i(row_gt3_i),
      .col_gt1_i(col_gt1_i),
      .col_gt2_i(col_gt2_i),
      .col_gt3_i(col_gt3_i),
      .hybrid_valid_i(hybrid_valid_i),
      .hybrid_pointer_flat_i(hybrid_pointer_flat_i),
      .hybrid_descriptor_i(hybrid_descriptor_i),
      .hybrid_differing_flat_i(hybrid_differing_flat_i),
      .conventional_overflow_i(conventional_overflow_i),
      .scan_active_o(case_scan_active_o[case_index]),
      .active_sa_o(case_active_sa_o[case_index]),
      .scan_slot_o(case_scan_slot_o[case_index]),
      .scan_config_o(case_scan_config_o[case_index]),
      .sa_result_frozen_o(case_sa_result_frozen_o[case_index]),
      .solution_ready_o(case_solution_ready_o[case_index]),
      .candidate_store_image_o(case_candidate_store_image_o[case_index]),
      .group_repairable_o(case_group_repairable_o[case_index]),
      .sa_commit_valid_o(case_sa_commit_valid_o[case_index]),
      .ledger_released_borrower_o(case_ledger_released_borrower_o[case_index]),
      .selected_config_flat_o(case_selected_config_flat_o[case_index]),
      .selected_pattern_flat_o(case_selected_pattern_flat_o[case_index]),
      .selected_donor_flat_o(case_selected_donor_flat_o[case_index]),
      .borrow_flat_o(case_borrow_flat_o[case_index]),
      .release_flat_o(case_release_flat_o[case_index]),
      .final_repair_address_flat_o(case_final_repair_address_flat_o[case_index]),
      .final_repair_is_row_flat_o(case_final_repair_is_row_flat_o[case_index]),
      .final_repair_line_valid_flat_o(case_final_repair_line_valid_flat_o[case_index])
    );
  end endgenerate
  // All checks below apply after the synchronous reset edge has initialized DUT state.
  always @(posedge clk_i) begin
    if (rst_ni) begin
      if (state_update_i && state_sa_i !== active_sa_o) $fatal(1,"Update targets inactive SA");
      if (test_done_valid_i && test_done_sa_i !== active_sa_o) $fatal(1,"Done targets inactive SA");
      #1;
      if ($isunknown({rst_ni,state_update_i,state_sa_i,test_done_valid_i,test_done_sa_i,
          pivot_valid_i,pivot_rows_flat_i,pivot_cols_flat_i,row_gt1_i,row_gt2_i,row_gt3_i,
          col_gt1_i,col_gt2_i,col_gt3_i,hybrid_valid_i,hybrid_pointer_flat_i,
          hybrid_descriptor_i,hybrid_differing_flat_i,conventional_overflow_i,
          solution_ready_o,group_repairable_o,sa_commit_valid_o,selected_config_flat_o,
          selected_pattern_flat_o,final_repair_line_valid_flat_o,final_repair_is_row_flat_o,
          final_repair_address_flat_o,scan_active_o,active_sa_o,sa_result_frozen_o}))
        $fatal(1,"Unexplained X/Z after reset");
      if (!solution_ready_o && sa_commit_valid_o !== 0) $fatal(1,"Early GROUP commit");
    end
  end
  initial begin
    for(j=0;j<5;j=j+1) case_projection[j]=0;
    if ($value$plusargs("CASE_ID=%d",selected_case)) begin
      if(selected_case<1 || selected_case>5) $fatal(1,"CASE_ID must be 1..5");
      first_case=selected_case;last_case=selected_case;expected_cases=1;
    end
    $readmemh("snapshots.mem",snapshot_mem);
    $fsdbDumpfile("multi_case_demo.fsdb");
    // Record all hierarchy levels, including analyzer and unpacked memories.
    $fsdbDumpvars(0,tb_multi_case_demo,"+all");
    $fsdbDumpMDA(0,tb_multi_case_demo);
    results_fd=$fopen("results.csv","w"); events_fd=$fopen("events.csv","w");
    if (!results_fd || !events_fd) $fatal(1,"Cannot open result logs");
    $fdisplay(results_fd,"case,time_ps,repairable,commit,config_hex,pattern_hex,valid_hex,type_hex,address_hex,coverage_errors");
    $fdisplay(events_fd,"case,sa,fault_index,time_ps,event,row,col");
    // System reset occurs once, before any group case.
    repeat(3) @(negedge clk_i);
    if ({solution_ready_o,group_repairable_o,sa_commit_valid_o,sa_result_frozen_o,
         candidate_store_image_o,selected_config_flat_o,selected_pattern_flat_o,
         final_repair_line_valid_flat_o,final_repair_address_flat_o} !== '0)
      $fatal(1,"Initial system reset did not clear state");
    if(active_sa_o !== 0) $fatal(1,"Initial reset did not select SA0");
    rst_ni=1;
    for(case_no=first_case;case_no<=last_case;case_no=case_no+1) begin
      @(negedge clk_i);
      state_update_i=0;test_done_valid_i=0;demo_address_valid=0;
      demo_case_done=0;demo_fault_index=0;demo_case_id=case_no;demo_case_running=1;
      demo_group_fault_count=0;coverage_error_count=0;
      $display("CASE_START case=%0d time=%0t",case_no,$time);
      // Require a fresh group boundary; a retained ready level is not a new result.
      cycles=0;
      while ((active_sa_o !== 2'd0 || solution_ready_o !== 1'b0 ||
              sa_result_frozen_o !== 4'h0 || sa_commit_valid_o !== 4'h0) && cycles<32) begin
        @(negedge clk_i);cycles=cycles+1;
      end
      if(active_sa_o !== 2'd0 || solution_ready_o !== 1'b0 ||
         sa_result_frozen_o !== 4'h0 || sa_commit_valid_o !== 4'h0) begin
        $display("GROUP_RESTART_BLOCKED case=%0d completed=%0d ready=%b active_sa=%0d frozen=%h commit=%h rst_ni=%b",
                 case_no,completed_cases,solution_ready_o,active_sa_o,sa_result_frozen_o,sa_commit_valid_o,rst_ni);
        $fclose(results_fd);$fclose(events_fd);
        $fatal(1,"No fresh GROUP boundary without reset; RTL restart protocol required");
      end
      for(sa=0;sa<4;sa=sa+1) begin
        if(active_sa_o !== sa[1:0]) $fatal(1,"Unexpected active SA");
        demo_sa_id=sa;demo_fault_sa=sa;state_sa_i=sa;test_done_sa_i=sa;
        clear_projection();
        n=fault_count(case_no,sa);demo_sa_fault_count=0;
        for(k=0;k<n;k=k+1) begin
          // Replay actual C++ collector prefixes; reject duplicate physical cells.
          for(j=0;j<k;j=j+1)
            if(fault_row(case_no,sa,k)==fault_row(case_no,sa,j) &&
               fault_col(case_no,sa,k)==fault_col(case_no,sa,j))
              $fatal(1,"Duplicate fault cell in selected case");
          @(negedge clk_i);
          demo_fault_index=k+1;demo_address_valid=1;demo_group_fault_count=demo_group_fault_count+1;demo_total_fault_count=demo_total_fault_count+1;demo_sa_fault_count=demo_sa_fault_count+1;
          demo_fault_row=fault_row(case_no,sa,k);demo_fault_col=fault_col(case_no,sa,k);
          $fdisplay(events_fd,"%0d,%0d,%0d,%0t,fault_event,%0d,%0d",case_no,sa,k+1,$time,demo_fault_row,demo_fault_col);
          @(negedge clk_i);
          demo_address_valid=0;
          if ({demo_fault_row,demo_fault_col} !== snapshot_mem[((case_no-1)*4+sa)*14+k][293:272])
            $fatal(1,"Fault address differs from collector replay record");
          {pivot_valid_i,pivot_rows_flat_i,pivot_cols_flat_i,
           row_gt1_i,row_gt2_i,row_gt3_i,col_gt1_i,col_gt2_i,col_gt3_i,
           hybrid_valid_i,hybrid_pointer_flat_i,hybrid_descriptor_i,
           hybrid_differing_flat_i,conventional_overflow_i} = snapshot_mem[((case_no-1)*4+sa)*14+k][271:0];
          if ((pivot_valid_i & (pivot_valid_i+5'd1)) !== 0) $fatal(1,"Noncompact prefix");
          case_projection[case_no-1]=snapshot_mem[((case_no-1)*4+sa)*14+k][271:0];
          state_update_i=1;
          $fdisplay(events_fd,"%0d,%0d,%0d,%0t,state_update_drive,%0d,%0d",case_no,sa,k+1,$time,demo_fault_row,demo_fault_col);
          @(negedge clk_i);state_update_i=0;
          // Next fault may restart a partial scan, but state is stable between updates.
          @(negedge clk_i);
        end
        if(demo_sa_fault_count<12 || demo_sa_fault_count>14) $fatal(1,"SA fault count outside 12..14");
        $display("SA_FAULT_COUNT case=%0d sa=%0d faults=%0d",case_no,sa,demo_sa_fault_count);
        repeat(5) @(negedge clk_i);
        test_done_valid_i=1;
        $fdisplay(events_fd,"%0d,%0d,%0d,%0t,test_done_drive,0,0",case_no,sa,n,$time);
        @(negedge clk_i);test_done_valid_i=0;
        cycles=0;
        while(!sa_result_frozen_o[sa] && cycles<24) begin @(negedge clk_i);cycles=cycles+1;end
        if(!sa_result_frozen_o[sa]) $fatal(1,"SA freeze timeout");
      end
      cycles=0;
      while(!solution_ready_o && cycles<24) begin @(negedge clk_i);cycles=cycles+1;end
      if(!solution_ready_o || sa_result_frozen_o !== 4'hf) $fatal(1,"GROUP timeout/freeze failure");
      if(sa_commit_valid_o !== (group_repairable_o ? 4'hf : 4'h0)) $fatal(1,"Bad atomic commit");
      if(!group_repairable_o && final_repair_line_valid_flat_o !== 0) $fatal(1,"Failure with valid repair lines");
      // Independent coverage property for this restricted fault list; exact selector choice remains observed.
      if(group_repairable_o) for(sa=0;sa<4;sa=sa+1) begin
        for(k=0;k<fault_count(case_no,sa);k=k+1) begin
          covered=0;
          for(slot=0;slot<5;slot=slot+1)
            if(final_repair_line_valid_flat_o[sa*5+slot] &&
               ((final_repair_is_row_flat_o[sa*5+slot] && final_repair_address_flat_o[(sa*5+slot)*13 +: 13]==fault_row(case_no,sa,k)) ||
                (!final_repair_is_row_flat_o[sa*5+slot] && final_repair_address_flat_o[(sa*5+slot)*13 +: 13]==fault_col(case_no,sa,k)))) covered=1;
          if(!covered) begin
            coverage_error_count=coverage_error_count+1;
            $display("COVERAGE_MISMATCH case=%0d SA=%0d fault=%0d row=%0d col=%0d",case_no,sa,k+1,fault_row(case_no,sa,k),fault_col(case_no,sa,k));
          end
        end
      end
      $fdisplay(results_fd,"%0d,%0t,%0d,%h,%h,%h,%h,%h,%h,%0d",case_no,$time,group_repairable_o,sa_commit_valid_o,selected_config_flat_o,selected_pattern_flat_o,final_repair_line_valid_flat_o,final_repair_is_row_flat_o,final_repair_address_flat_o,coverage_error_count);
      $display("CASE_END case=%0d repairable=%0d commit=%h config=%h pattern=%h time=%0t",case_no,group_repairable_o,sa_commit_valid_o,selected_config_flat_o,selected_pattern_flat_o,$time);
      for(sa=0;sa<4;sa=sa+1) for(slot=0;slot<5;slot=slot+1)
        if(final_repair_line_valid_flat_o[sa*5+slot]) $display("LINE case=%0d sa=%0d slot=%0d row=%0d address=%0d",case_no,sa,slot,final_repair_is_row_flat_o[sa*5+slot],final_repair_address_flat_o[(sa*5+slot)*13 +: 13]);
      if(demo_group_fault_count<48 || demo_group_fault_count>56)
        $fatal(1,"GROUP fault count outside 48..56");
      $display("GROUP_FAULT_COUNT case=%0d faults=%0d",case_no,demo_group_fault_count);
      total_coverage_errors=total_coverage_errors+coverage_error_count;
      completed_cases=completed_cases+1;demo_case_running=0;demo_case_done=1;
      repeat(4) @(negedge clk_i);
    end
    if(completed_cases!=expected_cases) $fatal(1,"Incomplete cases");
    $display("ALL_CASE_INPUTS_COMPLETE cases=%0d faults=%0d",completed_cases,demo_total_fault_count);
    if(total_coverage_errors!=0) begin
      $display("MULTI_CASE_DEMO FAIL completed_cases=%0d coverage_errors=%0d",completed_cases,total_coverage_errors);
      $fclose(results_fd);$fclose(events_fd);
      $fatal(1,"Input sequence completed; DUT repair coverage mismatch");
    end
    $display("MULTI_CASE_DEMO PASS cases=%0d protocol/reset/XZ/coverage checks=PASS",completed_cases);
    $fclose(results_fd);$fclose(events_fd);#20;$finish;
  end
  initial begin #50000;$fatal(1,"Global timeout");end
endmodule
