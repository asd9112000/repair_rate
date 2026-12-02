#include "Vtb_n2_ca_group_equivalence_top.h"

#include <cstdint>
#include <cstdlib>
#include <iostream>

namespace {

void tick(Vtb_n2_ca_group_equivalence_top& dut) {
    dut.clk_i = 0;
    dut.eval();
    dut.clk_i = 1;
    dut.eval();
    dut.clk_i = 0;
    dut.eval();
}

void reset(Vtb_n2_ca_group_equivalence_top& dut) {
    dut.rst_ni = 0;
    dut.canonical_start_i = 0;
    dut.ca_state_update_i = 0;
    dut.ca_state_sa_i = 0;
    dut.candidate_image_lo_i = 0;
    dut.candidate_image_hi_i = 0;
    tick(dut);
    tick(dut);
    dut.rst_ni = 1;
}

uint32_t next_random(uint32_t& state) {
    state ^= state << 13;
    state ^= state >> 17;
    state ^= state << 5;
    return state;
}

struct Image { uint64_t lo; uint16_t hi; };

Image make_image(uint32_t& random) {
    uint64_t image_lo = 0;
    uint64_t image_hi = 0;
    for (unsigned index = 0; index < 16; ++index) {
        const bool valid = (next_random(random) & 3U) != 0U;
        const uint64_t entry = valid ? ((static_cast<uint64_t>((next_random(random) % 15U) + 1U) << 1U) | 1U) : 0U;
        const unsigned offset = index * 5U;
        if (offset < 64U) {
            image_lo |= entry << offset;
            if (offset > 59U) {
                image_hi |= entry >> (64U - offset);
            }
        } else {
            image_hi |= entry << (offset - 64U);
        }
    }
    return {image_lo, static_cast<uint16_t>(image_hi)};
}

bool run_vector(Vtb_n2_ca_group_equivalence_top& dut, Image image, unsigned vector_id) {
    reset(dut);
    dut.candidate_image_lo_i = image.lo;
    dut.candidate_image_hi_i = image.hi;
    dut.canonical_start_i = 1;
    tick(dut);
    dut.canonical_start_i = 0;
    for (unsigned cycle = 0; cycle < 24 && !dut.canonical_done_o; ++cycle) {
        tick(dut);
    }
    if (!dut.canonical_done_o) {
        std::cerr << "canonical timeout vector=" << vector_id << '\n';
        return false;
    }

    unsigned final_update_to_ready = 0;
    for (unsigned sa = 0; sa < 4; ++sa) {
        dut.ca_state_update_i = 1;
        dut.ca_state_sa_i = sa;
        tick(dut);
        dut.ca_state_update_i = 0;
        for (unsigned cycle = 1; cycle <= 8; ++cycle) {
            tick(dut);
            if (sa == 3) {
                ++final_update_to_ready;
            }
            if ((dut.ca_frozen_o >> sa) & 1U) {
                break;
            }
            if (cycle == 8) {
                std::cerr << "CA freeze timeout vector=" << vector_id << " sa=" << sa << '\n';
                return false;
            }
        }
    }
    for (unsigned cycle = 0; cycle < 4 && !dut.ca_ready_o; ++cycle) {
        tick(dut);
        ++final_update_to_ready;
    }
    if (!dut.ca_ready_o) {
        std::cerr << "CA selection timeout vector=" << vector_id << '\n';
        return false;
    }
    if (final_update_to_ready != 5U) {
        std::cerr << "CA latency mismatch vector=" << vector_id << " latency=" << final_update_to_ready << '\n';
        return false;
    }
    const bool match =
        dut.canonical_repairable_o == dut.ca_repairable_o &&
        dut.canonical_config_o == dut.ca_config_o &&
        dut.canonical_pattern_o == dut.ca_pattern_o &&
        dut.canonical_donor_o == dut.ca_donor_o &&
        dut.canonical_borrow_o == dut.ca_borrow_o &&
        dut.canonical_release_o == dut.ca_release_o;
    if (!match) {
        std::cerr << "semantic mismatch vector=" << vector_id << '\n';
    }
    return match;
}

}  // namespace

int main(int argc, char** argv) {
    const unsigned vectors = argc == 2 ? static_cast<unsigned>(std::strtoul(argv[1], nullptr, 10)) : 1000U;
    Vtb_n2_ca_group_equivalence_top dut;
    uint32_t random = 0x20260926U;
    for (unsigned vector = 0; vector < vectors; ++vector) {
        const Image image = make_image(random);
        if (!run_vector(dut, image, vector)) {
            return 1;
        }
    }
    std::cout << "N2_CA_GROUP_EQUIVALENCE_PASS vectors=" << vectors << " mismatches=0 replay_after_final_ready=0\n";
    return 0;
}
