verdiSetActWin -dock widgetDock_<Decl._Tree>
wvCreateWindow
wvSetPosition -win $_nWave2 {("G1" 0)}
wvOpenFile -win $_nWave2 \
           {/home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_FSDB/group_demo.fsdb}
verdiWindowResize -win $_Verdi_1 "1513" "370" "900" "700"
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiWindowResize -win $_Verdi_1 "1513" "370" "900" "853"
verdiWindowResize -win $_Verdi_1 "1310" "124" "1130" "853"
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo"
verdiSetActWin -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut"
wvSetPosition -win $_nWave2 {("G1" 38)}
wvSetPosition -win $_nWave2 {("G1" 38)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/borrow_flat_o\[3:0\]} \
{/tb_group_demo/dut/busy_o} \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/col_gt1_i\[4:0\]} \
{/tb_group_demo/dut/col_gt2_i\[4:0\]} \
{/tb_group_demo/dut/col_gt3_i\[4:0\]} \
{/tb_group_demo/dut/collection_active} \
{/tb_group_demo/dut/conventional_overflow_i} \
{/tb_group_demo/dut/current_config\[2:0\]} \
{/tb_group_demo/dut/current_sa\[1:0\]} \
{/tb_group_demo/dut/current_slot\[1:0\]} \
{/tb_group_demo/dut/done_o} \
{/tb_group_demo/dut/failure_position_o\[1:0\]} \
{/tb_group_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_group_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
{/tb_group_demo/dut/final_repair_line_valid_flat_o\[19:0\]} \
{/tb_group_demo/dut/group_repairable_o} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_group_demo/dut/ledger_released_borrower_o\[11:0\]} \
{/tb_group_demo/dut/pattern_id\[3:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_group_demo/dut/release_flat_o\[3:0\]} \
{/tb_group_demo/dut/repairable} \
{/tb_group_demo/dut/row_gt1_i\[4:0\]} \
{/tb_group_demo/dut/row_gt2_i\[4:0\]} \
{/tb_group_demo/dut/row_gt3_i\[4:0\]} \
{/tb_group_demo/dut/rst_ni} \
{/tb_group_demo/dut/sa_commit_valid_o\[3:0\]} \
{/tb_group_demo/dut/selected_config_flat_o\[11:0\]} \
{/tb_group_demo/dut/selected_donor_flat_o\[7:0\]} \
{/tb_group_demo/dut/selected_pattern_flat_o\[15:0\]} \
{/tb_group_demo/dut/solution_valid} \
{/tb_group_demo/dut/start_i} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 \
           18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 )} \
           
wvSetPosition -win $_nWave2 {("G1" 38)}
wvGetSignalClose -win $_nWave2
wvZoomOut -win $_nWave2
wvScrollDown -win $_nWave2 0
wvScrollUp -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvSelectSignal -win $_nWave2 {( "G1" 25 )} 
wvSelectSignal -win $_nWave2 {( "G1" 25 )} 
wvSelectSignal -win $_nWave2 {( "G1" 26 )} 
wvSelectSignal -win $_nWave2 {( "G1" 24 )} 
wvSelectSignal -win $_nWave2 {( "G1" 25 )} 
wvSelectSignal -win $_nWave2 {( "G1" 26 )} 
wvSelectSignal -win $_nWave2 {( "G1" 17 )} 
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut/analyzer"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut/core"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut/pivot_address_regs"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut/core"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut/pivot_address_regs"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut/core"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut/pivot_address_regs"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo"
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
wvSetPosition -win $_nWave2 {("G1" 38)}
wvSetPosition -win $_nWave2 {("G1" 38)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/borrow_flat_o\[3:0\]} \
{/tb_group_demo/dut/busy_o} \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/col_gt1_i\[4:0\]} \
{/tb_group_demo/dut/col_gt2_i\[4:0\]} \
{/tb_group_demo/dut/col_gt3_i\[4:0\]} \
{/tb_group_demo/dut/collection_active} \
{/tb_group_demo/dut/conventional_overflow_i} \
{/tb_group_demo/dut/current_config\[2:0\]} \
{/tb_group_demo/dut/current_sa\[1:0\]} \
{/tb_group_demo/dut/current_slot\[1:0\]} \
{/tb_group_demo/dut/done_o} \
{/tb_group_demo/dut/failure_position_o\[1:0\]} \
{/tb_group_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_group_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
{/tb_group_demo/dut/final_repair_line_valid_flat_o\[19:0\]} \
{/tb_group_demo/dut/group_repairable_o} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_group_demo/dut/ledger_released_borrower_o\[11:0\]} \
{/tb_group_demo/dut/pattern_id\[3:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_group_demo/dut/release_flat_o\[3:0\]} \
{/tb_group_demo/dut/repairable} \
{/tb_group_demo/dut/row_gt1_i\[4:0\]} \
{/tb_group_demo/dut/row_gt2_i\[4:0\]} \
{/tb_group_demo/dut/row_gt3_i\[4:0\]} \
{/tb_group_demo/dut/rst_ni} \
{/tb_group_demo/dut/sa_commit_valid_o\[3:0\]} \
{/tb_group_demo/dut/selected_config_flat_o\[11:0\]} \
{/tb_group_demo/dut/selected_donor_flat_o\[7:0\]} \
{/tb_group_demo/dut/selected_pattern_flat_o\[15:0\]} \
{/tb_group_demo/dut/solution_valid} \
{/tb_group_demo/dut/start_i} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSetPosition -win $_nWave2 {("G1" 38)}
wvGetSignalClose -win $_nWave2
verdiSetActWin -win $_nWave2
wvScrollUp -win $_nWave2 17
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
wvSelectSignal -win $_nWave2 {( "G1" 5 )} 
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvSelectSignal -win $_nWave2 {( "G1" 5 )} 
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut"
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvSelectGroup -win $_nWave2 {G1}
wvScrollDown -win $_nWave2 0
wvSetPosition -win $_nWave2 {("G1" 0)}
wvSelectGroup -win $_nWave2 {G1}
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSelectGroup -win $_nWave2 {G2}
wvSelectGroup -win $_nWave2 {G2}
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut/core"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut"
wvGetSignalSetSignalFilter -win $_nWave2 "*start*"
wvSetPosition -win $_nWave2 {("G1" 38)}
wvSetPosition -win $_nWave2 {("G1" 38)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/borrow_flat_o\[3:0\]} \
{/tb_group_demo/dut/busy_o} \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/col_gt1_i\[4:0\]} \
{/tb_group_demo/dut/col_gt2_i\[4:0\]} \
{/tb_group_demo/dut/col_gt3_i\[4:0\]} \
{/tb_group_demo/dut/collection_active} \
{/tb_group_demo/dut/conventional_overflow_i} \
{/tb_group_demo/dut/current_config\[2:0\]} \
{/tb_group_demo/dut/current_sa\[1:0\]} \
{/tb_group_demo/dut/current_slot\[1:0\]} \
{/tb_group_demo/dut/done_o} \
{/tb_group_demo/dut/failure_position_o\[1:0\]} \
{/tb_group_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_group_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
{/tb_group_demo/dut/final_repair_line_valid_flat_o\[19:0\]} \
{/tb_group_demo/dut/group_repairable_o} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_group_demo/dut/ledger_released_borrower_o\[11:0\]} \
{/tb_group_demo/dut/pattern_id\[3:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_group_demo/dut/release_flat_o\[3:0\]} \
{/tb_group_demo/dut/repairable} \
{/tb_group_demo/dut/row_gt1_i\[4:0\]} \
{/tb_group_demo/dut/row_gt2_i\[4:0\]} \
{/tb_group_demo/dut/row_gt3_i\[4:0\]} \
{/tb_group_demo/dut/rst_ni} \
{/tb_group_demo/dut/sa_commit_valid_o\[3:0\]} \
{/tb_group_demo/dut/selected_config_flat_o\[11:0\]} \
{/tb_group_demo/dut/selected_donor_flat_o\[7:0\]} \
{/tb_group_demo/dut/selected_pattern_flat_o\[15:0\]} \
{/tb_group_demo/dut/solution_valid} \
{/tb_group_demo/dut/start_i} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSetPosition -win $_nWave2 {("G1" 38)}
wvScrollUp -win $_nWave2 3
wvScrollUp -win $_nWave2 14
wvSelectGroup -win $_nWave2 {G1}
wvSelectGroup -win $_nWave2 {G1}
wvSetPosition -win $_nWave2 {("G1" 0)}
wvSelectGroup -win $_nWave2 {G1} {G2}
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 0)}
wvSelectGroup -win $_nWave2 {G1}
wvSelectGroup -win $_nWave2 {G1}
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 0)}
wvSelectGroup -win $_nWave2 {G1}
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut/analyzer"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut"
wvSetPosition -win $_nWave2 {("G1" 40)}
wvSetPosition -win $_nWave2 {("G1" 40)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/borrow_flat_o\[3:0\]} \
{/tb_group_demo/dut/busy_o} \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/col_gt1_i\[4:0\]} \
{/tb_group_demo/dut/col_gt2_i\[4:0\]} \
{/tb_group_demo/dut/col_gt3_i\[4:0\]} \
{/tb_group_demo/dut/collection_active} \
{/tb_group_demo/dut/conventional_overflow_i} \
{/tb_group_demo/dut/current_config\[2:0\]} \
{/tb_group_demo/dut/current_sa\[1:0\]} \
{/tb_group_demo/dut/current_slot\[1:0\]} \
{/tb_group_demo/dut/done_o} \
{/tb_group_demo/dut/failure_position_o\[1:0\]} \
{/tb_group_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_group_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
{/tb_group_demo/dut/final_repair_line_valid_flat_o\[19:0\]} \
{/tb_group_demo/dut/group_repairable_o} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_group_demo/dut/ledger_released_borrower_o\[11:0\]} \
{/tb_group_demo/dut/pattern_id\[3:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_group_demo/dut/release_flat_o\[3:0\]} \
{/tb_group_demo/dut/repairable} \
{/tb_group_demo/dut/row_gt1_i\[4:0\]} \
{/tb_group_demo/dut/row_gt2_i\[4:0\]} \
{/tb_group_demo/dut/row_gt3_i\[4:0\]} \
{/tb_group_demo/dut/rst_ni} \
{/tb_group_demo/dut/sa_commit_valid_o\[3:0\]} \
{/tb_group_demo/dut/selected_config_flat_o\[11:0\]} \
{/tb_group_demo/dut/selected_donor_flat_o\[7:0\]} \
{/tb_group_demo/dut/selected_pattern_flat_o\[15:0\]} \
{/tb_group_demo/dut/solution_valid} \
{/tb_group_demo/dut/start_i} \
{/tb_group_demo/dut/start_i} \
{/tb_group_demo/dut/start_i} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 40 )} 
wvSetPosition -win $_nWave2 {("G1" 40)}
wvScrollDown -win $_nWave2 0
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvSelectSignal -win $_nWave2 {( "G1" 4 )} 
wvSelectSignal -win $_nWave2 {( "G1" 5 )} 
wvSelectSignal -win $_nWave2 {( "G1" 6 )} 
wvSelectSignal -win $_nWave2 {( "G1" 8 )} 
wvSelectSignal -win $_nWave2 {( "G1" 10 )} 
wvSelectSignal -win $_nWave2 {( "G1" 11 )} 
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 14 )} 
wvSelectSignal -win $_nWave2 {( "G1" 15 )} 
wvSelectSignal -win $_nWave2 {( "G1" 17 )} 
wvSelectSignal -win $_nWave2 {( "G1" 18 )} 
wvSelectSignal -win $_nWave2 {( "G1" 19 )} 
wvScrollDown -win $_nWave2 5
wvSelectSignal -win $_nWave2 {( "G1" 18 )} 
wvSelectSignal -win $_nWave2 {( "G1" 19 )} 
wvSelectSignal -win $_nWave2 {( "G1" 20 )} 
wvSelectSignal -win $_nWave2 {( "G1" 21 )} 
wvScrollDown -win $_nWave2 4
wvSelectSignal -win $_nWave2 {( "G1" 22 )} 
wvSelectSignal -win $_nWave2 {( "G1" 24 )} 
wvSelectSignal -win $_nWave2 {( "G1" 25 )} 
wvSelectSignal -win $_nWave2 {( "G1" 27 )} 
wvSelectSignal -win $_nWave2 {( "G1" 25 )} 
wvSelectSignal -win $_nWave2 {( "G1" 24 )} 
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G1" 25 )} 
wvSelectSignal -win $_nWave2 {( "G1" 24 )} 
wvSelectSignal -win $_nWave2 {( "G1" 26 )} 
wvSelectSignal -win $_nWave2 {( "G1" 25 )} 
wvSelectSignal -win $_nWave2 {( "G1" 24 )} 
wvSelectSignal -win $_nWave2 {( "G1" 25 )} 
wvSelectSignal -win $_nWave2 {( "G1" 24 )} 
wvSelectSignal -win $_nWave2 {( "G1" 25 )} 
wvSelectSignal -win $_nWave2 {( "G1" 29 )} 
wvSelectSignal -win $_nWave2 {( "G1" 28 )} 
wvSelectSignal -win $_nWave2 {( "G1" 27 )} 
wvSelectSignal -win $_nWave2 {( "G1" 26 )} 
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvScrollUp -win $_nWave2 9
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvScrollDown -win $_nWave2 19
wvSelectSignal -win $_nWave2 {( "G1" 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 \
           18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 \
           40 )} 
