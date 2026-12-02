# N2 six-case latency table

| Case | Samples | Boundary | Min / mean / median / p95 / max cycles |
| --- | ---: | --- | --- |
| RC EARLY | 34277 | state update to solution-ready response | 1 / 1.31114 / 1 / 3 / 4 |
| RC GROUP | 10000 | final/current update to registered GROUP solution-ready result | 5 / 5 / 5 / 5 / 5 |
| G2X2 R EARLY | 5034 | state update to commit | 1 / 1.71812 / 1 / 4 / 4 |
| G2X2 R GROUP | 10000 | final-SA update to solution ready | 5 / 5.5 / 5 / 6 / 6 |
| L1X4 R EARLY | 4311 | state update to commit | 1 / 1.46254 / 1 / 2 / 4 |
| L1X4 R GROUP | 10000 | final-SA update to solution ready | 5 / 5.5 / 5 / 6 / 6 |

The summary archive uses the umbrella label `state_update_to_response` for the RC rows, while the sidecar datasets give the narrower boundaries shown above for the other four rows. Therefore these are policy-side latency measurements, not a common raw end-to-end latency denominator. Within an EARLY family or within a GROUP family they are useful controller comparisons; cross-boundary comparisons require the stated boundary qualification.
