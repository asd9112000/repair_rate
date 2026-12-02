#include "Vrecam_dss_hyp02_static_global_top.h"
#include "verilated.h"
#include <cstdint>
#include <cstdio>

static void sample(Vrecam_dss_hyp02_static_global_top &d, int edge) {
    std::printf("%02d,%u,%u,%u,%03x,%04x,%05x,%05x,", edge,
        d.done_o, d.group_repairable_o, d.sa_commit_valid_o,
        d.selected_config_flat_o, d.selected_pattern_flat_o,
        d.final_repair_line_valid_flat_o, d.final_repair_is_row_flat_o);
    for (int i = 8; i >= 0; --i) std::printf("%08x", d.final_repair_address_flat_o[i]);
    std::puts("");
}
static void setbit(WData *p, int start, int width, unsigned value) {
    for (int b=0;b<width;++b) if ((value >> b)&1U) p[(start+b)/32] |= 1U << ((start+b)%32);
}
int main(int argc,char **argv) {
    Verilated::commandArgs(argc,argv);
    Vrecam_dss_hyp02_static_global_top d;
    d.clk_i=0; d.rst_ni=0; d.start_i=0; d.pivot_valid_i=1; d.pivot_rows_flat_i=0;
    for(int i=0;i<3;++i) { d.pivot_cols_flat_i[i]=0; d.hybrid_differing_flat_i[i]=0; }
    for(int i=0;i<5;++i) { d.pivot_rows_flat_i |= static_cast<QData>(10+i) << (9*i); setbit(d.pivot_cols_flat_i,13*i,13,100+i); }
    d.row_gt1_i=d.row_gt2_i=d.row_gt3_i=0; d.col_gt1_i=d.col_gt2_i=d.col_gt3_i=0;
    d.hybrid_valid_i=d.hybrid_pointer_flat_i=d.hybrid_descriptor_i=d.conventional_overflow_i=0;
    d.eval();
    std::puts("edge,done,repairable,commit,config,pattern,valid,is_row,address_hex");
    for(int c=0;c<24;++c) {
        if(c==2) d.rst_ni=1;
        if(c==3) d.start_i=1;
        if(c==4) d.start_i=0;
        d.clk_i=1; d.eval(); sample(d,c);
        d.clk_i=0; d.eval();
    }
    d.final();
}