wvSelectSignal -win $_nWave2 {( "G1" 40 )} 
wvSelectSignal -win $_nWave2 {( "G1" 31 32 33 34 35 36 37 38 39 40 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 30)}
wvSelectSignal -win $_nWave2 {( "G1" 30 )} 
wvScrollUp -win $_nWave2 9
wvSelectSignal -win $_nWave2 {( "G1" 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 \
           18 19 20 21 22 23 24 25 26 27 28 29 30 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 0)}
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut"
wvGetSignalSetSignalFilter -win $_nWave2 "**"
wvSetPosition -win $_nWave2 {("G1" 0)}
wvSetPosition -win $_nWave2 {("G1" 0)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSetPosition -win $_nWave2 {("G1" 0)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/clk_i} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvSetPosition -win $_nWave2 {("G1" 1)}
wvGetSignalSetSignalFilter -win $_nWave2 "*start_i*"
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/clk_i} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvSetPosition -win $_nWave2 {("G1" 1)}
wvGetSignalSetSignalFilter -win $_nWave2 "*_i*"
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/clk_i} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSelectGroup -win $_nWave2 {G2}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 2 3 )} 
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 4 5 6 7 )} 
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 8 )} 
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSelectGroup -win $_nWave2 {G2}
wvScrollDown -win $_nWave2 0
wvSelectSignal -win $_nWave2 {( "G1" 8 )} 
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G2" 0)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 1)}
wvSetPosition -win $_nWave2 {("G2" 1)}
wvSelectGroup -win $_nWave2 {G2}
wvSelectSignal -win $_nWave2 {( "G2" 1 )} 
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_group_demo/dut/start_i} \
{/tb_group_demo/dut/start_i} \
{/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvAddSignal -win $_nWave2 -group {"G3" \
}
wvSelectSignal -win $_nWave2 {( "G1" 4 )} 
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSelectSignal -win $_nWave2 {( "G1" 3 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSelectSignal -win $_nWave2 {( "G1" 3 )} 
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvGetSignalSetSignalFilter -win $_nWave2 "**"
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/start_i} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvAddSignal -win $_nWave2 -group {"G3" \
}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/start_i} \
{/tb_group_demo/dut/rst_ni} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvAddSignal -win $_nWave2 -group {"G3" \
}
wvSelectSignal -win $_nWave2 {( "G1" 3 )} 
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 0)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 0)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 0)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSelectSignal -win $_nWave2 {( "G1" 3 )} 
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 0)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 0)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 4)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 9)}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G3" 0)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvAddSignal -win $_nWave2 "/tb_group_demo/dut/solution_valid"
wvSetPosition -win $_nWave2 {("G1" 10)}
wvSetPosition -win $_nWave2 {("G1" 11)}
wvSetPosition -win $_nWave2 {("G1" 0)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvSetPosition -win $_nWave2 {("G1" 11)}
wvAddSignal -win $_nWave2 "/tb_group_demo/dut/sa_commit_valid_o\[3:0\]" \
           "/tb_group_demo/dut/selected_config_flat_o\[11:0\]" \
           "/tb_group_demo/dut/selected_donor_flat_o\[7:0\]" \
           "/tb_group_demo/dut/selected_pattern_flat_o\[15:0\]"
wvSetPosition -win $_nWave2 {("G1" 11)}
wvSetPosition -win $_nWave2 {("G1" 15)}
wvSelectGroup -win $_nWave2 {G3}
wvSelectSignal -win $_nWave2 {( "G1" 14 )} 
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 13 )} 
wvSelectSignal -win $_nWave2 {( "G1" 15 )} 
wvSelectSignal -win $_nWave2 {( "G1" 14 )} 
wvSelectSignal -win $_nWave2 {( "G1" 15 )} 
wvSetPosition -win $_nWave2 {("G1" 14)}
wvSetPosition -win $_nWave2 {("G1" 13)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 13)}
wvSetPosition -win $_nWave2 {("G1" 14)}
wvSelectSignal -win $_nWave2 {( "G1" 15 )} 
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 13 )} 
wvSelectSignal -win $_nWave2 {( "G1" 15 )} 
wvSelectSignal -win $_nWave2 {( "G1" 13 )} 
wvSelectSignal -win $_nWave2 {( "G1" 14 )} 
wvSelectSignal -win $_nWave2 {( "G1" 15 )} 
wvSelectSignal -win $_nWave2 {( "G1" 13 )} 
wvSelectSignal -win $_nWave2 {( "G1" 14 )} 
wvSelectSignal -win $_nWave2 {( "G1" 14 )} 
wvSelectSignal -win $_nWave2 {( "G1" 14 )} 
wvSelectSignal -win $_nWave2 {( "G1" 15 )} 
wvSelectSignal -win $_nWave2 {( "G1" 15 )} 
wvSelectSignal -win $_nWave2 {( "G1" 15 )} 
wvSelectSignal -win $_nWave2 {( "G1" 15 )} 
wvSelectSignal -win $_nWave2 {( "G1" 14 )} 
wvSelectSignal -win $_nWave2 {( "G1" 15 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 14)}
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 11 )} 
wvSelectSignal -win $_nWave2 {( "G1" 13 )} 
wvSelectSignal -win $_nWave2 {( "G1" 11 )} 
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvAddSignal -win $_nWave2 "/tb_group_demo/dut/busy_o"
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 15)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvAddSignal -win $_nWave2 "/tb_group_demo/dut/done_o"
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 15)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 15)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvAddSignal -win $_nWave2 "/tb_group_demo/dut/group_repairable_o"
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 15)}
wvSetPosition -win $_nWave2 {("G1" 14)}
wvSetPosition -win $_nWave2 {("G1" 15)}
wvSetPosition -win $_nWave2 {("G1" 16)}
wvSetPosition -win $_nWave2 {("G1" 17)}
wvAddSignal -win $_nWave2 \
           "/tb_group_demo/dut/final_repair_address_flat_o\[259:0\]"
wvSetPosition -win $_nWave2 {("G1" 17)}
wvSetPosition -win $_nWave2 {("G1" 18)}
wvSelectSignal -win $_nWave2 {( "G1" 7 )} 
wvSelectSignal -win $_nWave2 {( "G1" 6 )} 
wvSelectSignal -win $_nWave2 {( "G1" 7 )} 
wvSelectGroup -win $_nWave2 {G2}
wvSelectSignal -win $_nWave2 {( "G1" 18 )} 
wvSetPosition -win $_nWave2 {("G1" 17)}
wvSetPosition -win $_nWave2 {("G1" 16)}
wvSetPosition -win $_nWave2 {("G1" 11)}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvSetPosition -win $_nWave2 {("G1" 9)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSelectSignal -win $_nWave2 {( "G1" 9 )} 
wvSelectSignal -win $_nWave2 {( "G1" 10 )} 
wvSelectSignal -win $_nWave2 {( "G1" 8 )} 
wvSelectSignal -win $_nWave2 {( "G1" 9 )} 
wvSelectSignal -win $_nWave2 {( "G1" 10 )} 
wvSelectSignal -win $_nWave2 {( "G1" 11 )} 
wvSelectSignal -win $_nWave2 {( "G1" 18 )} 
wvSelectSignal -win $_nWave2 {( "G1" 17 )} 
wvSelectSignal -win $_nWave2 {( "G1" 16 )} 
wvSelectSignal -win $_nWave2 {( "G1" 9 )} 
wvSelectSignal -win $_nWave2 {( "G1" 9 )} 
wvSelectSignal -win $_nWave2 {( "G1" 10 )} 
wvSelectSignal -win $_nWave2 {( "G1" 8 )} 
wvSetPosition -win $_nWave2 {("G1" 0)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 18)}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvSetPosition -win $_nWave2 {("G1" 9)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvAddSignal -win $_nWave2 "/tb_group_demo/dut/final_repair_is_row_flat_o\[19:0\]"
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 9)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 18)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 9)}
wvAddSignal -win $_nWave2 \
           "/tb_group_demo/dut/final_repair_line_valid_flat_o\[19:0\]"
