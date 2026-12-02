// Demo-only access to the actual repository collector in this translation unit.
// Unused solver entry points are discarded by the linker's section GC.
#include "../../src/SharedCollectorRecam.cpp"
#include <array>
#include <fstream>
#include <iomanip>
#include <sstream>

static std::string bits(unsigned value, int width) {
    std::string out;
    for (int b=width-1;b>=0;--b) out += ((value>>b)&1U)?'1':'0';
    return out;
}
static std::string hex_bits(std::string binary) {
    while(binary.size()%4) binary='0'+binary;
    std::string out;
    for(std::size_t i=0;i<binary.size();i+=4) {
        unsigned n=0;for(int j=0;j<4;++j)n=(n<<1)|(binary[i+j]=='1');
        out += "0123456789abcdef"[n];
    }
    return out;
}
int main() {
    const int counts[5][4]={{12,13,14,12},{14,12,13,14},{13,14,12,13},{12,14,13,12},{14,13,14,13}};
    std::vector<std::string> memory(280,std::string(74,'0'));
    std::ofstream csv("case_data.csv"), summary("collector_summary.txt");
    csv << "case,sa,fault_index,row,physical_column,pivot_count,hybrid_count,row_gt1,row_gt2,row_gt3,overflow,snapshot_hex\n";
    int events=0,peak=0;
    for(int c=1;c<=5;++c)for(int sa=0;sa<4;++sa) {
        std::vector<Fault> faults;
        for(int k=0;k<counts[c-1][sa];++k) {
            Fault fault{};fault.r=c*40+sa*6+(k%2);fault.c=c*1000+sa*100+3*k+1;fault.SubarrayID=sa;
            faults.push_back(fault);
            // Maximum supported local/sharing configuration envelope is 3R/3C.
            const auto state=dynamic_spare::collect(faults,0,3,3);
            if(state.overflow || !state.bufferFaults.empty() || state.pivots.size()>5 || state.hybrids.size()>7)
                throw std::runtime_error("Snapshot cannot be projected losslessly by this demo");
            peak=std::max(peak,static_cast<int>(state.hybrids.size()));
            std::array<unsigned,5> rows{},cols{};
            unsigned pv=0,rg1=0,rg2=0,rg3=0,cg1=0,cg2=0,cg3=0;
            for(std::size_t i=0;i<state.pivots.size();++i) {
                rows[i]=state.pivots[i].r;cols[i]=state.pivots[i].c;pv|=1U<<i;
                int r=state.rowCounts.at(rows[i]),col=state.columnCounts.at(cols[i]);
                if(r>1)rg1|=1U<<i;if(r>2)rg2|=1U<<i;if(r>3)rg3|=1U<<i;
                if(col>1)cg1|=1U<<i;if(col>2)cg2|=1U<<i;if(col>3)cg3|=1U<<i;
            }
            std::array<unsigned,7> pointers{},differing{};unsigned hv=0,hd=0;
            for(std::size_t i=0;i<state.hybrids.size();++i) {
                const auto &h=state.hybrids[i];hv|=1U<<i;pointers[i]=h.pivot;
                if(h.rowIsDifferent)hd|=1U<<i;
                differing[i]=h.rowIsDifferent?h.fault.r:h.fault.c;
            }
            std::string rbits,cbits,pbits,dbits;
            for(int i=4;i>=0;--i){rbits+=bits(rows[i],9);cbits+=bits(cols[i],13);}
            for(int i=6;i>=0;--i){pbits+=bits(pointers[i],3);dbits+=bits(differing[i],13);}
            std::string packed=bits(fault.r,9)+bits(fault.c,13)+bits(pv,5)+rbits+cbits+
                bits(rg1,5)+bits(rg2,5)+bits(rg3,5)+bits(cg1,5)+bits(cg2,5)+bits(cg3,5)+
                bits(hv,7)+pbits+bits(hd,7)+dbits+bits(state.overflow,1);
            if(packed.size()!=294)throw std::runtime_error("Bad snapshot width");
            std::string hex=hex_bits(packed);memory[((c-1)*4+sa)*14+k]=hex;
            csv<<c<<','<<sa<<','<<k+1<<','<<fault.r<<','<<fault.c<<','<<state.pivots.size()<<','<<state.hybrids.size()<<','<<rg1<<','<<rg2<<','<<rg3<<','<<state.overflow<<','<<hex<<'\n';
            ++events;
        }
    }
    std::ofstream mem("snapshots.mem");for(const auto &line:memory)mem<<line<<'\n';
    summary<<"collector=src/SharedCollectorRecam.cpp collect(prefix,0,3,3)\nevents="<<events<<" peak_retained_hybrids="<<peak<<" buffers=0 overflow=0\n";
    std::cout<<"SNAPSHOT_GENERATOR PASS events="<<events<<" peak_hybrids="<<peak<<'\n';
}
