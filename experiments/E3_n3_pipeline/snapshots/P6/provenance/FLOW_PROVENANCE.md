# P6 reconstructed reproduction flow provenance

This is `RECONSTRUCTED_REPRODUCTION_FLOW`, not a historical original runner.  RTL bytes were mechanically extracted from commit `89c7114e893c1438a51ef094ddaaa18718aafb3a`; no current-worktree RTL is used.

The P0 Tcl supplies methodology only.  P6 uses this manifest's ordered eight-file source set, including its P6-specific pipeline implementation.  The reconstructed runner retains documented DC W-2024.09-SP2, TSMC018 `slow.db` slow corner, default 20.0 ns `recam_clk`, zero I/O delay, `compile -map_effort low`, and NAND2X1 area 9.979200 um^2.  It contains no license-server setting and no historical-worktree path.

Historical P6 evidence: source commit `89c7114`, 20 ns evidence `0811ce1`, and final characterization `b373d82`.  The historical 20 ns result is MET at 19.74 ns and 657220.138958 um^2.  This flow does not claim to regenerate that result until future G3 execution.
