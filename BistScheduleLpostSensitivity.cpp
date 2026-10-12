#include "DssBistFaultTimeline.hpp"
#include "DynamicFaultGenerator.hpp"

#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <filesystem>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <map>
#include <numeric>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>

namespace
{

constexpr std::uint64_t kDateSeed = 20260914ULL;
constexpr std::size_t kFaultsPerGroup = 28;
constexpr std::size_t kFaultsPerSa = 7;
constexpr std::uint64_t kGroupPolicyCycles = 5;
constexpr std::uint64_t kEarlyPolicyUpperBoundCycles = 4;
constexpr std::array<std::uint64_t, 5> kUpdateDelays{{0, 1, 2, 4, 8}};
constexpr const char *kScenarioId = "DATE2026_BIST_SCHEDULE_LPOST_SENSITIVITY";

struct RawRecord
{
    std::size_t caseId = 0;
    std::uint64_t lastFault = 0;
    std::uint64_t bistEnd = 0;
    std::uint64_t gFault = 0;
    char lastFaultSa = 'N';
    std::size_t acceptedFaultCount = 0;
    std::array<std::uint64_t, kUpdateDelays.size()> early{};
    std::array<std::uint64_t, kUpdateDelays.size()> group{};
};

struct Statistics
{
    std::uint64_t minimum = 0;
    std::uint64_t median = 0;
    std::uint64_t p5 = 0;
    std::uint64_t p95 = 0;
    std::uint64_t p99 = 0;
    std::uint64_t maximum = 0;
    std::uint64_t sum = 0;
    std::size_t zeroCount = 0;
    std::size_t count = 0;

    double mean() const
    {
        return static_cast<double>(sum) / static_cast<double>(count);
    }

