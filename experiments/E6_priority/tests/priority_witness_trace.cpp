#include "DynamicFaultGenerator.hpp"
#include "DynamicRepairSimulator.hpp"
#include "SimulationConfig.hpp"

#include <filesystem>
#include <fstream>
#include <iostream>
#include <stdexcept>

namespace {
using namespace dynamic_spare;

SimulationConfig configFor(std::uint64_t faults, SolutionTakePolicy policy)
{
    SimulationConfig config;
    config.spareRows = config.spareColumns = 2;
    config.sharedRows = config.sharedColumns = 1;
    config.layout = GroupLayout::Grid2x2;
    config.topology = SharingTopology::Directional;
    config.solutionTakePolicy = policy;
    config.modifiers.maximumGroupBorrowedSpares = 3;
    config.usePaperCamReuseCapacity = true;
    config.faultCount = faults;
    config.randomSeed = 20261001;
    config.memoryRows = config.memoryColumns = 1024;
    config.faultCountModel = FaultCountModel::ModerateImbalance;
    config.faultSpatialModel = FaultSpatialModel::Mixed;
    return config;
}

void dump(const std::filesystem::path &path, std::uint64_t faults,
          std::size_t caseId, const char *category)
{
    const auto baselineConfig = configFor(
        faults, SolutionTakePolicy::PriorityBaselineRLRBB);
    const auto alternativeConfig = configFor(
        faults, SolutionTakePolicy::PriorityAltRRLBB);
    DynamicFaultGenerator generator(baselineConfig);
    const FaultGroup group = generator.generate(caseId);
    DynamicRepairSimulator simulator;
    const GroupRepairResult baseline = simulator.run(group, baselineConfig, caseId, true);
    const GroupRepairResult alternative = simulator.run(group, alternativeConfig, caseId, true);
    SimulationConfig noSharing = baselineConfig;
    noSharing.topology = SharingTopology::NoSharing;
    noSharing.sharedRows = 0;
    noSharing.sharedColumns = 0;
    noSharing.modifiers.maximumGroupBorrowedSpares = 0;
    noSharing.solutionTakePolicy = SolutionTakePolicy::Legacy;
    DynamicRepairSimulator canonicalStyleSimulator;
    const FaultGroup canonicalStyleFaults = group;
    (void)canonicalStyleSimulator.run(canonicalStyleFaults, noSharing, caseId);
    const GroupRepairResult alternativeAfterNoSharing =
        canonicalStyleSimulator.run(canonicalStyleFaults, alternativeConfig, caseId, true);
    std::ofstream out(path);
    if (!out) throw std::runtime_error("cannot create witness");
    out << "CATEGORY=" << category << "\nSEED=20261001\nF_GROUP=" << faults
        << "\nCASE_ID=" << caseId << "\nBASELINE_ORDER=R,L,RB,B\n"
        << "ALTERNATIVE_ORDER=R,RB,L,B\nFAULT_COORDINATES=SA,row,column\n";
    for (std::size_t sa = 0; sa < group.size(); ++sa) {
        out << "SA " << sa << ':';
        for (const Fault &fault : group[sa]) out << ' ' << fault.r << ',' << fault.c;
        out << '\n';
    }
    const auto show = [&out](const char *name, const GroupRepairResult &result) {
        out << '\n' << name << " repairable=" << result.groupRepairSuccess
            << " used_rows=" << result.usedRows << " used_columns=" << result.usedColumns
            << " borrowed_rows=" << result.sharing.borrowedRows
            << " borrowed_columns=" << result.sharing.borrowedColumns << "\n";
        for (std::size_t sa = 0; sa < result.attemptsBySubarray.size(); ++sa) {
            out << "CANDIDATE_UNIVERSE SA=" << sa << '\n';
            for (const auto &attempt : result.attemptsBySubarray[sa])
                out << " slot=" << attempt.attemptIndex << " repairable=" << attempt.repairSuccess
                    << " pattern=" << (attempt.successfulCandidateIndex ? std::to_string(*attempt.successfulCandidateIndex + 1) : "-")
                    << " rows=" << attempt.usedRows << " columns=" << attempt.usedColumns << '\n';
        }
        out << "ORDERED_TRACE\n";
        for (const auto &trace : result.v2DecisionTrace)
            out << " role=" << trace.role << " slot=" << trace.roleSlot
                << " action=" << toString(trace.action) << " config=" << trace.configId
                << " candidate_feasible=" << trace.configFeasible
                << " ledger_legal=" << trace.ledgerValid << " selected=" << trace.selected
                << " ledger_before=" << trace.ledgerOwnersBefore.size()
                << " ledger_after=" << trace.ledgerOwnersAfter.size() << '\n';
        out << "SELECTED_TRANSFERS\n";
        for (const auto &transfer : result.selectedBorrowTransfers)
            out << " donor=" << transfer.donorSubarray
                << " borrower=" << transfer.borrowerSubarray
                << " dimension=" << (transfer.dimension == SpareDimension::Row ? "ROW" : "COLUMN")
                << " physical_line=" << transfer.physicalLineId << '\n';
    };
    show("BASELINE", baseline); show("ALTERNATIVE", alternative);
    show("ALTERNATIVE_AFTER_CANONICAL_NOSHARING_PASS", alternativeAfterNoSharing);
}
}

int main()
{
    try {
        const std::filesystem::path root = "results/date2026/priority_sensitivity/witnesses";
        std::filesystem::create_directories(root);
        dump(root / "alternative_only_witness.txt", 16, 77, "ALTERNATIVE_ONLY");
        dump(root / "both_repair_decision_change_witness.txt", 12, 2, "BOTH_REPAIR_DIFFERENT_DECISION");
        dump(root / "resource_usage_change_witness.txt", 12, 2, "RESOURCE_USAGE_CHANGE");
        std::cout << "PRIORITY_WITNESS_TRACE PASS\n";
    } catch (const std::exception &error) {
        std::cerr << "PRIORITY_WITNESS_TRACE FAIL: " << error.what() << '\n'; return 1;
    }
    return 0;
}
