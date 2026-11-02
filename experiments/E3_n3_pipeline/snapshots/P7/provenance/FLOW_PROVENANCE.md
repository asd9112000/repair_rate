# P7 reconstructed reproduction flow provenance

This is `RECONSTRUCTED_REPRODUCTION_FLOW`, not a historical original runner.  RTL bytes were mechanically extracted from commit `a581d090853fa6f190bb1457b99da9338afdd73c`; no current-worktree RTL is used.

P0 provides the methodology template only.  P7 uses this manifest's ordered eight-file source set, including its P7-specific fourth-boundary pipeline implementation.  The runner preserves documented DC W-2024.09-SP2, TSMC018 `slow.db` slow corner, default 20.0 ns `recam_clk`, zero I/O delay, `compile -map_effort low`, and NAND2X1 area 9.979200 um^2.  It includes no license-server setting or historical-worktree path.

Historical P7 evidence: `N3P_P7_FINAL_TIMING_SWEEP.md` records independent DC runs using the same source-manifest methodology.  Its 20 ns point remains the tightest evaluated passing constraint, while P7 serves as a fourth-boundary saturation/control experiment.  This flow does not claim regenerated QoR before G3.
