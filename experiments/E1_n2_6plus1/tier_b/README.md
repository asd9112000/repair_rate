# E1 Tier B candidate RTL snapshots

This namespace retains physical RTL candidates for `G2X2_N2_R_EARLY_CA_LIVE`, `G2X2_N2_R_GROUP_CA_LIVE`, `L1X4_N2_R_EARLY_CA_LIVE`, and `L1X4_N2_R_GROUP_CA_LIVE`. It is separate from Tier A frozen snapshots, the Tier A runner, current-environment synthesis evidence, historical PPA oracle data, and Tier C latency evidence.

E1_RTL_CASE_TREE_COUNT = 7
TIER_A_RTL_CASE_TREE_COUNT = 3
TIER_B_RTL_CASE_TREE_COUNT = 4
TIER_B_CANDIDATE_CLOSURE_COUNT = 8
TIER_B_HISTORICAL_SOURCE_PROVENANCE = UNRESOLVED
TIER_B_EXECUTION_ELIGIBILITY = NO

Each logical Tier B case contains two compatible but different source forms: `continuous_live_2file_snapshot` and `postdated_a2a61b9_full_closure`. Every file in both forms carries this provenance label:

`POSTDATED_CANDIDATE_SNAPSHOT_NOT_HISTORICAL_GENERATING_SOURCE`

Physical retention, byte identity between equivalent handoff forms, and a complete hash match at postdated candidate commit `a2a61b96280275019ab06f9e120c4951466b9777` do not establish the historical generating source. No Tier B candidate may be substituted into the Tier A runner, used to claim historical-PPA regeneration, or treated as Tier A. No Tier B synthesis or comparison is authorized by this retention import.

`CANDIDATE_SNAPSHOT_INVENTORY.csv` records every imported source member and destination.
