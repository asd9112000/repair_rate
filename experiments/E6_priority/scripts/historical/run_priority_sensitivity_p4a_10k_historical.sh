#!/usr/bin/env bash
set -euo pipefail

study_root="/home/asd9112000/repair_rate_date2026_priority"
expected_branch="experiment/date2026-priority-sensitivity"
expected_head="4ff99047712246936571153e5403826f5c008f77"
output_root="$study_root/results/date2026/priority_sensitivity/formal_pilot_10k"
seed=20261002
groups=10000
max_group_borrows=3
points=(8 12 16 20)

if [[ "$(pwd -P)" != "$study_root" ]]; then
    echo "ERROR: run from $study_root" >&2
    exit 2
fi
if [[ "$(git branch --show-current)" != "$expected_branch" ]]; then
    echo "ERROR: expected branch $expected_branch" >&2
    exit 2
fi
if [[ "$(git rev-parse HEAD)" != "$expected_head" ]]; then
    echo "ERROR: expected HEAD $expected_head" >&2
    exit 2
fi
if [[ -e "$output_root" ]]; then
    echo "ERROR: refusing to overwrite existing $output_root" >&2
    exit 2
fi
if [[ "$max_group_borrows" != 3 ]]; then
    echo "ERROR: frozen max-group-borrows guard failed" >&2
    exit 2
fi

mkdir -p "$output_root"
exec > >(tee "$output_root/p4a_run.log") 2>&1

make priority_streaming_b
runner="$study_root/build/bin/PriorityStreamingRunner"
runner_sha="$(sha256sum "$runner" | awk '{print $1}')"
{
    echo "HEAD=$expected_head"
    echo "BRANCH=$expected_branch"
    echo "RUNNER=$runner"
    echo "RUNNER_SHA256=$runner_sha"
    echo "SEED=$seed"
    echo "GROUPS=$groups"
    echo "RS=2"
    echo "CS=2"
    echo "SHARE_M=1"
    echo "MAXIMUM_GROUP_BORROWED_SPARES=$max_group_borrows"
    echo "BASELINE_PRIORITY=R,L,RB,B"
    echo "ALTERNATIVE_PRIORITY=R,RB,L,B"
    echo "PRIORITY_EXPOSED=DIAGNOSTIC_ONLY_LEGACY_DEFINITION_NOT_USED_FOR_FORMAL_INFERENCE"
} > "$output_root/run_manifest.txt"

for fault_group in "${points[@]}"; do
    point_dir="$output_root/F${fault_group}"
    point_started_at="$(date -Iseconds)"
    point_started_epoch="$(date +%s)"
    echo "[F${fault_group}] starting groups=$groups seed=$seed RS=2 CS=2 share_m=1 max_group_borrows=$max_group_borrows"
    "$runner" --seed "$seed" --groups "$groups" --f-group "$fault_group" \
        --checkpoint-every 1000 --output "$point_dir"
    grep -qx 'STATUS=COMPLETE' "$point_dir/completion.status"
    grep -qx "CASES_COMPLETED=$groups" "$point_dir/completion.status"
    [[ -s "$point_dir/summary.csv" ]]
    point_ended_at="$(date -Iseconds)"
    point_elapsed_seconds="$(( $(date +%s) - point_started_epoch ))"
    point_groups_per_second="$(awk -v groups="$groups" -v elapsed="$point_elapsed_seconds" 'BEGIN { if (elapsed > 0) printf "%.6f", groups / elapsed; else print "N/A" }')"
    {
        echo "HEAD=$expected_head"
        echo "BRANCH=$expected_branch"
        echo "RUNNER=$runner"
        echo "RUNNER_SHA256=$runner_sha"
        echo "RS=2"
        echo "CS=2"
        echo "SHARE_M=1"
        echo "MAXIMUM_GROUP_BORROWED_SPARES=$max_group_borrows"
        echo "PRIORITY_EXPOSED=DIAGNOSTIC_ONLY_LEGACY_DEFINITION_NOT_USED_FOR_FORMAL_INFERENCE"
        echo "START_TIMESTAMP=$point_started_at"
        echo "END_TIMESTAMP=$point_ended_at"
        echo "ELAPSED_SECONDS=$point_elapsed_seconds"
        echo "GROUPS_PER_SECOND=$point_groups_per_second"
    } >> "$point_dir/run_manifest.txt"
    echo "[F${fault_group}] complete"
done

printf 'STATUS=COMPLETE\nPOINTS=F8,F12,F16,F20\n' > "$output_root/completion.status"
