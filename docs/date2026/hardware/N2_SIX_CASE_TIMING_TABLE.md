# N2 six-case timing table

Source: `dss_latency/N2_CONTINUOUS_ANALYSIS/full_sixcase_timing_sweep/SUMMARY.csv`. Each entry is the reported selected critical-path slack in ns; `setup met` is the design-level constraint result. A zero slack is not evidence that every path has exactly zero margin.

| Case | 10 ns | 15 ns | 20 ns | 25 ns |
| --- | --- | --- | --- | --- |
| RC EARLY | -4.47 (fail) | +0.00 (met) | +0.05 (met) | +0.00 (met) |
| RC GROUP | -4.11 (fail) | +0.00 (met) | +0.02 (met) | +0.00 (met) |
| G2X2 R EARLY | -3.75 (fail) | +0.00 (met) | +0.00 (met) | +0.01 (met) |
| G2X2 R GROUP | -3.56 (fail) | +0.00 (met) | +0.05 (met) | +0.00 (met) |
| L1X4 R EARLY | -3.65 (fail) | +0.01 (met) | +0.02 (met) | +0.00 (met) |
| L1X4 R GROUP | -4.01 (fail) | +0.00 (met) | +0.00 (met) | +0.00 (met) |

At 20 ns all six have `DESIGN_WNS_NS=0.00` in the final closure convention. The RC GROUP selected endpoint has `critical_path_slack_ns=+0.02`, critical path 19.88 ns, and endpoint `core/candidate_store/store_q_reg[77]`; that endpoint slack must not be relabelled as Design WNS.

The tightest measured passing point archived here is 15 ns. It is not a claim of a minimum achievable period.
