# E3 functional runner — controlled execution enabled, not yet run

`e3_functional_runner.py` has one purpose in the current phase: verify a
selected retained RTL closure and fixed-mask input, then write a case-local
future-build plan. `--execute` is now a bounded future execution path, but no
Verilator, C++ compiler, simulator, DC, or other EDA tool has run in this
phase.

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

## Controlled future execution

The future command has the same fixed inputs and only replaces `--dry-run`
with `--execute`:

```bash
python3 experiments/E3_n3_pipeline/workflow/functional/e3_functional_runner.py \
  --snapshot P6 \
  --fixed-mask experiments/E3_n3_pipeline/shared_data/N3_RC_GROUP_FIXED_MASK_EQUIVALENCE.csv \
  --expected-fixed-mask-sha256 82015c82a1b6053b027c28cd7ccea108f2934ffbaeb9ded1cd4d79ba48a32d61 \
  --output-root /home/asd9112000/DATE2026_HANDOFF_RUNS/E3/<new-case-directory> \
  --execute
```

The runner accepts no compiler, Verilator, include-path, shell, or old-worktree
override. Before dispatching its two fixed `shell=False` argument vectors, it
writes the source hashes, C++ input hashes, fixed-mask identity, generated-header
contract, and exact command vectors into the new runtime directory. It stages
the fixed mask only under that directory. P0, P5, P6, and P7 are the complete
supported scope.

## Generated-header and future execution policy

The retained closure does not include generated Verilator headers. The runner
records them as `GENERATED_BUILD_OUTPUT_NOT_CREATED`, with the controlled
producer, hashed inputs, planned case-local output location, consumers, and the
validation that a future execution phase must complete. It neither creates a
header during dry-run nor substitutes a historical generated file.

Current status is `DOCUMENTED_EXECUTION_NOT_YET_RUN`. A future actual execution
requires a qualified Verilator installation and its C++17 compiler, validation
of generated model/header names and functional output, and confirmation of the
external runtime layout. No functional build or simulation has run. P0/P5
comparison is still `NOT_COMPARED`; P6/P7 parser/comparison remains
unimplemented.
