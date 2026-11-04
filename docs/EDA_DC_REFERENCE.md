# Canonical DC reference boundary

[`reference/canonical_DC_prompt.md`](reference/canonical_DC_prompt.md) is a
byte-retained historical reference note. It may contain legacy worktree paths,
site-environment assumptions, and commands for a different canonical flow. It
is not the authoritative delivery execution interface.

The authoritative E3 interfaces are:

- functional dry-run and controlled execution:
  [`experiments/E3_n3_pipeline/workflow/functional/RUNNER.md`](../experiments/E3_n3_pipeline/workflow/functional/RUNNER.md);
- P6/P7 synthesis, current-report adaptation, historical-oracle parsing, and
  comparison:
  [`experiments/E3_n3_pipeline/workflow/ppa/ENTRYPOINTS.md`](../experiments/E3_n3_pipeline/workflow/ppa/ENTRYPOINTS.md).

All E3 generated outputs must remain below
`/home/asd9112000/DATE2026_HANDOFF_RUNS/E3/`. For controlled P6/P7 synthesis,
the candidate `slow.db` SHA-256 and fixed
`/cad/synopsys/CIC/synthesis.cshrc` wrapper requirements in the delivery-local
PPA workflow remain mandatory. Historical-equivalent PPA reproduction remains
unresolved.

## Canonical-reference mapping

| Canonical reference command or path | Delivery-local replacement or status | Classification |
| --- | --- | --- |
| `tcsh -f -c 'source /cad/synopsys/CIC/synthesis.cshrc; which dc_shell; dc_shell -version'` | Site capability reference only; use the guarded P6/P7 runner documented in `workflow/ppa/ENTRYPOINTS.md` for E3 work. | historical-only |
| `/cad/synopsys/CIC/synthesis.cshrc` | The fixed wrapper retained by `e3_p6_p7_dc_runner.py`; no caller override is accepted. | compatible |
| `/home/asd9112000/repair_rate` | Delivery worktree is `/home/asd9112000/repair_rate_date2026_delivery`; all supported commands are repository-relative. | superseded |
| `scripts/synthesis/run_recam_canonical_rs2_early_dc.sh` | No E3 use. Use the documented P6/P7 dry-run or controlled execution entrypoint instead. | unsupported |
| `scripts/synthesis/run_recam_canonical_rs2_global_noscratch_dc.sh` | No E3 use. Use the documented P6/P7 dry-run or controlled execution entrypoint instead. | unsupported |
| `scripts/synthesis/run_recam_canonical_rs2_all_dc.sh` | No E3 use. The E3 runner accepts one guarded P6 or P7 point per fresh direct-child runtime root. | unsupported |
| Canonical `metadata.txt`, report list, and `runner.log` success convention | E3 uses its explicitly documented case-local report/output contract and status records; retained canonical report conventions are reference material only. | historical-only |

This mapping does not authorize a DC run. It records which delivery-local
interfaces govern any separately authorized future execution.