    double zeroFraction() const
    {
        return static_cast<double>(zeroCount) / static_cast<double>(count);
    }
};

struct Summary
{
    Statistics gFault;
    std::array<Statistics, kUpdateDelays.size()> early{};
    std::array<Statistics, kUpdateDelays.size()> group{};
    std::array<std::size_t, 5> lastSaCounts{};
    std::size_t gFaultLt4 = 0;
    std::size_t gFaultLt5 = 0;
    std::size_t gFaultLt8 = 0;
};

struct Histogram
{
    std::array<std::array<std::size_t, 6>, kUpdateDelays.size()> early{};
    std::array<std::array<std::size_t, 7>, kUpdateDelays.size()> group{};
};

void require(bool condition, const std::string &message)
{
    if (!condition)
    {
        throw std::runtime_error(message);
    }
}

dynamic_spare::SimulationConfig frozenT1Config()
{
    dynamic_spare::SimulationConfig config;
    config.spareRows = 2;
    config.spareColumns = 2;
    config.sharedRows = 1;
    config.sharedColumns = 1;
    config.dataWidthBits = 256;
    config.rowAddressWidthBits = 9;
    config.columnAddressWidthBits = 13;
    config.faultCount = kFaultsPerGroup;
    config.randomSeed = kDateSeed;
    config.memoryRows = 512;
    config.memoryColumns = 8192;
    config.faultCountModel = dynamic_spare::FaultCountModel::Uniform;
    config.faultSpatialModel = dynamic_spare::FaultSpatialModel::Mixed;
    config.layout = dynamic_spare::GroupLayout::Grid2x2;
    config.topology = dynamic_spare::SharingTopology::Directional;
    config.modifiers.maximumGroupBorrowedSpares = 1;
    return config;
}

std::uint64_t percentile(const std::vector<std::uint64_t> &values, unsigned percent)
{
    require(!values.empty() && percent <= 100, "invalid percentile request");
    const std::size_t index = percent == 0 ? 0 :
        ((static_cast<std::size_t>(percent) * values.size() + 99) / 100) - 1;
    return values[std::min(index, values.size() - 1)];
}

Statistics statistics(std::vector<std::uint64_t> values)
{
    require(!values.empty(), "cannot summarize an empty corpus");
    std::sort(values.begin(), values.end());
    Statistics output;
    output.minimum = values.front();
    output.median = percentile(values, 50);
    output.p5 = percentile(values, 5);
    output.p95 = percentile(values, 95);
    output.p99 = percentile(values, 99);
    output.maximum = values.back();
    output.sum = std::accumulate(values.begin(), values.end(), std::uint64_t{0});
    output.zeroCount = static_cast<std::size_t>(
        std::count(values.begin(), values.end(), std::uint64_t{0}));
    output.count = values.size();
    return output;
}

std::uint64_t lpost(std::uint64_t delay, std::uint64_t policy, std::uint64_t gFault)
{
    const std::uint64_t required = delay + policy;
    return required > gFault ? required - gFault : 0;
}

RawRecord evaluateCase(std::size_t caseId, const dynamic_spare::FaultGroup &faults,
                       const dynamic_spare::SerialBistSchedule &schedule)
{
    const dynamic_spare::DssBistFaultTimeline timeline =
        dynamic_spare::materializeDssBistFaultTimeline(faults, schedule);
    require(timeline.group.testDoneCycle == schedule.completionCycle(),
            "T_BIST_end disagrees with the serial schedule");
    require(timeline.group.hasAcceptedFault && timeline.group.lastFaultAcceptCycle,
            "frozen positive-fault corpus produced no accepted fault");

    RawRecord record;
    record.caseId = caseId;
    record.lastFault = *timeline.group.lastFaultAcceptCycle;
    record.bistEnd = timeline.group.testDoneCycle;
    require(record.lastFault <= record.bistEnd, "G_fault would be negative");
    record.gFault = record.bistEnd - record.lastFault;
    record.acceptedFaultCount = timeline.acceptedFaults.size();
    require(record.acceptedFaultCount == kFaultsPerGroup,
            "accepted-fault count differs from frozen T1 workload");

    for (const dynamic_spare::AcceptedFaultEvent &event : timeline.acceptedFaults)
    {
        if (event.acceptCycle == record.lastFault)
        {
            record.lastFaultSa = static_cast<char>('A' + event.subarrayId);
        }
    }
    require(record.lastFaultSa >= 'A' && record.lastFaultSa <= 'D',
            "last accepted fault lacks an SA");
    for (std::size_t index = 0; index < kUpdateDelays.size(); ++index)
    {
        record.early[index] = lpost(
            kUpdateDelays[index], kEarlyPolicyUpperBoundCycles, record.gFault);
        record.group[index] = lpost(
            kUpdateDelays[index], kGroupPolicyCycles, record.gFault);
    }
    return record;
}

std::vector<std::string> splitCsv(const std::string &line)
{
    std::vector<std::string> fields;
    std::stringstream stream(line);
    std::string field;
    while (std::getline(stream, field, ','))
    {
        fields.push_back(field);
    }
    return fields;
}

std::string rawHeader()
{
    return "case_id,seed,T_last_fault,T_BIST_end,G_fault,last_fault_sa,"
           "accepted_fault_count,EARLY_Lpost_D0,EARLY_Lpost_D1,EARLY_Lpost_D2,"
           "EARLY_Lpost_D4,EARLY_Lpost_D8,GROUP_Lpost_D0,GROUP_Lpost_D1,"
           "GROUP_Lpost_D2,GROUP_Lpost_D4,GROUP_Lpost_D8";
}

void writeRaw(const std::filesystem::path &path, const std::vector<RawRecord> &records)
{
    std::ofstream output(path);
    require(output.good(), "cannot create raw schedule CSV");
    output << rawHeader() << '\n';
    for (const RawRecord &record : records)
    {
        output << record.caseId << ',' << kDateSeed << ',' << record.lastFault << ','
               << record.bistEnd << ',' << record.gFault << ',' << record.lastFaultSa
               << ',' << record.acceptedFaultCount;
        for (const std::uint64_t value : record.early) output << ',' << value;
        for (const std::uint64_t value : record.group) output << ',' << value;
        output << '\n';
    }
}

std::vector<RawRecord> readRawAndValidate(const std::filesystem::path &path)
{
    std::ifstream input(path);
    require(input.good(), "cannot reopen raw schedule CSV for recomputation");
    std::string line;
    require(static_cast<bool>(std::getline(input, line)) && line == rawHeader(),
            "raw CSV header differs from the schedule-model contract");
    std::vector<RawRecord> records;
    while (std::getline(input, line))
    {
        if (line.empty()) continue;
        const std::vector<std::string> fields = splitCsv(line);
        require(fields.size() == 17, "raw CSV field count is invalid");
        RawRecord record;
        record.caseId = static_cast<std::size_t>(std::stoull(fields[0]));
        require(std::stoull(fields[1]) == kDateSeed, "raw CSV seed differs from T1");
        record.lastFault = std::stoull(fields[2]);
        record.bistEnd = std::stoull(fields[3]);
        record.gFault = std::stoull(fields[4]);
        require(fields[5].size() == 1, "raw CSV final-SA field is malformed");
        record.lastFaultSa = fields[5][0];
        record.acceptedFaultCount = static_cast<std::size_t>(std::stoull(fields[6]));
        require(record.bistEnd >= record.lastFault &&
                    record.gFault == record.bistEnd - record.lastFault,
                "raw CSV G_fault identity failed");
        require(record.bistEnd == 65536 && record.acceptedFaultCount == kFaultsPerGroup,
                "raw CSV no longer matches frozen T1 workload");
        require(record.lastFaultSa >= 'A' && record.lastFaultSa <= 'D',
                "raw CSV last fault SA is invalid");
        for (std::size_t index = 0; index < kUpdateDelays.size(); ++index)
        {
            record.early[index] = std::stoull(fields[7 + index]);
            record.group[index] = std::stoull(fields[12 + index]);
            require(record.early[index] == lpost(kUpdateDelays[index],
                                                  kEarlyPolicyUpperBoundCycles,
                                                  record.gFault),
                    "raw CSV EARLY formula identity failed");
            require(record.group[index] == lpost(kUpdateDelays[index],
                                                  kGroupPolicyCycles,
                                                  record.gFault),
                    "raw CSV GROUP formula identity failed");
        }
        records.push_back(record);
    }
    require(!records.empty(), "raw CSV has no records");
    return records;
}

Summary summarize(const std::vector<RawRecord> &records)
{
    std::vector<std::uint64_t> gFault;
    std::array<std::vector<std::uint64_t>, kUpdateDelays.size()> early;
    std::array<std::vector<std::uint64_t>, kUpdateDelays.size()> group;
    for (const RawRecord &record : records)
    {
        gFault.push_back(record.gFault);
        for (std::size_t index = 0; index < kUpdateDelays.size(); ++index)
        {
            early[index].push_back(record.early[index]);
            group[index].push_back(record.group[index]);
        }
    }

    Summary summary;
    for (const RawRecord &record : records)
    {
        if (record.gFault < 4) ++summary.gFaultLt4;
        if (record.gFault < 5) ++summary.gFaultLt5;
        if (record.gFault < 8) ++summary.gFaultLt8;
        const std::size_t sa = static_cast<std::size_t>(record.lastFaultSa - 'A');
        ++summary.lastSaCounts[sa];
    }
    summary.gFault = statistics(std::move(gFault));
    for (std::size_t index = 0; index < kUpdateDelays.size(); ++index)
    {
        summary.early[index] = statistics(std::move(early[index]));
        summary.group[index] = statistics(std::move(group[index]));
    }
    return summary;
}

bool equalStatistics(const Statistics &left, const Statistics &right)
{
    return left.minimum == right.minimum && left.median == right.median &&
           left.p5 == right.p5 && left.p95 == right.p95 && left.p99 == right.p99 &&
           left.maximum == right.maximum && left.sum == right.sum &&
           left.zeroCount == right.zeroCount && left.count == right.count;
}

bool equalSummary(const Summary &left, const Summary &right)
{
    if (!equalStatistics(left.gFault, right.gFault) ||
        left.lastSaCounts != right.lastSaCounts || left.gFaultLt4 != right.gFaultLt4 ||
        left.gFaultLt5 != right.gFaultLt5 || left.gFaultLt8 != right.gFaultLt8)
    {
        return false;
    }
    for (std::size_t index = 0; index < kUpdateDelays.size(); ++index)
    {
        if (!equalStatistics(left.early[index], right.early[index]) ||
            !equalStatistics(left.group[index], right.group[index])) return false;
    }
    return true;
}

Histogram histogram(const std::vector<RawRecord> &records)
{
    Histogram output;
    for (const RawRecord &record : records)
    {
        for (std::size_t index = 0; index < kUpdateDelays.size(); ++index)
        {
            ++output.early[index][record.early[index] <= 4 ? record.early[index] : 5];
            ++output.group[index][record.group[index] <= 5 ? record.group[index] : 6];
        }
    }
    return output;
}

void writeGfaultSummary(const std::filesystem::path &path, const Summary &summary)
{
    const Statistics &stats = summary.gFault;
    std::ofstream output(path);
    require(output.good(), "cannot create G_fault summary");
    output << "corpus,min,mean,median,p5,p95,p99,max,eq0_count,eq0_fraction,"
              "lt4_count,lt4_fraction,lt5_count,lt5_fraction,lt8_count,lt8_fraction,"
              "ge4_count,ge4_fraction,ge5_count,ge5_fraction,ge8_count,ge8_fraction\n";
    const auto fraction = [&stats](std::size_t count) {
        return static_cast<double>(count) / static_cast<double>(stats.count);
    };
    const std::size_t ge4 = stats.count - summary.gFaultLt4;
    const std::size_t ge5 = stats.count - summary.gFaultLt5;
    const std::size_t ge8 = stats.count - summary.gFaultLt8;
    output << stats.count << ',' << stats.minimum << ',' << std::fixed << std::setprecision(9)
           << stats.mean() << ',' << stats.median << ',' << stats.p5 << ',' << stats.p95
           << ',' << stats.p99 << ',' << stats.maximum << ',' << stats.zeroCount << ','
           << stats.zeroFraction() << ',' << summary.gFaultLt4 << ',' << fraction(summary.gFaultLt4)
           << ',' << summary.gFaultLt5 << ',' << fraction(summary.gFaultLt5) << ','
           << summary.gFaultLt8 << ',' << fraction(summary.gFaultLt8) << ',' << ge4 << ','
           << fraction(ge4) << ',' << ge5 << ',' << fraction(ge5) << ',' << ge8 << ','
           << fraction(ge8) << '\n';
}

void writeLpostSummary(const std::filesystem::path &path, const Summary &summary)
{
    std::ofstream output(path);
    require(output.good(), "cannot create Lpost sensitivity summary");
    output << "d_update,policy,result_type,min,mean,median,p95,p99,max,zero_count,"
              "zero_fraction,exposed_count,exposed_fraction\n";
    for (std::size_t index = 0; index < kUpdateDelays.size(); ++index)
    {
        for (const auto &entry : std::array<std::pair<const char *, const Statistics *>, 2>{{
                 {"EARLY_CONSERVATIVE_UPPER_BOUND", &summary.early[index]},
                 {"GROUP_FIXED_POLICY_PLUS_MODELED_D_UPDATE", &summary.group[index]}}})
        {
            const Statistics &stats = *entry.second;
            const std::size_t exposed = stats.count - stats.zeroCount;
            output << kUpdateDelays[index] << ','
                   << (entry.second == &summary.early[index] ? kEarlyPolicyUpperBoundCycles : kGroupPolicyCycles)
                   << ',' << entry.first << ',' << stats.minimum << ',' << std::fixed
                   << std::setprecision(9) << stats.mean() << ',' << stats.median << ','
                   << stats.p95 << ',' << stats.p99 << ',' << stats.maximum << ','
                   << stats.zeroCount << ',' << stats.zeroFraction() << ',' << exposed << ','
                   << static_cast<double>(exposed) / static_cast<double>(stats.count) << '\n';
        }
    }
}

void writeHistogram(const std::filesystem::path &path, const Histogram &histogram,
                    std::size_t recordCount)
{
    std::ofstream output(path);
    require(output.good(), "cannot create Lpost histogram");
    output << "d_update,policy,bin_label,count,fraction\n";
    for (std::size_t index = 0; index < kUpdateDelays.size(); ++index)
    {
        for (std::size_t bin = 0; bin < histogram.early[index].size(); ++bin)
        {
            output << kUpdateDelays[index] << ",EARLY_CONSERVATIVE_UPPER_BOUND,"
                   << (bin < 5 ? std::to_string(bin) : "5+") << ',' << histogram.early[index][bin] << ','
                   << std::fixed << std::setprecision(9)
                   << static_cast<double>(histogram.early[index][bin]) /
                       static_cast<double>(recordCount) << '\n';
        }
        for (std::size_t bin = 0; bin < histogram.group[index].size(); ++bin)
        {
            output << kUpdateDelays[index] << ",GROUP_FIXED_POLICY_PLUS_MODELED_D_UPDATE,"
                   << (bin < 6 ? std::to_string(bin) : "6+") << ',' << histogram.group[index][bin] << ','
                   << std::fixed << std::setprecision(9)
                   << static_cast<double>(histogram.group[index][bin]) /
                       static_cast<double>(recordCount) << '\n';
        }
    }
}

void writeSaSummary(const std::filesystem::path &path, const Summary &summary)
{
    std::ofstream output(path);
    require(output.good(), "cannot create final-fault SA summary");
    output << "last_fault_sa,count,fraction\n";
    for (std::size_t index = 0; index < summary.lastSaCounts.size(); ++index)
    {
        const std::string label = index < 4 ? std::string(1, static_cast<char>('A' + index))
                                             : "NO_ACCEPTED_FAULT";
        output << label << ',' << summary.lastSaCounts[index] << ',' << std::fixed
               << std::setprecision(9) << static_cast<double>(summary.lastSaCounts[index]) /
                   static_cast<double>(summary.gFault.count) << '\n';
    }
}

void writeRecomputeStatus(const std::filesystem::path &path, bool pass, std::size_t cases)
{
    std::ofstream output(path);
    require(output.good(), "cannot create recomputation status");
    output << "SUMMARY_RECOMPUTE_MATCH=" << (pass ? "PASS" : "FAIL") << '\n'
           << "raw_case_count=" << cases << '\n'
           << "checks=G_fault_distribution;last_SA_counts;EARLY_and_GROUP_statistics;"
              "zero_counts;histogram_counts\n";
}

void writeOutputs(const std::filesystem::path &root, const std::string &stage,
                  const std::vector<RawRecord> &records, const Summary &summary)
{
    const bool formal = stage == "formal";
    const std::string prefix = formal ? "" : "SMOKE_";
    const std::filesystem::path rawPath = root / "raw" /
        (formal ? "BIST_SCHEDULE_BASE_100K.csv" : "BIST_SCHEDULE_BASE_100.csv");
    writeRaw(rawPath, records);
    writeGfaultSummary(root / "summary" / (prefix + "G_FAULT_SUMMARY.csv"), summary);
    writeLpostSummary(root / "summary" / (prefix + "LPOST_SENSITIVITY_SUMMARY.csv"), summary);
    const Histogram directHistogram = histogram(records);
    writeHistogram(root / "summary" / (prefix + "LPOST_HISTOGRAM.csv"), directHistogram,
                   records.size());
    writeSaSummary(root / "summary" / (prefix + "FINAL_FAULT_SA_SUMMARY.csv"), summary);

    const std::vector<RawRecord> rawRecords = readRawAndValidate(rawPath);
    const Summary recomputed = summarize(rawRecords);
    const bool pass = equalSummary(summary, recomputed) &&
        histogram(rawRecords).early == directHistogram.early &&
        histogram(rawRecords).group == directHistogram.group;
    writeRecomputeStatus(root / "summary" / (prefix + "SUMMARY_RECOMPUTE_CHECK.txt"),
                         pass, records.size());
    require(pass, "summary recomputation from raw CSV failed");
}

void usage()
{
    std::cerr << "usage: BistScheduleLpostSensitivity <output_root> <smoke|formal> <groups>\n";
}

} // namespace

