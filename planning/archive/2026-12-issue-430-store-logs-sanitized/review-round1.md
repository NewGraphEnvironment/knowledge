# Code-check round 1, #430 (batch 69, store logs written sanitized)

## Checklist read

- index: in full.
- code-check-python.md: in full.
- code-check-r.md (by heading, 136 `###`): read "`on.exit()` at a script's top level never fires", "A `data-raw/`
  script must load the source tree", "Tests that silently do not run", "testthat counts an uncaught error",
  "A `skip_if_not()` skips only its own block", "Cross-function consistency", "Under `R CMD check`",
  "`file(open = "wb", encoding = )`", "Long non-ASCII text", "`tempfile()` lives in the session tempdir",
  "Rscript reads a script as it runs", "`system2(stdout = TRUE)` warns", "`load_all()` refuses". 123 not read.
- code-check-shell.md (by heading, 77): read "Reading a file line-by-line", "Parallel writers sharing one output
  file", "BSD vs GNU sed/grep", "macOS awk", "macOS `sed` dies on an invalid byte", "A Python CLI redirected to a
  log". 71 not read.
- code-check-spatial.md: none read (101 headings; the diff touches nothing spatial).
- code-check.md: the prose of every H3 under `## Mechanisms`, table rows skipped. The other headings not read.
- Index, diff and changed files read from file.

Run in a clone: `devtools::test(filter = "run_ledger")` passes (UTF-8 locale); a real
`ACTION=check STORE=<missing>` with `LOG=` writes a clean log and exits 1; the duckdb notice is dropped under `C`
and `en_US.UTF-8`; pillar-truncated home paths do not survive. `data-raw/public_sweep.py` did not finish inside my
time limit, so it is not checked here.

## Findings

- **[severity: security]** `scripts/logs/rag/20261215_0150_374_build_fraser.log` and `R/run_ledger.R`
  (`.knw_log_leaks`) — one of the cleaned logs still holds per-user paths in a form the filter does not recognise, so
  the guard passes over it. Widen the predicate, add fixtures with made-up names, and clean the lines.
  (Wording shortened by the session for the committed copy.) Fixed.
  - **Rule:** code-check.md "A proxy is not the property" ; code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `R/run_ledger.R`:154-155 (comment) and `tests/testthat/test-run_ledger.R`:217-221. The
  comment says another account's home is matched "so CI, whose home is not the operator's, sees it too", and
  findings.md says the guard runs on CI. It does not: R-CMD-check runs the installed tarball and `.Rbuildignore`
  has `^scripts$`, so the committed-log test skips there, and the pkgdown workflow runs only the navbar test. A
  leaky log piped by hand is caught only if somebody runs `devtools::test()` from a source tree. Either run this
  test from a source checkout in CI or correct the comment (and do not rely on it in the PR body). Fixed: comment
  corrected.
  - **Rule:** code-check-r.md "Tests that silently do not run" ; code-check-r.md "Under `R CMD check`, tests run from a temp dir against the INSTALLED package"

## Note (not a finding for CI)

Under `LC_ALL=C` two of the new tests fail: the cut-path test (`identical()` differs only in the string's encoding
mark) and the whole-run test (`deparse()` of the notice fixture writes `<U+2139>` into the stub, so the filter
refuses it). The filter itself behaved correctly under `C` with duckdb's real notice. CI runs a UTF-8 locale.
