# E1 — N2 matched hardware evidence

## 1. Primary Tier A results and execution status

The primary E1 reproducible result set is Tier A: `RECAM_N2`, `G2X2_N2_RC_EARLY_CA_LIVE`, and `G2X2_N2_RC_GROUP_CA_LIVE`. These are content-verified source snapshots with completed controlled current-environment 20 ns synthesis. All 33 observed numeric fields equal retained historical values, but `HISTORICAL_EQUIVALENT_REPRODUCTION_STATUS=UNRESOLVED` because complete historical library/tool identity was not retained.

## 2. Tier A execution and comparison entry points

The Tier-A-only runner and comparison interface are documented in [workflow/tier_a_20ns/RUNNER.md](workflow/tier_a_20ns/RUNNER.md). They retain the existing case allowlist, 20 ns guard, candidate-library hash guard, wrapper guard, output-isolation guard, and command-injection guard.

## 3. Seven-case RTL map

All physical RTL is discoverable under [rtl/](rtl/): the three Tier-A snapshot cases above plus `G2X2_N2_R_EARLY_CA_LIVE`, `G2X2_N2_R_GROUP_CA_LIVE`, `L1X4_N2_R_EARLY_CA_LIVE`, and `L1X4_N2_R_GROUP_CA_LIVE`.

## 4. Tier B supporting-evidence boundary

Tier B retains four logical historical candidate case trees, each with two separately addressable source forms. Every candidate remains labelled `POSTDATED_CANDIDATE_SNAPSHOT_NOT_HISTORICAL_GENERATING_SOURCE`. Historical generating-source provenance is unresolved and Tier B execution eligibility is NO; no candidate is a Tier-A runner input or a historical-PPA regeneration claim. See [Tier B provenance](metadata/provenance/TIER_B_CANDIDATE_PROVENANCE.md).

## 5. Full seven-case historical PPA evidence

The seven-case table and Tier-B report sidecars are retained under [evidence/full_ppa/](evidence/full_ppa/) as historical evidence. They do not expand the delivery-local executable result set beyond Tier A.

## 6. Tier C excluded history-reference material

Tier C latency-corpus-dependent claims remain excluded from this bounded E1 package. See [STATUS.md](STATUS.md), [Tier A provenance](metadata/provenance/TIER_A_PROVENANCE.md), and [Tier A inventory](metadata/inventories/TIER_A_IMPORT_INVENTORY.csv).
