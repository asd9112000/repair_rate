# E1 Tier A provenance boundary

## Imported cases

- `RECAM_N2` — 20 ns matched PPA evidence.
- `G2X2_RC_EARLY_CA_LIVE` — 20 ns matched CA-LIVE PPA evidence.
- `G2X2_RC_GROUP_CA_LIVE` — 20 ns matched CA-LIVE PPA evidence.

All are `CONTENT_VERIFIED_SOURCE_SNAPSHOT`. Their frozen source content and retained report sidecars were verified before import. Historical Git revision is `UNKNOWN`; source content hashes, not a claimed historical commit, establish the retained closure.

The shared `N2_SEVEN_CASE_20NS_PPA.csv` and `N2_SEVEN_CASE_20NS_PROVENANCE.csv` are imported once and jointly serve all three Tier A cases. The PPA CSV retains historical Tier B rows as comparison context; this does not import Tier B source candidates or authorize regeneration of those rows.

Tier B R/L1X4 source candidates and Tier C 10k latency material are excluded. This import does not reproduce PPA, run DC, validate an EDA environment, validate Tier B provenance, or validate Tier C latency claims.

## Full PPA evidence completion (Phase 12)

The delivery-local full-PPA evidence inventory is `FULL_PPA_EVIDENCE_INVENTORY.csv` (57 imported files, each verified by SHA-256 and size against the reviewed Phase 11 allowlist).

- Tier A: `RECAM_N2`, `G2X2_RC_EARLY_CA_LIVE`, and `G2X2_RC_GROUP_CA_LIVE` are `CONTENT_VERIFIED_SOURCE_SNAPSHOT` cases. Controlled current-environment 20 ns synthesis completed for those three cases. The 33 observed numeric fields match the retained historical values, but historical-equivalent reproduction is `UNRESOLVED` because complete historical library/tool identity was not retained.
- Tier B: `G2X2_R_EARLY`, `G2X2_R_GROUP`, `L1X4_R_EARLY`, and `L1X4_R_GROUP` retain historical 20 ns PPA report sidecars and shared historical provenance only. Their historical generating source identity is unresolved. No Tier B RTL/source candidate, postdated `a2a61b9` candidate snapshot, or regeneration claim is included.
- Tier C: latency-corpus-dependent claims, including the 10k corpus, are retained outside this bounded PPA package and are excluded from this import.

The import contains evidence only. It does not run synthesis, simulation, analysis, plotting, comparison, or establish synthesis validation for all seven cases.
