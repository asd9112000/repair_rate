# DATE2026 N2 latency evidence index

This is the sole N2 latency evidence index. It preserves stable paths and
keeps Final CA-LIVE, historical V2, and blocked collector-integration evidence
separate. No latency document or result root is moved or deleted by this phase.

## Current paper-facing chain

```text
Final CA-LIVE policy-cycle latency
    -> conditional state-relative exposure
    -> T1 accepted-fault schedule plus modeled D_update
    -> workload-based post-BIST exposure estimate
```

The chain is not an end-to-end collector/RTL timing measurement. See
[N2 latency milestone record](N2_LATENCY_MILESTONE_RECORD.md) for the
authoritative numerical summary.

## Classified evidence inventory

| Path | Classification | Architecture/model | Measurement boundary | Current-paper-safe | Replacement/successor | Keep/move/delete recommendation |
| --- | --- | --- | --- | --- | --- | --- |
| `docs/date2026/latency/N2_LATENCY_MILESTONE_RECORD.md` | PRIMARY_CURRENT | Final N2 CA-LIVE hierarchy | consolidated Levels 1--3 | Yes, with stated model boundary | N/A | Keep in place |
| `docs/date2026/latency/CA_LIVE_STATE_RELATIVE_POST_BIST_LATENCY.md` | PRIMARY_CURRENT | Final N2 CA-LIVE EARLY/GROUP | policy-visible state update to decision ready; synthetic `G_state` | Yes, as state-relative | milestone record | Keep in place |
| `results/date2026/ca_live_state_relative_post_bist_latency/` | SUPPORTING_CURRENT | Final N2 CA-LIVE | raw/summary/provenance for state-relative experiment | Yes, only through report boundary | state-relative report | Keep root unchanged |
| `docs/date2026/latency/BIST_SCHEDULE_LPOST_SENSITIVITY.md` | PRIMARY_CURRENT | T1 schedule + Final policy-cycle model | accepted-fault schedule plus modeled `D_update` | Yes, as workload-based model | milestone record | Keep in place |
| `results/date2026/bist_schedule_lpost_sensitivity/` | SUPPORTING_CURRENT | T1 schedule + Final policy-cycle model | raw 100k and sensitivity summaries | Yes, only through report boundary | sensitivity report | Keep root unchanged |
| `dss_latency/N2_CONTINUOUS_ANALYSIS/N2_CA_LIVE_EXPERIMENT_RECORD.md` | SUPPORTING_CURRENT | Final N2 CA-LIVE | earlier policy-boundary functional closure | Yes with its own selected-legal denominator | state-relative report for milestone aggregate | Keep in place |
| `dss_latency/N2_CONTINUOUS_ANALYSIS/PRE_SYNTHESIS_EVIDENCE_CLOSURE.md` | SUPPORTING_CURRENT | Final N2 CA-LIVE | frozen policy test closure | Yes for its declared corpus only | state-relative report for current aggregate | Keep in place |
| `docs/date2026/latency/PHASE4I_POST_BIST_LATENCY_PROVENANCE_AUDIT.md` | HISTORICAL_VALID | historical V2 Specialized-EARLY/GROUP-NoScratch | historical raw-fault event model | No as Final CA-LIVE result | milestone Levels 1--3 | Keep in place |
| `docs_verilog/PHASE4I_FINAL_CHARACTERIZATION.md` | HISTORICAL_VALID | historical V2 Specialized-EARLY/GROUP-NoScratch | historical decision-ready post-BIST model | No as Final CA-LIVE result | milestone Levels 1--3 | Keep in place |
| `docs_verilog/PHASE4I_EVENT_MODEL.md`, `PHASE4I_LATENCY_SWEEP.md`, `PHASE4I_RTL_TIMING_VALIDATION.md` | HISTORICAL_VALID | historical V2 | event-model, sweep, and RTL validation support | Historical only | Phase4I final characterization | Keep in place |
| `results/phase4i/` | HISTORICAL_VALID | historical V2 | raw/paired/RTL validation artifacts | Historical only | Phase4I reports | Keep root unchanged |
| `docs/dss_execution/T1_DATE2026_GROUP_LATENCY_FORMAL_RESULTS.md` | HISTORICAL_VALID | standalone T1 provisional candidate model | candidate-ready relative to BIST end | Historical/provisional only | BIST-schedule sensitivity for current schedule model | Keep in place |
| `results/date2026/t1_group_latency/` | HISTORICAL_VALID | standalone T1 provisional candidate model | raw/candidate-ready artifacts | Historical/provisional only | BIST-schedule sensitivity root | Keep root unchanged |
| `docs/date2026/latency/CA_LIVE_POST_BIST_LATENCY_CHARACTERIZATION.md` | BLOCKED_PROVENANCE | Final N2 CA-LIVE | raw-fault/BIST markers absent at policy boundary | No numerical claim | state-relative and schedule-model reports | Keep in place |
| `results/date2026/ca_live_post_bist_latency/` | BLOCKED_PROVENANCE | Final N2 CA-LIVE | L0 preflight; no raw corpus | No | blocked report | Keep root unchanged |
| `docs/date2026/latency/CA_LIVE_REALISTIC_BIST_LPOST.md` | BLOCKED_PROVENANCE | Final N2 + historical T1 audit | exact BIST-to-state update bridge required | No exact numerical claim | schedule model is not a replacement for exact result | Keep in place |
| `results/date2026/ca_live_realistic_bist_lpost/` | BLOCKED_PROVENANCE | Final N2 + historical T1 audit | go/no-go provenance only | No | blocked report | Keep root unchanged |
| `docs/date2026/latency/BIST_TO_CA_LIVE_STATE_BRIDGE.md` | BLOCKED_PROVENANCE | Final N2 + serial BIST schedule | accepted fault to exact 272-bit image/update | No | N/A; architecture contract required | Keep in place |
| `results/date2026/bist_to_ca_live_state_bridge/` | BLOCKED_PROVENANCE | Final N2 + serial BIST schedule | bridge audit artifacts | No | bridge report | Keep root unchanged |
| `docs/date2026/latency/N2_COLLECTOR_TO_CA_LIVE_STATE_CONTRACT.md` | BLOCKED_PROVENANCE | Final N2 + SharedCollectorRecam | 11-record collector to 7-slot Final state | No | N/A; architecture contract required | Keep in place |
| `results/date2026/n2_collector_ca_live_contract/` | BLOCKED_PROVENANCE | Final N2 + SharedCollectorRecam | collector/state contract audit | No | collector contract report | Keep root unchanged |
| `docs/date2026/latency/LATENCY_EVIDENCE_INDEX.md` | SUPPORTING_CURRENT | evidence organization | classification and provenance routing | Yes, as an index | milestone record for numbers | Keep in place |

