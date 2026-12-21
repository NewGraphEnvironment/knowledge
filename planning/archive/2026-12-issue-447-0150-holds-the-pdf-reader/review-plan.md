# Plan review for #447, 2026-12-20

Blockers raised: 0
Owner forks: 1

A `Plan` agent read the drafted plan against the issue, its comment and the code. Core assumption checked and holding:
ragnar starts its `mirai` workers inside the build or update call, they inherit a `Sys.setenv()` made before it, and
reticulate runs `uv tool run` afresh in each process.

## Findings and verdicts

1. Gap: the output could say a reader is held when a caller's value holds none. **Folded** (Phase 1): the output says
   `0150` adds nothing to a caller's value, and says the reader is not held where no file of it names `markitdown`;
   the value is split on spaces before any file name is taken.
2. Gap: a caller's own missing file or split path breaks `markitdown` in every worker, and cred then reads with
   `pdftools` and builds (probed: `uv tool run` fails on both; cred's ingest catches the read error). **Folded**
   (Phase 1): stop when an entry of the value that is not a URL does not exist.
3. Gap: nothing confirms that 0.1.5 resolved. **Folded** as wording: the script reports what it set, not what was
   read. **Declined**: a preflight reading the version, which would start Python in the script's own process for a
   failure cred already prints a message about.
4. Acceptance: no test shows `0150` calls the helper. **Folded** (Phase 1), on the source-order pattern in
   `tests/testthat/test-env_flag.R`.
5. Acceptance: the worker probe could read the wrong Python or a reused worker. **Folded** (Phase 2): the worker loads
   ragnar first, each answer runs in its own process, from the repo root. The claim that `~/.Renviron` sets
   `RETICULATE_PYTHON` did not reproduce (no line starts with that name).
6. Acceptance: the end-to-end proof named no article, and the smallest collection holding the measured one is large.
   **Folded** (Phase 2): build on one citation key with `crd_store_build()` after the helper, and run `0150` once on a
   small collection to see its line.
7. Gap: "removed when cred's issue is done" is too loose, since that issue can close by only recording the version.
   **Folded** (Phase 1): removed when cred holds the reader's version.
8. Assumption: uv's two failures were probed with `uv pip compile`. **Checked**: `uv tool run` gives the same two
   errors (findings.md).
9. Gap on open decision 1 (owner fork). (a) is the plan; (b) drops Phases 1 to 3 and leaves #447 open. A third shape,
   stopping when the variable is unset, is not in the issue and is **declined**.

## Files the plan names

```
scripts/0150-store.R
scripts/uv_constraints.txt
scripts/README.md
R/pdf_reader.R
R/zot_check_files.R
tests/testthat/test-pdf_reader.R
tests/testthat/test-env_flag.R
tests/testthat/test-run_ledger.R
tests/testthat/test-zot_check_files.R
research/pdf_reader.md
CLAUDE.md
NEWS.md
data-raw/public_sweep.py
```
