#!/usr/bin/env bash
# DATE2026 group-level figure entry point; reads derived analysis outputs only.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
analysis_root="$root/results/date2026/repair_rate/group/postprocess"
policy_set="sixcase_static"
n_list="2,3,4"
include_local=0

usage() {
    cat <<'USAGE'
Usage: scripts/plot_date2026_group_sweep.sh [options]
  --analysis-root PATH    Root written by analysis_date2026_group_sweep.sh
  --policy-set NAME       legacy or sixcase_static (default: sixcase_static)
  --n-list LIST           Comma-separated N values (default: 2,3,4)
  --include-local          Include LOCAL in all_repair_rate
USAGE
}

while (($#)); do
    case "$1" in
        --analysis-root|--output-root) analysis_root="$2"; shift 2 ;;
        --policy-set) policy_set="$2"; shift 2 ;;
        --n-list) n_list="$2"; shift 2 ;;
        --include-local) include_local=1; shift ;;
        --help|-h) usage; exit 0 ;;
        *) echo "unknown option: $1" >&2; usage >&2; exit 2 ;;
    esac
done
case "$policy_set" in legacy|sixcase_static) ;; *) echo "unknown policy set: $policy_set" >&2; exit 2 ;; esac

analysis_set_root="$analysis_root/$policy_set"
if [[ "$policy_set" == "sixcase_static" ]]; then
    IFS=',' read -r -a ns <<<"$n_list"
    for n in "${ns[@]}"; do
        output="$analysis_set_root/n$n"
        [[ -f "$output/data/repair_rate_summary.csv" ]] || { echo "missing analysis output for N=$n; run analysis_date2026_group_sweep.sh first" >&2; exit 2; }
        [[ -f "$output/data/imbalance_summary.csv" ]] || { echo "missing imbalance output for N=$n; run analysis_date2026_group_sweep.sh first" >&2; exit 2; }
        [[ -f "$output/data/matched_repair_rate_deltas.csv" ]] || { echo "missing matched-pair analysis output for N=$n; run analysis_date2026_group_sweep.sh first" >&2; exit 2; }
        [[ -f "$output/data/transition_boundary_summary.csv" ]] || { echo "missing F50 transition analysis output for N=$n; run analysis_date2026_group_sweep.sh first" >&2; exit 2; }
    done
    plot_args=(python3 "$root/scripts/plot/r3_group/plot_group_repair_rate.py" --analysis-root "$analysis_set_root" --policy-set "$policy_set" --n-list "$n_list")
    ((include_local)) && plot_args+=(--include-local)
    "${plot_args[@]}"
    python3 "$root/scripts/plot/r3_group/plot_repair_rate_gain.py" --analysis-root "$analysis_set_root" --policy-set "$policy_set" --n-list "$n_list"
    python3 "$root/scripts/plot/r3_group/plot_matched_repair_rate_pairs.py" --analysis-root "$analysis_set_root" --n-list "$n_list"
    python3 "$root/scripts/plot/r3_group/plot_transition_boundary.py" --analysis-root "$analysis_set_root" --n-list "$n_list"
    python3 "$root/scripts/plot/r3_group/plot_fault_imbalance.py" --analysis-root "$analysis_set_root" --policy-set "$policy_set" --n-list "$n_list"
    for n in "${ns[@]}"; do
        output="$analysis_set_root/n$n"
        python3 "$root/scripts/plot/r3_group/plot_policy_pairs.py" --analysis-root "$output" --policy-set "$policy_set"
        python3 "$root/scripts/plot/r3_group/plot_search_complexity.py" --analysis-root "$output" --policy-set "$policy_set"
    done
    echo "Six-case figure outputs: $analysis_set_root/figures/{repair_rate,repair_rate_gain,matched_repair_rate_delta,transition_boundary,fault_imbalance,fault_imbalance_gain}"
    exit 0
fi

IFS=',' read -r -a ns <<<"$n_list"
for n in "${ns[@]}"; do
    output="$analysis_set_root/n$n"
    [[ -f "$output/data/repair_rate_summary.csv" ]] || { echo "missing analysis output for N=$n; run analysis_date2026_group_sweep.sh first" >&2; exit 2; }
    python3 "$root/scripts/plot/r3_group/plot_group_repair_rate.py" --analysis-root "$output" --policy-set "$policy_set" --n "$n"
    python3 "$root/scripts/plot/r3_group/plot_policy_pairs.py" --analysis-root "$output" --policy-set "$policy_set"
    python3 "$root/scripts/plot/r3_group/plot_repair_rate_gain.py" --analysis-root "$output" --policy-set "$policy_set"
    python3 "$root/scripts/plot/r3_group/plot_fault_imbalance.py" --analysis-root "$output" --policy-set "$policy_set"
    python3 "$root/scripts/plot/r3_group/plot_search_complexity.py" --analysis-root "$output" --policy-set "$policy_set"
done
