# E1 — N2 matched hardware evidence

This delivery-local package preserves the reviewed Tier A 20 ns evidence for `RECAM_N2`, `G2X2_RC_EARLY_CA_LIVE`, and `G2X2_RC_GROUP_CA_LIVE`. It is an evidence/source-snapshot import only. It does not run DC, reproduce historical PPA, validate the current EDA environment, establish R/L1X4 Tier B source provenance, or validate Tier C latency claims.

The snapshot has 49 closure-role memberships represented by 45 physical files. See `tier_a/PROVENANCE.md`, `tier_a/IMPORT_INVENTORY.csv`, `tier_a/EXECUTION_PREPARATION.md`, and `tier_a/RUNNER.md`. The delivery-local runner is dry-run only; it does not make this evidence newly validated.

A controlled current-environment 20 ns synthesis record is available at `tier_a/CURRENT_ENVIRONMENT_SYNTHESIS_20NS.md`. It is not a historical-equivalent reproduction claim.
