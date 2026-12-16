# Code-check round 2, #430 (batch 69, store logs written sanitized)

## Checklist read

- index: in full.
- code-check-python.md: in full.
- code-check-r.md (by heading, 136 `###`): read "`tempfile()` lives in the session tempdir", "A `pkg::` call in a
  test", "Under `R CMD check`", "Long non-ASCII text", "Rscript reads a script as it runs", "`Rscript -e` supplies
  `--args`", "`system2(stdout = TRUE)` warns", "`on.exit()` at a script's top level never fires". 128 not read.
- code-check-shell.md (by heading, 77): read "A Python CLI redirected to a log", "`pipefail` fails". 75 not read.
- code-check-spatial.md: none read (101 headings; the diff touches nothing spatial).
- code-check.md (39 `###`): the prose of every H3 under `## Mechanisms`, table rows skipped, and "Documentation
  Staleness". The other standalone rules not read.
- index, diff and changed files read from file.

## Checks run (in a clone of the committed branch)

- `devtools::test(filter = "run_ledger")` with `NOT_CRAN=true`: passes.
- The 265 committed logs under `scripts/logs/rag/` dated from 20261016: no login name, no dashed home, no
  per-user temp directory with anything identifying in it. The push, update and corpus-tag logs cleaned on this
  branch equal the filter's output on their originals. The build log's second cleaning replaced the path prefix only.
- Round 1's two fixes hold: the widened predicate catches both added forms, and no comment in the changed code says
  the guard runs on CI.
- `python3 -I data-raw/public_sweep.py tree`: exits 1, on the finding below.

## Findings

- **[severity: security]** `planning/active/progress.md`:13 and :17 (committed with the branch's baseline, outside
  - Fixed: the two lines reworded; `public_sweep.py tree` then exits 0.
  the diff this round was given). Both lines carry a home-relative local checkout path. The repo is public,
  `CLAUDE.md` says `planning/` carries no home paths from 2026-10-16, and the public sweep's `tree` mode fails on
  these two lines (`local_path`), so the plan's Phase 2 sweep will not pass as the branch stands. Archiving the file
  would exempt it from the sweep but leave the text public. Reword both lines to name the repo and branch only.
  - **Rule:** none
