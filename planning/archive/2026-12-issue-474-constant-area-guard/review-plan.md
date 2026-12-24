# Plan review for #474 (Plan agent, 2026-12-21)

Blockers raised: 2
Owner forks: 0

Each finding with its verdict. "Reproduced" means probed again by the planning session.

- **B1. With more than one worker the DEV run scores the grid with the installed package, not the branch.** Reproduced.
  **Folded:** Phase 2 installs the branch into a library of its own and proves a worker loads it; `WORKERS=1` is the way
  round. The defect itself is filed as #496. The review left where to fix it to the owner; a separate issue changes no
  scope here, so it is no fork.
- **B2. The Phase 2 command omitted `EVIDENCE_DIR`, and did not say what `DEV_DIR` may be.** Confirmed in the script.
  **Folded:** the commands are written out.
- **G1. When every column projects to zero, nothing is marked dropped and the guard is silent.** Reproduced. **Folded:** the
  `dropped` line changes, with a test for an empty and a whole-group rule.
- **G2. The planned tests pass a tolerance that was not squared.** Reproduced. **Folded:** the code is spelled out, with a
  test at one visit off by 1e-4.
- **G3. A rerun in the same `DEV_DIR` reads back old scores.** Confirmed in the script's header. **Folded.**
- **G4. `data-raw/tune_table_compare.R` already does the comparison.** Confirmed. **Folded.**
- **G5. A package-level tolerance would be missing on a worker.** Follows from B1. **Folded:** a local of the function.
- **G6. `NEWS.md` has no development heading.** Confirmed. **Folded.**
- **Ordering.** The alignment check runs after the last edit to the scorer. **Folded.**
- **A1. The smoke run does not cover the nested check's or the other seeds' folds.** Confirmed. **Folded** in `findings.md`.
- **A2. One constant-area group has several visits.** Confirmed: the first probe's own output said so and was misread.
  **Folded**; the conclusion holds.
- **A3. Rounding noise grows with the number of visits.** Taken from the review's probe, not run again. **Folded** as a
  comment.
- **Scope: the article's sentence on 0.18.0 is not true of 0.18.0 to 0.20.0 in every case.** The review put it to the
  owner. **Folded** as a correction of fact in our own article, reported in the PR; it changes no result or scope.
- **C1. Phase 2 cannot show that the guard fires.** Right. **Folded.**
- **C2. Exact agreement is reasonable on this machine.** The review matched 13 rules on each of six keys. The script's
  1e-6 limit is used.
- **C3. The cost is 2 to 5 % on real folds.** Noted in Phase 1.

## Files the plan names

R/tune_score.R
tests/testthat/test-tune_score.R
tests/testthat/test-vignette-data.R
scripts/0320-tune-run.R
data-raw/tune_table_compare.R
data-raw/bayesian_alignment_check.R
research/bayesian_alignment.md
vignettes/tuning-bayesian-practice.Rmd
NEWS.md
data/tune
