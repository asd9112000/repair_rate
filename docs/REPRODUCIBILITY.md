# Reproducibility Boundary

## Historical record and future generation

This tree separates original and reconstructed flows.  Historical source and
evidence are to be identified by explicit commit-SHA manifests before import.
Generated runtime outputs are a later reproduction product, not historical
evidence, and remain outside this Git worktree.

Dependency closure must be established per imported unit.  Earlier worktrees
remain isolated references; they are neither parents of this repository nor
places to run the delivery flow.  The external 100k data set is distinct from
the intended 1k subset.  Neither data set is imported or validated by this
initialization.

## Future validation gates

G0, G1, G2, G3, G4, G5, and G6 are reserved future validation gates.  Their
acceptance criteria, actual commands, tool versions, library versions, and
runtime environments are all `TO_BE_VERIFIED` until each gate is explicitly
authorized and recorded.  No gate has run from this tree.

When a gate is approved, its record must state the exact source/evidence
commit SHAs, dependency-closure result, command line, tool versions, input
identity, output location, and pass/fail result.  The record must not
substitute a historical run for a newly generated runtime result.
