# N3 optimization preflight

This is a planning record only. It makes no RTL change and does not authorize synthesis.

## Entry conditions

The authoritative base is `22a1186720d0092f5f40840e80c392b146aafb56` (`G2X2_N3_RC_GROUP_CA_LIVE`). The frozen baseline is functionally/oracle validated, source-hash frozen, and timing-failing at 20 ns. The priority-sensitivity study does not establish a universal alternative RTL policy for this deferred GROUP architecture; its compatibility result is qualified, not a reason to modify the frozen baseline.

Recommended future isolated worktree and branch, only after explicit authorization:

```text
worktree: /home/asd9112000/repair_rate_date2026_n3_opt
branch:   experiment/date2026-n3-timing-opt-v1
base:     22a1186720d0092f5f40840e80c392b146aafb56
```

## Evidence-directed targets

| Target | Why it is relevant | Baseline status | First safe investigation |
| --- | --- | --- | --- |
| runtime nth-pattern enumeration | previously identified as a scaling risk | absent from frozen N3 | retain absence; regression-check it is not reintroduced |
| elaboration-time candidate tables/masks | avoids runtime construction on a fixed N3 configuration space | fixed-mask structure is present | prove constants propagate through decode/analyzer cone |
| candidate enumeration / selection structure | candidate-store write is the timing endpoint | still timing-critical | isolate candidate-valid/write-enable fan-in without changing selection semantics |
| analyzer hierarchy | analyzer dominates the mixed critical cone and combinational area | present | locate duplicated decode/mux levels with equivalence/oracle protection |
| address/config decode | immediately downstream of `active_sa_q` | present on the critical path | factor shared decode terms and measure cone depth |
| candidate-store write cone | endpoint dominates 44.23 ns path | present | reduce write-enable/data mux depth, preserving stored tuple format |

No claim is made that any candidate will close timing. Every future RTL candidate needs frozen-policy equivalence/oracle checks before a representative 20 ns synthesis. Do not rerun a six-case or four-period sweep until a single authorized candidate passes its narrow preflight.

`N3_OPTIMIZATION_READY: YES (planning only; 20 ns remains failing)`
