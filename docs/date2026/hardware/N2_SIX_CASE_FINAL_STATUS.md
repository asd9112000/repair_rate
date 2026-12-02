# N2 six-case CA-LIVE final status

Scope: the six immutable CA-LIVE cases only. `RECAM_N2` is retained as a separate non-CA reference, not a seventh matched CA-LIVE case. Evidence roots are `dss_final/continuous_analysis_live/` and `dss_latency/N2_CONTINUOUS_ANALYSIS/`.

| Case | Top / implementation | Functional and RTL status | 20 ns synthesis status |
| --- | --- | --- | --- |
| `G2X2_N2_RC_EARLY_CA_LIVE` | directional 2x2, immediate EARLY commit | IMPLEMENTED; functional crosscheck PASS; synthesizable | setup met; 104668.503253 um2; 10488.6668 GE |
| `G2X2_N2_RC_GROUP_CA_LIVE` | directional 2x2, deferred GROUP selection | IMPLEMENTED; functional crosscheck PASS; synthesizable | setup met; 171399.415025 um2; 17175.6669 GE |
| `G2X2_N2_R_EARLY_CA_LIVE` | row-only 2x2, immediate EARLY commit | IMPLEMENTED; functional crosscheck PASS; synthesizable | setup met; 99236.491949 um2; 9944.3334 GE |
| `G2X2_N2_R_GROUP_CA_LIVE` | row-only 2x2, deferred GROUP selection | IMPLEMENTED; functional crosscheck PASS; synthesizable | setup met; 160086.328417 um2; 16042.0002 GE |
| `L1X4_N2_R_EARLY_CA_LIVE` | 1x4 row topology, immediate EARLY commit | IMPLEMENTED; functional crosscheck PASS; synthesizable | setup met; 102486.384861 um2; 10270.0001 GE |
| `L1X4_N2_R_GROUP_CA_LIVE` | 1x4 row topology, deferred GROUP selection | IMPLEMENTED; functional crosscheck PASS; synthesizable | setup met; 157295.478829 um2; 15762.3335 GE |

For each case, its package `CASE.md` provides the frozen top/source manifest, production RTL, testbench/golden-oracle crosscheck, validation record, and synthesis location. The production directories are respectively the six `rtl/*_CONTINUOUS_ANALYSIS_LIVE_STATE_reg/` directories; the report/index links deliberately point to those directories rather than prototype `*_CONTINUOUS_ANALYSIS_reg` trees.

## Architectural boundary

EARLY commits an accepted candidate in sequential order. GROUP retains candidates and performs a deferred group decision/reconstruction. They are legitimate matched CA-LIVE architectures, but are not interchangeable persistent-policy implementations.

## Reference and provenance limits

`RECAM_N2` remains the non-CA area reference: 72116.352610 um2 / 7226.6667 GE. RC EARLY/GROUP have full committed source provenance in the timing archive; the four remaining cases have explicitly marked partial 20 ns source provenance. This does not turn them into unverified results: their stored raw DC evidence, functional crosschecks, and CA-LIVE package records remain the canonical evidence.
