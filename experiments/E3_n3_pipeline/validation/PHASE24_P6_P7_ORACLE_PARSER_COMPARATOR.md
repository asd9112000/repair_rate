# Phase 24 P6/P7 historical-evidence parser and comparator

## Delivered interface

`workflow/ppa/e3_p6_p7_oracle.py` implements the versioned V1 parser and
comparator contract. It parses eight selected hash-locked P6/P7 raw QoR reports
and two selected tracked timing-summary CSV artifacts after inventory size and
SHA-256 verification. The seven retained P6/P7 tracked summary/latency
artifacts are counted and retained; five are intentionally outside the bounded
PPA parser input set.

Every parsed record includes snapshot, source path, source SHA-256, field
identity, raw text or direct parsed value, explicit unit where present, parse
status, provenance, comparison eligibility, and environment status.

## Comparison boundary

The V1 contract has 8 exact-comparison field definitions and 7
tolerance-required field definitions. All 15 require compatible historical and
current environment identity before a numerical conclusion. The 15 direct raw
QoR field definitions are preserved as `NOT_COMPARED` because those reports are
`HASH_LOCKED_RAW_REPORT_PROVENANCE_UNRESOLVED` and do not establish the needed
comparison environment.

The comparator rejects incompatible units, emits `TOLERANCE_REQUIRED` rather
than inventing a tolerance, emits `ENVIRONMENT_UNRESOLVED` for insufficient
identity, and preserves `NOT_COMPARED` outside the contract.

No P6/P7 current-environment synthesis table exists in this phase. No PPA
match, historical-equivalent PPA reproduction, historical raw-report source
provenance resolution, DC synthesis, or numerical agreement is claimed.
