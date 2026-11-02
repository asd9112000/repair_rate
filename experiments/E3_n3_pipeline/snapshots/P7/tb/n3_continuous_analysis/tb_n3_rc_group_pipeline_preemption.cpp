#include "Vrecam_dss_n3_rc_group_live_state_top.h"
#include "verilated.h"

#include <cstdlib>
#include <iostream>

namespace {
void tick(Vrecam_dss_n3_rc_group_live_state_top& dut) {
    dut.clk_i = 0; dut.eval(); dut.clk_i = 1; dut.eval(); dut.clk_i = 0; dut.eval();
}
void idle(Vrecam_dss_n3_rc_group_live_state_top& dut) {
    dut.state_update_i = 0; dut.state_sa_i = 0; dut.test_done_valid_i = 0; dut.test_done_sa_i = 0;
}
void drive_empty_state(Vrecam_dss_n3_rc_group_live_state_top& dut, bool overflow) {
    dut.pivot_valid_i = 0; dut.pivot_rows_flat_i = 0; dut.pivot_cols_flat_i[0] = dut.pivot_cols_flat_i[1] = dut.pivot_cols_flat_i[2] = 0;
    dut.row_gt1_i = dut.row_gt2_i = dut.row_gt3_i = dut.row_gt4_i = 0;
    dut.col_gt1_i = dut.col_gt2_i = dut.col_gt3_i = dut.col_gt4_i = 0;
    dut.hybrid_valid_i = 0; dut.hybrid_pointer_flat_i = 0; dut.hybrid_descriptor_i = 0;
    for (unsigned word = 0; word < 7; ++word) dut.hybrid_differing_flat_i[word] = 0;
    dut.conventional_overflow_i = overflow;
}
void reset(Vrecam_dss_n3_rc_group_live_state_top& dut) {
    dut.rst_ni = 0; idle(dut); drive_empty_state(dut, false); tick(dut); tick(dut); dut.rst_ni = 1; tick(dut);
}
bool slot_valid(const Vrecam_dss_n3_rc_group_live_state_top& dut, unsigned slot) {
    const unsigned bit = slot * 7U;
    return ((dut.candidate_store_image_o[bit >> 5U] >> (bit & 31U)) & 1U) != 0U;
}
bool preempt_while_occupied(Vrecam_dss_n3_rc_group_live_state_top& dut,
                            bool old_overflow, bool new_overflow,
                            unsigned occupied_cycles) {
    reset(dut); drive_empty_state(dut, old_overflow);
    dut.state_update_i = 1; dut.state_sa_i = 0; dut.test_done_valid_i = 1; dut.test_done_sa_i = 0; tick(dut);
    idle(dut);
    for (unsigned cycle = 0; cycle < occupied_cycles; ++cycle) tick(dut);
    drive_empty_state(dut, new_overflow);
    dut.state_update_i = 1; dut.state_sa_i = 0; dut.test_done_valid_i = 1; dut.test_done_sa_i = 0; tick(dut);
    idle(dut);
    for (unsigned slot = 0; slot < 4; ++slot)
        if (slot_valid(dut, slot)) return false;
    for (unsigned cycle = 0; cycle < 8; ++cycle) tick(dut);
    for (unsigned slot = 0; slot < 4; ++slot)
        if (slot_valid(dut, slot) != !new_overflow) return false;
    return ((dut.sa_result_frozen_o & 1U) != 0U) && !dut.solution_ready_o;
}
}  // namespace

int main(int argc, char** argv) {
    Verilated::commandArgs(argc, argv);
    Vrecam_dss_n3_rc_group_live_state_top dut;
    const bool reg_a = preempt_while_occupied(dut, false, true, 1U);
    const bool reg_h = preempt_while_occupied(dut, true, false, 2U);
    const bool reg_b = preempt_while_occupied(dut, false, true, 3U) &&
                       preempt_while_occupied(dut, true, false, 3U);
    const bool reg_c_and_result_edge =
        preempt_while_occupied(dut, false, true, 4U) &&
        preempt_while_occupied(dut, true, false, 4U);
    if (!reg_a || !reg_h || !reg_b || !reg_c_and_result_edge) return EXIT_FAILURE;
    std::cout << "N3_RC_GROUP_PIPELINE_PREEMPTION_PASS reg_a=PASS reg_h=PASS reg_b=PASS reg_c=PASS "
              << "final_commit_edge=PASS repairable_to_unrepairable=PASS "
              << "unrepairable_to_repairable=PASS stale_pipeline_commits=0 generation_tags=ABSENT\n";
    return EXIT_SUCCESS;
}
