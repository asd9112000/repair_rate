# Shared collector semantics audit

`SharedCollectorRecam` retains an insertion-ordered shared state of up to five
pivots and eleven related Hybrid records.  Each record carries a physical
fault, pivot index, and relation descriptor.  The collector also retains
counts, buffer faults, and overflow.  It is analyzed per requested
configuration but does not export a Final CA-LIVE port image.

```text
SHARED_COLLECTOR_HYBRID_CAPACITY: 11
COLLECTOR_11_IS_SAME_ABSTRACTION_AS_CA_LIVE_7: NO
FAULTSET_TO_FINAL_ANALYZER_STATE_ORACLE: NO
```

No rule in this source defines stable reduction, output ordering, or
`state_update_i` emission for a seven-slot Final image.
