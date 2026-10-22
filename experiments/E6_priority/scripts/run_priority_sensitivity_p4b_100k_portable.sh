#!/usr/bin/env bash
# RECONSTRUCTED_PORTABLE_RUNNER
# Historical source snapshot: 116fd0f57074491f6371f2e70a0565cd1594050e
# Historical runner is preserved separately under scripts/historical/.
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "$BASH_SOURCE")" && pwd -P)"
study_root="$(cd -- "$script_dir/.." && pwd -P)"
expected_source_commit="116fd0f57074491f6371f2e70a0565cd1594050e"
source_commit="$(tr -d '\n' < "$study_root/provenance/SOURCE_COMMIT.txt")"
if [[ "$source_commit" != "$expected_source_commit" ]]; then
    echo "ERROR: unexpected staged E6 source commit: $source_commit" >&2
    exit 2
fi
if [[ -z "${DATE2026_HANDOFF_RUNS:-}" ]]; then
    echo "ERROR: DATE2026_HANDOFF_RUNS is required" >&2
    exit 2
fi

runtime_root="$DATE2026_HANDOFF_RUNS/G5/priority_sensitivity"
build_dir="$runtime_root/build"
output_root="$runtime_root/formal_100k"
seed=20261003
groups=100000
max_group_borrows=3

if (( $# == 1 )) && [[ "$1" == "--dry-run" ]]; then
    for fault_group in 12 16 20; do
        printf '%q ' "$build_dir/bin/PriorityStreamingRunner" --seed "$seed" --groups "$groups" --f-group "$fault_group" --checkpoint-every 5000 --output "$output_root/F$fault_group"
        printf '\n'
    done
    exit 0
fi
[[ $# -eq 0 ]] || { echo "usage: $0 [--dry-run]" >&2; exit 2; }
[[ ! -e "$output_root" ]] || { echo "ERROR: refusing existing output root $output_root" >&2; exit 2; }
[[ "$max_group_borrows" == 3 ]] || { echo "ERROR: frozen max-group-borrows guard failed" >&2; exit 2; }

mkdir -p "$output_root"
exec > >(tee "$output_root/p4b_run.log") 2>&1
make -C "$study_root" BUILD_DIR="$build_dir" priority_streaming_b
runner="$build_dir/bin/PriorityStreamingRunner"
runner_sha="$(sha256sum "$runner" | awk '{print $1}')"
{
    echo "PORTABLE_RUNNER=RECONSTRUCTED_PORTABLE_RUNNER"
    echo "SOURCE_COMMIT=$expected_source_commit"
    echo "HISTORICAL_EXECUTION_HEAD=4ff99047712246936571153e5403826f5c008f77"
    echo "RUNNER=$runner"
    echo "RUNNER_SHA256=$runner_sha"
    echo "SEED=$seed"
    echo "POINTS=F12,F16,F20"
    echo "GROUPS_PER_POINT=$groups"
    echo "RS=2"
    echo "CS=2"
    echo "SHARE_M=1"
    echo "MAXIMUM_GROUP_BORROWED_SPARES=$max_group_borrows"
    echo "BASELINE_PRIORITY=R,L,RB,B"
    echo "ALTERNATIVE_PRIORITY=R,RB,L,B"
    echo "PRIORITY_EXPOSED_FORMAL_STATUS=NOT_USED_FOR_FORMAL_INFERENCE"
} > "$output_root/run_manifest.txt"

for fault_group in 12 16 20; do
    point_dir="$output_root/F$fault_group"
    started="$(date -Iseconds)"
    started_epoch="$(date +%s)"
    echo "[F$fault_group] starting groups=$groups seed=$seed RS=2 CS=2 share_m=1 max_group_borrows=$max_group_borrows"
    "$runner" --seed "$seed" --groups "$groups" --f-group "$fault_group" --checkpoint-every 5000 --output "$point_dir"
    grep -qx 'STATUS=COMPLETE' "$point_dir/completion.status"
    grep -qx "CASES_COMPLETED=$groups" "$point_dir/completion.status"
    [[ -s "$point_dir/summary.csv" ]]
    ended="$(date -Iseconds)"
    elapsed="$(( $(date +%s) - started_epoch ))"
    throughput="$(awk -v groups="$groups" -v elapsed="$elapsed" 'BEGIN { if (elapsed > 0) printf "%.6f", groups / elapsed; else print "N/A" }')"
    {
        echo "START_TIMESTAMP=$started"
        echo "END_TIMESTAMP=$ended"
        echo "ELAPSED_SECONDS=$elapsed"
        echo "GROUPS_PER_SECOND=$throughput"
    } >> "$point_dir/run_manifest.txt"
    echo "[F$fault_group] complete"
done

printf 'STATUS=COMPLETE\nPOINTS=F12,F16,F20\n' > "$output_root/completion.status"
