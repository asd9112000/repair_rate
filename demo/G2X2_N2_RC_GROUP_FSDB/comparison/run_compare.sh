#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
repo=$(git rev-parse --show-toplevel)
src="$repo/dss_final/G2X2_N2_RC_GROUP_reg/src"
copy="$repo/demo/G2X2_N2_RC_GROUP_FSDB/dss_group_pivot_address_regs_vcs_copy.sv"
common=("$src/dss_v2_params_pkg.sv" "$src/dss_v2_types_pkg.sv" "$src/dss_v2_group_candidate_store.sv" "$src/dss_v2_group_slot_decode.sv" "$src/recam_dss_hyp02_static_global_core.sv" "$src/recam_dss_hyp02_static_global_top.sv" "$src/recam_dss_hyp02_static_selector.sv" "$src/recam_shared_config_analyzer.sv")
sha256sum "$src"/*.sv "$copy" > source_hashes.txt
verilator --version > version.txt
for variant in original copy; do
  pivot="$src/dss_group_pivot_address_regs.sv"
  [[ "$variant" = copy ]] && pivot="$copy"
  verilator -Wall -Wno-fatal --cc --exe --top-module recam_dss_hyp02_static_global_top --Mdir "build_$variant" "${common[@]}" "$pivot" "$(pwd)/compare_driver.cpp" > "build_$variant.log" 2>&1
  make -s -C "build_$variant" -f Vrecam_dss_hyp02_static_global_top.mk >> "build_$variant.log" 2>&1
  "build_$variant/Vrecam_dss_hyp02_static_global_top" > "$variant.csv"
done
cmp original.csv copy.csv && printf 'PASS: 24 rising-edge samples exactly match all listed outputs\n' | tee result.txt