## Historical 4/20 values

Values such as EARLY `4.0095` and GROUP-NoScratch `20.3156` are retained as
**HISTORICAL V2 ARCHITECTURE ONLY**. They are correct within Phase4I's frozen
decision/resource boundary, but are not Final CA-LIVE evidence and do not
appear in the milestone numerical table.

## Stale or ambiguous latency-reference audit

| Reference class | Finding | Disposition |
| --- | --- | --- |
| `PHASE4I_*`, Phase4I result CSVs, and V2 paper-audit files containing `4.0095` / `20.3156` | Historical boundary is explicitly documented | historical and correct |
| `T1_DATE2026_GROUP_LATENCY_FORMAL_RESULTS.md` and `results/date2026/t1_group_latency/` | Provisional candidate-ready result, not Final policy timing | historical and correct |
| `dss_latency/N2_CONTINUOUS_ANALYSIS/*` entries containing `1.31114` | Earlier frozen selected-legal policy corpus with a different denominator | historical and correct; do not substitute for milestone all-decision statistic |
| Current state-relative report containing `1.433400` | Matched 10k Final CA-LIVE state-relative corpus | already current |
| Current sensitivity report containing `0.004820`, `0.006990`, `0.036420` | 100k schedule model with explicit `D_update` assumption | already current |
| Existing index prior to this phase | lacked required classification/provenance fields | corrected in this phase |

No clearly stale current-facing numeric claim was automatically rewritten.

## Organization recommendation

```text
DELETE_CANDIDATES: NONE
MOVE_CANDIDATES: NONE
ACTUAL_FILES_DELETED: NONE
ACTUAL_FILES_MOVED: NONE
```

Keeping stable paths plus this index is safer than introducing
`historical/` or `audits/` moves: the listed evidence has existing incoming
references, and cosmetic moves would create broad link/provenance risk.

## Link and scope audit

```text
BROKEN_INTERNAL_LINKS_AFTER_CURRENT_CHANGES: 0
UNRELATED_WORKTREE_CHANGES_EXCLUDED: YES
```

No path move/delete was proposed, so all discovered incoming references remain
valid. The newly indexed documents use existing local report/result paths.

## Commit preparation

Use path-specific staging only; never use `git add .`.

| Group | Files | Suggested message |
| --- | --- | --- |
| A — provenance/audit history | `docs/date2026/latency/{CA_LIVE_REALISTIC_BIST_LPOST,BIST_TO_CA_LIVE_STATE_BRIDGE,N2_COLLECTOR_TO_CA_LIVE_STATE_CONTRACT}.md`, plus `results/date2026/{ca_live_realistic_bist_lpost,bist_to_ca_live_state_bridge,n2_collector_ca_live_contract}/` | `date2026: record N2 latency provenance and scope` |
| B — final latency milestone | `Makefile`, `BistScheduleLpostSensitivity.cpp`, `docs/date2026/latency/{BIST_SCHEDULE_LPOST_SENSITIVITY,N2_LATENCY_MILESTONE_RECORD,LATENCY_EVIDENCE_INDEX}.md`, plus `results/date2026/bist_schedule_lpost_sensitivity/` | `date2026: freeze N2 latency characterization` |

Commit B follows A because the index catalogs both groups. Both groups are
only recommendations; no files are staged or committed by this phase.