wvSetPosition -win $_nWave2 {("G1" 9)}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvSelectSignal -win $_nWave2 {( "G1" 9 )} 
wvSelectSignal -win $_nWave2 {( "G1" 10 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 10)}
wvSetPosition -win $_nWave2 {("G1" 9)}
wvSelectSignal -win $_nWave2 {( "G1" 9 )} 
wvSelectGroup -win $_nWave2 {G3}
wvSelectGroup -win $_nWave2 {G2}
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 19)}
wvSetPosition -win $_nWave2 {("G1" 18)}
wvSetPosition -win $_nWave2 {("G1" 11)}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvSetPosition -win $_nWave2 {("G1" 9)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 9)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 9)}
wvSelectGroup -win $_nWave2 {G3}
wvSelectSignal -win $_nWave2 {( "G1" 8 )} 
wvSelectSignal -win $_nWave2 {( "G1" 9 )} 
wvSelectSignal -win $_nWave2 {( "G1" 8 )} 
wvSelectSignal -win $_nWave2 {( "G1" 9 )} 
wvSelectSignal -win $_nWave2 {( "G1" 15 )} 
wvSelectSignal -win $_nWave2 {( "G1" 14 )} 
wvSelectSignal -win $_nWave2 {( "G1" 15 )} 
wvSelectSignal -win $_nWave2 {( "G1" 16 )} 
wvSelectSignal -win $_nWave2 {( "G1" 17 )} 
wvSelectSignal -win $_nWave2 {( "G1" 16 )} 
wvSelectSignal -win $_nWave2 {( "G1" 14 )} 
wvSelectSignal -win $_nWave2 {( "G1" 13 )} 
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 11 )} 
wvSelectSignal -win $_nWave2 {( "G1" 13 )} 
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 11 )} 
wvSelectSignal -win $_nWave2 {( "G1" 13 )} 
wvSetPosition -win $_nWave2 {("G1" 13)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 13)}
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 11 )} 
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 11 )} 
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 18 )} 
wvSelectSignal -win $_nWave2 {( "G1" 4 )} 
wvSelectSignal -win $_nWave2 {( "G1" 3 )} 
wvSelectSignal -win $_nWave2 {( "G1" 7 )} 
wvSelectSignal -win $_nWave2 {( "G1" 8 )} 
wvGetSignalSetSignalFilter -win $_nWave2 "*test*"
wvSetPosition -win $_nWave2 {("G1" 13)}
wvSetPosition -win $_nWave2 {("G1" 13)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/rst_ni} \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/start_i} \
{/tb_group_demo/dut/busy_o} \
{/tb_group_demo/dut/done_o} \
{/tb_group_demo/dut/group_repairable_o} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_group_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_group_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G1/G2" \
}
wvAddSignal -win $_nWave2 -group {"G1" {/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_group_demo/dut/solution_valid} \
{/tb_group_demo/dut/sa_commit_valid_o\[3:0\]} \
{/tb_group_demo/dut/selected_config_flat_o\[11:0\]} \
{/tb_group_demo/dut/selected_pattern_flat_o\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G3" \
}
wvSetPosition -win $_nWave2 {("G1" 13)}
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo"
wvGetSignalSetSignalFilter -win $_nWave2 "*test*"
wvSetPosition -win $_nWave2 {("G1" 13)}
wvSetPosition -win $_nWave2 {("G1" 13)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/rst_ni} \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/start_i} \
{/tb_group_demo/dut/busy_o} \
{/tb_group_demo/dut/done_o} \
{/tb_group_demo/dut/group_repairable_o} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_group_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_group_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G1/G2" \
}
wvAddSignal -win $_nWave2 -group {"G1" {/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_group_demo/dut/solution_valid} \
{/tb_group_demo/dut/sa_commit_valid_o\[3:0\]} \
{/tb_group_demo/dut/selected_config_flat_o\[11:0\]} \
{/tb_group_demo/dut/selected_pattern_flat_o\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G3" \
}
wvSetPosition -win $_nWave2 {("G1" 13)}
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut/analyzer"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut/core"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut/pivot_address_regs"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo"
wvGetSignalSetSignalFilter -win $_nWave2 "*test*"
wvGetSignalSetSignalFilter -win $_nWave2 "*"
wvSetPosition -win $_nWave2 {("G1" 13)}
wvSetPosition -win $_nWave2 {("G1" 13)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/rst_ni} \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/start_i} \
{/tb_group_demo/dut/busy_o} \
{/tb_group_demo/dut/done_o} \
{/tb_group_demo/dut/group_repairable_o} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_group_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_group_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G1/G2" \
}
wvAddSignal -win $_nWave2 -group {"G1" {/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_group_demo/dut/solution_valid} \
{/tb_group_demo/dut/sa_commit_valid_o\[3:0\]} \
{/tb_group_demo/dut/selected_config_flat_o\[11:0\]} \
{/tb_group_demo/dut/selected_pattern_flat_o\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G3" \
}
wvSetPosition -win $_nWave2 {("G1" 13)}
wvGetSignalSetSignalFilter -win $_nWave2 "*"
wvSetPosition -win $_nWave2 {("G1" 13)}
wvSetPosition -win $_nWave2 {("G1" 13)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/rst_ni} \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/start_i} \
{/tb_group_demo/dut/busy_o} \
{/tb_group_demo/dut/done_o} \
{/tb_group_demo/dut/group_repairable_o} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_group_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_group_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G1/G2" \
}
wvAddSignal -win $_nWave2 -group {"G1" {/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_group_demo/dut/solution_valid} \
{/tb_group_demo/dut/sa_commit_valid_o\[3:0\]} \
{/tb_group_demo/dut/selected_config_flat_o\[11:0\]} \
{/tb_group_demo/dut/selected_pattern_flat_o\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G3" \
}
wvSetPosition -win $_nWave2 {("G1" 13)}
wvGetSignalSetSignalFilter -win $_nWave2 "*"
wvSetPosition -win $_nWave2 {("G1" 13)}
wvSetPosition -win $_nWave2 {("G1" 13)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/rst_ni} \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/start_i} \
{/tb_group_demo/dut/busy_o} \
{/tb_group_demo/dut/done_o} \
{/tb_group_demo/dut/group_repairable_o} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_group_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_group_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G1/G2" \
}
wvAddSignal -win $_nWave2 -group {"G1" {/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_group_demo/dut/solution_valid} \
{/tb_group_demo/dut/sa_commit_valid_o\[3:0\]} \
{/tb_group_demo/dut/selected_config_flat_o\[11:0\]} \
{/tb_group_demo/dut/selected_pattern_flat_o\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G3" \
}
wvSetPosition -win $_nWave2 {("G1" 13)}
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo"
wvSetCursor -win $_nWave2 32754.160723 -snap {("G1" 11)}
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut/pivot_address_regs"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut/core"
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 11)}
wvSetPosition -win $_nWave2 {("G1" 12)}
wvSetPosition -win $_nWave2 {("G1" 13)}
wvSetPosition -win $_nWave2 {("G1" 15)}
wvSetPosition -win $_nWave2 {("G1" 18)}
wvSetPosition -win $_nWave2 {("G1" 19)}
wvSetPosition -win $_nWave2 {("G3" 0)}
wvAddSignal -win $_nWave2 "/tb_group_demo/dut/core/state_q\[1:0\]"
wvSetPosition -win $_nWave2 {("G3" 0)}
wvSetPosition -win $_nWave2 {("G3" 1)}
wvSetPosition -win $_nWave2 {("G3" 1)}
wvSetCursor -win $_nWave2 390091.488350 -snap {("G3" 1)}
wvSetCursor -win $_nWave2 390091.488350 -snap {("G3" 1)}
wvSetCursor -win $_nWave2 390091.488350 -snap {("G3" 1)}
wvSelectGroup -win $_nWave2 {G1/G2}
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo"
wvGetSignalSetSignalFilter -win $_nWave2 "*sa"
wvSetPosition -win $_nWave2 {("G3" 1)}
wvSetPosition -win $_nWave2 {("G3" 1)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/rst_ni} \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/start_i} \
{/tb_group_demo/dut/busy_o} \
{/tb_group_demo/dut/done_o} \
{/tb_group_demo/dut/group_repairable_o} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_group_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_group_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G1/G2" \
}
wvAddSignal -win $_nWave2 -group {"G1" {/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_group_demo/dut/solution_valid} \
{/tb_group_demo/dut/sa_commit_valid_o\[3:0\]} \
{/tb_group_demo/dut/selected_config_flat_o\[11:0\]} \
{/tb_group_demo/dut/selected_pattern_flat_o\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G3" \
{/tb_group_demo/dut/core/state_q\[1:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSetPosition -win $_nWave2 {("G3" 1)}
wvGetSignalSetSignalFilter -win $_nWave2 "*sa*"
wvSetPosition -win $_nWave2 {("G3" 1)}
wvSetPosition -win $_nWave2 {("G3" 1)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/rst_ni} \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/start_i} \
{/tb_group_demo/dut/busy_o} \
{/tb_group_demo/dut/done_o} \
{/tb_group_demo/dut/group_repairable_o} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_group_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_group_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G1/G2" \
}
wvAddSignal -win $_nWave2 -group {"G1" {/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_group_demo/dut/solution_valid} \
{/tb_group_demo/dut/sa_commit_valid_o\[3:0\]} \
{/tb_group_demo/dut/selected_config_flat_o\[11:0\]} \
{/tb_group_demo/dut/selected_pattern_flat_o\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G3" \
{/tb_group_demo/dut/core/state_q\[1:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSetPosition -win $_nWave2 {("G3" 1)}
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut"
wvGetSignalSetSignalFilter -win $_nWave2 "*sa*"
wvSetPosition -win $_nWave2 {("G3" 1)}
wvSetPosition -win $_nWave2 {("G3" 1)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/rst_ni} \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/start_i} \
{/tb_group_demo/dut/busy_o} \
{/tb_group_demo/dut/done_o} \
{/tb_group_demo/dut/group_repairable_o} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_group_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_group_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G1/G2" \
}
wvAddSignal -win $_nWave2 -group {"G1" {/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_group_demo/dut/solution_valid} \
{/tb_group_demo/dut/sa_commit_valid_o\[3:0\]} \
{/tb_group_demo/dut/selected_config_flat_o\[11:0\]} \
{/tb_group_demo/dut/selected_pattern_flat_o\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G3" \
{/tb_group_demo/dut/core/state_q\[1:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSetPosition -win $_nWave2 {("G3" 1)}
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut/core"
wvSetPosition -win $_nWave2 {("G1" 0)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 13)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 9)}
wvSetPosition -win $_nWave2 {("G1/G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 9)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 9)}
wvSetPosition -win $_nWave2 {("G1/G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 9)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 9)}
wvAddSignal -win $_nWave2 "/tb_group_demo/dut/core/current_sa_o\[1:0\]"
wvSetPosition -win $_nWave2 {("G1" 9)}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvSetCursor -win $_nWave2 93204.345772 -snap {("G4" 0)}
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 13 )} 
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 13 )} 
wvSelectGroup -win $_nWave2 {G4}
wvSelectSignal -win $_nWave2 {( "G1" 8 )} 
wvSelectSignal -win $_nWave2 {( "G1" 6 )} 
wvSelectSignal -win $_nWave2 {( "G1" 13 )} 
wvSelectSignal -win $_nWave2 {( "G1" 14 )} 
wvSelectSignal -win $_nWave2 {( "G1" 15 )} 
wvSelectSignal -win $_nWave2 {( "G1" 10 )} 
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo"
wvGetSignalSetSignalFilter -win $_nWave2 "*s"
wvSetPosition -win $_nWave2 {("G1" 10)}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/rst_ni} \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/start_i} \
{/tb_group_demo/dut/busy_o} \
{/tb_group_demo/dut/done_o} \
{/tb_group_demo/dut/group_repairable_o} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_group_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_group_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
{/tb_group_demo/dut/core/current_sa_o\[1:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G1/G2" \
}
wvAddSignal -win $_nWave2 -group {"G1" {/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_group_demo/dut/solution_valid} \
{/tb_group_demo/dut/sa_commit_valid_o\[3:0\]} \
{/tb_group_demo/dut/selected_config_flat_o\[11:0\]} \
{/tb_group_demo/dut/selected_pattern_flat_o\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G3" \
{/tb_group_demo/dut/core/state_q\[1:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvGetSignalSetSignalFilter -win $_nWave2 "*"
wvSetPosition -win $_nWave2 {("G1" 10)}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/rst_ni} \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/start_i} \
{/tb_group_demo/dut/busy_o} \
{/tb_group_demo/dut/done_o} \
{/tb_group_demo/dut/group_repairable_o} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_group_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_group_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
{/tb_group_demo/dut/core/current_sa_o\[1:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G1/G2" \
}
wvAddSignal -win $_nWave2 -group {"G1" {/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_group_demo/dut/solution_valid} \
{/tb_group_demo/dut/sa_commit_valid_o\[3:0\]} \
{/tb_group_demo/dut/selected_config_flat_o\[11:0\]} \
{/tb_group_demo/dut/selected_pattern_flat_o\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G3" \
{/tb_group_demo/dut/core/state_q\[1:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo"
wvGetSignalSetSignalFilter -win $_nWave2 "*state"
wvSetPosition -win $_nWave2 {("G1" 10)}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/rst_ni} \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/start_i} \
{/tb_group_demo/dut/busy_o} \
{/tb_group_demo/dut/done_o} \
{/tb_group_demo/dut/group_repairable_o} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_group_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_group_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
{/tb_group_demo/dut/core/current_sa_o\[1:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G1/G2" \
}
wvAddSignal -win $_nWave2 -group {"G1" {/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_group_demo/dut/solution_valid} \
{/tb_group_demo/dut/sa_commit_valid_o\[3:0\]} \
{/tb_group_demo/dut/selected_config_flat_o\[11:0\]} \
{/tb_group_demo/dut/selected_pattern_flat_o\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G3" \
{/tb_group_demo/dut/core/state_q\[1:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvGetSignalSetSignalFilter -win $_nWave2 "*state*"
wvSetPosition -win $_nWave2 {("G1" 10)}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/rst_ni} \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/start_i} \
{/tb_group_demo/dut/busy_o} \
{/tb_group_demo/dut/done_o} \
{/tb_group_demo/dut/group_repairable_o} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_group_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_group_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
{/tb_group_demo/dut/core/current_sa_o\[1:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G1/G2" \
}
wvAddSignal -win $_nWave2 -group {"G1" {/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_group_demo/dut/solution_valid} \
{/tb_group_demo/dut/sa_commit_valid_o\[3:0\]} \
{/tb_group_demo/dut/selected_config_flat_o\[11:0\]} \
{/tb_group_demo/dut/selected_pattern_flat_o\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G3" \
{/tb_group_demo/dut/core/state_q\[1:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvGetSignalClose -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut/analyzer"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut/core"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut/core/candidate_store"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut/core/collect_slot_decode"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo/dut"
wvGetSignalSetScope -win $_nWave2 "/tb_group_demo"
wvGetSignalSetSignalFilter -win $_nWave2 "*"
wvSetPosition -win $_nWave2 {("G1" 10)}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_group_demo/dut/rst_ni} \
{/tb_group_demo/dut/clk_i} \
{/tb_group_demo/dut/start_i} \
{/tb_group_demo/dut/busy_o} \
{/tb_group_demo/dut/done_o} \
{/tb_group_demo/dut/group_repairable_o} \
{/tb_group_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_group_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_group_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
{/tb_group_demo/dut/core/current_sa_o\[1:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G1/G2" \
}
wvAddSignal -win $_nWave2 -group {"G1" {/tb_group_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_group_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_group_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_group_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_group_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_group_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_group_demo/dut/solution_valid} \
{/tb_group_demo/dut/sa_commit_valid_o\[3:0\]} \
{/tb_group_demo/dut/selected_config_flat_o\[11:0\]} \
{/tb_group_demo/dut/selected_pattern_flat_o\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G3" \
{/tb_group_demo/dut/core/state_q\[1:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvGetSignalClose -win $_nWave2
wvOpenFile -win $_nWave2 \
           {/home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_CAM_UPDATE_DEMO/cam_update_demo.fsdb}
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvSelectSignal -win $_nWave2 {( "G1" 1 2 3 4 5 6 7 8 9 10 12 13 14 15 16 17 18 \
           19 20 21 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 0)}
wvSelectGroup -win $_nWave2 {G4}
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_cam_update_demo"
wvSetPosition -win $_nWave2 {("G1" 45)}
wvSetPosition -win $_nWave2 {("G1" 45)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_cam_update_demo/active_sa_o\[1:0\]} \
{/tb_cam_update_demo/borrow_flat_o\[3:0\]} \
{/tb_cam_update_demo/candidate_store_image_o\[79:0\]} \
{/tb_cam_update_demo/clk_i} \
{/tb_cam_update_demo/col_gt1_i\[4:0\]} \
{/tb_cam_update_demo/col_gt2_i\[4:0\]} \
{/tb_cam_update_demo/col_gt3_i\[4:0\]} \
{/tb_cam_update_demo/conventional_overflow_i} \
{/tb_cam_update_demo/cycles\[31:0\]} \
{/tb_cam_update_demo/demo_address_valid} \
{/tb_cam_update_demo/demo_fault_col\[12:0\]} \
{/tb_cam_update_demo/demo_fault_row\[8:0\]} \
{/tb_cam_update_demo/demo_fault_sa\[1:0\]} \
{/tb_cam_update_demo/final_repair_address_flat_o\[259:0\]} \
{/tb_cam_update_demo/final_repair_is_row_flat_o\[19:0\]} \
{/tb_cam_update_demo/final_repair_line_valid_flat_o\[19:0\]} \
{/tb_cam_update_demo/group_repairable_o} \
{/tb_cam_update_demo/hybrid_descriptor_i\[6:0\]} \
{/tb_cam_update_demo/hybrid_differing_flat_i\[90:0\]} \
{/tb_cam_update_demo/hybrid_pointer_flat_i\[20:0\]} \
{/tb_cam_update_demo/hybrid_valid_i\[6:0\]} \
{/tb_cam_update_demo/ledger_released_borrower_o\[11:0\]} \
{/tb_cam_update_demo/pivot_cols_flat_i\[64:0\]} \
{/tb_cam_update_demo/pivot_rows_flat_i\[44:0\]} \
{/tb_cam_update_demo/pivot_valid_i\[4:0\]} \
{/tb_cam_update_demo/release_flat_o\[3:0\]} \
{/tb_cam_update_demo/row_gt1_i\[4:0\]} \
{/tb_cam_update_demo/row_gt2_i\[4:0\]} \
{/tb_cam_update_demo/row_gt3_i\[4:0\]} \
{/tb_cam_update_demo/rst_ni} \
{/tb_cam_update_demo/sa\[31:0\]} \
{/tb_cam_update_demo/sa_commit_valid_o\[3:0\]} \
{/tb_cam_update_demo/sa_result_frozen_o\[3:0\]} \
{/tb_cam_update_demo/scan_active_o} \
{/tb_cam_update_demo/scan_config_o\[2:0\]} \
{/tb_cam_update_demo/scan_slot_o\[1:0\]} \
{/tb_cam_update_demo/selected_config_flat_o\[11:0\]} \
{/tb_cam_update_demo/selected_donor_flat_o\[7:0\]} \
{/tb_cam_update_demo/selected_pattern_flat_o\[15:0\]} \
{/tb_cam_update_demo/slot\[31:0\]} \
{/tb_cam_update_demo/solution_ready_o} \
{/tb_cam_update_demo/state_sa_i\[1:0\]} \
{/tb_cam_update_demo/state_update_i} \
{/tb_cam_update_demo/test_done_sa_i\[1:0\]} \
{/tb_cam_update_demo/test_done_valid_i} \
}
wvAddSignal -win $_nWave2 -group {"G1/G2" \
}
wvAddSignal -win $_nWave2 -group {"G3" \
}
wvSetActiveFile -win $_nWave2 \
           {/home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_FSDB/group_demo.fsdb}
wvAddSignal -win $_nWave2 -group {"G3" {/tb_group_demo/dut/core/state_q\[1:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSetActiveFile -win $_nWave2 \
           {/home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_CAM_UPDATE_DEMO/cam_update_demo.fsdb}
wvSelectSignal -win $_nWave2 {( "G1" 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 \
           18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 \
           40 41 42 43 44 45 )} 
wvSetPosition -win $_nWave2 {("G1" 45)}
wvGetSignalClose -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G1" 40 )} 
wvSelectSignal -win $_nWave2 {( "G1" 33 )} 
wvSelectSignal -win $_nWave2 {( "G1" 31 )} 
wvSelectSignal -win $_nWave2 {( "G1" 32 )} 
wvSelectSignal -win $_nWave2 {( "G1" 31 )} 
wvSelectSignal -win $_nWave2 {( "G1" 30 )} 
wvScrollUp -win $_nWave2 8
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
wvSelectSignal -win $_nWave2 {( "G1" 3 )} 
wvScrollDown -win $_nWave2 4
wvScrollDown -win $_nWave2 4
wvSelectSignal -win $_nWave2 {( "G1" 45 )} 
wvSelectSignal -win $_nWave2 {( "G1" 43 )} 
wvZoomOut -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G1" 42 )} 
wvSelectSignal -win $_nWave2 {( "G1" 43 )} 
wvSetCursor -win $_nWave2 236867.332382 -snap {("G1" 17)}
wvScrollUp -win $_nWave2 8
wvSelectSignal -win $_nWave2 {( "G1" 11 )} 
wvSelectSignal -win $_nWave2 {( "G1" 10 )} 
wvSelectSignal -win $_nWave2 {( "G1" 11 )} 
wvSelectSignal -win $_nWave2 {( "G1" 13 )} 
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 11 )} 
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 14 )} 
wvScrollDown -win $_nWave2 7
wvScrollUp -win $_nWave2 7
wvSelectSignal -win $_nWave2 {( "G1" 11 )} 
wvSelectSignal -win $_nWave2 {( "G1" 16 )} 
wvSelectSignal -win $_nWave2 {( "G1" 17 )} 
wvSelectSignal -win $_nWave2 {( "G1" 18 )} 
wvSelectSignal -win $_nWave2 {( "G1" 19 )} 
wvSelectSignal -win $_nWave2 {( "G1" 20 )} 
wvSelectSignal -win $_nWave2 {( "G1" 22 )} 
wvSelectSignal -win $_nWave2 {( "G1" 23 )} 
wvSelectSignal -win $_nWave2 {( "G1" 24 )} 
wvZoomOut -win $_nWave2
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 5
wvSetCursor -win $_nWave2 307466.476462 -snap {("G1" 20)}
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_cam_update_demo"
wvGetSignalSetScope -win $_nWave2 "/tb_cam_update_demo"
wvGetSignalSetScope -win $_nWave2 "/tb_cam_update_demo/dut"
wvGetSignalSetScope -win $_nWave2 "/tb_cam_update_demo/dut/analyzer"
wvGetSignalSetScope -win $_nWave2 "/tb_cam_update_demo/dut/core"
wvSetPosition -win $_nWave2 {("G1" 46)}
wvSetPosition -win $_nWave2 {("G1" 46)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_cam_update_demo/active_sa_o\[1:0\]} \
{/tb_cam_update_demo/borrow_flat_o\[3:0\]} \
{/tb_cam_update_demo/candidate_store_image_o\[79:0\]} \
{/tb_cam_update_demo/clk_i} \
{/tb_cam_update_demo/col_gt1_i\[4:0\]} \
{/tb_cam_update_demo/col_gt2_i\[4:0\]} \
{/tb_cam_update_demo/col_gt3_i\[4:0\]} \
{/tb_cam_update_demo/conventional_overflow_i} \
{/tb_cam_update_demo/cycles\[31:0\]} \
{/tb_cam_update_demo/demo_address_valid} \
{/tb_cam_update_demo/demo_fault_col\[12:0\]} \
{/tb_cam_update_demo/demo_fault_row\[8:0\]} \
{/tb_cam_update_demo/demo_fault_sa\[1:0\]} \
{/tb_cam_update_demo/final_repair_address_flat_o\[259:0\]} \
{/tb_cam_update_demo/final_repair_is_row_flat_o\[19:0\]} \
{/tb_cam_update_demo/final_repair_line_valid_flat_o\[19:0\]} \
{/tb_cam_update_demo/group_repairable_o} \
{/tb_cam_update_demo/hybrid_descriptor_i\[6:0\]} \
{/tb_cam_update_demo/hybrid_differing_flat_i\[90:0\]} \
{/tb_cam_update_demo/hybrid_pointer_flat_i\[20:0\]} \
{/tb_cam_update_demo/hybrid_valid_i\[6:0\]} \
{/tb_cam_update_demo/ledger_released_borrower_o\[11:0\]} \
{/tb_cam_update_demo/pivot_cols_flat_i\[64:0\]} \
{/tb_cam_update_demo/pivot_rows_flat_i\[44:0\]} \
{/tb_cam_update_demo/pivot_valid_i\[4:0\]} \
{/tb_cam_update_demo/release_flat_o\[3:0\]} \
{/tb_cam_update_demo/row_gt1_i\[4:0\]} \
{/tb_cam_update_demo/row_gt2_i\[4:0\]} \
{/tb_cam_update_demo/row_gt3_i\[4:0\]} \
{/tb_cam_update_demo/rst_ni} \
{/tb_cam_update_demo/sa\[31:0\]} \
{/tb_cam_update_demo/sa_commit_valid_o\[3:0\]} \
{/tb_cam_update_demo/sa_result_frozen_o\[3:0\]} \
{/tb_cam_update_demo/scan_active_o} \
{/tb_cam_update_demo/scan_config_o\[2:0\]} \
{/tb_cam_update_demo/scan_slot_o\[1:0\]} \
{/tb_cam_update_demo/selected_config_flat_o\[11:0\]} \
{/tb_cam_update_demo/selected_donor_flat_o\[7:0\]} \
{/tb_cam_update_demo/selected_pattern_flat_o\[15:0\]} \
{/tb_cam_update_demo/slot\[31:0\]} \
{/tb_cam_update_demo/solution_ready_o} \
{/tb_cam_update_demo/state_sa_i\[1:0\]} \
{/tb_cam_update_demo/state_update_i} \
{/tb_cam_update_demo/test_done_sa_i\[1:0\]} \
{/tb_cam_update_demo/test_done_valid_i} \
{/tb_cam_update_demo/dut/core/state_q\[2:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G1/G2" \
}
wvAddSignal -win $_nWave2 -group {"G3" \
}
wvSetActiveFile -win $_nWave2 \
           {/home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_FSDB/group_demo.fsdb}
wvAddSignal -win $_nWave2 -group {"G3" {/tb_group_demo/dut/core/state_q\[1:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSetActiveFile -win $_nWave2 \
           {/home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_CAM_UPDATE_DEMO/cam_update_demo.fsdb}
wvSelectSignal -win $_nWave2 {( "G1" 46 )} 
wvSetPosition -win $_nWave2 {("G1" 46)}
wvGetSignalClose -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G1" 35 )} 
wvSelectSignal -win $_nWave2 {( "G1" 34 )} 
wvSelectSignal -win $_nWave2 {( "G1" 33 )} 
wvSelectSignal -win $_nWave2 {( "G1" 33 )} 
wvSelectSignal -win $_nWave2 {( "G1" 33 )} 
wvSelectSignal -win $_nWave2 {( "G1" 32 )} 
wvSelectSignal -win $_nWave2 {( "G1" 33 )} 
wvScrollUp -win $_nWave2 4
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 11 )} 
wvSelectSignal -win $_nWave2 {( "G1" 10 )} 
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 4
wvScrollDown -win $_nWave2 2
wvScrollDown -win $_nWave2 4
wvScrollUp -win $_nWave2 6
wvSelectSignal -win $_nWave2 {( "G1" 10 )} 
wvSelectSignal -win $_nWave2 {( "G1" 11 )} 
wvSelectSignal -win $_nWave2 {( "G1" 13 )} 
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 10 11 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 10 11 12 )} 
wvScrollDown -win $_nWave2 9
wvSelectSignal -win $_nWave2 {( "G1" 46 )} 
wvSelectSignal -win $_nWave2 {( "G1" 46 )} 
wvSelectSignal -win $_nWave2 {( "G1" 42 )} 
wvSetPosition -win $_nWave2 {("G1" 42)}
wvSetPosition -win $_nWave2 {("G1" 43)}
wvSetPosition -win $_nWave2 {("G1" 44)}
wvSetPosition -win $_nWave2 {("G1" 45)}
wvSetPosition -win $_nWave2 {("G1" 46)}
wvSetPosition -win $_nWave2 {("G1" 45)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 45)}
wvSelectSignal -win $_nWave2 {( "G1" 45 46 )} 
wvSetPosition -win $_nWave2 {("G1" 44)}
wvSetPosition -win $_nWave2 {("G1" 43)}
wvSetPosition -win $_nWave2 {("G1" 42)}
wvSetPosition -win $_nWave2 {("G1" 32)}
wvSetPosition -win $_nWave2 {("G1" 29)}
wvSetPosition -win $_nWave2 {("G1" 27)}
wvSetPosition -win $_nWave2 {("G1" 25)}
wvSetPosition -win $_nWave2 {("G1" 24)}
wvSetPosition -win $_nWave2 {("G1" 23)}
wvSetPosition -win $_nWave2 {("G1" 22)}
wvSetPosition -win $_nWave2 {("G1" 21)}
wvSetPosition -win $_nWave2 {("G1" 19)}
wvSetPosition -win $_nWave2 {("G1" 18)}
wvSetPosition -win $_nWave2 {("G1" 17)}
wvSetPosition -win $_nWave2 {("G1" 16)}
wvSetPosition -win $_nWave2 {("G1" 15)}
wvSetPosition -win $_nWave2 {("G1" 14)}
wvSetPosition -win $_nWave2 {("G1" 12)}
wvSetPosition -win $_nWave2 {("G1" 11)}
wvSetPosition -win $_nWave2 {("G1" 12)}
wvSetPosition -win $_nWave2 {("G1" 13)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 13)}
wvSetPosition -win $_nWave2 {("G1" 15)}
wvScrollUp -win $_nWave2 8
wvSelectSignal -win $_nWave2 {( "G1" 13 14 15 )} 
wvSelectSignal -win $_nWave2 {( "G1" 10 13 14 15 )} 
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 15 )} 
wvSelectSignal -win $_nWave2 {( "G1" 9 15 )} 
wvSelectSignal -win $_nWave2 {( "G1" 14 )} 
wvSelectSignal -win $_nWave2 {( "G1" 16 )} 
wvSelectSignal -win $_nWave2 {( "G1" 9 10 11 12 13 14 15 16 )} 
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvZoomOut -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G1" 9 10 11 12 13 14 15 16 )} 
wvFitSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 15)}
wvSelectSignal -win $_nWave2 {( "G1" 9 10 11 12 13 14 15 16 )} 
wvFitSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 15)}
wvSelectSignal -win $_nWave2 {( "G1" 9 10 11 12 13 14 15 16 )} 
wvFitSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 15)}
wvSelectSignal -win $_nWave2 {( "G1" 9 10 11 12 13 14 15 16 )} 
wvFitSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 15)}
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G1" 19 )} 
wvScrollDown -win $_nWave2 0
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvScrollDown -win $_nWave2 0
wvSetCursor -win $_nWave2 187496.457251 -snap {("G1" 10)}
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 0
wvSelectSignal -win $_nWave2 {( "G1" 20 )} 
wvScrollUp -win $_nWave2 16
wvSelectGroup -win $_nWave2 {G1}
wvSelectAll -win $_nWave2
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 0)}
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_cam_update_demo/dut"
wvGetSignalSetScope -win $_nWave2 "/tb_cam_update_demo"
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_cam_update_demo"
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_cam_update_demo/state_update_i} \
}
wvAddSignal -win $_nWave2 -group {"G1/G3" \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvSetPosition -win $_nWave2 {("G1" 1)}
wvGetSignalClose -win $_nWave2
wvSetWindowTimeUnit -win $_nWave2 1.000000 ns
wvSelectGroup -win $_nWave2 {G1/G3}
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_cam_update_demo"
wvGetSignalSetScope -win $_nWave2 "/tb_cam_update_demo/dut"
wvGetSignalSetScope -win $_nWave2 "/tb_cam_update_demo"
wvGetSignalSetScope -win $_nWave2 "/tb_cam_update_demo/dut/analyzer"
wvGetSignalSetSignalFilter -win $_nWave2 "*state*"
wvGetSignalSetSignalFilter -win $_nWave2 "*state*"
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_cam_update_demo/state_update_i} \
}
wvAddSignal -win $_nWave2 -group {"G1/G3" \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvGetSignalSetScope -win $_nWave2 "/tb_cam_update_demo/dut/core"
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_cam_update_demo/state_update_i} \
{/tb_cam_update_demo/dut/core/state_q\[2:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G1/G3" \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
wvSetPosition -win $_nWave2 {("G1" 2)}
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvOpenFile -win $_nWave2 \
           {/home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO/multi_case_demo.fsdb}
wvGetSignalSetScope -win $_nWave2 "/tb_multi_case_demo"
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
wvFitSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 2)}
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G1/G3" 0)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G1/G3" 0)}
wvSetPosition -win $_nWave2 {("G1" 0)}
wvGetSignalOpen -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_multi_case_demo/state_sa_i\[1:0\]} \
{/tb_multi_case_demo/state_update_i} \
}
wvAddSignal -win $_nWave2 -group {"G1/G3" \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSelectSignal -win $_nWave2 {( "G1" 1 2 )} 
wvSetPosition -win $_nWave2 {("G1" 2)}
wvGetSignalSetScope -win $_nWave2 "/tb_multi_case_demo/dut"
wvGetSignalSetSignalFilter -win $_nWave2 "**"
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_multi_case_demo/state_sa_i\[1:0\]} \
{/tb_multi_case_demo/state_update_i} \
}
wvAddSignal -win $_nWave2 -group {"G1/G3" \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSelectSignal -win $_nWave2 {( "G1" 1 2 )} 
wvSetPosition -win $_nWave2 {("G1" 2)}
wvGetSignalSetScope -win $_nWave2 "/tb_multi_case_demo"
wvGetSignalSetScope -win $_nWave2 "/tb_multi_case_demo/dut"
wvGetSignalSetScope -win $_nWave2 "/tb_multi_case_demo"
wvGetSignalSetScope -win $_nWave2 "/tb_multi_case_demo/dut"
wvGetSignalSetOptions -win $_nWave2 -input on
wvGetSignalSetSignalFilter -win $_nWave2 "**"
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_multi_case_demo/state_sa_i\[1:0\]} \
{/tb_multi_case_demo/state_update_i} \
{/tb_multi_case_demo/dut/clk_i} \
}
wvAddSignal -win $_nWave2 -group {"G1/G3" \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSelectSignal -win $_nWave2 {( "G1" 3 )} 
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_multi_case_demo/state_sa_i\[1:0\]} \
{/tb_multi_case_demo/state_update_i} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_multi_case_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_multi_case_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_multi_case_demo/dut/pivot_cols_flat_i\[64:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G1/G3" \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSelectSignal -win $_nWave2 {( "G1" 4 5 6 7 )} 
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_multi_case_demo/state_sa_i\[1:0\]} \
{/tb_multi_case_demo/state_update_i} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_multi_case_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_multi_case_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_multi_case_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_multi_case_demo/dut/state_update_i} \
}
wvAddSignal -win $_nWave2 -group {"G1/G3" \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSelectSignal -win $_nWave2 {( "G1" 8 )} 
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_multi_case_demo/state_sa_i\[1:0\]} \
{/tb_multi_case_demo/state_update_i} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_multi_case_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_multi_case_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_multi_case_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_multi_case_demo/dut/state_update_i} \
{/tb_multi_case_demo/dut/test_done_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/test_done_valid_i} \
}
wvAddSignal -win $_nWave2 -group {"G1/G3" \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSelectSignal -win $_nWave2 {( "G1" 9 10 )} 
wvSetPosition -win $_nWave2 {("G1" 10)}
wvGetSignalClose -win $_nWave2
wvSelectGroup -win $_nWave2 {G4}
wvSelectSignal -win $_nWave2 {( "G1" 1 2 3 4 5 6 7 8 9 10 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 0)}
wvSelectGroup -win $_nWave2 {G1/G3}
wvSelectGroup -win $_nWave2 {G1/G3}
wvSelectGroup -win $_nWave2 {G4}
wvSelectGroup -win $_nWave2 {G4}
wvSelectGroup -win $_nWave2 {G4}
wvSelectGroup -win $_nWave2 {G4}
wvSelectGroup -win $_nWave2 {G4}
wvSelectGroup -win $_nWave2 {G1/G3}
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_multi_case_demo"
wvGetSignalSetScope -win $_nWave2 "/tb_multi_case_demo/dut"
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_multi_case_demo/dut/clk_i} \
}
wvAddSignal -win $_nWave2 -group {"G1/G3" \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/rst_ni} \
}
wvAddSignal -win $_nWave2 -group {"G1/G3" \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 0)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 0)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetCursor -win $_nWave2 1047.690128 -snap {("G4" 0)}
wvSetCursor -win $_nWave2 646.075579 -snap {("G4" 0)}
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
wvGetSignalScopeHistory -win $_nWave2 -backward
wvGetSignalScopeHistory -win $_nWave2 -backward
wvGetSignalScopeHistory -win $_nWave2 -backward
wvGetSignalScopeHistory -win $_nWave2 -backward
wvGetSignalScopeHistory -win $_nWave2 -backward
wvSelectGroup -win $_nWave2 {G4}
wvGetSignalSetScope -win $_nWave2 "/tb_multi_case_demo/dut"
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_multi_case_demo/dut/rst_ni} \
{/tb_multi_case_demo/dut/clk_i} \
}
wvAddSignal -win $_nWave2 -group {"G1/G3" \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_multi_case_demo/dut/rst_ni} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/test_done_valid_i} \
{/tb_multi_case_demo/dut/test_done_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/state_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/state_update_i} \
}
wvAddSignal -win $_nWave2 -group {"G1/G3" \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSelectSignal -win $_nWave2 {( "G1" 3 4 5 6 )} 
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 13)}
wvSetPosition -win $_nWave2 {("G1" 13)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_multi_case_demo/dut/rst_ni} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/test_done_valid_i} \
{/tb_multi_case_demo/dut/test_done_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/state_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/state_update_i} \
{/tb_multi_case_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_multi_case_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_multi_case_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_multi_case_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_multi_case_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_multi_case_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_multi_case_demo/dut/pivot_valid_i\[4:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G1/G3" \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSelectSignal -win $_nWave2 {( "G1" 7 8 9 10 11 12 13 )} 
wvSetPosition -win $_nWave2 {("G1" 13)}
wvSelectSignal -win $_nWave2 {( "G1" 4 )} 
wvSelectSignal -win $_nWave2 {( "G1" 3 )} 
wvSelectSignal -win $_nWave2 {( "G1" 4 )} 
wvSelectSignal -win $_nWave2 {( "G1" 3 )} 
wvSelectSignal -win $_nWave2 {( "G1" 6 )} 
wvSelectSignal -win $_nWave2 {( "G1" 4 )} 
wvSelectSignal -win $_nWave2 {( "G1" 5 )} 
wvSelectSignal -win $_nWave2 {( "G1" 6 )} 
wvSelectSignal -win $_nWave2 {( "G1" 7 )} 
wvSelectSignal -win $_nWave2 {( "G1" 8 )} 
wvSelectSignal -win $_nWave2 {( "G1" 9 )} 
wvSelectSignal -win $_nWave2 {( "G1" 10 )} 
wvSelectSignal -win $_nWave2 {( "G1" 11 )} 
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 13 )} 
wvSetPosition -win $_nWave2 {("G1" 12)}
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSetPosition -win $_nWave2 {("G1" 11)}
wvSetPosition -win $_nWave2 {("G1" 10)}
wvSetPosition -win $_nWave2 {("G1" 9)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvZoomOut -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G1" 13 )} 
wvSetPosition -win $_nWave2 {("G1" 13)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSelectSignal -win $_nWave2 {( "G1" 8 )} 
wvSelectSignal -win $_nWave2 {( "G1" 9 )} 
wvSelectSignal -win $_nWave2 {( "G1" 10 )} 
wvSelectSignal -win $_nWave2 {( "G1" 11 )} 
wvSelectSignal -win $_nWave2 {( "G1" 10 )} 
wvSelectSignal -win $_nWave2 {( "G1" 10 )} 
wvSelectSignal -win $_nWave2 {( "G1" 9 )} 
wvSelectSignal -win $_nWave2 {( "G1" 10 )} 
wvSelectSignal -win $_nWave2 {( "G1" 9 )} 
wvSelectSignal -win $_nWave2 {( "G1" 10 )} 
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 13 )} 
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectSignal -win $_nWave2 {( "G1" 11 )} 
wvSelectSignal -win $_nWave2 {( "G1" 13 )} 
wvSelectSignal -win $_nWave2 {( "G1" 9 )} 
wvSelectGroup -win $_nWave2 {G4}
wvSelectSignal -win $_nWave2 {( "G1" 9 )} 
wvSelectSignal -win $_nWave2 {( "G1" 8 )} 
wvSelectSignal -win $_nWave2 {( "G1" 7 )} 
wvSelectSignal -win $_nWave2 {( "G1" 8 )} 
wvSelectSignal -win $_nWave2 {( "G1" 11 )} 
wvSelectGroup -win $_nWave2 {G1/G3}
wvGetSignalSetOptions -win $_nWave2 -output on
wvGetSignalSetSignalFilter -win $_nWave2 "**"
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_multi_case_demo"
wvGetSignalSetScope -win $_nWave2 "/tb_multi_case_demo/dut"
wvGetSignalSetOptions -win $_nWave2 -input off
wvGetSignalSetSignalFilter -win $_nWave2 "**"
wvSaveSignal -win $_nWave2 \
           "/home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO/signal.rc"
