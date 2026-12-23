# Code-check round 1, branch for #474

## Checklist read

- index: in full
- code-check-python.md: in full
- code-check-r.md: read "Tests that silently do not run"; "testthat counts an uncaught error under `error`, not `failed`"; "A `skip_if_not()` skips only its own `test_that()` block"; "`expect_gt()` and friends take no `info` argument"; "`expect_false(identical(x, y))` cannot fail when the two are different types"; "`tolerance` in testthat is RELATIVE, so it pins a published figure far more loosely than it looks"; "Under `R CMD check`, tests run from a temp dir against the INSTALLED package"; "A `pkg::` call in a test passes `devtools::test()` and fails `R CMD check` if `pkg` is undeclared"; "Numeric routines that err at their edge, and `round()`"; "A design matrix does not hold everything a formula says"; "Rscript reads a script as it runs, so never edit a script while a run of it is in flight"; "`lintr` also resolves against the installed package, not the source tree"; "`identical(-0, 0)` is TRUE in R, and the two still digest differently"; "A range total taken as the difference of two large running totals loses the small ranges"; "Forked `parallel::mclapply()` workers segfault in `glm.fit` under macOS Accelerate BLAS"; "Cross-function consistency for label/string normalization". 120 of 136 not read.
- code-check-shell.md: none of 77 read (no shell in the diff)
- code-check-spatial.md: none of 101 read (nothing spatial in the diff)
- code-check.md: the prose of all 14 headings under Mechanisms, tables skipped; also "Documentation Staleness" and "An assertion that matches an interpolated value cannot see the claim around it". The other headings outside Mechanisms not read.

Of the changed files, R/tune_score.R was read from line 195 and the others in their changed parts.

index, diff and changed files read from file

## Findings

No defect found in the code change or its tests. Every finding is a false statement, or text, in a comment or the prose.

- **[severity: fragile]** R/tune_score.R:328-330 (and planning/active/findings.md:58-61) — the rounding-error figures that justify the tolerance are too low, by up to 13 times at 4,000 visits and 170 times at 400,000, and the findings file dismisses the review's figures, which were nearer. The comment says "up to 4e-15 of the norm at 4,000 and 3e-14 at 400,000". Measured with an instrumented copy of `.tune_glm_fe()` on a log area constant per group, the largest ratio over the fit's own steps (4 draws each):

  | visits | groups | largest ratio |
  |---|---|---|
  | 4,000 | 10 | 8.6e-15 |
  | 4,000 | 2 | 5.1e-14 |
  | 15,000 | 5 | 7.6e-14 |
  | 40,000 | 2 | 5.3e-13 |
  | 400,000 | 10 | 7.7e-13 |
  | 400,000 | 2 | 5.2e-12 |

  The same draws give the comment's sizes only under weights that vary at random from visit to visit (4,000 visits: 2.3e-15; 400,000: 2.2e-14). The fit's first step gives every visit one of two weights, set by its outcome, and later steps are nearly flat, so the errors in the running sums build up in one direction. The code is still right at the tuning's sizes (at most 9,344 visits per key), but at 400,000 visits in 2 groups the noise is half of `tol`, not 300 times below it, and a reader who trusts the comment could tighten `tol` to 1e-13 and put the noise of a larger fit above it. Correct the figures, and the "were not reproduced" sentence.
  - **Rule:** code-check.md "A fixture that cannot reach the failure mode"

- **[severity: fragile]** R/tune_score.R:325-326 (also planning/active/task_plan.md:4 and planning/active/findings.md:9, and the issue body) — "leaves rounding error rather than zero unless its values are dyadic" is false. A dyadic value is any whole number over a power of two, so 3, 5, 0.75 and every other finite double are dyadic, and they do leave rounding error. Measured on 4,000 visits in 10 groups: values 3 everywhere, ratio 5.7e-16; 1 to 10, 5.2e-16; 0.75, 1.5, 3, 5, 6, 4.8e-16; powers of two, exactly 0. On the code before this branch, a column holding 1 to 10 by group was kept (coefficient -0.063, `fallback` FALSE). The condition is that each value is zero or a power of two, as the new test's own comment says.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/bayesian_alignment.md:112 — "on the main folds every column keeps at least 0.14 of its size" is false for the rule column, which is one of the fit's columns. Recomputed on the evidence the findings file names, 0.141 (BT spawning) is the smallest over the log-area, data-set and era columns. For a rule "gradient at most 30 %" the smallest over the main folds is 0.017 (CH rearing), 0.023 (BT rearing), 0.027 (ST rearing), 0.031 (CO rearing) and exactly 0 (BT spawning, GR and WCT rearing). Name the columns measured. The table at planning/active/findings.md:70 ("smallest ratio, main folds") has the same gap.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/bayesian_alignment.md:307 — "Such a fold stops the run ... for any column constant within the groups from #474" is false for two kinds of column. A rule in for whole groups, or for every visit, is constant within the groups, is dropped by both fits and stops nothing (`fallback` is computed over the nuisance columns only; a rule of all ones returned `fallback` FALSE). A penalised data-set or era column constant within the groups is never dropped. Only an unpenalised nuisance column, which is log area, stops the run. NEWS.md:3 has the same slip: "no fold of the published run holds such a term" follows "a term that takes one value within every watershed group", and the no-rule fit's rule column is one on every fold. Both hold if they say log area.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** planning/active/progress.md:14 and planning/active/progress.md:18 — local path. The repo's own sweep (`data-raw/public_sweep.py tree`) reports these two lines and nothing else in the tree, so its check does not pass on this branch.
  - **Rule:** none

## Checked and holding

- The arithmetic: `within + colSums(sw * mX^2)` equals the weighted squared norm before the projection (difference at rounding level on every column tried); `sw` runs down the rows of `mX` in the same group order.
- Ordinary fits: 300 made-up data sets, each with and without the ridge (sparse, whole-group and one-visit-off rules, separated outcomes, group-varying era), gave `identical()` results before and after, errors included. One column alone also agrees.
- `good` drops no visit under cloglog, because `mu.eta` is floored above zero, so no step weights a subset. The weights' floor (about 2e-16) should also keep a rule that varies only at saturated visits above `tol` at these sizes; that is by reasoning, not measured.
- `dropped` still accumulates over the steps as before; the new line differs only at rank 0. A penalised column set to zero keeps its prior row and gets 0.
- Callers: `.tune_score_one()` is the only reader of `fallback`; it stops under a prior and refits dense under none.
- Tests: the file passes at HEAD's code; 15 expectations fail with the tolerance line removed, 4 with it unsquared, 6 with the old `dropped` line, as the findings file says, and 15 on `origin/main`'s scorer, across all three changed tests. None errored or was skipped.
- The line anchors in research/bayesian_alignment.md for R/tune_score.R each land on the code named. The worker log's commit is the one that changed `R/`, and the later commit does not touch `R/`.
- Population figures: 5 groups of one area, one with several visits; one coho group of 63, 5 visits at 400 m2; group counts and log-area ratios as tabled.
- Not checked: the timings, the suite total, the quotes against their PDFs, and the DEV run in flight.
- Private text: searched for local paths, hosts, database settings, credentials, private repositories and client slugs through the repo's sweep. The one hit kind is the finding above.
