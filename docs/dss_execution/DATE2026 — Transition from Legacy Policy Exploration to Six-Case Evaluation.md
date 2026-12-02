# DATE2026 — Transition from Legacy Policy Exploration to Six-Case Evaluation

## 1. Purpose

This document records the transition of the DATE2026 DSS evaluation from the earlier broad policy/topology exploration to the current frozen **Six-Case thesis evaluation matrix**.

The purpose of this transition is to reduce the simulator and hardware design space to a small set of matched architectural comparisons that directly answer the thesis questions:

```text
1. Does spare sharing improve repairability over local-only repair?

2. How much does sharing topology matter?

3. How much does shared resource type matter?

4. How much does GROUP decision improve over EARLY decision?

5. What hardware/PPA cost is associated with these choices?
```

The Six-Case matrix is now the primary DATE2026 / thesis comparison framework.

---

# 2. Previous Stage — Broad Architecture Exploration

Earlier project phases intentionally explored a wider policy space.

The goals of that stage were:

```text
validate spare-sharing semantics
explore different sharing topologies
compare EARLY and GROUP decision behavior
compare GREEDY/GLOBAL-style solution policies
validate resource accounting
establish same-corpus simulation infrastructure
identify promising architectural directions
```

The simulator therefore supported more policy combinations than were ultimately needed in the thesis.

This stage was useful for architectural exploration, but retaining all exploratory cases in the final evaluation would:

```text
increase experiment complexity
make hardware matching difficult
mix architectural questions
make plots harder to interpret
and weaken the final comparison story
```

Therefore the broad simulator search space is no longer the main evaluation matrix.

Historical policies remain useful for regression and provenance, but they are not all first-class thesis cases.

---

# 3. Transition Principle

The project has moved from:

```text
explore many policy combinations
```

to:

```text
evaluate a small set of matched architectural contrasts
```

The current rule is:

```text
SIMULATOR ARCHITECTURE EXPLORATION = CLOSED

SIX-CASE STATIC EVALUATION = PRIMARY
```

The simulator mainline has already completed N=2/N=3/N=4 support and the 1k Six-Case development sweep. The project should therefore no longer reopen broad policy exploration without a specific research reason. 

---

# 4. Frozen Six-Case Matrix

The current six thesis cases are:

```text
1. G2X2_RC_EARLY
2. G2X2_RC_GROUP

3. G2X2_R_EARLY
4. G2X2_R_GROUP

5. L1X4_R_EARLY
6. L1X4_R_GROUP
```

In addition:

```text
local_no_sharing
```

is retained as the non-sharing baseline.

This six-case matrix is authoritative for the current group-level DSS evaluation.

---

# 5. Meaning of the Six Cases

The six cases separate three architectural dimensions.

## Dimension A — Solution policy

```text
EARLY
vs
GROUP
```

EARLY commits decisions during the per-SA processing sequence.

GROUP retains candidate information and performs the final choice at group level.

This comparison asks:

```text
How much additional repairability does delayed group-level decision provide?
```

and later:

```text
What hardware cost is paid for that additional flexibility?
```

---

## Dimension B — Shared resource type

Matched comparison:

```text
G2X2_RC
vs
G2X2_R
```

G2X2_RC uses the frozen directional row/column sharing structure.

G2X2_R preserves the same G2X2 graph but changes the shared resource type to ROW-only.

This comparison isolates:

```text
resource-type effect
```

as far as possible while keeping the topology matched.

---

## Dimension C — Sharing topology

Matched comparison:

```text
G2X2_R
vs
L1X4_R
```

Both use ROW-only sharing.

The topology differs:

```text
G2X2_R:
closed four-SA sharing structure

L1X4_R:
open A -> B -> C -> D chain
```

This comparison isolates:

```text
topology/connectivity effect
```

without simultaneously changing the shared resource type.

---

# 6. Why the Matrix Uses G2X2_R as the Bridge

`G2X2_R` is deliberately included because it forms a bridge between the original RC structure and the L1X4 topology.

The comparison chain becomes:

```text
G2X2_RC
   |
   | resource type
   v
G2X2_R
   |
   | topology
   v
L1X4_R
```

Therefore two important effects can be separated:

```text
G2X2_RC vs G2X2_R
    -> resource-type effect

G2X2_R vs L1X4_R
    -> topology effect
```

Each architecture is then evaluated under:

```text
EARLY
and
GROUP
```

which provides the six cases.

---

# 7. Current Static Policy Contracts

## G2X2_RC

The final archive remains the authoritative implementation/reference.

Frozen directed resource relationships are:

