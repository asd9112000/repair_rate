# E3 functional runner — documented dry run only

`e3_functional_runner.py` has one purpose in the current phase: verify a
selected retained RTL closure and fixed-mask input, then write a case-local
future-build plan. It does not invoke Verilator, a C++ compiler, a simulator,
DC, or any other EDA tool.

## Supported scope

Only `P0`, `P5`, `P6`, and `P7` are accepted. The runner reads each snapshot's
retained `provenance/SOURCE_SHA256.csv`; it does not use a historical worktree
or an absolute historical source path. The required fixed mask is
`experiments/E3_n3_pipeline/shared_data/N3_RC_GROUP_FIXED_MASK_EQUIVALENCE.csv`
with SHA-256
`82015c82a1b6053b027c28cd7ccea108f2934ffbaeb9ded1cd4d79ba48a32d61`.

Run from the delivery repository with a new, case-local output directory:

```bash
python3 experiments/E3_n3_pipeline/workflow/functional/e3_functional_runner.py \
  --snapshot P6 \
  --fixed-mask experiments/E3_n3_pipeline/shared_data/N3_RC_GROUP_FIXED_MASK_EQUIVALENCE.csv \
  --expected-fixed-mask-sha256 82015c82a1b6053b027c28cd7ccea108f2934ffbaeb9ded1cd4d79ba48a32d61 \
  --output-root /home/asd9112000/DATE2026_HANDOFF_RUNS/E3/<new-case-directory> \
  --dry-run
```

Replace `P6` only with `P0`, `P5`, or `P7`. The output root must be a new child
of `/home/asd9112000/DATE2026_HANDOFF_RUNS/E3/`; the approved parent is created
on first dry-run, while existing case paths and external paths are rejected.

## Generated-header and future execution policy

The retained closure does not include generated Verilator headers. The dry-run
records them as `GENERATED_BUILD_OUTPUT_NOT_CREATED`, with the future producer,
ordered source inputs, planned case-local output location, consumers, and the
validation that a future authorized phase must complete. It neither creates a
header nor substitutes a historical generated file.

`--execute` is intentionally fail-closed. Future execution requires separately
authorized Verilator and C++17 compiler availability, validation of generated
model/header names and include paths, and confirmation of the planned external
runtime layout. No functional build or simulation has run. P0/P5 comparison is
still `NOT_COMPARED`; P6/P7 parser/comparison remains unimplemented.
