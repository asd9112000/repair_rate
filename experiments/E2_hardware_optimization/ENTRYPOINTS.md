# E2 entry-point record

## Execution entry point

Status: `HISTORICAL_REFERENCE_ONLY`.

The retained historical runner is `supporting_ablation/G2X2_N2_RC_GROUP_7CFG_PAR_DFS_reg/snapshot/synthesis/run_matched_dc.sh`. It references the historical source layout and must not be invoked as a delivery-local command. No delivery-local E2 command is documented or authorized.

Before one can be added, a reviewed runner must map the retained `snapshot/src/` closure, write solely to a declared delivery-local runtime root, preserve source-hash gating, and be approved separately.

## Comparison entry point

Status: `DOCUMENTATION_GAP`.

No parser/comparison command or current-environment PPA comparison contract exists. The retained PPA fields are historical evidence only; numerical equality would not prove historical-equivalent reproduction.

## External and absolute dependencies

The historical runner names `tcsh`, `dc_shell`, `/cad/synopsys/CIC/synthesis.cshrc`, `/cad/std_libraries/CBDK_TSMC018_Arm_f1.0/CIC/SynopsysDC/db/slow.db`, `/usr/cad/...` search paths, and DesignWare. These installations and libraries are not imported, qualified, or used by this delivery repository.

No E2 execution, compilation, simulation, synthesis, analysis, or plotting has been performed from this delivery tree.
