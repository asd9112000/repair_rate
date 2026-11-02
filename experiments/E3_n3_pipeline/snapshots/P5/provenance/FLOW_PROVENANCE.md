# P5 reconstructed reproduction flow provenance

This is `RECONSTRUCTED_REPRODUCTION_FLOW`, not a historical original runner.  RTL bytes were mechanically extracted from commit `f08a53645ab734fcdd949befa6799ba1957d3556`; no current-worktree RTL is used.

The committed P0 Tcl supplies only the methodology template.  P5 replaces its seven-file non-pipeline source list with this manifest's ordered eight-file P5 set.  It retains DC W-2024.09-SP2, TSMC018 `slow.db` slow corner, 20.0 ns `recam_clk` default, zero I/O delay, `compile -map_effort low`, and NAND2X1 area 9.979200 um^2.  It intentionally contains no license-server setting or historical-worktree dependency.

Historical P5 evidence: `N3P_P5_SYNTHESIS_RESULT.md` records eight sources, 20 ns FAIL_TIMING, 32.41 ns critical delay, 677215.130347 um^2 area, and 215 setup violations.  This staging flow is sufficient for later G3 execution but does not assert regenerated QoR.
