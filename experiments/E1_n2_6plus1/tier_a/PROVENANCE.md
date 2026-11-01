# E1 Tier A provenance boundary

## Imported cases

- `RECAM_N2` — 20 ns matched PPA evidence.
- `G2X2_RC_EARLY_CA_LIVE` — 20 ns matched CA-LIVE PPA evidence.
- `G2X2_RC_GROUP_CA_LIVE` — 20 ns matched CA-LIVE PPA evidence.

All are `CONTENT_VERIFIED_SOURCE_SNAPSHOT`. Their frozen source content and retained report sidecars were verified before import. Historical Git revision is `UNKNOWN`; source content hashes, not a claimed historical commit, establish the retained closure.

The shared `N2_SEVEN_CASE_20NS_PPA.csv` and `N2_SEVEN_CASE_20NS_PROVENANCE.csv` are imported once and jointly serve all three Tier A cases. The PPA CSV retains historical Tier B rows as comparison context; this does not import Tier B source candidates or authorize regeneration of those rows.

Tier B R/L1X4 source candidates and Tier C 10k latency material are excluded. This import does not reproduce PPA, run DC, validate an EDA environment, validate Tier B provenance, or validate Tier C latency claims.