```text
B -> A
D -> B
A -> C
C -> D
```

with mixed ROW/COLUMN resource semantics defined by the final archive.

The final G2X2_RC RTL is frozen and should not be modified.

---

## G2X2_R

G2X2_R preserves the final archive donor topology.

Authoritative donor ring:

```text
B -> A -> C -> D -> B
```

All shared resources are ROW.

For N=2:

```text
R  -> 1R2C
L  -> 2R2C
RB -> 2R2C
B  -> 3R2C
```

LOCAL and RELEASE_BORROW are distinct physical actions while sharing the same 2R2C analyzer result.

The current RTL therefore uses:

```text
3 dense analyzer configs
12 dense result entries
60-bit result storage
81 static global paths
```

without changing the underlying GROUP architecture.

---

## L1X4_R

Topology:

```text
A -> B -> C -> D
```

ROW-only sharing.

There is no:

```text
D -> A
reverse sharing
transitive sharing
re-lending
```

Static action masks are topology dependent.

This case is used to expose the impact of reduced connectivity relative to G2X2_R.

---

# 8. Simulation Status at the Transition

The Six-Case simulator currently supports:

```text
N = 2
N = 3
N = 4
```

The development sweep uses:

```text
F_GROUP =
8,12,16,20,24,28,32,36,40,44,48
```

with completed 1k-group data under:

```text
tmp/date2026/6case_1k/
```

organized as:

```text
n2/
n3/
n4/
```

The Six-Case simulation workflow is therefore operational and no longer only conceptual.

---

# 9. Current Repair-Rate Observations

The current data supports several preliminary architectural observations.

First:

```text
sharing > local-only
```

in the transition region, confirming that redistribution of stranded spare capacity improves repairability.

Second:

```text
G2X2_R vs L1X4_R
```

generally shows a clearer difference than:

```text
G2X2_RC vs G2X2_R
```

which indicates that sharing topology/connectivity is currently a stronger design variable than the exact shared resource type.

Third:

```text
GROUP > EARLY
```

provides an additional but comparatively smaller residual gain in repairability.

These are architectural trends rather than universal mathematical ordering claims.

---

# 10. RC vs R Forensic Closure

An apparent question in the Six-Case results was why:

```text
G2X2_R_GROUP
```

sometimes showed a slightly higher repair rate than:

```text
G2X2_RC_GROUP
```

despite RC sharing supporting both resource types.

A targeted frozen-corpus forensic replay was therefore performed.

Results:

```text
FORENSIC_RECORDS = 163

REPLAY_OUTCOME_MISMATCHES = 0
SUCCESS_METADATA_MISMATCHES = 0
STATIC_ORACLE_MISMATCHES = 0
```

Root causes:

```text
ROW_RESOURCE_ADVANTAGE_R       = 67
COLUMN_RESOURCE_ADVANTAGE_RC  = 49
PER_SA_CONFIG_FEASIBILITY     = 47
```

Paired-class mapping:

```text
ROW_RESOURCE_ADVANTAGE_R:
67 R_ONLY
0 RC_ONLY

COLUMN_RESOURCE_ADVANTAGE_RC:
0 R_ONLY
49 RC_ONLY

PER_SA_CONFIG_FEASIBILITY:
36 R_ONLY
11 RC_ONLY
```

No path-priority or additional global resource-legality effect was observed.

---

# 11. Interpretation of RC vs R

The forensic RCA does not support the statement:

```text
R is universally superior to RC
```

nor:

```text
RC is universally superior to R
```

Instead, RC and all-row sharing resolve different local bottlenecks.

R_GROUP wins fault groups where the limiting condition benefits from additional ROW capacity.

RC_GROUP wins other fault groups where its directional COLUMN resource is useful.

Therefore the aggregate difference between RC and R at a given N/F_GROUP operating point is the net balance of opposing resource-type advantages.

This makes resource type:

```text
real
but workload-dependent
```

rather than a universally dominant architectural choice.

---

# 12. Why Broad Policy Exploration Is Now Closed

The current Six-Case matrix is sufficient to answer the major architectural questions independently:

```text
local vs sharing
resource type
topology
EARLY vs GROUP
hardware cost
```

Continuing to expand the simulator policy matrix would add experiment count without directly strengthening these matched comparisons.

Therefore:

```text
NEW BROAD POLICY EXPLORATION:
NOT CURRENTLY AUTHORIZED
```

Historical policy implementations remain available for:

```text
regression
oracle checking
provenance
debugging
```

but are not automatically promoted into the primary thesis evaluation.

---

# 13. Hardware Evaluation Transition

