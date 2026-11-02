# E1 — N2 matched hardware evidence

This delivery-local package preserves the reviewed seven-case 20 ns PPA evidence boundary. Tier A contains content-verified source snapshots for `RECAM_N2`, `G2X2_RC_EARLY_CA_LIVE`, and `G2X2_RC_GROUP_CA_LIVE`. Tier B contains evidence-only historical report sidecars and four physical RTL case trees, each retaining two compatible but different candidate source forms under `tier_b/candidate_snapshots/`. Every Tier B candidate is labelled `POSTDATED_CANDIDATE_SNAPSHOT_NOT_HISTORICAL_GENERATING_SOURCE`; it does not establish a generating RTL/source identity, authorize regeneration, or enter the Tier A runner. Tier C latency-corpus-dependent claims remain outside this bounded PPA package.

The Tier A snapshot has 49 closure-role memberships represented by 45 physical files. The 57-file full-PPA evidence import is recorded in `tier_a/FULL_PPA_EVIDENCE_INVENTORY.csv`. See `tier_a/PROVENANCE.md`, `tier_a/IMPORT_INVENTORY.csv`, `tier_a/EXECUTION_PREPARATION.md`, and `tier_a/RUNNER.md` for the evidence and execution boundaries.

A controlled current-environment 20 ns synthesis record is available at `tier_a/CURRENT_ENVIRONMENT_SYNTHESIS_20NS.md`. Its 33 observed numeric fields equal retained historical values, but historical-equivalent reproduction remains unresolved because complete historical library/tool identity was not retained.
