# DATE2026 Reproducible Delivery

## Status

This delivery repository is **in progress**.  It was initialized from an
independent, parentless Git root so that its history is not an ancestry claim
about any earlier worktree.  Delivery-local provenance manifests identify the
source and evidence commitments for each authorized import.

## Delivery boundary

E0 and E3--E5 remain **PLANNED**. E2 hardware-optimization ablation source and historical evidence have been imported as **IMPORTED_UNVALIDATED** and **EVIDENCE_RETENTION_ONLY**; no delivery-local E2 execution or validation has been performed. E6 priority-sensitivity source, selected historical evidence, and provenance have also been imported as **IMPORTED_UNVALIDATED**; no E0--E6 result has been newly validated from this tree. Historical evidence documents the earlier record; new validation outputs must be generated and recorded separately when an approved delivery flow runs.

Runtime outputs are kept outside Git.  The approximately 14 GB R3 raw data
remains external, and the intended 1k subset has not been imported or
validated here.  Required tools, versions, and commands are
`TO_BE_VERIFIED` when a later reproduction gate is authorized.

See [the experiment index](docs/EXPERIMENT_INDEX.md) and
[the reproducibility boundary](docs/REPRODUCIBILITY.md) for the frozen
planning record.  The E6 import boundary is documented in
[the E6 README](experiments/E6_priority/README.md). E2 retention scope and its non-executable boundary are in [the E2 README](experiments/E2_hardware_optimization/README.md).
