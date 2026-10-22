#include "../inc/SimulationConfig.hpp"

#include <limits>
#include <numeric>
#include <stdexcept>

namespace dynamic_spare
{
namespace
{

std::uint64_t legacyHybridCapacity(int rows, int columns)
{
    const std::uint64_t r = static_cast<std::uint64_t>(rows);
    const std::uint64_t c = static_cast<std::uint64_t>(columns);
    return r * (c - 1) + c * (r - 1);
}

void validateLegacyRecamCapacity(int rows, int columns)
{
    const std::uint64_t dimension =
        static_cast<std::uint64_t>(rows) +
        static_cast<std::uint64_t>(columns);
    if (dimension > static_cast<std::uint64_t>(
            std::numeric_limits<int>::max()) ||
        legacyHybridCapacity(rows, columns) >
            static_cast<std::uint64_t>(std::numeric_limits<int>::max()))
    {
        throw std::invalid_argument(
            "RECAM capacity exceeds the legacy core's safe int range");
    }
}

} // namespace

void SimulationConfig::validate() const
{
    if (numSubarrays != kSubarrayCount)
    {
        throw std::invalid_argument(
            "DynamicSpareSharing currently requires exactly four subarrays");
    }
    if (spareRows <= 0 || spareColumns <= 0)
    {
        throw std::invalid_argument("Rs and Cs must be positive");
    }
    validateLegacyRecamCapacity(spareRows, spareColumns);
    if (sharedRows < 0 || sharedRows > spareRows ||
        sharedColumns < 0 || sharedColumns > spareColumns)
    {
        throw std::invalid_argument(
            "shared rows/columns must be within the physical local capacity");
    }
    if (bufferCamEntries < 0)
    {
        throw std::invalid_argument("Buffer CAM entries cannot be negative");
    }
    if (dataWidthBits == 0 || rowAddressWidthBits == 0 ||
        columnAddressWidthBits == 0)
    {
        throw std::invalid_argument("Data and address widths must be positive");
    }
    if (hybridCamEntryWidthBits.has_value() &&
        *hybridCamEntryWidthBits == 0)
    {
        throw std::invalid_argument(
            "Hybrid CAM entry width must be positive when configured");
    }
    if (simulationRuns == 0)
    {
        throw std::invalid_argument("simulation_runs must be positive");
    }
    if (memoryRows == 0 || memoryColumns == 0)
    {
        throw std::invalid_argument(
            "Memory row/column dimensions must be positive");
    }
    if (memoryRows > static_cast<std::uint32_t>(
            std::numeric_limits<int>::max()) ||
        memoryColumns > static_cast<std::uint32_t>(
            std::numeric_limits<int>::max()))
    {
        throw std::invalid_argument(
            "Memory addresses exceed the legacy signed-int range");
    }
    const std::uint64_t memoryCells =
        static_cast<std::uint64_t>(memoryRows) * memoryColumns;
    if (faultCount > memoryCells * kSubarrayCount)
    {
        throw std::invalid_argument(
            "fault_count exceeds the four-subarray unique cell capacity");
    }
    if (modifiers.minimumRowReserve < 0 ||
        modifiers.minimumRowReserve > spareRows ||
        modifiers.minimumColumnReserve < 0 ||
        modifiers.minimumColumnReserve > spareColumns)
    {
        throw std::invalid_argument(
            "Minimum local reserve must be within the local spare capacity");
    }
    if (modifiers.maximumGroupBorrowedSpares < 0)
    {
        throw std::invalid_argument(
            "Maximum group borrowed spare count cannot be negative");
    }

    if (layout == GroupLayout::Grid2x2 &&
        (topology == SharingTopology::PairSharing ||
         topology == SharingTopology::NeighborSharing))
    {
        throw std::invalid_argument(
            "pair and neighbor topologies require layout=1x4");
    }
    if (layout == GroupLayout::Line1x4)
    {
        if (topology == SharingTopology::Directional ||
            topology == SharingTopology::PairwiseEdge)
        {
            throw std::invalid_argument(
                "directional and edge topologies are not supported for "
                "layout=1x4");
        }
        if (sharedColumns != 0)
        {
            throw std::invalid_argument(
                "layout=1x4 supports row-only sharing; shared_columns must "
                "be zero");
        }
        if (topology == SharingTopology::NeighborSharing &&
            sharedRows > std::numeric_limits<int>::max() / 2)
        {
            throw std::invalid_argument(
                "1x4 neighbor capacity exceeds the safe int range");
        }
        if (topology == SharingTopology::GlobalPool &&
            globalPool.has_value() &&
            (globalPool->localColumnsPerSubarray != spareColumns ||
             globalPool->globalColumns != 0))
        {
            throw std::invalid_argument(
                "layout=1x4 global sharing must leave all column spares "
                "locally owned");
        }
    }

    if (faultCountModel == FaultCountModel::UserDefined)
    {
        for (int count : userDefinedFaultCounts)
        {
            if (count < 0)
            {
                throw std::invalid_argument(
                    "User-defined fault counts cannot be negative");
            }
            if (static_cast<std::uint64_t>(count) > memoryCells)
            {
                throw std::invalid_argument(
                    "A user-defined fault count exceeds unique memory cells");
            }
        }
        const std::uint64_t userTotal = std::accumulate(
            userDefinedFaultCounts.begin(), userDefinedFaultCounts.end(),
            std::uint64_t{0});
        if (userTotal != faultCount)
        {
            throw std::invalid_argument(
                "User-defined A/B/C/D fault counts must sum to fault_count");
        }
    }

    if (topology == SharingTopology::GlobalPool)
    {
        if (!globalPool.has_value())
        {
            throw std::invalid_argument(
                "Global-pool topology requires a pool configuration");
        }
        const GlobalPoolConfiguration &pool = *globalPool;
        if (pool.localRowsPerSubarray < 0 ||
            pool.localColumnsPerSubarray < 0 ||
            pool.globalRows < 0 || pool.globalColumns < 0)
        {
            throw std::invalid_argument(
                "Global-pool capacities cannot be negative");
        }
        const std::uint64_t subarrayCount =
            static_cast<std::uint64_t>(numSubarrays);
        const std::uint64_t physicalRows =
            subarrayCount * static_cast<std::uint64_t>(spareRows);
        const std::uint64_t physicalColumns =
            subarrayCount * static_cast<std::uint64_t>(spareColumns);
        const std::uint64_t redistributedRows =
            subarrayCount *
                static_cast<std::uint64_t>(pool.localRowsPerSubarray) +
            static_cast<std::uint64_t>(pool.globalRows);
        const std::uint64_t redistributedColumns =
            subarrayCount *
                static_cast<std::uint64_t>(pool.localColumnsPerSubarray) +
            static_cast<std::uint64_t>(pool.globalColumns);
        if (redistributedRows != physicalRows ||
            redistributedColumns != physicalColumns)
        {
            throw std::invalid_argument(
                "Global-pool redistribution must conserve physical spares");
        }
    }

    const std::uint64_t physicalRows =
        static_cast<std::uint64_t>(numSubarrays) *
        static_cast<std::uint64_t>(spareRows);
    const std::uint64_t physicalColumns =
        static_cast<std::uint64_t>(numSubarrays) *
        static_cast<std::uint64_t>(spareColumns);
    if (physicalRows > std::numeric_limits<std::size_t>::max() ||
        physicalColumns > std::numeric_limits<std::size_t>::max())
    {
        throw std::invalid_argument(
            "Physical spare totals exceed the platform size range");
    }
}

const char *toString(FaultCountModel model) noexcept
{
    switch (model)
    {
        case FaultCountModel::FileProvided: return "file_provided";
        case FaultCountModel::Uniform: return "uniform";
        case FaultCountModel::MultinomialUniform:
            return "multinomial_uniform";
        case FaultCountModel::ModerateImbalance: return "moderate_imbalance";
        case FaultCountModel::StrongImbalance: return "strong_imbalance";
        case FaultCountModel::Hotspot: return "hotspot";
        case FaultCountModel::UserDefined: return "user_defined";
    }
    return "unknown";
}

const char *toString(FaultSpatialModel model) noexcept
{
    switch (model)
    {
        case FaultSpatialModel::FileProvided: return "file_provided";
        case FaultSpatialModel::Uniform: return "uniform";
        case FaultSpatialModel::Mixed: return "mixed";
        case FaultSpatialModel::Clustered: return "clustered";
    }
    return "unknown";
}

const char *toString(GroupLayout layout) noexcept
{
    switch (layout)
    {
        case GroupLayout::Grid2x2: return "2x2";
        case GroupLayout::Line1x4: return "1x4";
    }
    return "unknown";
}

const char *toString(SharingTopology topology) noexcept
{
    switch (topology)
    {
        case SharingTopology::NoSharing: return "no_sharing";
        case SharingTopology::Directional: return "directional";
        case SharingTopology::GlobalPool: return "global_pool";
        case SharingTopology::PairwiseEdge: return "pairwise_edge";
        case SharingTopology::PairSharing: return "pair";
        case SharingTopology::NeighborSharing: return "neighbor";
    }
    return "unknown";
}

const char *toString(FaultInformationStorage storage) noexcept
{
    switch (storage)
    {
        case FaultInformationStorage::CAM: return "cam";
        case FaultInformationStorage::SRAM: return "sram";
    }
    return "unknown";
}

const char *toString(SolutionTakePolicy policy) noexcept
{
    switch (policy)
    {
        case SolutionTakePolicy::Legacy: return "legacy";
        case SolutionTakePolicy::LocalFirst: return "local_first";
        case SolutionTakePolicy::Early: return "early";
        case SolutionTakePolicy::GroupCompressed: return "group_compressed_legacy";
        case SolutionTakePolicy::GroupNoScratchV2:
            return "normalized_early_deferred";
        case SolutionTakePolicy::GroupGreedyRtlCanonical:
            return "normalized_streaming_early";
        case SolutionTakePolicy::GroupGlobal: return "group_global";
        case SolutionTakePolicy::DirectionalV2GroupGlobal:
            return "historical_directional_v2_global";
        case SolutionTakePolicy::DirectionalV2GroupGlobalCanonical:
            return "normalized_global";
        case SolutionTakePolicy::DirectionalV2Early:
            return "normalized_local_first";
        case SolutionTakePolicy::PriorityBaselineRLRBB:
            return "priority_baseline_r_l_rb_b";
        case SolutionTakePolicy::PriorityAltRRLBB:
            return "priority_alt_r_rb_l_b";
        case SolutionTakePolicy::Hyp02StaticEarly:
            return "hyp02_static_early";
        case SolutionTakePolicy::Hyp02StaticGlobal:
            return "hyp02_static_global";
        case SolutionTakePolicy::Grid2x2RowStaticEarly:
            return "g2x2_r_static_early";
        case SolutionTakePolicy::Grid2x2RowStaticGlobal:
            return "g2x2_r_static_global";
        case SolutionTakePolicy::Line1x4RowStaticEarly:
            return "l1x4_r_static_early";
        case SolutionTakePolicy::Line1x4RowStaticGlobal:
            return "l1x4_r_static_global";
        case SolutionTakePolicy::OneByFourTwoPairwiseEarlyV1:
            return "one_by_four_two_pairwise_early_v1";
        case SolutionTakePolicy::OneByFourTwoPairwisePairGlobalV1:
            return "one_by_four_two_pairwise_pair_global_v1";
        case SolutionTakePolicy::OneByFourSingleHopEarlyV1:
            return "one_by_four_single_hop_early_v1";
        case SolutionTakePolicy::OneByFourSingleHopGlobalV1:
            return "one_by_four_single_hop_global_v1";
        case SolutionTakePolicy::OneByFourTwoPairwiseReleaseAwareEarlyV1:
            return "one_by_four_two_pairwise_release_aware_early_v1";
        case SolutionTakePolicy::OneByFourSingleHopReleaseAwareEarlyV1:
            return "one_by_four_single_hop_release_aware_early_v1";
    }
    return "unknown";
}

const char *toString(ConfigContractVersion version) noexcept
{
    switch (version)
    {
        case ConfigContractVersion::GenericRecamCandidateV1:
            return "generic_recam_candidate_v1";
        case ConfigContractVersion::FrozenDate2x2M1:
            return "frozen_date_2x2_m1";
        case ConfigContractVersion::Rs3Cs3M1: return "rs3cs3_m1";
        case ConfigContractVersion::HistoricalCppV2SlotMapV1:
            return "historical_cpp_v2_slot_map_v1";
    }
    return "unknown";
}

} // namespace dynamic_spare
