# Tier A execution preparation — not executable

A future authorized validation may cover only RECAM_N2, G2X2 RC EARLY CA-LIVE, and G2X2 RC GROUP CA-LIVE at 20 ns. It requires a parameterized delivery-local runner and a new output root under `DATE2026_HANDOFF_RUNS/E1/tier_a_20ns/`.

Before any execution, capture and verify: Synopsys DC W-2024.09-SP2 availability, TSMC018 `slow.db` identity/access, slow operating condition, `tsmc18_wl10`, NAND2X1 area 9.979200 um², repository-relative EDA configuration, and an approved parser/comparison contract for Cell Area, GE, critical path/slack, Design WNS, and TNS.

The source SHA checks are exact. A run without matching technology identity is a later rerun, not historical reproduction. No runner is created or tested by this import.

## Phase 8 bounded dry-run tooling

A delivery-local dry-run runner and parser now exist at `workflow/tier_a_20ns/scripts/run_tier_a_dc.py` and `workflow/tier_a_20ns/scripts/tier_a_ppa.py`; the reviewed case map is `workflow/tier_a_20ns/config/tier_a_cases.json`. See `RUNNER.md` for commands and limitations. The controlled `--execute` path requires an explicit expected candidate-library SHA-256 and only the fixed approved wrapper; it still does not itself establish PPA reproduction, Tier B, or Tier C validation status.