wvSelectSignal -win $_nWave2 {( "G1" 13 )} 
wvSelectSignal -win $_nWave2 {( "G1" 13 )} 
wvSelectSignal -win $_nWave2 {( "G1" 11 )} 
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G1" 12 )} 
wvSelectGroup -win $_nWave2 {G1/G3}
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_multi_case_demo/dut/analyzer"
wvGetSignalSetScope -win $_nWave2 "/tb_multi_case_demo/dut/core"
wvGetSignalSetScope -win $_nWave2 "/tb_multi_case_demo/dut/pivot_address_regs"
wvGetSignalSetScope -win $_nWave2 "/tb_multi_case_demo/dut/analyzer"
wvGetSignalSetScope -win $_nWave2 "/tb_multi_case_demo/dut/core"
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_multi_case_demo/dut/rst_ni} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/test_done_valid_i} \
{/tb_multi_case_demo/dut/test_done_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/state_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/state_update_i} \
{/tb_multi_case_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_multi_case_demo/dut/core/group_repairable_o} \
{/tb_multi_case_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_multi_case_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_multi_case_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_multi_case_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_multi_case_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_multi_case_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G1/G3" \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSelectSignal -win $_nWave2 {( "G1" 8 )} 
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 9)}
wvSelectSignal -win $_nWave2 {( "G1" 9 )} 
wvSetPosition -win $_nWave2 {("G1" 10)}
wvSetPosition -win $_nWave2 {("G1" 11)}
wvSetPosition -win $_nWave2 {("G1" 12)}
wvSetPosition -win $_nWave2 {("G1" 13)}
wvSetPosition -win $_nWave2 {("G1" 14)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 14)}
wvGetSignalSetScope -win $_nWave2 "/tb_multi_case_demo/dut"
wvSetPosition -win $_nWave2 {("G1" 19)}
wvSetPosition -win $_nWave2 {("G1" 19)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_multi_case_demo/dut/rst_ni} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/test_done_valid_i} \
{/tb_multi_case_demo/dut/test_done_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/state_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/state_update_i} \
{/tb_multi_case_demo/dut/pivot_valid_i\[4:0\]} \
{/tb_multi_case_demo/dut/core/group_repairable_o} \
{/tb_multi_case_demo/dut/pivot_cols_flat_i\[64:0\]} \
{/tb_multi_case_demo/dut/pivot_rows_flat_i\[44:0\]} \
{/tb_multi_case_demo/dut/hybrid_descriptor_i\[6:0\]} \
{/tb_multi_case_demo/dut/hybrid_differing_flat_i\[90:0\]} \
{/tb_multi_case_demo/dut/hybrid_pointer_flat_i\[20:0\]} \
{/tb_multi_case_demo/dut/hybrid_valid_i\[6:0\]} \
{/tb_multi_case_demo/dut/solution_ready_o} \
{/tb_multi_case_demo/dut/group_repairable_o} \
{/tb_multi_case_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_multi_case_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
{/tb_multi_case_demo/dut/final_repair_line_valid_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G1/G3" \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSelectSignal -win $_nWave2 {( "G1" 15 16 17 18 19 )} 
wvSetPosition -win $_nWave2 {("G1" 19)}
wvSelectSignal -win $_nWave2 {( "G1" 3 )} 
wvSelectSignal -win $_nWave2 {( "G1" 4 )} 
wvSelectGroup -win $_nWave2 {G1}
wvRenameGroup -win $_nWave2 {G1} {overview}
wvSelectGroup -win $_nWave2 {overview/G3}
wvSelectSignal -win $_nWave2 {( "overview" 4 )} 
wvSelectSignal -win $_nWave2 {( "overview" 4 )} 
wvSelectSignal -win $_nWave2 {( "overview" 4 )} 
wvSelectSignal -win $_nWave2 {( "overview" 3 )} 
wvSelectSignal -win $_nWave2 {( "overview" 4 )} 
wvSelectSignal -win $_nWave2 {( "overview" 5 )} 
wvSelectSignal -win $_nWave2 {( "overview" 4 )} 
wvSelectSignal -win $_nWave2 {( "overview" 5 )} 
wvSelectSignal -win $_nWave2 {( "overview" 6 )} 
wvSelectSignal -win $_nWave2 {( "overview" 4 5 6 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 5 )} 
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 5 )} 
wvSelectSignal -win $_nWave2 {( "overview" 6 )} 
wvSelectSignal -win $_nWave2 {( "overview" 4 )} 
wvSelectSignal -win $_nWave2 {( "overview" 8 )} 
wvSelectSignal -win $_nWave2 {( "overview" 15 )} 
wvSelectSignal -win $_nWave2 {( "overview" 16 )} 
wvSetPosition -win $_nWave2 {("overview" 15)}
wvSelectSignal -win $_nWave2 {( "overview" 15 )} 
wvSetPosition -win $_nWave2 {("overview" 14)}
wvSetPosition -win $_nWave2 {("overview" 11)}
wvSetPosition -win $_nWave2 {("overview" 10)}
wvSetPosition -win $_nWave2 {("overview" 8)}
wvSetPosition -win $_nWave2 {("overview" 7)}
wvSetPosition -win $_nWave2 {("overview" 6)}
wvSetPosition -win $_nWave2 {("overview" 5)}
wvSetPosition -win $_nWave2 {("overview" 4)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("overview" 4)}
wvSetPosition -win $_nWave2 {("overview" 5)}
wvSelectSignal -win $_nWave2 {( "overview" 18 )} 
wvSelectSignal -win $_nWave2 {( "overview" 16 )} 
wvSetPosition -win $_nWave2 {("overview" 15)}
wvSelectSignal -win $_nWave2 {( "overview" 15 )} 
wvSetPosition -win $_nWave2 {("overview" 9)}
wvSetPosition -win $_nWave2 {("overview" 8)}
wvSetPosition -win $_nWave2 {("overview" 7)}
wvSetPosition -win $_nWave2 {("overview" 6)}
wvSetPosition -win $_nWave2 {("overview" 5)}
wvSetPosition -win $_nWave2 {("overview" 6)}
wvSetPosition -win $_nWave2 {("overview" 8)}
wvSetPosition -win $_nWave2 {("overview" 9)}
wvSetPosition -win $_nWave2 {("overview" 10)}
wvSetPosition -win $_nWave2 {("overview" 11)}
wvSetPosition -win $_nWave2 {("overview" 12)}
wvSetPosition -win $_nWave2 {("overview" 13)}
wvSetPosition -win $_nWave2 {("overview" 14)}
wvSetPosition -win $_nWave2 {("overview" 15)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("overview" 15)}
wvSelectSignal -win $_nWave2 {( "overview" 17 )} 
wvSelectSignal -win $_nWave2 {( "overview" 19 )} 
wvSelectSignal -win $_nWave2 {( "overview" 17 )} 
wvSelectSignal -win $_nWave2 {( "overview" 18 )} 
wvSelectSignal -win $_nWave2 {( "overview" 19 )} 
wvSelectSignal -win $_nWave2 {( "overview" 17 )} 
wvSelectSignal -win $_nWave2 {( "overview" 17 18 )} 
wvSelectSignal -win $_nWave2 {( "overview" 17 18 19 )} 
wvSetPosition -win $_nWave2 {("overview" 17)}
wvSetPosition -win $_nWave2 {("overview" 16)}
wvSetPosition -win $_nWave2 {("overview" 15)}
wvSetPosition -win $_nWave2 {("overview" 12)}
wvSetPosition -win $_nWave2 {("overview" 11)}
wvSetPosition -win $_nWave2 {("overview" 10)}
wvSetPosition -win $_nWave2 {("overview" 9)}
wvSetPosition -win $_nWave2 {("overview" 8)}
wvSetPosition -win $_nWave2 {("overview" 7)}
wvSetPosition -win $_nWave2 {("overview" 6)}
wvSetPosition -win $_nWave2 {("overview" 5)}
wvSetPosition -win $_nWave2 {("overview" 4)}
wvSetPosition -win $_nWave2 {("overview" 3)}
wvSetPosition -win $_nWave2 {("overview" 2)}
wvSetPosition -win $_nWave2 {("overview" 3)}
wvSetPosition -win $_nWave2 {("overview" 4)}
wvSetPosition -win $_nWave2 {("overview" 5)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("overview" 5)}
wvSetPosition -win $_nWave2 {("overview" 8)}
wvSelectSignal -win $_nWave2 {( "overview" 6 )} 
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 8 )} 
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 6 )} 
wvSelectSignal -win $_nWave2 {( "overview" 9 )} 
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 8 )} 
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 8 )} 
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 6 )} 
wvSelectSignal -win $_nWave2 {( "overview" 8 )} 
wvSelectSignal -win $_nWave2 {( "overview" 8 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("overview" 8)}
wvSetPosition -win $_nWave2 {("overview" 7)}
wvSelectSignal -win $_nWave2 {( "overview" 6 )} 
wvSelectSignal -win $_nWave2 {( "overview" 5 )} 
wvSelectSignal -win $_nWave2 {( "overview" 6 )} 
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 9 )} 
wvSetPosition -win $_nWave2 {("overview" 9)}
wvSetPosition -win $_nWave2 {("overview" 8)}
wvSetPosition -win $_nWave2 {("overview" 7)}
wvSetPosition -win $_nWave2 {("overview" 6)}
wvSetPosition -win $_nWave2 {("overview" 5)}
wvSetPosition -win $_nWave2 {("overview" 4)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("overview" 4)}
wvSetPosition -win $_nWave2 {("overview" 5)}
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 8 )} 
wvSelectSignal -win $_nWave2 {( "overview" 10 )} 
wvSelectSignal -win $_nWave2 {( "overview" 11 )} 
wvSelectSignal -win $_nWave2 {( "overview" 10 )} 
wvSelectSignal -win $_nWave2 {( "overview" 9 )} 
wvSelectSignal -win $_nWave2 {( "overview" 18 )} 
wvSelectSignal -win $_nWave2 {( "overview" 10 )} 
wvSelectSignal -win $_nWave2 {( "overview" 9 )} 
wvSelectSignal -win $_nWave2 {( "overview" 9 )} 
wvSelectSignal -win $_nWave2 {( "overview" 17 )} 
wvSelectSignal -win $_nWave2 {( "overview" 18 )} 
wvSetPosition -win $_nWave2 {("overview" 18)}
wvSetPosition -win $_nWave2 {("overview" 17)}
wvSetPosition -win $_nWave2 {("overview" 16)}
wvSetPosition -win $_nWave2 {("overview" 10)}
wvSetPosition -win $_nWave2 {("overview" 9)}
wvSetPosition -win $_nWave2 {("overview" 8)}
wvSetPosition -win $_nWave2 {("overview" 7)}
wvSetPosition -win $_nWave2 {("overview" 6)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("overview" 6)}
wvSetPosition -win $_nWave2 {("overview" 7)}
wvSelectSignal -win $_nWave2 {( "overview" 10 )} 
wvSelectSignal -win $_nWave2 {( "overview" 10 11 12 13 14 15 16 17 18 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("overview" 7)}
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 8 )} 
wvSelectGroup -win $_nWave2 {overview/G3}
wvSelectSignal -win $_nWave2 {( "overview" 9 )} 
wvSelectSignal -win $_nWave2 {( "overview" 9 )} 
wvSelectSignal -win $_nWave2 {( "overview" 8 )} 
wvSelectSignal -win $_nWave2 {( "overview" 9 )} 
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 6 )} 
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 5 )} 
wvSelectSignal -win $_nWave2 {( "overview" 5 )} 
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_multi_case_demo"
wvGetSignalSetSignalFilter -win $_nWave2 "**"
wvSetPosition -win $_nWave2 {("overview" 7)}
wvSetPosition -win $_nWave2 {("overview" 7)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"overview" \
{/tb_multi_case_demo/dut/rst_ni} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/test_done_valid_i} \
{/tb_multi_case_demo/dut/test_done_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/state_update_i} \
{/tb_multi_case_demo/dut/solution_ready_o} \
{/tb_multi_case_demo/dut/group_repairable_o} \
{/tb_multi_case_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_multi_case_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave2 -group {"overview/G3" \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSetPosition -win $_nWave2 {("overview" 7)}
wvGetSignalSetOptions -win $_nWave2 -output off
wvGetSignalSetSignalFilter -win $_nWave2 "**"
wvGetSignalSetOptions -win $_nWave2 -all on
wvGetSignalSetSignalFilter -win $_nWave2 "**"
wvGetSignalSetOptions -win $_nWave2 -all off
wvGetSignalSetSignalFilter -win $_nWave2 "**"
wvGetSignalSetOptions -win $_nWave2 -all on
wvGetSignalSetSignalFilter -win $_nWave2 "**"
wvSetPosition -win $_nWave2 {("overview" 10)}
wvSetPosition -win $_nWave2 {("overview" 10)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"overview" \
{/tb_multi_case_demo/dut/rst_ni} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/test_done_valid_i} \
{/tb_multi_case_demo/dut/test_done_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/state_update_i} \
{/tb_multi_case_demo/dut/solution_ready_o} \
{/tb_multi_case_demo/dut/group_repairable_o} \
{/tb_multi_case_demo/demo_address_valid} \
{/tb_multi_case_demo/demo_fault_row\[8:0\]} \
{/tb_multi_case_demo/demo_fault_col\[12:0\]} \
{/tb_multi_case_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_multi_case_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave2 -group {"overview/G3" \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSelectSignal -win $_nWave2 {( "overview" 8 9 10 )} 
wvSetPosition -win $_nWave2 {("overview" 10)}
wvSetPosition -win $_nWave2 {("overview" 7)}
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSetPosition -win $_nWave2 {("overview" 6)}
wvSetPosition -win $_nWave2 {("overview" 5)}
wvSetPosition -win $_nWave2 {("overview" 4)}
wvSetPosition -win $_nWave2 {("overview" 3)}
wvSetPosition -win $_nWave2 {("overview" 4)}
wvSetPosition -win $_nWave2 {("overview" 5)}
wvSetPosition -win $_nWave2 {("overview" 6)}
wvSetPosition -win $_nWave2 {("overview" 5)}
wvSetPosition -win $_nWave2 {("overview" 4)}
wvSetPosition -win $_nWave2 {("overview" 3)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("overview" 3)}
wvSetPosition -win $_nWave2 {("overview" 4)}
wvSelectSignal -win $_nWave2 {( "overview" 8 )} 
wvSelectSignal -win $_nWave2 {( "overview" 8 9 10 )} 
wvSelectSignal -win $_nWave2 {( "overview" 6 )} 
wvSelectSignal -win $_nWave2 {( "overview" 8 )} 
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 4 )} 
wvSelectSignal -win $_nWave2 {( "overview" 3 )} 
wvSelectSignal -win $_nWave2 {( "overview" 4 )} 
wvSelectSignal -win $_nWave2 {( "overview" 3 )} 
wvSelectSignal -win $_nWave2 {( "overview" 4 )} 
wvSelectSignal -win $_nWave2 {( "overview" 6 )} 
wvSelectSignal -win $_nWave2 {( "overview" 5 )} 
wvSelectSignal -win $_nWave2 {( "overview" 6 )} 
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 6 )} 
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 6 )} 
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 8 )} 
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 8 )} 
wvSelectSignal -win $_nWave2 {( "overview" 6 )} 
wvSetPosition -win $_nWave2 {("overview" 7)}
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSetPosition -win $_nWave2 {("overview" 8)}
wvSetPosition -win $_nWave2 {("overview" 7)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("overview" 7)}
wvSetPosition -win $_nWave2 {("overview" 6)}
wvSetPosition -win $_nWave2 {("overview" 5)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("overview" 5)}
wvSetPosition -win $_nWave2 {("overview" 6)}
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 8 )} 
wvSelectSignal -win $_nWave2 {( "overview" 9 )} 
wvSelectSignal -win $_nWave2 {( "overview" 8 )} 
wvSelectSignal -win $_nWave2 {( "overview" 7 )} 
wvSelectSignal -win $_nWave2 {( "overview" 8 )} 
wvSelectSignal -win $_nWave2 {( "overview" 9 )} 
wvSelectSignal -win $_nWave2 {( "overview" 10 )} 
wvSelectSignal -win $_nWave2 {( "overview" 11 )} 
wvSelectSignal -win $_nWave2 {( "overview" 12 )} 
wvSelectSignal -win $_nWave2 {( "overview" 11 )} 
wvSelectSignal -win $_nWave2 {( "overview" 10 )} 
wvSelectSignal -win $_nWave2 {( "overview" 12 )} 
wvSelectSignal -win $_nWave2 {( "overview" 11 )} 
wvDisplayGridCount -win $_nWave2 -off
wvGetSignalSetScope -win $_nWave2 "/tb_multi_case_demo"
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvSaveSignal -win $_nWave2 \
           "/home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO/signal.rc"
