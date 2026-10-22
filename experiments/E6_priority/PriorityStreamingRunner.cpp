#include "DynamicFaultGenerator.hpp"
#include "DynamicRepairSimulator.hpp"
#include "SimulationConfig.hpp"

#include <array>
#include <chrono>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>

namespace {
using namespace dynamic_spare;
struct Totals { std::uint64_t both=0, baseOnly=0, altOnly=0, fail=0, changed=0, exposed=0; std::array<std::uint64_t,4> baseActions{}, altActions{}; std::uint64_t baseBorrow=0, altBorrow=0, baseRelease=0, altRelease=0; };
struct Args { std::uint64_t seed=20261002, groups=0, faults=0, checkpoint=1000; std::filesystem::path output; };

Args parse(int argc, char **argv) {
    Args args;
    for (int i=1;i<argc;i++) { const std::string key=argv[i]; if (key=="--seed"||key=="--groups"||key=="--f-group"||key=="--checkpoint-every"||key=="--output") { if (++i==argc) throw std::invalid_argument("missing value for "+key); const std::string value=argv[i]; if(key=="--seed") args.seed=std::stoull(value); else if(key=="--groups") args.groups=std::stoull(value); else if(key=="--f-group") args.faults=std::stoull(value); else if(key=="--checkpoint-every") args.checkpoint=std::stoull(value); else args.output=value; } else throw std::invalid_argument("unknown argument: "+key); }
    if (!args.groups || !args.faults || args.output.empty() || !args.checkpoint)
        throw std::invalid_argument("required: --seed --groups --f-group --output");
    return args;
}
SimulationConfig configFor(const Args &args, SolutionTakePolicy policy) {
    SimulationConfig c; c.spareRows=c.spareColumns=2; c.sharedRows=c.sharedColumns=1; c.layout=GroupLayout::Grid2x2; c.topology=SharingTopology::Directional; c.solutionTakePolicy=policy; c.modifiers.maximumGroupBorrowedSpares=3; c.usePaperCamReuseCapacity=true; c.faultCount=args.faults; c.randomSeed=args.seed; c.memoryRows=c.memoryColumns=1024; c.faultCountModel=FaultCountModel::ModerateImbalance; c.faultSpatialModel=FaultSpatialModel::Mixed; return c;
}
bool sameDecision(const GroupRepairResult &a,const GroupRepairResult &b) { return a.selectedAttemptIndices==b.selectedAttemptIndices && a.selectedCandidateIndices==b.selectedCandidateIndices && a.selectedV2Actions==b.selectedV2Actions && a.finalLedgerOwners==b.finalLedgerOwners; }
bool exposed(const GroupRepairResult &a,const GroupRepairResult &b) { for(const auto *r : {&a,&b}) { bool l=false,rb=false; for(const auto&t:r->v2DecisionTrace) { l|=t.action==V2GroupAction::Local&&t.configFeasible&&t.ledgerValid; rb|=t.action==V2GroupAction::ReleaseAndBorrow&&t.configFeasible&&t.ledgerValid; } if(l&&rb)return true; } return false; }
void write(const Args&a,const Totals&t,std::uint64_t done,const char*status,double elapsed) { std::ofstream o(a.output/"summary.csv"); o<<"N,BOTH_REPAIR,BASELINE_ONLY,ALTERNATIVE_ONLY,BOTH_FAIL,baseline_repairable,alternative_repairable,baseline_rate,alternative_rate,delta_pp,priority_exposed,decision_changes,baseline_actions_R_L_RB_B,alternative_actions_R_L_RB_B,baseline_borrowed_resources,alternative_borrowed_resources,baseline_released_resources,alternative_released_resources\n"; const auto br=t.both+t.baseOnly, ar=t.both+t.altOnly; o<<done<<','<<t.both<<','<<t.baseOnly<<','<<t.altOnly<<','<<t.fail<<','<<br<<','<<ar<<','<<(done?double(br)/done:0)<<','<<(done?double(ar)/done:0)<<','<<(done?100.0*double(ar-br)/done:0)<<','<<t.exposed<<','<<t.changed<<",\""<<t.baseActions[1]<<':'<<t.baseActions[0]<<':'<<t.baseActions[3]<<':'<<t.baseActions[2]<<"\",\""<<t.altActions[1]<<':'<<t.altActions[0]<<':'<<t.altActions[3]<<':'<<t.altActions[2]<<"\","<<t.baseBorrow<<','<<t.altBorrow<<','<<t.baseRelease<<','<<t.altRelease<<'\n'; std::ofstream c(a.output/"checkpoint.status"); c<<"STATUS="<<status<<"\nSEED="<<a.seed<<"\nF_GROUP="<<a.faults<<"\nTARGET_GROUPS="<<a.groups<<"\nCASES_COMPLETED="<<done<<"\nELAPSED_SECONDS="<<elapsed<<'\n'; }
}
int main(int argc,char**argv) { try { const Args a=parse(argc,argv); if(std::filesystem::exists(a.output)) throw std::runtime_error("output exists: "+a.output.string()); std::filesystem::create_directories(a.output); const auto started=std::chrono::steady_clock::now(); std::ofstream m(a.output/"run_manifest.txt"); m<<"SEED="<<a.seed<<"\nF_GROUP="<<a.faults<<"\nGROUPS="<<a.groups<<"\nBASELINE=R,L,RB,B\nALTERNATIVE=R,RB,L,B\n"; const auto bc=configFor(a,SolutionTakePolicy::PriorityBaselineRLRBB), ac=configFor(a,SolutionTakePolicy::PriorityAltRRLBB); DynamicFaultGenerator gen(bc); DynamicRepairSimulator baselineSimulator, alternativeSimulator; Totals t; for(std::uint64_t i=0;i<a.groups;i++){const FaultGroup generated=gen.generate(i); const FaultGroup baselineFaults=generated, alternativeFaults=generated; const auto b=baselineSimulator.run(baselineFaults,bc,i), x=alternativeSimulator.run(alternativeFaults,ac,i); if(b.groupRepairSuccess&&x.groupRepairSuccess)t.both++; else if(b.groupRepairSuccess)t.baseOnly++; else if(x.groupRepairSuccess)t.altOnly++; else t.fail++; const bool d=b.groupRepairSuccess&&x.groupRepairSuccess&&!sameDecision(b,x); t.changed+=d; t.exposed+=exposed(b,x); for(std::size_t s=0;s<4;s++){if(b.selectedV2Actions[s])t.baseActions[static_cast<int>(*b.selectedV2Actions[s])]++;if(x.selectedV2Actions[s])t.altActions[static_cast<int>(*x.selectedV2Actions[s])]++;} t.baseBorrow+=b.sharing.borrowedRows+b.sharing.borrowedColumns; t.altBorrow+=x.sharing.borrowedRows+x.sharing.borrowedColumns; for(const auto&a:b.selectedV2Actions)if(a&&(*a==V2GroupAction::ReleaseOnly||*a==V2GroupAction::ReleaseAndBorrow))t.baseRelease++; for(const auto&a:x.selectedV2Actions)if(a&&(*a==V2GroupAction::ReleaseOnly||*a==V2GroupAction::ReleaseAndBorrow))t.altRelease++; if((i+1)%a.checkpoint==0){const double e=std::chrono::duration<double>(std::chrono::steady_clock::now()-started).count();write(a,t,i+1,"PARTIAL",e);std::cout<<"F"<<a.faults<<' '<<i+1<<'/'<<a.groups<<" both="<<t.both<<" base_only="<<t.baseOnly<<" alt_only="<<t.altOnly<<'\n';}} const double e=std::chrono::duration<double>(std::chrono::steady_clock::now()-started).count();write(a,t,a.groups,"COMPLETE",e); std::ofstream z(a.output/"completion.status");z<<"STATUS=COMPLETE\nCASES_COMPLETED="<<a.groups<<'\n'; } catch(const std::exception&e){std::cerr<<"PriorityStreamingRunner: "<<e.what()<<'\n';return 1;} }
