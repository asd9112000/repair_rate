# DATE2026 merge recommendations

This document records recommendations only. `MERGE: NOT_RUN`.

| Branch / evidence line | Integration state | Recommendation | Rationale |
| --- | --- | --- | --- |
| `integration/date2026-n2-full-timing-sweep` (`7af7e4e`) | already integrated via `8b516f6` | no action | canonical ancestor; frozen timing evidence is available |
| `integration/date2026-n3-ca-live-scaling` (`22a1186`) | already integrated via `65e6b53` | no action | canonical ancestor; N3 source freeze is retained |
| `experiment/date2026-priority-sensitivity` (`116fd0f`) | unmerged | **DEFER_MERGE** | paper-facing simulator evidence is complete, but it is not a prerequisite for frozen CA-LIVE hardware and should receive a separate artifact-integration review |
| `audit/p3-rtl-hf-optimization-closure` | unmerged | defer | contains optimization history and audits, not a selected production change |
| `h5o-rs3cs3m1`, `h5p-p1-rs3cs3m1` | unmerged | preserve separately | diagnostic historical baselines; not canonical hardware replacements |
| P3/SynB optimization branches | unmerged | defer | candidate implementations require an explicitly authorized comparison and selected-artifact review |

## Consolidation decision

`CANONICAL_NEEDS_PRIORITY_MERGE_NOW: NO`  
`PRIORITY_EVIDENCE_STATUS: FROZEN_AND_REPRODUCIBLE`  
`FUTURE_INTEGRATION_MODE: CHERRY_PICK_SELECTED_ARTIFACTS_ONLY_AFTER_REVIEW`

The recommended future review selects report/provenance artifacts deliberately; it must not silently merge simulation semantics or experimental RTL into the canonical hardware baseline.