wvGetSignalOpen -win $_nWave2
wvOpenFile -win $_nWave2 \
           {/home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_SINGLE_RESET_TEST/single_reset_test.fsdb}
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvRestoreSignal -win $_nWave2 \
           "/home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO/signal.rc" \
           -overWriteAutoAlias on -appendSignals on
wvUnknownSaveResult -win $_nWave2 -clear
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvSelectSignal -win $_nWave2 {( "overview" 11 12 )} 
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvScrollDown -win $_nWave2 0
wvSetCursor -win $_nWave2 691.532735 -snap {("G4" 0)}
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvResizeWindow -win $_nWave2 2 27 2526 959
wvResizeWindow -win $_nWave2 2 27 2526 959
wvResizeWindow -win $_nWave2 2 27 2526 959
wvResizeWindow -win $_nWave2 2 27 2526 959
verdiWindowBeWindow -win $_nWave2
wvResizeWindow -win $_nWave2 0 23 2560 1369
wvSelectSignal -win $_nWave2 {( "overview" 12 )} 
wvSelectGroup -win $_nWave2 {overview/G3}
wvSelectSignal -win $_nWave2 {( "overview" 12 )} 
wvSelectGroup -win $_nWave2 {overview/G3}
wvSelectSignal -win $_nWave2 {( "overview" 12 )} 
wvSelectSignal -win $_nWave2 {( "overview" 12 )} 
wvSelectSignal -win $_nWave2 {( "overview" 11 )} 
wvSelectSignal -win $_nWave2 {( "overview" 12 )} 
wvSelectSignal -win $_nWave2 {( "overview" 12 )} 
wvSelectGroup -win $_nWave2 {overview/G3}
wvRenameGroup -win $_nWave2 {overview/G3} {Core}
wvSetPosition -win $_nWave2 {("overview/Core" 0)}
wvMoveSelected -win $_nWave2
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_single_reset_test/dut"
wvGetSignalSetScope -win $_nWave2 "/tb_single_reset_test/dut/core"
wvSetPosition -win $_nWave2 {("overview/Core" 2)}
wvSetPosition -win $_nWave2 {("overview/Core" 2)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"overview" \
}
wvSetActiveFile -win $_nWave2 \
           {/home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO/multi_case_demo.fsdb}
