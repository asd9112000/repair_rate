# DATE2026 worktree and branch map

Audit date: 2026-10-04. This is an inventory only; it neither changes nor normalizes any worktree state.

## H0 priority milestone

| Field | Verified value |
| --- | --- |
| Worktree | `/home/asd9112000/repair_rate_date2026_priority` |
| Branch | `experiment/date2026-priority-sensitivity` |
| HEAD | `116fd0f57074491f6371f2e70a0565cd1594050e` |
| Subject | `date2026: freeze directional priority sensitivity evidence` |
| Worktree state | clean |
| Milestone / permanent report / CSV / provenance | present in the commit |

The milestone contains the P4A/P4B reports, paired-statistics artifacts, action/resource summaries, and witness inventory. It is intentionally unmerged; no amend or duplicate commit is appropriate.

## Worktree inventory

`dirty entries` is the count reported by `git status --porcelain` at audit time. A nonzero count is descriptive, not a request to clean it.

| Worktree | Branch (or state) | HEAD | Dirty entries | Purpose / disposition |
| --- | --- | --- | ---: | --- |
| `/home/asd9112000/repair_rate` | detached | `03046e40c367` | 39 | historical working root; preserve |
| `repair_rate_date2026_canonical` | `integration/date2026-directional-canonical-v1` | `4ff990477122` | 40 | canonical integration; preserve dirty state |
| `repair_rate_date2026_commit_audit` | `audit/n2-seven-case-precommit` | `00c2c1c7a32a` | 26 | N2 audit workspace; preserve |
| `repair_rate_date2026_n2_timing` | `integration/date2026-n2-full-timing-sweep` | `7af7e4eed674` | 0 | merged N2 timing milestone |
| `repair_rate_date2026_n3` | `integration/date2026-n3-ca-live-scaling` | `22a1186720d0` | 0 | merged N3 frozen baseline |
| `repair_rate_date2026_priority` | `experiment/date2026-priority-sensitivity` | `116fd0f57074` | 0 | unmerged P4 priority evidence |
| `repair_rate_hyp01a` | `opt/p3-hf-hyp01a-dynamic-write` | `173d5f4172ba` | 2 | experimental optimization |
| `repair_rate_hyp01a_r1` | `opt/p3-hf-hyp01a-r1-dynamic-write` | `1ab59b0cc111` | 1 | experimental optimization revision |
| `repair_rate_hyp01b` | `opt/p3-hf-hyp01b-snapshot-select` | `439315945ca7` | 1 | experimental optimization |
| `repair_rate_hyp01c` | `opt/p3-hf-hyp01c-compact-candidate-bank` | `009a62c15485` | 1 | experimental optimization |
| `repair_rate_hyp01c_preflight` | `audit/p3-hf-hyp01c-preflight` | `1ab59b0cc111` | 1 | preflight audit |
| `repair_rate_p3_opt_closure` | `audit/p3-rtl-hf-optimization-closure` | `1ad0912aad67` | 0 | P3 closure audit; not integrated |
| `repair_rate_synb_hyp01` | `opt/p3-synb-hf-hyp01-candidate-map` | `11db6ec97a4c` | 0 | synthesis experiment |
| `repair_rate_synb_hyp02` | `opt/p3-synb-hyp02-canonical-static-global` | `740a2b777d31` | 0 | synthesis experiment |
| `repair_rate_synb_hyp02_anhf01` | `opt/p3-synb-hyp02-anhf01-fixed-stage-analyzer` | `740a2b777d31` | 0 | synthesis experiment |
| `repair_rate_synb_hyp02_synth` | `synth/p3-synb-hyp02c-reference` | `03046e40c367` | 0 | synthesis reference |
| `repair_rate_synb_phase4f_audit` | `audit/synb-phase4f-structural` | `00fdb15fc6f7` | 0 | structural audit |
| `/tmp/repair_rate-h5o` | `h5o-rs3cs3m1` | `ff4e9a7b5bd3` | 1 | historical isolated baseline |
| `/tmp/repair_rate-h5p-p1` | `h5p-p1-rs3cs3m1` | `721d53929f21` | 1 | historical one-stage experiment |

## Ancestry and preservation result

| Item | Result |
| --- | --- |
| N2 milestone `7af7e4eed6747f64ae515f1964f58bd7ea59a825` | ancestor of canonical |
| N2 no-ff merge `8b516f601d470e112a7de4fd1addddac795003d0` | ancestor of canonical |
| N3 milestone `22a1186720d0092f5f40840e80c392b146aafb56` | ancestor of canonical |
| N3 no-ff merge `65e6b5393024ea0cde1c9e90d15fbd346699adac` | ancestor of canonical |
| Priority milestone `116fd0f…` | not an ancestor; one unique priority commit |
| Canonical pre-existing dirty fingerprint | `5a7bdf872f8ea7ccff9a348ea6144b5142fa3a7a1a75a50813768ea38bf2949f` |

No reset, clean, stash, checkout, rebase, or merge was performed. The canonical dirty set includes user-owned edits and untracked RTL/prototype files; this consolidation did not change them.