int main(int argc, char *argv[])
{
    try
    {
        if (argc != 4)
        {
            usage();
            return 1;
        }
        const std::filesystem::path root(argv[1]);
        const std::string stage(argv[2]);
        const std::size_t groupCount = static_cast<std::size_t>(std::stoull(argv[3]));
        require((stage == "smoke" || stage == "formal") && groupCount > 0,
                "stage must be smoke/formal and corpus must be positive");
        if (stage == "smoke") require(groupCount == 100, "smoke corpus must be 100");
        if (stage == "formal") require(groupCount == 100000, "formal corpus must be 100000");

        std::filesystem::create_directories(root / "raw");
        std::filesystem::create_directories(root / "summary");
        const dynamic_spare::SimulationConfig config = frozenT1Config();
        const dynamic_spare::SerialBistSchedule schedule;
        require(schedule.geometry.rows == config.memoryRows &&
                    schedule.geometry.cellColumns == config.memoryColumns &&
                    schedule.geometry.wordBits == config.dataWidthBits &&
                    schedule.cyclesPerWord == 1 && schedule.completionCycle() == 65536,
                "frozen T1 schedule/configuration contract mismatch");

        dynamic_spare::DynamicFaultGenerator generator(config);
        std::vector<RawRecord> records;
        records.reserve(groupCount);
        for (std::size_t caseId = 0; caseId < groupCount; ++caseId)
        {
            records.push_back(evaluateCase(caseId, generator.generate(caseId), schedule));
        }
        const Summary summary = summarize(records);
        writeOutputs(root, stage, records, summary);
        std::cout << "BIST_SCHEDULE_LPOST stage=" << stage << " scenario=" << kScenarioId
                  << " cases=" << records.size() << " seed=" << kDateSeed
                  << " T_BIST_end=" << schedule.completionCycle()
                  << " summary_recompute=PASS\n";
        return 0;
    }
    catch (const std::exception &error)
    {
        std::cerr << "BIST_SCHEDULE_LPOST FAIL: " << error.what() << '\n';
        return 1;
    }
}
