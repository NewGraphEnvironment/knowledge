# Progress — Tuning: the fixed-effects fit keeps a column constant within groups when its values are not dyadic (#474)

## Session 2026-12-21

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `474-tuning-the-fixed-effects-fit-keeps-a-col` off origin/main
- Scaffolded PWF baseline from issue #474 with the drafted phases
- Plan review folded (`review-plan.md`): two blockers and six gaps; the scorer's workers filed as #496
- Next: parked 2026-12-21; resumed 2026-12-22

### Resume

Parked by `/planning-init` with `park review`; resumed 2026-12-22 from the block that stood here, now spent.

## Phase 1, 2026-12-22

- Resumed; `origin/main` merged (0.20.1). Of the plan's files only `NEWS.md` had moved, so the plan stands
- Completed: the tolerance on the projected columns, the `dropped` line at rank 0, their tests and the comment
- Next: Phase 2, the DEV runs on workers shown to run the branch

## Phase 2, 2026-12-22

- Completed: both DEV runs on commit 823bf2eb installed in a library of its own; seven of seven tables the same as the
  published ones (`scripts/logs/habitat/20261222_tune_table_compare-474-*`, `20261222_tune_run-*-dev-474.txt`,
  `20261222_tune_worker_proof-474.txt`)

## Phase 3, 2026-12-22

- Completed: `research/bayesian_alignment.md`, the article's sentence, `NEWS.md`, the issue's body (commit 8e82bce8)
- Branch review, four rounds: no defect in the code or its tests in any. Every finding was a sentence claiming more than
  was measured (5, 2, 5 and 1 findings; rounds 2 and 3 each found some inside the round before's fixes), so rounds 3 and 4
  enumerated the claims, 139 then 85
- Fixes: cc300c79, 4000e13b, 7dcfa0f2 and the commit of this line; the alignment check and the suite pass after them (3,721
  expectations, 0 failed)
- Next: archive and the PR
