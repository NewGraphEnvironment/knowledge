## Checklist read

- code-check-python.md: in full.
- code-check-r.md: 11 headings read (Tests that silently do not run; testthat counts an uncaught error under `error`; A `skip_if_not()` skips only its own block; Under `R CMD check`; `expect_message` checks only the first condition; `tempfile()` lives in the session tempdir; Rscript reads a script as it runs; `system2(stdout = TRUE)` warns; `Rscript -e` supplies `--args`; `normalizePath()`; `load_all()` runs every `.R` in `data/`), 125 not read.
- code-check-shell.md: 4 headings read (Diagnose env/PATH problems; Parallel writers sharing one output file; A Python CLI redirected to a log; `aws s3` progress lines), 73 not read.
- code-check-spatial.md: 0 headings read, 101 not read (the diff uses no spatial tool).
- code-check.md: the prose of all 14 H3s under Mechanisms, plus Secrets in Committed Files, Documentation Staleness, An assertion that matches an interpolated value, Test the cold/create path, "Public bucket"; 20 not read.
- index, diff and changed files read from file.

## Clean

No issues found.

What was checked:

- **Logs under `scripts/logs/rag/` changed on the branch (16 files).** `.knw_log_leaks()` returns no line for any of them, `data-raw/public_sweep.py` (`tree` and `commits` modes) reports no hits, and a separate grep for user paths, addresses, credentials and private repository names found nothing private. The four `374` logs equal their versions on the merge base with duckdb's notice dropped and, in the build log, the session scratch prefix rewritten.
- **Rebuild claims against the committed logs.** The four document counts, chunk counts before and after, all-`ok` check rows, 0 added and 0 dropped, and members left out (identical lists to the previous updates) all agree. The per-document word measure and the equality of manifest entry and local file cannot be read from the logs, and were not checked (`data/rag/` was not opened).
- **Sentences added to CLAUDE.md and scripts/README.md** agree with `R/run_ledger.R`, the two scripts and the guard test.
- **Tests.** `tests/testthat/test-run_ledger.R` in a clone: 60 pass, 0 failed, 0 errors, 0 skips, in both the default locale and `LC_ALL=C`. The two lint fixes change only layout and comment wrapping.
