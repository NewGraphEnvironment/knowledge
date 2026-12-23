# Code-check round 2, branch for #474

## Checklist read

- index: every heading, from the file; the first sentences partly from the file and otherwise as the project instructions print them
- code-check-python.md: in full
- code-check-r.md: read "Tests that silently do not run"; "`tolerance` in testthat is RELATIVE, so it pins a published figure far more loosely than it looks"; "`expect_false(identical(x, y))` cannot fail when the two are different types"; "Under `R CMD check`, tests run from a temp dir against the INSTALLED package"; "Numeric routines that err at their edge, and `round()`"; "A range total taken as the difference of two large running totals loses the small ranges"; "testthat counts an uncaught error under `error`, not `failed`"; "`expect_gt()` and friends take no `info` argument"; "`lintr` also resolves against the installed package, not the source tree"; "A `pkg::` call in a test passes `devtools::test()` and fails `R CMD check` if `pkg` is undeclared"; "Rscript reads a script as it runs, so never edit a script while a run of it is in flight". 125 of 136 not read.
- code-check-shell.md: none of 77 read (no shell in the diff)
- code-check-spatial.md: none of 101 read (nothing spatial in the diff)
- code-check.md: the prose of all 14 headings under Mechanisms, tables skipped; also "Documentation Staleness" and "An assertion that matches an interpolated value cannot see the claim around it". The other headings outside Mechanisms not read.

Of the changed files, R/tune_score.R was read from line 215 to 480 and the others in their changed parts. The two run logs were searched and their heads and tails read.

index, diff and changed files read from file

## Findings

No defect found in the code or its tests. Both findings are in text that round 1's fixes touched.

- **[severity: fragile]** planning/active/progress.md:9 — the round 1 fix that removed the resume block also removed the Phase 1 heading and joined it to the line before. The line now reads "Next: parked 2026-12-21; paste the block under ## Phase 1, 2026-12-22". It points at a block that no longer exists, and the file has no Phase 1 heading: the Phase 1 entries (lines 11 to 13) sit under "Session 2026-12-21", dated a day before they were done. The commit before the fix had `## Phase 1, 2026-12-22` as its own heading. End the line at "parked 2026-12-21" and restore the heading above line 11.
  - **Rule:** code-check.md "A wrapper's exit is not the work"

- **[severity: fragile]** R/tune_score.R:328-330 (and planning/active/findings.md:65) — the comment compares two sizes measured on different bases, and the margin it gives is about 140 times too wide. Round 1's fix restated the rounding error as the largest "over the steps of fits", but the size it is set against, "a log area 1e-4 off its group's at one visit of 4,000 leaves 4e-7", holds at the first step only. The test on `tol` runs at every step, and the size falls as the fit goes on: with one visit off, its coefficient runs away and that visit's weight falls. Measured with an instrumented copy (4,000 visits in 10 groups, 6 draws):

  | the visit off by 1e-4 | first step | smallest over the steps |
  |---|---|---|
  | no detection | 2.4e-7 to 2.5e-7 | 2.9e-9 |
  | detection | 3.8e-7 to 4.1e-7 | 2.9e-8 |

  The code still keeps such a column, 290 times above `tol`. But "leaves 4e-7" is false for the steps where the column is closest to being dropped, and a reader who trusts it would think 1e-8 safe, which is above 2.9e-9 and so drops the column part way through the fit (the new test at 1e-4 fails there). The first step does not decide it: off by 1e-7 at a visit with no detection, the column starts at 2.4e-10, above `tol`, falls to 7.8e-12, and is dropped in all 6 draws. State the smallest over the steps (3e-9) in both places.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Checked and holding

- **The other round 1 fixes.**
  - Rounding error: 8.6e-15 (4,000 visits, 10 groups), 5.1e-14 (4,000, 2), 4.5e-14 (10,000, 5), 5.3e-13 (40,000, 2) and 4.9e-12 (400,000, 2), which agree with the comment and the findings file.
  - "Zero or a power of two": the old code drops powers of two, with zero, below one or negative, and keeps 1 to 10, a mix of 3 and 1, and 0.75 to 6.
  - NEWS.md, the `fallback_no_prior` row and the paragraph on the fallback read true of the code as narrowed to log area. A log area with one value everywhere never reaches the fit, because the fold setup leaves it out.
- **Fits the new line should not change:** 1,500 made-up data sets, each with and without the prior (3,000 fits), gave `identical()` results on the old and new code. They covered sparse, whole-group and one-visit-off rules, separated outcomes and group-varying era. None errored. The smallest non-zero size over any step was 1.4e-9. The one input found where the new line changes a fit whose log area does vary within a group is the 1e-7 case above, which `task_plan.md` already accepts.
- **The arithmetic:** the two terms add to the weighted squared norm before the projection. A column holding `NaN` still reaches `.lm.fit()`'s own error, by reading. The `dropped` line differs from the old one only at rank 0.
- **Tests:** the file passes on the branch (190 expectations, none failed, in error or skipped). With the new line removed 15 fail, and 4 fail with the projection's tolerance at 1e-8 or at 1e-5. Leaving the group weights out of the size before the projection fails none; it moves the tolerance by about a factor of ten, and no fit tried rests on it.
- **Line anchors:** every `R/tune_score.R:<line>` in research/bayesian_alignment.md lands on the code named.
- **Logs:** 50,439 rules is the sum over the seven tables, each with a largest difference of 0 and the same four picks. The minutes and the worker count match the run logs.
- **Not checked again:** the population table and its 0.14 (recomputed in round 1), the timings, the suite total and the quotes against their PDFs.
- **Private text:** the repo's own sweep of tracked files reports no hits, and the logs were searched for local paths, hosts and database settings.
