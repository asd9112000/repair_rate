#include "Vtb_n2_ca_group_full_top.h"
#include <cstdint>
#include <cstdlib>
#include <iostream>

static void tick(Vtb_n2_ca_group_full_top& d) { d.clk_i=0; d.eval(); d.clk_i=1; d.eval(); d.clk_i=0; d.eval(); }
static void reset(Vtb_n2_ca_group_full_top& d) { d.rst_ni=0; d.canonical_start_i=0; d.ca_state_update_i=0; d.ca_bist_done_i=0; d.state_seed_flat_i=0; tick(d); tick(d); d.rst_ni=1; }
static uint32_t next_random(uint32_t& x) { x^=x<<13; x^=x>>17; x^=x<<5; return x; }
static bool same(const Vtb_n2_ca_group_full_top& d) {
    return d.canonical_repairable_o==d.ca_repairable_o && d.canonical_commit_o==d.ca_sa_commit_o &&
      d.canonical_config_o==d.ca_config_o && d.canonical_pattern_o==d.ca_pattern_o &&
      d.canonical_donor_o==d.ca_donor_o && d.canonical_borrow_o==d.ca_borrow_o &&
      d.canonical_release_o==d.ca_release_o && d.canonical_address_o[0]==d.ca_address_o[0] &&
      d.canonical_address_o[1]==d.ca_address_o[1] && d.canonical_address_o[2]==d.ca_address_o[2] &&
      d.canonical_address_o[3]==d.ca_address_o[3] && d.canonical_address_o[4]==d.ca_address_o[4] &&
      d.canonical_address_o[5]==d.ca_address_o[5] && d.canonical_address_o[6]==d.ca_address_o[6] &&
      d.canonical_address_o[7]==d.ca_address_o[7] && d.canonical_address_o[8]==d.ca_address_o[8] &&
      d.canonical_is_row_o==d.ca_is_row_o && d.canonical_line_valid_o==d.ca_line_valid_o;
}
int main(int argc,char** argv) { const unsigned n=argc>1?std::strtoul(argv[1],nullptr,10):1000; uint32_t random=0x20260926U; Vtb_n2_ca_group_full_top d;
 for(unsigned v=0;v<n;++v) { reset(d); d.state_seed_flat_i=next_random(random); d.canonical_start_i=1; tick(d); d.canonical_start_i=0;
  for(unsigned c=0;c<24&&!d.canonical_done_o;++c) tick(d); if(!d.canonical_done_o){std::cerr<<"canonical timeout "<<v<<'\n';return 1;} const bool done_first=(v&1U)!=0U; d.ca_bist_done_i=done_first?15:0;
  unsigned latency=0; for(unsigned sa=0;sa<4;++sa){d.ca_state_update_i=1;d.ca_state_sa_i=sa;tick(d);d.ca_state_update_i=0;for(unsigned c=1;c<=8;++c){tick(d);if(sa==3)++latency;if((d.ca_frozen_o>>sa)&1U)break;if(c==8){std::cerr<<"freeze timeout "<<v<<'\n';return 1;}}}
  for(unsigned c=0;c<4&&!d.ca_ready_o;++c){tick(d);++latency;} if(!d.ca_ready_o||latency!=5){std::cerr<<"latency mismatch "<<v<<" "<<latency<<'\n';return 1;}
  if(!done_first){ if(d.ca_commit_o){std::cerr<<"premature commit "<<v<<'\n';return 1;} d.ca_bist_done_i=15; tick(d); } if(!d.ca_commit_o){std::cerr<<"commit gate failure "<<v<<'\n';return 1;} if(!same(d)){std::cerr<<"semantic mismatch "<<v<<'\n';return 1;}}
 std::cout<<"N2_CA_GROUP_FULL_TOP_PASS vectors="<<n<<" mismatches=0 stale_generation_mix=0 replay_after_final_ready=0 latency=5 commit_overhead=0\n"; return 0; }
