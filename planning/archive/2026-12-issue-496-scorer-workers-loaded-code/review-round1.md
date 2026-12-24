# Code-check round 1: #496

## Checklist read

- `code-check-python.md`: in full (the diff has no Python).
- `code-check.md`: the prose of all 14 sections under "Mechanisms", table rows skipped; also "Documentation Staleness",
  "Secrets in Committed Files" and the start of "An assertion that matches an interpolated value cannot see the claim
  around it". 22 other headings not read.
- `code-check-r.md`: 17 of 137 headings, each to its first 1,800 characters, so the longer ones not in full: "`on.exit()`
  at a script's top level never fires"; "A `data-raw/` script must load the source tree, not the installed package";
  "`lintr` also resolves against the installed package, not the source tree"; "Regenerated binaries churn git even when
  nothing changed"; "Tests that silently do not run"; "testthat counts an uncaught error under `error`, not `failed`";
  "`identical()` on two reader results tests the reader, not the file"; "Under `R CMD check`, tests run from a temp dir
  against the INSTALLED package"; "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests";
  "`deparse(body(f))` excludes formal defaults, so a body scan cannot see a default"; "`expect_false(identical(x, y))`
  cannot fail when the two are different types"; "`tolerance` in testthat is RELATIVE, so it pins a published figure far
  more loosely than it looks"; "A `pkg::` call in a test passes `devtools::test()` and fails `R CMD check` if `pkg` is
  undeclared"; "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it
  never fires"; "Forked `parallel::mclapply()` workers segfault in `glm.fit` under macOS Accelerate BLAS";
  "`clusterApply()` returns `NULL` for no tasks, not an empty list"; "A `function(...)` mock hides
  arguments the real callee no longer accepts". 120 not read.
- `code-check-shell.md`: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "git pathspec
  excludes: use the long form", "Git plumbing calls whose default answers a different question" (in part), "A `git push`
  can land and still report failure, so confirm the ref rather than the exit code". 73 not read.
- `code-check-spatial.md`: none of 103 read; the diff has no spatial code.
- index, diff and changed files read from file (of the changed files, the parts the diff touches and the code around them)

## Findings

No defect found in the fix, its tests or the history check. Three statements in the records are wrong or incomplete:

- **[severity: fragile]** planning/active/progress.md:104: "seven commits' tables" is false. The check's log lists seven
  sets of tables at five distinct commits (`eb7b382c`, `5500b94a`, `b573db4b`, `91ae2f5d`, `4dee2e2a`); two commits
  appear twice, once for each directory. Issue #496's body, under "Past runs", repeats it: "At all seven commits holding
  both tables".
  - **Rule:** code-check.md "One fact derived twice"
- **[severity: fragile]** planning/active/findings.md:63: "All twelve cells ran in one process" is false.
  `data-raw/snap_limit_sensitivity.R` runs six cells (three near limits by two code limits, its own heading "the six
  cells"). Its CSV has twelve rows because each cell scores two keys. The same row uses "cell" for a pair of limits.
  - **Rule:** code-check.md "One fact derived twice"
- **[severity: fragile]** planning/active/findings.md:31-38: the table by installed version leaves out `8a204611` to before
  `9d8f1369` (2026-10-23 11:16 to 13:35), and its fourth row names `9d8f1369` alone, where every install from it to before
  `fa638f24` stops the same way. At `8a204611` the package has no `.tune_glm_fe()` and its `.tune_group_dev()` is today's
  (compared by parsing the file at each commit), so a worker would have run the checkout's solver with today's group
  helper: today's numbers. The conclusion stands; the table reads as complete and is not.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

One smaller point in issue #496's body, outside the diff: it says of #203 that "the change itself sat in the function that
did travel". #203's commit also changed `.tune_glm_fe()`, which did not travel: it added `fallback_cols`. An older
installed copy would have left only the column's name out of the stop message, so no number is affected. `findings.md`
words this correctly.

## What was checked

- **Isolation.** With 0.19.0 installed and the branch loaded, a worker given `.tune_score_worker()`'s function never loads
  the package's namespace, and both helpers sit in the sent environment under the global one. One and two workers give
  identical rules on the defaults, `fit = "dense"` with no prior, `prior_sd = Inf`, `prior_sd = 1` and `extra = TRUE`. The
  functions sent call only base and `stats::` beyond each other.
- **Tests on the old scorer** (origin/main's `R/tune_score.R` in a copy). Loaded over 0.19.0, and installed into a scratch
  library, both mock tests fail on the two-worker comparison, the workers scoring with the unmocked helper; the third test
  errors because the builder is absent. The branch passes both ways (202 expectations). One earlier installed run of the
  old code, made at the same moment as another, also errored in the unmocked worker test; run alone it did not. The cause
  was not looked into.
- **History check.** Rerun in a copy: exit 0, the same lines as the committed log. It was not rerun with planted defects:
  that command was blocked by the session's permission check. Its comparisons were instead given real tables that differ.
  Smoke rules from one run against another run's table differ by 4.8 to 406, and none of the ten other snap-limit rows
  matches the region, so parts (a) and (c) can fail. For part (b), the after run's nested picks score 4 to 30 away from
  the published ones, which the script rightly does not compare; its stop was read, not triggered.
- **Claims in findings.** Confirmed: the commit dates; what changed between solver versions; that the scorer called no
  function of the package before `84c3c785`; bull trout's 151 to 158 and no change on chinook, grayling and steelhead
  (rerun on the published evidence); 50,439 rules; the #280, #331 and #474 logs; 117 and 91 rules; the moved line
  citations. The reading of the other clusters was checked in the package, `0322`, `0330` and `grayling_use.R`; the frozen
  scripts were only searched for their cluster calls. Not checked: the installed versions behind #120's, #158's and #165's
  runs.
- **Private text.** Searched the changed files for home and temporary paths, machine names, credential references and
  private repository names. The resume block in `progress.md` (line 37) names one private repository, as tracked
  `CLAUDE.md` and five archived plan files already do; nothing else was found.