The project has also moved from simulator-only Six-Case validation to matched hardware realization.

Frozen/reference hardware already exists for:

```text
G2X2_RC_GROUP
G2X2_RC_EARLY
```

The new rollout order is:

```text
1. G2X2_R_GROUP
2. L1X4_R_GROUP
3. G2X2_R_EARLY
4. L1X4_R_EARLY
```

This order was selected because it produces the two most important hardware comparisons first:

```text
G2X2_RC_GROUP
vs
G2X2_R_GROUP
```

followed by:

```text
G2X2_R_GROUP
vs
L1X4_R_GROUP
```

These isolate resource-type and topology effects before completing the EARLY pair.

---

# 14. Matched Hardware Methodology

Every new RTL case follows:

```text
semantic specification
-> RTL
-> directed verification
-> 1000-vector C++ lockstep
-> synthesis
```

Required:

```text
lockstep mismatches = 0
```

before synthesis.

The intent is to ensure PPA numbers compare architectures with verified identical simulator/RTL semantics rather than approximate implementations.

---

# 15. Current G2X2_R_GROUP Hardware Status

The first new Six-Case hardware case is:

```text
G2X2_R_GROUP
```

It is implemented as a minimal-delta derivative of the final G2X2_RC_GROUP architecture.

Current structural properties:

```text
Donor ring:
B -> A -> C -> D -> B

Dense analyzer configs:
1R2C / 2R2C / 3R2C

Action-to-config:
R  -> 1R2C
L  -> 2R2C
RB -> 2R2C
B  -> 3R2C

Dense result entries:
12

Result storage:
60 bits

Collect cycles:
12

Static paths:
81

LOCAL/RB duplicate storage:
none
```

Analyzer mathematics, PatternID semantics, group solver, donor ring, and external protocol remain unchanged.

Therefore:

```text
ARCHITECTURAL_CHANGE = NONE
```

relative to the intended minimal-delta transformation.

---

# 16. New Evaluation Story

The Six-Case evaluation now provides a cleaner thesis narrative:

```text
LOCAL-ONLY
    |
    | sharing benefit
    v
DSS

DSS architecture:
    |
    +-- resource type:
    |     RC vs R
    |
    +-- topology:
    |     G2X2 vs L1X4
    |
    +-- solution policy:
          EARLY vs GROUP

            |
            v

Repair-rate benefit
+
Hardware/PPA cost
```

This makes it possible to separate the effect of each design decision rather than comparing many heterogeneous policies simultaneously.

---

# 17. Emerging Design Interpretation

The current evidence suggests the following hierarchy:

```text
1. Spare sharing recovers stranded local redundancy.

2. Sharing topology/connectivity has a visible effect on repairability.

3. Shared resource type has a smaller, workload-dependent effect.

4. GROUP decision provides a residual repairability gain beyond EARLY.

5. Hardware synthesis determines whether these gains justify the
   additional implementation cost.
```

The final statement remains incomplete until all new Six-Case RTL PPA points are closed.

---

# 18. Current Project State

```text
SIXCASE_SIMULATOR:
COMPLETE

N2/N3/N4_SUPPORT:
COMPLETE

1K_SIXCASE_SWEEP:
COMPLETE

RC_vs_R_FORENSIC_RCA:
CLOSED

G2X2_RC_GROUP_RTL/PPA:
COMPLETE

G2X2_RC_EARLY_RTL/PPA:
COMPLETE

G2X2_R_GROUP:
FUNCTIONAL / SYNTHESIS CLOSURE IN PROGRESS

L1X4_R_GROUP:
NEXT

G2X2_R_EARLY:
PENDING

L1X4_R_EARLY:
PENDING
```

---

# 19. Mainline Going Forward

The DATE2026 / thesis project should now prioritize:

```text
G2X2_R_GROUP PPA closure
        ->
L1X4_R_GROUP PPA closure
        ->
G2X2_R_EARLY PPA closure
        ->
L1X4_R_EARLY PPA closure
        ->
Six-Case matched repair-rate/PPA analysis
        ->
paper/thesis figures and discussion
```

Broad simulator policy exploration should remain frozen unless a specific unresolved scientific question requires reopening it.

---

# 20. Final Transition Statement

The project has transitioned from a broad DSS policy-search phase to a six-case matched architecture evaluation.

The new Six-Case framework is designed to independently expose:

```text
sharing benefit
resource-type effect
topology effect
solution-policy effect
hardware cost
```

while keeping the simulator corpus, spare budget, and implementation methodology controlled.

This Six-Case matrix is now the primary experimental framework for the DATE2026 paper and corresponding master-thesis evaluation.