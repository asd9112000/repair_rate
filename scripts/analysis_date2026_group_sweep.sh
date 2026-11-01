#!/usr/bin/env bash
# DATE2026 group-level derived-data entry point; reads frozen sweep sidecars.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
input_root="$root/tmp/date2026/6case_1k"
output_root="$root/results/date2026/repair_rate/group/postprocess"
policy_set="sixcase_static"
n_list="2,3,4"

usage() {
    cat <<'USAGE'
Usage: scripts/analysis_date2026_group_sweep.sh [options]
  --input-root PATH       Root containing n2/, n3/, and n4/ raw sweep results
  --output-root PATH      Separate derived-data root (never writes raw sidecars)
  --policy-set NAME       legacy or sixcase_static (default: sixcase_static)
  --n-list LIST           Comma-separated N values (default: 2,3,4)
USAGE
}

while (($#)); do
    case "$1" in
        --input-root) input_root="$2"; shift 2 ;;
        --output-root) output_root="$2"; shift 2 ;;
        --policy-set) policy_set="$2"; shift 2 ;;
        --n-list) n_list="$2"; shift 2 ;;
        --help|-h) usage; exit 0 ;;
        *) echo "unknown option: $1" >&2; usage >&2; exit 2 ;;
    esac
done
case "$policy_set" in legacy|sixcase_static) ;; *) echo "unknown policy set: $policy_set" >&2; exit 2 ;; esac

IFS=',' read -r -a ns <<<"$n_list"
for n in "${ns[@]}"; do
    [[ "$n" =~ ^[0-9]+$ ]] || { echo "invalid N: $n" >&2; exit 2; }
    input="$input_root/n$n"
    output="$output_root/$policy_set/n$n"
    [[ -d "$input" ]] || { echo "missing input root: $input" >&2; exit 2; }
    for analyzer in analyze_group_repair_rate analyze_policy_pairs analyze_fault_imbalance analyze_search_complexity; do
        python3 "$root/scripts/analysis/r3_group/$analyzer.py" --input-root "$input" --output-root "$output" --policy-set "$policy_set"
    done
    if [[ "$policy_set" == "sixcase_static" ]]; then
        python3 "$root/scripts/analysis/r3_group/analyze_matched_repair_rate_pairs.py" --analysis-root "$output"
        python3 "$root/scripts/analysis/r3_group/analyze_transition_boundary.py" --analysis-root "$output"
    fi
    echo "N=$n analysis output: $output"
done
