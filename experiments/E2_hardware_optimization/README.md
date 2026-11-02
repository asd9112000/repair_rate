# E2 — N2 pre-optimization ablation evidence

## Status

`E2` is `G2X2_N2_RC_GROUP_7CFG_PAR_DFS_reg`, a noncanonical supporting pre-optimization ablation. It is imported as `IMPORTED_UNVALIDATED` and `EVIDENCE_RETENTION_ONLY`. It is not an eighth canonical N2 case, a delivery-local reproduction, or a newly validated result.

The retained RTL is an archive-local functional snapshot. The eleven HDL SHA-256 values match both the documented historical runner inputs and the source content at functional commit `eed173cb6e8dacc047e557d67346f3f0c71cb59a`. The import inventory records every one of the 48 reviewed closure members and its destination hash.

## Retained historical evidence

The snapshot preserves the historical PPA oracle: `synthesis/reports/metadata.txt`, `qos.rpt`, `gate_count.rpt`, `functional_source_manifest.txt`, and `functional_source_sha256.txt`, together with the recorded interpretation under `snapshot/evidence/N2_OPTIMIZATION_ABLATION.md`. These are historical evidence only. They do not establish current-environment synthesis, historical-equivalent reproduction, analysis, or plotting validation.

## Boundary

The archived synthesis runner is retained at `supporting_ablation/G2X2_N2_RC_GROUP_7CFG_PAR_DFS_reg/snapshot/synthesis/run_matched_dc.sh` as a historical reference only. It is **not** a delivery-local runnable command. The execution and comparison limitations are in [ENTRYPOINTS.md](ENTRYPOINTS.md).

Future execution requires approved runner/path adaptation, a complete test closure, a qualified DC/library environment, and an approved PPA comparison contract.
