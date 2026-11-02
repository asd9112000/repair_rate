# E1 — N2 matched hardware evidence

This delivery-local package preserves the reviewed seven-case 20 ns PPA evidence boundary. Tier A contains content-verified source snapshots for `RECAM_N2`, `G2X2_RC_EARLY_CA_LIVE`, and `G2X2_RC_GROUP_CA_LIVE`. Tier B contains evidence-only historical report sidecars for `G2X2_R_EARLY`, `G2X2_R_GROUP`, `L1X4_R_EARLY`, and `L1X4_R_GROUP`; it does not establish their generating RTL/source identity or authorize regeneration. Tier C latency-corpus-dependent claims remain outside this bounded PPA package.

The Tier A snapshot has 49 closure-role memberships represented by 45 physical files. The 57-file full-PPA evidence import is recorded in `tier_a/FULL_PPA_EVIDENCE_INVENTORY.csv`. See `tier_a/PROVENANCE.md`, `tier_a/IMPORT_INVENTORY.csv`, `tier_a/EXECUTION_PREPARATION.md`, and `tier_a/RUNNER.md` for the evidence and execution boundaries.

A controlled current-environment 20 ns synthesis record is available at `tier_a/CURRENT_ENVIRONMENT_SYNTHESIS_20NS.md`. Its 33 observed numeric fields equal retained historical values, but historical-equivalent reproduction remains unresolved because complete historical library/tool identity was not retained.
