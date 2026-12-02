#!/usr/bin/env bash
# Backward-compatible DATE2026 group analysis-and-plot dispatcher.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
input_root="$root/tmp/date2026/6case_1k"
output_root="$root/results/date2026/repair_rate/group/postprocess"
policy_set="sixcase_static"
n_list="2,3,4"
mode="all"
include_local=0

usage() {
    cat <<'USAGE'
Usage: scripts/run_date2026_group_postprocess.sh [options]
  --input-root PATH       Root containing n2/, n3/, and n4/ raw sweep results
  --output-root PATH      Separate derived-data root (never writes raw sidecars)
  --policy-set NAME       legacy or sixcase_static (default: sixcase_static)
  --n-list LIST           Comma-separated N values (default: 2,3,4)
  --include-local          Include LOCAL on the six-case repair-rate figure
  --analysis-only | --plot-only | --all

For separate stages, use analysis_date2026_group_sweep.sh and
plot_date2026_group_sweep.sh directly.
USAGE
}

while (($#)); do
    case "$1" in
        --input-root) input_root="$2"; shift 2 ;;
        --output-root) output_root="$2"; shift 2 ;;
        --policy-set) policy_set="$2"; shift 2 ;;
        --n-list) n_list="$2"; shift 2 ;;
        --include-local) include_local=1; shift ;;
        --analysis-only) mode="analysis"; shift ;;
        --plot-only) mode="plot"; shift ;;
        --all) mode="all"; shift ;;
        --help|-h) usage; exit 0 ;;
        *) echo "unknown option: $1" >&2; usage >&2; exit 2 ;;
    esac
done

if [[ "$mode" == "all" || "$mode" == "analysis" ]]; then
    "$root/scripts/analysis_date2026_group_sweep.sh" --input-root "$input_root" --output-root "$output_root" --policy-set "$policy_set" --n-list "$n_list"
fi
if [[ "$mode" == "all" || "$mode" == "plot" ]]; then
    plot_args=(--analysis-root "$output_root" --policy-set "$policy_set" --n-list "$n_list")
    ((include_local)) && plot_args+=(--include-local)
    "$root/scripts/plot_date2026_group_sweep.sh" "${plot_args[@]}"
fi
