# Code-check round 2: #496

## Checklist read

- `code-check-python.md`: in full (the diff has no Python).
- `code-check.md`: the prose of all 14 sections under "Mechanisms", table rows skipped; also "Documentation Staleness",
  "Secrets in Committed Files", "An assertion that matches an interpolated value cannot see the claim around it" and "Do
  not edit files a long test run is reading". 21 of 39 headings not read.
- `code-check-r.md`: 24 of 137 headings: "`on.exit()` at a script's top level never fires"; "A `data-raw/` script must load
  the source tree, not the installed package"; "`lintr` also resolves against the installed package, not the source tree";
  "Tests that silently do not run"; "testthat counts an uncaught error under `error`, not `failed`"; "Under `R CMD check`,
  tests run from a temp dir against the INSTALLED package"; "`deparse(body(f))` excludes formal defaults, so a body scan
  cannot see a default"; "A `pkg::` call in a test passes `devtools::test()` and fails `R CMD check` if `pkg` is
  undeclared"; "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it
  never fires"; "`clusterApply()` returns `NULL` for no tasks, not an empty list"; "A `function(...)` mock hides arguments
  the real callee no longer accepts"; "Read-back shape must match write-back shape"; "Regenerated binaries churn git even
  when nothing changed"; "`identical()` on two reader results tests the reader, not the file"; "CSV whitespace: `trim_ws`
  and `strip.white` do not do what the name suggests"; "`expect_false(identical(x, y))` cannot fail when the two are
  different types"; "`tolerance` in testthat is RELATIVE, so it pins a published figure far more loosely than it looks";
  "Forked `parallel::mclapply()` workers segfault in `glm.fit` under macOS Accelerate BLAS"; "Rscript reads a script as it
  runs, so never edit a script while a run of it is in flight"; "`strsplit()` drops a trailing empty field, so a trailing
  separator vanishes"; "`paste()` with a zero-length argument returns length ONE, not zero"; "`sample.int(prob =)` without
  replacement is not a probability-proportional draw, so weighting its result again double-counts"; "`trace(exit =)` also
  fires when the function raises, and `returnValue()` then has no value"; "A `skip_if_not()` skips only its own
  `test_that()` block". 113 not read.
- `code-check-shell.md`: "git pathspec excludes: use the long form", "Git plumbing calls whose default answers a different
  question", "Diagnose env/PATH problems in the shell that actually runs, not the ambient one", "`git diff a..b` compares
  TIPS; a change on `a` shows up as the branch's". 73 of 77 not read.
- `code-check-spatial.md`: none of 103 read; the diff has no spatial code.
- index, diff and changed files read from file (of the changed files, the parts the diff touches and the code around them)

## Findings

- **[severity: fragile]** data-raw/tune_worker_history_check.R:83: part (b) compares #203's fixed logs of 2026-12-20 with
  `data/tune/<key>_honest.csv` as it stands in the working tree, while parts (a) and (c) read their tables at a commit. A
  promotion rewrites the `_honest.csv` files, so after the next one a rerun stops with "past workers differ from the
  checkout's code: nested check ...", which would be false: only the published table moved. Shown in a copy: with chinook
  rearing's table from the promotion before the published one (`91ae2f5d`) in place, the script reports "same rules FALSE,
  largest difference 9", gives the verdict "DIFFERS at nested check CH_rear" and exits 1. Today's result is right. Reading
  the table at the published run's commit (`4dee2e2a`), as part (c) does with `snap_commit`, keeps it so. The header's
  lines 11 and 17 describe the same unpinned file.
  - **Rule:** code-check.md "The probe is broken before the world is" (its paragraph on a differential baseline expiring)

No other defect found in the fix, its tests, the history check or the records. No finding hits a sentence an earlier round
changed.

## What was checked

- **"No copy installed" comment.** Right. The new worker test was run on `origin/main`'s scorer and on the branch, each with
  and without an installed copy. With no copy the old scorer passes all 4 expectations; with 0.19.0 installed it fails 2 of
  the 4. The branch passes both ways.
- **Installed package.** With the branch installed in a scratch library, run from a directory with no source tree and with
  the check's two-core limit set, `test-tune_score.R` (202 expectations) and `test-compare_rules.R` (59) pass with no
  failure, error or skip, so `ls(asNamespace("knowledge"))`, `mget()` and `local_mocked_bindings()` with no `.package` work
  there. A full `R CMD check` was not run.
- **Cost of the environment.** `parLapply()` sends one task per worker, not one per rule. The function sent serialises to
  488 KB. A made-up grid of 300 rules on 10,000 visits with 2 workers took 11.8 s on the branch and 12.6 s on the old code
  (one run each), with identical deviances.
- **clusterExport's copies.** `.tune_score_wsg()` was the only code to export or read them. The cluster is made inside
  `knw_tune_score()` and stopped when it returns, so nothing else could rely on them.
- **History check.** Rerun unchanged in a copy: exit 0 and the committed log byte for byte. Its script was then altered in
  the copy, with nothing committed: a shift of 0.001 in one key's worker table, a missing deviance, and another snap-limit
  row each give DIFFERS and exit 1; a limit absent from the log stops it. No tune table under `data/tune/` or `grad_fwa/`
  changed after `eb7b382c` at a commit that did not also change a smoke table, so "at every commit holding both" holds. At
  `4dee2e2a` the seven Atlas-gradient grid tables are the same files as at `91ae2f5d`; that run's own log shows it scored
  them again on 12 workers, so its row stands.
- **Other clusters, read in full.** `0291`, `0293` and `0295` export their own functions by name and their workers call only
  those, base R and stats; `0297` exports `score_one` and `score_pat`; `0298` passes its SQL text and connection function as
  arguments. None of the five loads this package. `0322`, `0330`, `grayling_use.R`, `R/compare_rules.R` and
  `R/link_walks.R` are as `findings.md` says. No other parallel mechanism is used in `R/`, `scripts/`, `data-raw/` or
  `tests/`.
- **Prose.** `NEWS.md`, `scripts/README.md`, the script's header and the comments in code and tests were read against the
  code and hold, apart from the finding above. The commit dates in `findings.md` and the two moved line citations are right.
- **Private text.** Searched the added lines for home and temporary paths: none.
- Not checked: the full test suite, lint and `document()`, and the installed versions behind past runs.
