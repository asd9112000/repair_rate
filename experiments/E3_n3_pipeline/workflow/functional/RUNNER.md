# E3 functional runner — controlled execution enabled, retry pending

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
override. Before dispatching its three fixed `shell=False` argument vectors, it
writes the source hashes, C++ input hashes, fixed-mask identity, generated-header
contract, and exact command vectors into the new runtime directory. It stages
the fixed mask only under that directory. P0, P5, P6, and P7 are the complete
supported scope.

In execute mode, before Verilator is dispatched, the runner creates exactly
`<case>/generated_headers`, the case-local parent of the configured
`<case>/generated_headers/verilator` Mdir. It does not create the Mdir itself
or any generated header during dry-run. The generated build tree remains below
the caller-selected external runtime root and is never committed.

## Verilator 4.028-compatible producer contract

Phase 22 showed that `--binary` is rejected by the installed Verilator 4.028
option parser before RTL elaboration. The controlled producer instead uses
three repository-defined `shell=False` argument vectors: `verilator --cc --sv`
with `--Mdir`, verified RTL, `--exe` C++ harness inputs, and `-CFLAGS`; then
`/usr/bin/make -s -C <runtime-Mdir> -f V<top>.mk`; then the generated runtime
binary with the approved `1000` argument. The generated headers, Makefile,
objects, and executable remain below
`<case>/generated_headers/verilator`; the binary runs from the case-local
fixed-mask staging cwd.

## Generated-header and future execution policy

The retained closure does not include generated Verilator headers. The runner
records them as `GENERATED_BUILD_OUTPUT_NOT_CREATED`, with the controlled
producer, hashed inputs, planned case-local output location, consumers, and the
validation that a future execution phase must complete. It neither creates a
header during dry-run nor substitutes a historical generated file.

Current status is `DOCUMENTED_EXECUTION_NOT_YET_RERUN`. Phase 22 recorded the
first controlled attempt as `FAIL`: Verilator 4.028 rejected `--binary` before
a build product or simulation existed. The compatible contract is documented
and fake-subprocess tested only; a separately authorized phase is required
before a new execution root is attempted. P0/P5 comparison is still
`NOT_COMPARED`; P6/P7 parser/comparison remains unimplemented.

Phase 23 attempted that compatible contract and failed because the runner did
not create the parent of the case-local `--Mdir` before Verilator generated
output. No Make/C++ or binary stage was reached. A future authorized runner
patch must establish that runtime-local parent before dispatch, followed by a
new execution root and fresh preflight.