wvAddSignal -win $_nWave2 -group {"overview" {/tb_multi_case_demo/dut/rst_ni} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/test_done_valid_i} \
{/tb_multi_case_demo/dut/group_repairable_o} \
{/tb_multi_case_demo/dut/test_done_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/solution_ready_o} \
{/tb_multi_case_demo/dut/state_update_i} \
{/tb_multi_case_demo/demo_address_valid} \
{/tb_multi_case_demo/demo_fault_row\[8:0\]} \
{/tb_multi_case_demo/demo_fault_col\[12:0\]} \
{/tb_multi_case_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_multi_case_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave2 -group {"overview/Core" \
}
wvSetActiveFile -win $_nWave2 \
           {/home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_SINGLE_RESET_TEST/single_reset_test.fsdb}
wvAddSignal -win $_nWave2 -group {"overview/Core" {/tb_single_reset_test/dut/core/state_q\[2:0\]} \
{/tb_single_reset_test/dut/core/store_image\[79:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSelectSignal -win $_nWave2 {( "overview/Core" 1 2 )} 
wvSetPosition -win $_nWave2 {("overview/Core" 2)}
wvGetSignalClose -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvSelectSignal -win $_nWave2 {( "overview" 4 )} 
wvSelectSignal -win $_nWave2 {( "overview" 5 )} 
wvSelectSignal -win $_nWave2 {( "overview" 4 )} 
wvSelectSignal -win $_nWave2 {( "overview" 3 )} 
wvSelectSignal -win $_nWave2 {( "overview" 5 )} 
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvSetCursor -win $_nWave2 203.603023 -snap {("G4" 0)}
wvSaveSignal -win $_nWave2 \
           "/home/asd9112000/repair_rate_date2026_canonical/demo/signal.rc"
wvSetFileTimeRange -win $_nWave2 -time_unit 1p 0 4740000
wvSetCursor -win $_nWave2 1069.140104 -snap {("G4" 0)}
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvUnknownSaveResult -win $_nWave2 -clear
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiSetActWin -win $_nWave2
wvSetCursor -win $_nWave2 589.282759 -snap {("G4" 0)}
wvSetCursor -win $_nWave2 294.192915 -snap {("G4" 0)}
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvDisplayGridCount -win $_nWave2 -off
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvReloadFile -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvCloseGetStreamsDialog -win $_nWave2
wvGetSignalClose -win $_nWave2
wvCloseWindow -win $_nWave2
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiSetActWin -dock widgetDock_<Inst._Tree>
verdiSetActWin -win $_OneSearch
verdiSetActWin -dock widgetDock_<Inst._Tree>
verdiSetActWin -win $_OneSearch
debLoadSimResult \
           /home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO/multi_case_demo.fsdb
wvRestoreSignal -win $_nWave3 \
           "/home/asd9112000/repair_rate_date2026_canonical/demo/signal.rc" \
           -overWriteAutoAlias on -appendSignals on
wvSelectSignal -win $_nWave3 {( "overview" 1 )} 
wvSelectSignal -win $_nWave3 {( "overview" 3 )} 
wvGetSignalOpen -win $_nWave3
wvGetSignalSetScope -win $_nWave3 "/tb_multi_case_demo/case_duts\[0\]"
wvGetSignalSetScope -win $_nWave3 "/tb_multi_case_demo/case_duts\[1\]"
wvGetSignalSetScope -win $_nWave3 "/tb_multi_case_demo/case_duts\[2\]"
wvGetSignalSetScope -win $_nWave3 "/tb_multi_case_demo/case_duts\[3\]"
wvGetSignalSetScope -win $_nWave3 "/tb_multi_case_demo/case_duts\[4\]"
wvGetSignalSetScope -win $_nWave3 "/tb_multi_case_demo/case_duts\[0\]"
wvGetSignalSetScope -win $_nWave3 "/tb_multi_case_demo/case_duts\[1\]"
wvGetSignalSetScope -win $_nWave3 "/tb_multi_case_demo/case_duts\[4\]"
wvGetSignalSetScope -win $_nWave3 "/tb_multi_case_demo"
wvGetSignalClose -win $_nWave3
wvGetSignalOpen -win $_nWave3
wvGetSignalSetScope -win $_nWave3 "/tb_multi_case_demo"
wvGetSignalSetScope -win $_nWave3 "/tb_multi_case_demo"
wvGetSignalSetScope -win $_nWave3 "/tb_multi_case_demo/case_duts\[0\]"
wvGetSignalSetScope -win $_nWave3 "/tb_multi_case_demo"
wvGetSignalClose -win $_nWave3
wvSetCursor -win $_nWave3 1097.841852 -snap {("G4" 0)}
wvDisplayGridCount -win $_nWave3 -off
wvCloseGetStreamsDialog -win $_nWave3
wvGetSignalClose -win $_nWave3
wvReloadFile -win $_nWave3
wvDisplayGridCount -win $_nWave3 -off
wvCloseGetStreamsDialog -win $_nWave3
wvGetSignalClose -win $_nWave3
wvReloadFile -win $_nWave3
wvDisplayGridCount -win $_nWave3 -off
wvCloseGetStreamsDialog -win $_nWave3
wvGetSignalClose -win $_nWave3
wvReloadFile -win $_nWave3
wvDisplayGridCount -win $_nWave3 -off
wvCloseGetStreamsDialog -win $_nWave3
wvGetSignalClose -win $_nWave3
wvReloadFile -win $_nWave3
wvRestoreSignal -win $_nWave3 \
           "/home/asd9112000/repair_rate_date2026_canonical/demo/signal.rc" \
           -overWriteAutoAlias on -appendSignals on
wvScrollDown -win $_nWave3 0
wvSelectSignal -win $_nWave3 {( "overview" 1 )} 
wvRenameSignal -win $_nWave3 {/tb_multi_case_demo/demo_address_valid} \
           {address_valid}
wvSelectSignal -win $_nWave3 {( "overview" 2 )} 
wvRenameSignal -win $_nWave3 {/tb_multi_case_demo/demo_fault_row[8:0]} \
           {fault_row[8:0]}
wvSelectSignal -win $_nWave3 {( "overview" 3 )} 
wvRenameSignal -win $_nWave3 {/tb_multi_case_demo/demo_fault_col[12:0]} \
           {fault_col[12:0]}
wvSelectGroup -win $_nWave3 {G4}
wvSelectGroup -win $_nWave3 {overview/Core}
wvSelectGroup -win $_nWave3 {overview/Core}
wvSelectGroup -win $_nWave3 {G4}
wvSelectSignal -win $_nWave3 {( "overview" 6 )} 
wvSelectSignal -win $_nWave3 {( "overview" 5 )} 
wvSelectSignal -win $_nWave3 {( "overview" 5 )} 
wvSelectSignal -win $_nWave3 {( "overview" 2 )} 
wvSelectSignal -win $_nWave3 {( "overview" 6 )} 
wvSelectSignal -win $_nWave3 {( "overview" 5 )} 
wvSelectSignal -win $_nWave3 {( "overview" 6 )} 
wvSelectSignal -win $_nWave3 {( "overview" 7 )} 
wvSelectSignal -win $_nWave3 {( "overview" 9 )} 
wvSelectSignal -win $_nWave3 {( "overview" 6 )} 
wvSelectSignal -win $_nWave3 {( "overview" 5 )} 
wvSelectGroup -win $_nWave3 {overview/Core}
wvSelectSignal -win $_nWave3 {( "overview" 5 )} 
wvSelectSignal -win $_nWave3 {( "overview" 5 6 7 8 9 10 11 12 13 14 15 16 )} 
wvSetPosition -win $_nWave3 {("G4" 0)}
wvSelectGroup -win $_nWave3 {G4}
wvMoveSelected -win $_nWave3
wvSelectSignal -win $_nWave3 {( "overview" 5 )} 
wvSelectSignal -win $_nWave3 {( "overview" 5 6 7 8 9 10 11 12 13 14 15 16 )} 
wvSetPosition -win $_nWave3 {("overview" 16)}
wvSetPosition -win $_nWave3 {("G4" 0)}
wvMoveSelected -win $_nWave3
wvSetPosition -win $_nWave3 {("G4" 12)}
wvSetPosition -win $_nWave3 {("G4" 12)}
wvSelectSignal -win $_nWave3 {( "G4" 2 )} 
wvSelectSignal -win $_nWave3 {( "G4" 1 )} 
wvSelectSignal -win $_nWave3 {( "G4" 2 )} 
wvSelectSignal -win $_nWave3 {( "G4" 3 )} 
wvSelectSignal -win $_nWave3 {( "G4" 5 )} 
wvSelectSignal -win $_nWave3 {( "G4" 4 )} 
wvSelectSignal -win $_nWave3 {( "G4" 3 )} 
wvSelectSignal -win $_nWave3 {( "G4" 4 )} 
wvSelectSignal -win $_nWave3 {( "G4" 5 )} 
wvSetPosition -win $_nWave3 {("G4" 5)}
wvSetPosition -win $_nWave3 {("G4" 4)}
wvSetPosition -win $_nWave3 {("G4" 3)}
wvSetPosition -win $_nWave3 {("G4" 2)}
wvMoveSelected -win $_nWave3
wvSetPosition -win $_nWave3 {("G4" 2)}
wvSetPosition -win $_nWave3 {("G4" 3)}
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvSelectSignal -win $_nWave3 {( "G4" 4 )} 
wvSelectSignal -win $_nWave3 {( "G4" 5 )} 
wvSelectSignal -win $_nWave3 {( "G4" 6 )} 
wvSelectSignal -win $_nWave3 {( "G4" 7 )} 
wvSelectSignal -win $_nWave3 {( "G4" 6 )} 
wvSelectSignal -win $_nWave3 {( "G4" 7 )} 
wvSelectSignal -win $_nWave3 {( "G4" 8 )} 
wvSelectSignal -win $_nWave3 {( "overview" 1 )} 
wvSelectSignal -win $_nWave3 {( "overview" 3 )} 
wvSelectSignal -win $_nWave3 {( "overview" 1 )} 
wvSetPosition -win $_nWave3 {("overview" 1)}
wvSetPosition -win $_nWave3 {("overview" 2)}
wvSetPosition -win $_nWave3 {("overview" 3)}
wvSetPosition -win $_nWave3 {("overview/Core" 0)}
wvSetPosition -win $_nWave3 {("G4" 0)}
wvSetPosition -win $_nWave3 {("G4" 1)}
wvSetPosition -win $_nWave3 {("G4" 2)}
wvSetPosition -win $_nWave3 {("G4" 3)}
wvSetPosition -win $_nWave3 {("G4" 4)}
wvSetPosition -win $_nWave3 {("G4" 5)}
wvSetPosition -win $_nWave3 {("G4" 6)}
wvSetPosition -win $_nWave3 {("G4" 7)}
wvSetPosition -win $_nWave3 {("G4" 8)}
wvSetPosition -win $_nWave3 {("G4" 9)}
wvSetPosition -win $_nWave3 {("G4" 8)}
wvSetPosition -win $_nWave3 {("G4" 7)}
wvMoveSelected -win $_nWave3
wvSetPosition -win $_nWave3 {("G4" 8)}
wvSelectSignal -win $_nWave3 {( "overview" 1 )} 
wvSelectSignal -win $_nWave3 {( "overview" 1 2 )} 
wvSetPosition -win $_nWave3 {("overview" 2)}
wvSetPosition -win $_nWave3 {("overview/Core" 0)}
wvSetPosition -win $_nWave3 {("G4" 0)}
wvSetPosition -win $_nWave3 {("G4" 1)}
wvSetPosition -win $_nWave3 {("G4" 2)}
wvSetPosition -win $_nWave3 {("G4" 3)}
wvSetPosition -win $_nWave3 {("G4" 5)}
wvSetPosition -win $_nWave3 {("G4" 6)}
wvSetPosition -win $_nWave3 {("G4" 7)}
wvSetPosition -win $_nWave3 {("G4" 8)}
wvSetPosition -win $_nWave3 {("G4" 9)}
wvSetPosition -win $_nWave3 {("G4" 8)}
wvMoveSelected -win $_nWave3
wvSetPosition -win $_nWave3 {("G4" 10)}
wvSelectSignal -win $_nWave3 {( "G4" 11 )} 
wvSelectSignal -win $_nWave3 {( "G4" 11 12 13 )} 
wvCut -win $_nWave3
wvSetPosition -win $_nWave3 {("G4" 10)}
wvSelectSignal -win $_nWave3 {( "G4" 10 )} 
wvSelectSignal -win $_nWave3 {( "G4" 1 )} 
wvSelectGroup -win $_nWave3 {G4}
wvSelectGroup -win $_nWave3 {overview}
wvSetPosition -win $_nWave3 {("overview" 0)}
wvSetPosition -win $_nWave3 {("overview/Core" 0)}
wvSetPosition -win $_nWave3 {("G4" 0)}
wvSetPosition -win $_nWave3 {("G4" 1)}
wvSetPosition -win $_nWave3 {("G4" 0)}
wvMoveSelected -win $_nWave3
wvSetPosition -win $_nWave3 {("G4/overview/Core" 0)}
wvSelectGroup -win $_nWave3 {G4/overview/Core}
wvSetPosition -win $_nWave3 {("G4" 3)}
wvSetPosition -win $_nWave3 {("G4" 4)}
wvSetPosition -win $_nWave3 {("G4" 5)}
wvSetPosition -win $_nWave3 {("G4" 6)}
wvSetPosition -win $_nWave3 {("G4" 7)}
wvSetPosition -win $_nWave3 {("G4" 8)}
wvSetPosition -win $_nWave3 {("G4" 9)}
wvSetPosition -win $_nWave3 {("G4" 10)}
wvSetPosition -win $_nWave3 {("G4" 11)}
wvSetPosition -win $_nWave3 {("G4" 12)}
wvSetPosition -win $_nWave3 {("G4" 13)}
wvSetPosition -win $_nWave3 {("G3" 0)}
wvSetPosition -win $_nWave3 {("G4" 14)}
wvMoveSelected -win $_nWave3
wvSetPosition -win $_nWave3 {("Core" 0)}
wvSelectGroup -win $_nWave3 {G3}
wvSelectGroup -win $_nWave3 {Core}
wvSelectSignal -win $_nWave3 {( "G4" 12 )} 
wvSelectSignal -win $_nWave3 {( "G4" 13 )} 
wvZoom -win $_nWave3 3772.285593 6264.070572
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoom -win $_nWave3 4246.745490 5160.125341
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvSelectGroup -win $_nWave3 {Core}
wvSelectGroup -win $_nWave3 {G3}
wvSelectSignal -win $_nWave3 {( "G4" 4 )} 
wvSelectGroup -win $_nWave3 {Core}
wvGetSignalOpen -win $_nWave3
wvGetSignalSetScope -win $_nWave3 "/tb_multi_case_demo/dut/analyzer"
wvGetSignalSetScope -win $_nWave3 "/tb_multi_case_demo/dut/core"
wvGetSignalSetSignalFilter -win $_nWave3 "*state*"
wvSetPosition -win $_nWave3 {("Core" 0)}
wvSetPosition -win $_nWave3 {("Core" 0)}
wvAddSignal -win $_nWave3 -clear
wvAddSignal -win $_nWave3 -group {"G4" \
}
wvAddSignal -win $_nWave3 -group {"G4/overview" \
}
wvAddSignal -win $_nWave3 -group {"G4" {/tb_multi_case_demo/dut/rst_ni} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/test_done_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/test_done_valid_i} \
{/tb_multi_case_demo/dut/group_repairable_o} \
{/tb_multi_case_demo/dut/solution_ready_o} \
{/tb_multi_case_demo/dut/state_update_i} \
{/tb_multi_case_demo/address_valid} \
{/tb_multi_case_demo/fault_row\[8:0\]} \
{/tb_multi_case_demo/fault_col\[12:0\]} \
{/tb_multi_case_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_multi_case_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave3 -group {"Core" \
}
wvAddSignal -win $_nWave3 -group {"G3" \
}
wvSetPosition -win $_nWave3 {("Core" 0)}
wvSetPosition -win $_nWave3 {("Core" 1)}
wvSetPosition -win $_nWave3 {("Core" 1)}
wvAddSignal -win $_nWave3 -clear
wvAddSignal -win $_nWave3 -group {"G4" \
}
wvAddSignal -win $_nWave3 -group {"G4/overview" \
}
wvAddSignal -win $_nWave3 -group {"G4" {/tb_multi_case_demo/dut/rst_ni} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/test_done_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/test_done_valid_i} \
{/tb_multi_case_demo/dut/group_repairable_o} \
{/tb_multi_case_demo/dut/solution_ready_o} \
{/tb_multi_case_demo/dut/state_update_i} \
{/tb_multi_case_demo/address_valid} \
{/tb_multi_case_demo/fault_row\[8:0\]} \
{/tb_multi_case_demo/fault_col\[12:0\]} \
{/tb_multi_case_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_multi_case_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave3 -group {"Core" \
{/tb_multi_case_demo/dut/core/state_q\[2:0\]} \
}
wvAddSignal -win $_nWave3 -group {"G3" \
}
wvSelectSignal -win $_nWave3 {( "Core" 1 )} 
wvSetPosition -win $_nWave3 {("Core" 1)}
wvSetCursor -win $_nWave3 3515.221855 -snap {("G3" 0)}
wvZoom -win $_nWave3 3361.625621 3737.850104
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvSelectSignal -win $_nWave3 {( "G4" 4 )} 
wvSelectSignal -win $_nWave3 {( "G4" 4 )} 
wvSelectSignal -win $_nWave3 {( "G4" 2 )} 
wvZoom -win $_nWave3 4333.423610 5402.562244
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvSelectGroup -win $_nWave3 {G3}
wvSelectSignal -win $_nWave3 {( "Core" 1 )} 
wvSelectSignal -win $_nWave3 {( "G4" 2 )} 
wvGetSignalOpen -win $_nWave3
wvGetSignalSetScope -win $_nWave3 "/tb_multi_case_demo"
wvGetSignalSetSignalFilter -win $_nWave3 "*rst*"
wvSetPosition -win $_nWave3 {("Core" 1)}
wvSetPosition -win $_nWave3 {("Core" 1)}
wvAddSignal -win $_nWave3 -clear
wvAddSignal -win $_nWave3 -group {"G4" \
}
wvAddSignal -win $_nWave3 -group {"G4/overview" \
}
wvAddSignal -win $_nWave3 -group {"G4" {/tb_multi_case_demo/dut/rst_ni} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/test_done_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/test_done_valid_i} \
{/tb_multi_case_demo/dut/group_repairable_o} \
{/tb_multi_case_demo/dut/solution_ready_o} \
{/tb_multi_case_demo/dut/state_update_i} \
{/tb_multi_case_demo/address_valid} \
{/tb_multi_case_demo/fault_row\[8:0\]} \
{/tb_multi_case_demo/fault_col\[12:0\]} \
{/tb_multi_case_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_multi_case_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave3 -group {"Core" \
{/tb_multi_case_demo/dut/core/state_q\[2:0\]} \
}
wvAddSignal -win $_nWave3 -group {"G3" \
}
wvSetPosition -win $_nWave3 {("Core" 1)}
wvSetPosition -win $_nWave3 {("Core" 2)}
wvSetPosition -win $_nWave3 {("Core" 2)}
wvAddSignal -win $_nWave3 -clear
wvAddSignal -win $_nWave3 -group {"G4" \
}
wvAddSignal -win $_nWave3 -group {"G4/overview" \
}
wvAddSignal -win $_nWave3 -group {"G4" {/tb_multi_case_demo/dut/rst_ni} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/test_done_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/test_done_valid_i} \
{/tb_multi_case_demo/dut/group_repairable_o} \
{/tb_multi_case_demo/dut/solution_ready_o} \
{/tb_multi_case_demo/dut/state_update_i} \
{/tb_multi_case_demo/address_valid} \
{/tb_multi_case_demo/fault_row\[8:0\]} \
{/tb_multi_case_demo/fault_col\[12:0\]} \
{/tb_multi_case_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_multi_case_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave3 -group {"Core" \
{/tb_multi_case_demo/dut/core/state_q\[2:0\]} \
{/tb_multi_case_demo/rst} \
}
wvAddSignal -win $_nWave3 -group {"G3" \
}
wvSelectSignal -win $_nWave3 {( "Core" 2 )} 
wvSetPosition -win $_nWave3 {("Core" 2)}
wvSetPosition -win $_nWave3 {("G4" 9)}
wvSelectSignal -win $_nWave3 {( "G4" 9 )} 
wvSetPosition -win $_nWave3 {("G4" 6)}
wvSetPosition -win $_nWave3 {("G4" 3)}
wvSetPosition -win $_nWave3 {("G4" 2)}
wvMoveSelected -win $_nWave3
wvSetPosition -win $_nWave3 {("G4" 2)}
wvSetPosition -win $_nWave3 {("G4" 3)}
wvSelectSignal -win $_nWave3 {( "G4" 4 )} 
wvSelectSignal -win $_nWave3 {( "G4" 3 )} 
wvSetPosition -win $_nWave3 {("G4" 4)}
wvSetPosition -win $_nWave3 {("G4" 5)}
wvSetPosition -win $_nWave3 {("G4" 6)}
wvSetPosition -win $_nWave3 {("G4" 8)}
wvSetPosition -win $_nWave3 {("G4" 10)}
wvSetPosition -win $_nWave3 {("G4" 11)}
wvSetPosition -win $_nWave3 {("G4" 10)}
wvSetPosition -win $_nWave3 {("G4" 8)}
wvSetPosition -win $_nWave3 {("G4" 7)}
wvSetPosition -win $_nWave3 {("G4" 6)}
wvSetPosition -win $_nWave3 {("G4" 5)}
wvSetPosition -win $_nWave3 {("G4" 4)}
wvSetPosition -win $_nWave3 {("G4" 5)}
wvSetPosition -win $_nWave3 {("G4" 6)}
wvSetPosition -win $_nWave3 {("G4" 7)}
wvSetPosition -win $_nWave3 {("G4" 8)}
wvSetPosition -win $_nWave3 {("G4" 9)}
wvSetPosition -win $_nWave3 {("G4" 8)}
wvSetPosition -win $_nWave3 {("G4" 9)}
wvMoveSelected -win $_nWave3
wvSetPosition -win $_nWave3 {("G4" 9)}
wvSelectSignal -win $_nWave3 {( "Core" 2 )} 
wvSetPosition -win $_nWave3 {("Core" 2)}
wvSetPosition -win $_nWave3 {("Core" 1)}
wvSetPosition -win $_nWave3 {("Core" 0)}
wvSetPosition -win $_nWave3 {("G4" 13)}
wvSetPosition -win $_nWave3 {("G4" 8)}
wvSetPosition -win $_nWave3 {("G4" 7)}
wvSetPosition -win $_nWave3 {("G4" 6)}
wvSetPosition -win $_nWave3 {("G4" 5)}
wvSetPosition -win $_nWave3 {("G4" 4)}
wvSetPosition -win $_nWave3 {("G4" 3)}
wvSetPosition -win $_nWave3 {("G4" 2)}
wvMoveSelected -win $_nWave3
wvSetPosition -win $_nWave3 {("G4" 2)}
wvSetPosition -win $_nWave3 {("G4" 3)}
wvSelectSignal -win $_nWave3 {( "G4" 2 )} 
wvCut -win $_nWave3
wvSetPosition -win $_nWave3 {("G4" 3)}
wvSetPosition -win $_nWave3 {("G4" 2)}
wvZoomIn -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvSelectGroup -win $_nWave3 {G4/overview}
wvSetPosition -win $_nWave3 {("G4/overview" 0)}
wvSetPosition -win $_nWave3 {("G4" 0)}
wvMoveSelected -win $_nWave3
wvSelectGroup -win $_nWave3 {G4}
wvSetPosition -win $_nWave3 {("G4/overview" 0)}
wvSelectGroup -win $_nWave3 {G4/overview}
wvMoveSelected -win $_nWave3
wvSetPosition -win $_nWave3 {("G4" 0)}
wvMoveSelected -win $_nWave3
wvSelectGroup -win $_nWave3 {G4/overview}
wvSelectSignal -win $_nWave3 {( "G4" 2 )} 
wvSelectSignal -win $_nWave3 {( "G4" 13 )} 
wvSelectGroup -win $_nWave3 {G3}
wvSetPosition -win $_nWave3 {("G3" 0)}
wvSetPosition -win $_nWave3 {("Core" 1)}
wvSetPosition -win $_nWave3 {("Core" 0)}
wvSetPosition -win $_nWave3 {("G4" 13)}
wvSetPosition -win $_nWave3 {("G4" 9)}
wvSetPosition -win $_nWave3 {("G4" 7)}
wvSetPosition -win $_nWave3 {("G4" 6)}
wvSetPosition -win $_nWave3 {("G4" 5)}
wvSetPosition -win $_nWave3 {("G4" 4)}
wvSetPosition -win $_nWave3 {("G4" 3)}
wvSetPosition -win $_nWave3 {("G4" 2)}
wvSetPosition -win $_nWave3 {("G4/overview" 0)}
wvSetPosition -win $_nWave3 {("G4" 0)}
wvMoveSelected -win $_nWave3
wvSetPosition -win $_nWave3 {("G4" 0)}
wvSetPosition -win $_nWave3 {("Core" 1)}
wvSetPosition -win $_nWave3 {("Core" 1)}
wvSetPosition -win $_nWave3 {("G4" 0)}
wvSelectGroup -win $_nWave3 {G4/G3}
wvSelectGroup -win $_nWave3 {G4/G3} {G4/overview}
wvSelectGroup -win $_nWave3 {G4}
wvSelectGroup -win $_nWave3 {G4}
wvSelectGroup -win $_nWave3 {G4}
wvSelectGroup -win $_nWave3 {G4/overview}
wvSelectGroup -win $_nWave3 {G4/G3} {G4/overview}
wvCut -win $_nWave3
wvSetPosition -win $_nWave3 {("G4" 0)}
wvSelectGroup -win $_nWave3 {G4}
wvRenameGroup -win $_nWave3 {G4} {Overview}
wvSelectGroup -win $_nWave3 {Core}
wvSelectSignal -win $_nWave3 {( "Core" 1 )} 
wvSelectGroup -win $_nWave3 {G3}
wvSelectSignal -win $_nWave3 {( "Overview" 3 )} 
wvGetSignalOpen -win $_nWave3
wvGetSignalSetSignalFilter -win $_nWave3 "**"
wvSetPosition -win $_nWave3 {("Overview" 0)}
wvSetPosition -win $_nWave3 {("Overview" 0)}
wvAddSignal -win $_nWave3 -clear
wvAddSignal -win $_nWave3 -group {"Overview" \
{/tb_multi_case_demo/rst} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/test_done_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/test_done_valid_i} \
{/tb_multi_case_demo/dut/group_repairable_o} \
{/tb_multi_case_demo/dut/solution_ready_o} \
{/tb_multi_case_demo/dut/state_update_i} \
{/tb_multi_case_demo/address_valid} \
{/tb_multi_case_demo/fault_row\[8:0\]} \
{/tb_multi_case_demo/fault_col\[12:0\]} \
{/tb_multi_case_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_multi_case_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave3 -group {"Core" \
{/tb_multi_case_demo/dut/core/state_q\[2:0\]} \
}
wvAddSignal -win $_nWave3 -group {"G3" \
}
wvSetPosition -win $_nWave3 {("Overview" 0)}
wvGetSignalSetSignalFilter -win $_nWave3 "*start*"
wvSetPosition -win $_nWave3 {("Overview" 0)}
wvSetPosition -win $_nWave3 {("Overview" 0)}
wvAddSignal -win $_nWave3 -clear
wvAddSignal -win $_nWave3 -group {"Overview" \
{/tb_multi_case_demo/rst} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/test_done_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/test_done_valid_i} \
{/tb_multi_case_demo/dut/group_repairable_o} \
{/tb_multi_case_demo/dut/solution_ready_o} \
{/tb_multi_case_demo/dut/state_update_i} \
{/tb_multi_case_demo/address_valid} \
{/tb_multi_case_demo/fault_row\[8:0\]} \
{/tb_multi_case_demo/fault_col\[12:0\]} \
{/tb_multi_case_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_multi_case_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave3 -group {"Core" \
{/tb_multi_case_demo/dut/core/state_q\[2:0\]} \
}
wvAddSignal -win $_nWave3 -group {"G3" \
}
wvSetPosition -win $_nWave3 {("Overview" 0)}
wvGetSignalSetScope -win $_nWave3 "/tb_multi_case_demo/dut"
wvGetSignalSetScope -win $_nWave3 "/tb_multi_case_demo"
wvGetSignalSetSignalFilter -win $_nWave3 "*start*"
wvSetPosition -win $_nWave3 {("Overview" 0)}
wvSetPosition -win $_nWave3 {("Overview" 0)}
wvAddSignal -win $_nWave3 -clear
wvAddSignal -win $_nWave3 -group {"Overview" \
{/tb_multi_case_demo/rst} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/test_done_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/test_done_valid_i} \
{/tb_multi_case_demo/dut/group_repairable_o} \
{/tb_multi_case_demo/dut/solution_ready_o} \
{/tb_multi_case_demo/dut/state_update_i} \
{/tb_multi_case_demo/address_valid} \
{/tb_multi_case_demo/fault_row\[8:0\]} \
{/tb_multi_case_demo/fault_col\[12:0\]} \
{/tb_multi_case_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_multi_case_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave3 -group {"Core" \
{/tb_multi_case_demo/dut/core/state_q\[2:0\]} \
}
wvAddSignal -win $_nWave3 -group {"G3" \
}
wvSetPosition -win $_nWave3 {("Overview" 0)}
wvGetSignalSetSignalFilter -win $_nWave3 "*start*"
wvSetPosition -win $_nWave3 {("Overview" 0)}
wvSetPosition -win $_nWave3 {("Overview" 0)}
wvAddSignal -win $_nWave3 -clear
wvAddSignal -win $_nWave3 -group {"Overview" \
{/tb_multi_case_demo/rst} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/test_done_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/test_done_valid_i} \
{/tb_multi_case_demo/dut/group_repairable_o} \
{/tb_multi_case_demo/dut/solution_ready_o} \
{/tb_multi_case_demo/dut/state_update_i} \
{/tb_multi_case_demo/address_valid} \
{/tb_multi_case_demo/fault_row\[8:0\]} \
{/tb_multi_case_demo/fault_col\[12:0\]} \
{/tb_multi_case_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_multi_case_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave3 -group {"Core" \
{/tb_multi_case_demo/dut/core/state_q\[2:0\]} \
}
wvAddSignal -win $_nWave3 -group {"G3" \
}
wvSetPosition -win $_nWave3 {("Overview" 0)}
wvGetSignalSetSignalFilter -win $_nWave3 "*"
wvSetPosition -win $_nWave3 {("Overview" 0)}
wvSetPosition -win $_nWave3 {("Overview" 0)}
wvAddSignal -win $_nWave3 -clear
wvAddSignal -win $_nWave3 -group {"Overview" \
{/tb_multi_case_demo/rst} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/test_done_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/test_done_valid_i} \
{/tb_multi_case_demo/dut/group_repairable_o} \
{/tb_multi_case_demo/dut/solution_ready_o} \
{/tb_multi_case_demo/dut/state_update_i} \
{/tb_multi_case_demo/address_valid} \
{/tb_multi_case_demo/fault_row\[8:0\]} \
{/tb_multi_case_demo/fault_col\[12:0\]} \
{/tb_multi_case_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_multi_case_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave3 -group {"Core" \
{/tb_multi_case_demo/dut/core/state_q\[2:0\]} \
}
wvAddSignal -win $_nWave3 -group {"G3" \
}
wvSetPosition -win $_nWave3 {("Overview" 0)}
wvSetPosition -win $_nWave3 {("Overview" 1)}
wvSetPosition -win $_nWave3 {("Overview" 1)}
wvAddSignal -win $_nWave3 -clear
wvAddSignal -win $_nWave3 -group {"Overview" \
{/tb_multi_case_demo/demo_case_running} \
{/tb_multi_case_demo/rst} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/test_done_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/test_done_valid_i} \
{/tb_multi_case_demo/dut/group_repairable_o} \
{/tb_multi_case_demo/dut/solution_ready_o} \
{/tb_multi_case_demo/dut/state_update_i} \
{/tb_multi_case_demo/address_valid} \
{/tb_multi_case_demo/fault_row\[8:0\]} \
{/tb_multi_case_demo/fault_col\[12:0\]} \
{/tb_multi_case_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_multi_case_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave3 -group {"Core" \
{/tb_multi_case_demo/dut/core/state_q\[2:0\]} \
}
wvAddSignal -win $_nWave3 -group {"G3" \
}
wvSelectSignal -win $_nWave3 {( "Overview" 1 )} 
wvSetPosition -win $_nWave3 {("Overview" 1)}
wvSelectSignal -win $_nWave3 {( "Overview" 4 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 1 )} 
wvSetPosition -win $_nWave3 {("Overview" 2)}
wvSetPosition -win $_nWave3 {("Overview" 3)}
wvMoveSelected -win $_nWave3
wvSetPosition -win $_nWave3 {("Overview" 3)}
wvZoomIn -win $_nWave3
wvZoomIn -win $_nWave3
wvSelectSignal -win $_nWave3 {( "Overview" 6 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 5 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 4 )} 
wvZoom -win $_nWave3 10816.515490 10922.961139
wvScrollDown -win $_nWave3 0
wvScrollDown -win $_nWave3 0
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvSelectSignal -win $_nWave3 {( "Overview" 3 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 4 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 5 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 3 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 4 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 4 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 3 )} 
wvCut -win $_nWave3
wvSetPosition -win $_nWave3 {("Overview" 3)}
wvSetPosition -win $_nWave3 {("Overview" 2)}
wvSelectGroup -win $_nWave3 {G3}
wvSelectGroup -win $_nWave3 {G3}
wvSelectGroup -win $_nWave3 {G3}
wvSelectSignal -win $_nWave3 {( "Core" 1 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 2 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 3 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 2 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 3 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 4 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 5 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 8 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 7 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 6 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 7 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 8 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 7 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 8 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 7 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 9 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 8 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 7 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 7 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 8 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 7 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 8 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 7 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 8 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 7 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 8 )} 
wvZoom -win $_nWave3 0.000000 191.146685
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvSelectSignal -win $_nWave3 {( "Overview" 4 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 5 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 6 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 7 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 4 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 3 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 4 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 5 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 3 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 4 )} 
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvSelectSignal -win $_nWave3 {( "Overview" 3 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 4 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 3 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 4 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 3 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 4 )} 
wvSetPosition -win $_nWave3 {("Overview" 4)}
wvSetPosition -win $_nWave3 {("Overview" 3)}
wvSetPosition -win $_nWave3 {("Overview" 2)}
wvMoveSelected -win $_nWave3
wvSetPosition -win $_nWave3 {("Overview" 2)}
wvSetPosition -win $_nWave3 {("Overview" 3)}
wvSelectSignal -win $_nWave3 {( "Overview" 4 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 3 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 4 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 11 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 12 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 10 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 11 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 12 )} 
wvDisplayGridCount -win $_nWave3 -off
wvCloseGetStreamsDialog -win $_nWave3
wvGetSignalClose -win $_nWave3
wvReloadFile -win $_nWave3
wvGetSignalOpen -win $_nWave3
wvGetSignalSetSignalFilter -win $_nWave3 "*start*"
wvGetSignalSetSignalFilter -win $_nWave3 "*start*"
wvSetPosition -win $_nWave3 {("Overview" 3)}
wvSetPosition -win $_nWave3 {("Overview" 3)}
wvAddSignal -win $_nWave3 -clear
wvAddSignal -win $_nWave3 -group {"Overview" \
{/tb_multi_case_demo/rst} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/test_done_valid_i} \
{/tb_multi_case_demo/dut/test_done_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/group_repairable_o} \
{/tb_multi_case_demo/dut/solution_ready_o} \
{/tb_multi_case_demo/dut/state_update_i} \
{/tb_multi_case_demo/address_valid} \
{/tb_multi_case_demo/fault_row\[8:0\]} \
{/tb_multi_case_demo/fault_col\[12:0\]} \
{/tb_multi_case_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_multi_case_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave3 -group {"Core" \
{/tb_multi_case_demo/dut/core/state_q\[2:0\]} \
}
wvAddSignal -win $_nWave3 -group {"G3" \
}
wvSetPosition -win $_nWave3 {("Overview" 3)}
wvGetSignalClose -win $_nWave3
wvOpenFile -win $_nWave3 \
           {/home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO/start_marker_run/multi_case_demo.fsdb}
wvDisplayGridCount -win $_nWave3 -off
wvCloseGetStreamsDialog -win $_nWave3
wvGetSignalClose -win $_nWave3
wvReloadFile -win $_nWave3
wvGetSignalOpen -win $_nWave3
wvGetSignalSetScope -win $_nWave3 "/tb_multi_case_demo"
wvSetPosition -win $_nWave3 {("Overview" 4)}
wvSetPosition -win $_nWave3 {("Overview" 4)}
wvAddSignal -win $_nWave3 -clear
wvAddSignal -win $_nWave3 -group {"Overview" \
}
wvSetActiveFile -win $_nWave3 \
           {/home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO/multi_case_demo.fsdb}
wvAddSignal -win $_nWave3 -group {"Overview" {/tb_multi_case_demo/rst} \
{/tb_multi_case_demo/dut/clk_i} \
{/tb_multi_case_demo/dut/test_done_valid_i} \
}
wvSetActiveFile -win $_nWave3 \
           {/home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO/start_marker_run/multi_case_demo.fsdb}
wvAddSignal -win $_nWave3 -group {"Overview" {/tb_multi_case_demo/start_i} \
}
wvSetActiveFile -win $_nWave3 \
           {/home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO/multi_case_demo.fsdb}
wvAddSignal -win $_nWave3 -group {"Overview" {/tb_multi_case_demo/dut/test_done_sa_i\[1:0\]} \
{/tb_multi_case_demo/dut/group_repairable_o} \
{/tb_multi_case_demo/dut/solution_ready_o} \
{/tb_multi_case_demo/dut/state_update_i} \
{/tb_multi_case_demo/address_valid} \
{/tb_multi_case_demo/fault_row\[8:0\]} \
{/tb_multi_case_demo/fault_col\[12:0\]} \
{/tb_multi_case_demo/dut/final_repair_address_flat_o\[259:0\]} \
{/tb_multi_case_demo/dut/final_repair_is_row_flat_o\[19:0\]} \
}
wvAddSignal -win $_nWave3 -group {"Core" \
{/tb_multi_case_demo/dut/core/state_q\[2:0\]} \
}
wvAddSignal -win $_nWave3 -group {"G3" \
}
wvSetActiveFile -win $_nWave3 \
           {/home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO/start_marker_run/multi_case_demo.fsdb}
wvSelectSignal -win $_nWave3 {( "Overview" 4 )} 
wvSetPosition -win $_nWave3 {("Overview" 4)}
wvSetPosition -win $_nWave3 {("Overview" 3)}
wvSelectSignal -win $_nWave3 {( "Overview" 3 )} 
wvSetPosition -win $_nWave3 {("Overview" 2)}
wvMoveSelected -win $_nWave3
wvSetPosition -win $_nWave3 {("Overview" 2)}
wvSetPosition -win $_nWave3 {("Overview" 3)}
wvSelectSignal -win $_nWave3 {( "Overview" 5 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 3 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 5 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 4 )} 
wvSetPosition -win $_nWave3 {("Overview" 4)}
wvSetPosition -win $_nWave3 {("Overview" 3)}
wvSetPosition -win $_nWave3 {("Overview" 2)}
wvMoveSelected -win $_nWave3
wvSetPosition -win $_nWave3 {("Overview" 2)}
wvSetPosition -win $_nWave3 {("Overview" 3)}
wvSetCursor -win $_nWave3 1450.466022 -snap {("G3" 0)}
wvZoom -win $_nWave3 0.000000 348.561602
wvSelectSignal -win $_nWave3 {( "Overview" 2 )} 
wvSelectSignal -win $_nWave3 {( "Overview" 3 )} 
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomIn -win $_nWave3
wvSaveSignal -win $_nWave3 \
           "/home/asd9112000/repair_rate_date2026_canonical/demo/signal.rc"
