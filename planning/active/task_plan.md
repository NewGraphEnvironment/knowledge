# Task: Tuning: the scorer's parallel workers run the installed package, not the checkout's code (#496)

`.tune_score_wsg()` (`R/tune_score.R`) scores the grid on socket workers with
`parallel::parLapply(cl, pats, .tune_score_one, ...)`. The function travels with its environment as a reference to the
`knowledge` namespace, and a worker resolves that to the installed package. The copies `clusterExport()` puts in the
worker's global environment are never reached. So a change to the scorer, tested by a parallel run from a checkout, is
scored by whatever version of the package is installed, and the run reports no difference.

## Decided at the gate

Drafted 2026-12-23 with no plan gate in this pane; the mechanism choices are the planning session's.

- **The workers run the loaded code; no stop-on-difference check.** The scoring function and its two helpers go to the
  workers in an environment of their own that holds all three and whose parent is the global environment, as
  `R/compare_rules.R` does for its worker. A helper left out then stops the run ("could not find function") instead of
  being read from the installed package. Passing helpers as arguments, as `R/link_walks.R` does, would change
  `.tune_score_one()`'s signature and its serial callers for the same result.
- **No published or past run needs rescoring, so the backlog's gate ("rescore it, or leave it to move 65") does not
  arise.** Which version was installed for a past run cannot be shown. For the published run and the others whose tables
  were committed from 2026-10-24, what their workers computed can: each scored a few rules in the main process, with the
  checkout's code, before its workers scored them again, and the two agree exactly. The rest are taken one by one
  (findings, "What the workers ran"; the plan review asked for more than the solver's history).
- **The other clusters are read, not edited.** None looks up a name of this package on a worker (findings, "The other
  clusters"). Tests hold the package's own ones to that.
- **No tuning run is made.** The plan first had #203's harness rerun on five keys; the review showed it would match with
  the defect still in place. Phase 1's tests are the proof of the fix, and tracked tables answer for #203 on all seven keys.

## Phase 1: The scorer's workers run the loaded code

- [x] `tests/testthat/test-tune_score.R`, first and seen to fail on the present code: with `.tune_group_dev()` mocked in
  the loaded namespace to return 1 per visit, a two-worker score equals the serial score and its `dev_heldout` is the
  number of visits; the same with `.tune_glm_fe()` mocked to a solver whose rule coefficient is 0. The mocks return
  values and never stop: the no-rule model is scored in the main process, so a mock that stops would raise there on the
  present code too and the test would pass for the wrong reason.
- [x] In the same file: every name of this package in the bodies and the default arguments of the functions sent is itself
  one of those sent, the list read from the builder's environment, so a new helper that is not sent fails here (review:
  defaults too, and no second typed list).
- [x] See the mock tests fail twice on the present code: under `load_all()`, and against an installed copy of the present
  code in a scratch library (`testthat::test_file(package = "knowledge", load_package = "installed")`), as `R CMD check`
  runs them (review). With no installed copy the old code passes, because the exported copies are then reached: say so in
  a comment, and never read a pass there as the fix.
- [x] `R/tune_score.R`: an internal builder returns `.tune_score_one()` in an environment holding it,
  `.tune_group_dev()` and `.tune_glm_fe()`, each re-pointed at that environment, parent `globalenv()`;
  `.tune_score_wsg()` hands that to `parLapply()`, and `clusterExport()` goes. Correct the comment there ("a worker loads
  no package") and the one in the test file.
- [x] `research/bayesian_alignment.md`: run `Rscript data-raw/bayesian_alignment_check.R` and move every `file:line` it
  reports (which rows depends on where the builder sits), then run it again; commit the passing log.
- [x] The three test files that score (`test-tune_score.R`, `test-tune_run.R`, `test-tune_smoke.R`) and
  `test-settings-register.R`, run side by side.

## Phase 2: The other clusters

- [x] `tests/testthat/test-compare_rules.R`, the #87 test: add the functions that travel as arguments,
  `.knw_pg_array()`, `.knw_walk_batches()` (to the walk's workers), `.knw_segment_water()` and `.knw_rule_class()` (to
  `scripts/0330-compare.R`'s GeoPackage workers). All four pass today.
- [x] Record the reading of every cluster in `findings.md`, script by script, as the table there now has it, rechecked
  against the code as it then stands. No script is edited unless the recheck finds a worker that looks up a package name.

## Phase 3: Which past checks relied on a parallel run

- [x] `data-raw/tune_worker_history_check.R` (new; reads git history and tracked files only, seconds; its log in
  `scripts/logs/habitat/`), which stops on any difference past 1e-6:
  (a) at each commit that changed a `<key>_smoke.csv` under `data/tune/` or `data/tune/grad_fwa/`, each rule in both that
  table (main process) and the `<key>_tune.csv` beside it (workers): held-out deviance, with the count of keys and rules
  compared, refusing a commit where none are;
  (b) `20261220_tune_score_nested_check-{before,after}.csv` beside `data/tune/<key>_honest.csv`: the before rows'
  rules and deviances, and both runs' `default` and no-rule deviance per fold;
  (c) the snap-limit run's 200 m and 500 m cell (`scripts/logs/fdis/20261027_snap_limit_sensitivity.csv`) beside the
  Atlas-gradient tables of the same day (`b573db4b`): the pick and every rule in the region, both keys.
- [x] If any part differs: name the runs it reaches, and write whether to rescore them or leave them to the retune under
  `## Open decisions`.
- [x] `findings.md` and issue #496's body: the past parallel runs and why each stands (the table in findings), the two
  boxes about them ticked there.

## Phase 4: Records

- [x] `scripts/README.md`: the new check beside `tune_score_nested_check.R`, and one sentence that a parallel run from a
  checkout scores with the checkout's code from this version.
- [x] `NEWS.md`: a bullet under the development heading, no version change; `Bump: patch` in the PR body.
- [ ] Full test suite in parallel processes, `lintr` on the changed files against `origin/main`, `devtools::document()`
  leaves no change, `/code-check branch`.
- [ ] Before the pull request: #514 (open) edits `NEWS.md` and `scripts/README.md` too; whichever merges second brings
  `main` in.

## Owed at the end (reported, done after merge)

- [ ] The machine note that tells a session to install the branch before a parallel tuning run is dropped, since the
  checkout's code is then what runs.

## Validation

- [x] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Phase 1 is proved by its tests failing on the code before it, loaded and installed; Phase 2 by the extended test; Phase 3
by the check's log.
