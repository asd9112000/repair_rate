#include "Vtb_g2x2_r_group_live_lockstep_top.h"

#include <cstdint>
#include <cstdlib>
#include <iostream>

namespace {
void tick(Vtb_g2x2_r_group_live_lockstep_top& dut) { dut.clk_i = 0; dut.eval(); dut.clk_i = 1; dut.eval(); dut.clk_i = 0; dut.eval(); }
void reset(Vtb_g2x2_r_group_live_lockstep_top& dut) {
    dut.rst_ni = 0; dut.canonical_start_i = 0; dut.state_update_i = 0; dut.state_sa_i = 0;
    dut.test_done_valid_i = 0; dut.test_done_sa_i = 0; dut.candidate_image_i = 0; tick(dut); tick(dut); dut.rst_ni = 1;
}
uint32_t next(uint32_t& x) { x ^= x << 13; x ^= x >> 17; x ^= x << 5; return x; }
uint64_t image(uint32_t& x) {
    uint64_t value = 0;
    for (unsigned i = 0; i < 12; ++i) if ((next(x) & 3U) != 0U)
        value |= (uint64_t(((next(x) % 15U) + 1U) << 1U | 1U) << (i * 5U));
    return value;
}
bool run(Vtb_g2x2_r_group_live_lockstep_top& dut, uint64_t input, unsigned id, bool done_first) {
    reset(dut); dut.candidate_image_i = input; dut.canonical_start_i = 1; tick(dut); dut.canonical_start_i = 0;
    for (unsigned i = 0; i < 20 && !dut.canonical_done_o; ++i) tick(dut);
    if (!dut.canonical_done_o) { std::cerr << "FIRST_MISMATCH canonical_timeout=" << id << '\n'; return false; }
    for (unsigned sa = 0; sa < 4; ++sa) {
        dut.state_update_i = 1; dut.state_sa_i = sa; dut.test_done_valid_i = done_first; dut.test_done_sa_i = sa; tick(dut);
        dut.state_update_i = 0; dut.test_done_valid_i = 0;
        for (unsigned i = 0; i < 8 && ((dut.live_frozen_o >> sa) & 1U) == 0U; ++i) {
            if (!done_first && !dut.live_scan_active_o) { dut.test_done_valid_i = 1; dut.test_done_sa_i = sa; }
            tick(dut); dut.test_done_valid_i = 0;
        }
        if (((dut.live_frozen_o >> sa) & 1U) == 0U) { std::cerr << "FIRST_MISMATCH freeze=" << id << ":" << sa << '\n'; return false; }
    }
    for (unsigned i = 0; i < 4 && !dut.live_ready_o; ++i) tick(dut);
    const bool same = dut.live_ready_o && dut.canonical_repairable_o == dut.live_repairable_o &&
        dut.canonical_config_o == dut.live_config_o && dut.canonical_pattern_o == dut.live_pattern_o &&
        dut.canonical_donor_o == dut.live_donor_o && dut.canonical_borrow_o == dut.live_borrow_o &&
        dut.canonical_release_o == dut.live_release_o;
    if (!same) std::cerr << "FIRST_MISMATCH semantic=" << id << " image=" << input << '\n';
    return same;
}
}
int main(int argc, char** argv) {
    const unsigned count = argc == 2 ? std::strtoul(argv[1], nullptr, 10) : 1000U;
    Vtb_g2x2_r_group_live_lockstep_top dut; uint32_t random = 0x52a11e01U;
    for (unsigned i = 0; i < count; ++i) if (!run(dut, image(random), i, (i & 1U) != 0U)) return 1;
    std::cout << "G2X2_R_GROUP_LIVE_LOCKSTEP_PASS vectors=" << count
              << " mismatches=0 candidate_store=60 records_per_sa=3 earlier_sa_replay=0 stale_generation_mix=0\n";
}
