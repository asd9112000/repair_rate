# E1 Tier A current-environment synthesis — 20 ns

## Scope and result

Three content-verified Tier A source snapshots were synthesized at 20 ns by the controlled delivery-local runner on current DC `W-2024.09-SP2`, using candidate TSMC018 library SHA-256 `b6b66f1561df55c2b1880bf541baa0b5f5c49734be858e7765fdfb49aa30400e`.

`CURRENT_ENVIRONMENT_SYNTHESIS_STATUS=PASS`: all three runs exited 0; required QoR, timing, constraints, area, cell, references, and check-design reports exist; available required PPA fields parsed. This is current-environment evidence only.

| Case | Area (um²) | GE | Total / comb / seq cells | Critical path (ns) | Critical slack (ns) | Design WNS / TNS (ns) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| RECAM_N2 | 72116.352610 | 7226.6667 | 3364 / 3364 / 0 | 20.00 | 0.00 | 0.00 / 0.00 |
| G2X2_RC_EARLY_CA_LIVE | 104668.503253 | 10488.6668 | 4938 / 4923 / 15 | 19.76 | 0.05 | 0.00 / 0.00 |
| G2X2_RC_GROUP_CA_LIVE | 171399.415025 | 17175.6669 | 7942 / 7356 / 586 | 19.88 | 0.02 | 0.00 / 0.00 |

The 33 observed numeric fields equal their retained historical table values. This does **not** establish historical-equivalent reproduction: historical library binary identity, size/units, and other environment evidence remain incomplete. Field-level evidence therefore records `ENVIRONMENT_UNRESOLVED` for 33 fields and `TOLERANCE_UNRESOLVED` for the three derived-GE fields; no historical PPA PASS or FAIL is claimed.

`HISTORICAL_EQUIVALENT_REPRODUCTION_STATUS=UNRESOLVED`.

## Boundary and evidence locations

The claim supported by these runs is only: “Current-environment synthesis of a content-verified source snapshot using candidate library SHA-256 `b6b66f1561df55c2b1880bf541baa0b5f5c49734be858e7765fdfb49aa30400e`.”

All generated reports, logs, scripts, databases, parser output, report inventory, and machine-readable comparison remain external at `/home/asd9112000/DATE2026_HANDOFF_RUNS/E1/tier_a_current_env_20ns_retry`. The compact audit, including SHA-256 report inventory and field-level comparison, is `/home/asd9112000/DATE2026_HANDOFF_AUDIT/phases/DeliveryPhase10point2`. Warnings were retained in runtime logs; no fatal/error lines were recorded in the audit summary.

Tier B R/L1X4 sources and Tier C latency material were neither run nor validated. No RTL simulation was run. This record does not alter frozen historical PPA values or source provenance.
