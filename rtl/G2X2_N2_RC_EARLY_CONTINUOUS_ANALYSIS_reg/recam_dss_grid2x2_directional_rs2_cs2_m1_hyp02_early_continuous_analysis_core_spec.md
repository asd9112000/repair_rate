# EARLY-CA core specification

`state_update_i` captures a new SA generation in the wrapper.  The core scans
the frozen priority `CFG4/0/6/5` for A/D and `CFG1/0/3/2` for B/C, stopping at
the first valid candidate.  `solution_ready_o[sa]` is independent of
`sa_bist_done_i`; `solution_commit_o` requires both readiness and BIST done.

```wavejson
{signal:[{name:'state_update',wave:'10....'},{name:'config attempt',wave:'x2345.'},{name:'solution_ready',wave:'0...1.'}]}
```
