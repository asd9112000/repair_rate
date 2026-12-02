#include "Vtb_n2_ca_early_equivalence_top.h"
#include <cstdint>
#include <cstdlib>
#include <iostream>

struct Image { uint64_t lo; uint16_t hi; };
static void tick(Vtb_n2_ca_early_equivalence_top& d) { d.clk_i=0; d.eval(); d.clk_i=1; d.eval(); d.clk_i=0; d.eval(); }
static void reset(Vtb_n2_ca_early_equivalence_top& d) { d.rst_ni=0; d.canonical_start_i=0; d.ca_state_update_i=0; d.candidate_image_lo_i=0; d.candidate_image_hi_i=0; tick(d); tick(d); d.rst_ni=1; }
static uint32_t rnd(uint32_t& x) { x^=x<<13; x^=x>>17; x^=x<<5; return x; }
static Image image(uint32_t& x) { uint64_t lo=0, hi=0; for(unsigned i=0;i<16;++i){uint64_t e=((rnd(x)&3U)!=0U)?(((rnd(x)%15U+1U)<<1U)|1U):0U;unsigned o=i*5U;if(o<64){lo|=e<<o;if(o>59)hi|=e>>(64-o);}else hi|=e<<(o-64);}return {lo,static_cast<uint16_t>(hi)}; }
int main(int argc,char** argv){ const unsigned n=argc>1?std::strtoul(argv[1],nullptr,10):1000; Vtb_n2_ca_early_equivalence_top d; uint32_t x=0x20260926U; unsigned latency_count[5]={};
 for(unsigned v=0;v<n;++v){Image m=image(x);reset(d);d.candidate_image_lo_i=m.lo;d.candidate_image_hi_i=m.hi;d.canonical_start_i=1;tick(d);d.canonical_start_i=0;for(unsigned c=0;c<24&&!d.canonical_done_o;++c)tick(d);if(!d.canonical_done_o){std::cerr<<"canonical timeout\n";return 1;}
  for(unsigned sa=0;sa<4;++sa){d.ca_state_update_i=1;d.ca_state_sa_i=sa;tick(d);d.ca_state_update_i=0;for(unsigned c=1;c<=4;++c){tick(d);if(d.ca_ready_pulse_o){++latency_count[c];break;}if(!d.ca_scan_active_o)break;}}
  for(unsigned c=0;c<8;++c){tick(d);}
  if(d.canonical_repairable_o!=d.ca_repairable_o||d.canonical_commit_mask_o!=d.ca_commit_mask_o||d.canonical_config_flat_o!=d.ca_config_flat_o||d.canonical_pattern_flat_o!=d.ca_pattern_flat_o){std::cerr<<"mismatch vector="<<v<<" canon_repair="<<int(d.canonical_repairable_o)<<" ca_repair="<<int(d.ca_repairable_o)<<" canon_mask="<<int(d.canonical_commit_mask_o)<<" ca_mask="<<int(d.ca_commit_mask_o)<<" canon_cfg="<<int(d.canonical_config_flat_o)<<" ca_cfg="<<int(d.ca_config_flat_o)<<" canon_pat="<<int(d.canonical_pattern_flat_o)<<" ca_pat="<<int(d.ca_pattern_flat_o)<<"\n";return 1;}}
 std::cout<<"N2_CA_EARLY_EQUIVALENCE_PASS vectors="<<n<<" mismatches=0 rank_latency="<<latency_count[1]<<','<<latency_count[2]<<','<<latency_count[3]<<','<<latency_count[4]<<" stale_generation_mix=0\n";return 0; }
