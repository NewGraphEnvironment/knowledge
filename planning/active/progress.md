# Progress — Backlog move 8: Rides the next retune and promotion (#177)

## Session 2026-12-19

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `177-backlog-move-8-rides-the-next-retune-and` off origin/main
- Scaffolded PWF baseline from issue #177 with the drafted phases
- Next: parked 2026-12-19; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#177 from its parked PWF baseline. Repo knowledge (the main checkout), branch `177-backlog-move-8-rides-the-next-retune-and`,
parked 2026-12-19 by `/planning-init knowledge#177 park review`, branched from origin/main at ea29d63.
Run these in order, and stop at the first that fails; each failure means what it says:

cd <the main knowledge checkout> && git fetch -q origin
git worktree list | grep -F '[177-backlog-move-8-rides-the-next-retune-and]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-177 177-backlog-move-8-rides-the-next-retune-and and cd there
git checkout 177-backlog-move-8-rides-the-next-retune-and   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only ea29d6324451a35adcef44772455d986b459ec7a origin/main -- CLAUDE.md DESCRIPTION NEWS.md R/compare_rules.R R/grade_record.R R/known_spawning.R R/thresholds_table.R R/tune_curve.R   # plan files that moved on main since the park
git diff --name-only ea29d6324451a35adcef44772455d986b459ec7a origin/main -- R/tune_promote.R R/tune_run.R R/tune_score.R R/tuning_report.R data-raw/bayesian_alignment_check.R   # plan files that moved on main since the park
git diff --name-only ea29d6324451a35adcef44772455d986b459ec7a origin/main -- data-raw/compare_parallel_check.R data-raw/exception_evidence_check.R data-raw/public_sweep.py   # plan files that moved on main since the park
git diff --name-only ea29d6324451a35adcef44772455d986b459ec7a origin/main -- data-raw/tune_score_nested_check.R data-raw/vignette_chinook.R data-raw/walk_bank_check.R data/archive_index.csv   # plan files that moved on main since the park
git diff --name-only ea29d6324451a35adcef44772455d986b459ec7a origin/main -- data/compare data/thresholds.csv data/thresholds_groups.csv data/tune inst/method/checks.csv inst/method/pipeline.csv   # plan files that moved on main since the park
git diff --name-only ea29d6324451a35adcef44772455d986b459ec7a origin/main -- inst/method/settings.csv inst/receipt/thresholds.yaml inst/vignette-data planning/backlog.md research/README.md   # plan files that moved on main since the park
git diff --name-only ea29d6324451a35adcef44772455d986b459ec7a origin/main -- research/bayesian_alignment.md research/exception_evidence.md research/habitat_thresholds_tuned.md   # plan files that moved on main since the park
git diff --name-only ea29d6324451a35adcef44772455d986b459ec7a origin/main -- scripts/0298-ch-rule-compare.R scripts/0320-tune-run.R scripts/0322-tune-grad-extend.R scripts/0325-publish.R   # plan files that moved on main since the park
git diff --name-only ea29d6324451a35adcef44772455d986b459ec7a origin/main -- scripts/0330-compare.R scripts/0335-promote.R scripts/0336-archive.R scripts/README.md scripts/logs/habitat   # plan files that moved on main since the park
git diff --name-only ea29d6324451a35adcef44772455d986b459ec7a origin/main -- tests/testthat/helper-tune_sim.R tests/testthat/test-compare_rules.R tests/testthat/test-grade_record.R   # plan files that moved on main since the park
git diff --name-only ea29d6324451a35adcef44772455d986b459ec7a origin/main -- tests/testthat/test-thresholds_table.R tests/testthat/test-tune_curve.R tests/testthat/test-tune_promote.R   # plan files that moved on main since the park
git diff --name-only ea29d6324451a35adcef44772455d986b459ec7a origin/main -- tests/testthat/test-tune_run.R tests/testthat/test-tune_score.R tests/testthat/test-tuning-report.R   # plan files that moved on main since the park
git diff --name-only ea29d6324451a35adcef44772455d986b459ec7a origin/main -- tests/testthat/test-vignette-data.R vignettes/tuning-bayesian-practice.Rmd   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-177.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/177 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-19 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words, a
colon and my answer, which is an option letter or my own words. Record each under the
decisions, move it out of "## Open decisions" (when the last item moves out, delete the
heading) and do not ask it. One whose words do not match its numbered decision is not an
answer: ask that one. No such subsection: nothing answered. A line under "## Decisions"
outside that subsection, dated 2026-12-19 or later and naming a decision, may be my answer
written another way: show it to me beside its decision and ask, never record it unasked.
Then anything task_plan.md still lists under its "## Open decisions" heading is not
settled. Ask me each before the phase that needs it, move it to the decisions once I
answer (when the last item moves out, delete the heading), and write a fork you meet
yourself under that same heading.
If echo "${CLAUDE_CODE_SESSION_ATTENDED:-}" prints 0, this run is headless: it ends when a
turn ends with no background work pending, and stops background work 10 minutes after a
turn ends. Spawn each review (a Plan review, each /code-check round) with
run_in_background: false where the Agent tool takes it, and go on in the same turn once it
returns; where it does not, end the turn only to wait for the review's completion
notification, which starts your next turn. Never end a turn to wait on a background Bash
or a Monitor. The review verdict is written only by /code-check step 4b's block, never by
hand. After /gh-pr-push, check the PR body says Closes #177 outside a code span (add it with
gh pr edit if not). About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:177-backlog-move-8-rides-the-next-retune-and&state=open' --jq '.[0].number')" --jq .mergeable_state
Re-read it while it says unknown; dirty is a conflict, which starts no run: merge the base
in and push, never wait. Then count the head's Actions runs, check runs and statuses:
gh api "repos/NewGraphEnvironment/knowledge/actions/runs?head_sha=$(git rev-parse HEAD)" --jq .total_count
gh api "repos/NewGraphEnvironment/knowledge/commits/$(git rev-parse HEAD)/check-runs" --jq .total_count
gh api "repos/NewGraphEnvironment/knowledge/commits/$(git rev-parse HEAD)/status" --jq ".statuses | length"
All three 0 about 3 minutes after the push: say in your last message that no check had
started by then, and do not wait; the merge reads the checks again. Otherwise wait for
the checks in foreground Bash calls whose timeout
parameter is 600000 and whose own wait is at most 540 s, repeated to a deadline,
and on a failing check read its --log-failed, then fix it or write its cause in the PR body
as a Blocked by line naming what must land first; say which in your last message.
A headless run that must stop short (a fork it may not decide) writes the fork under that
heading, commits, and pushes the branch before it ends: the coordinator reads origin,
never this checkout.
Start Phase 1 and run every phase to the PR (/code-check branch, /planning-archive,
/gh-pr-push). This message is the resume instruction that starts the run-to-PR
mandate; the merge stays with me.
```

## Phase 1, 2026-12-20 (resumed on m4)

- Resume: nothing on `origin/main` moved since the park; the five gate answers in #177's body (2026-12-20, all (a))
  recorded in `task_plan.md`. Members check: batches 50, 23, 13 all `FREE`; batch 46 with `--skip 348,349` printed
  nothing, exit 0.
- Setup, this worktree and a detached worktree of `ea29d632` (scratchpad, for the before-runs): copied from the main
  checkout `data/fdis/derived/*.csv`, `data/fdis/build/fish.rds`, every `data/tune/*_curve.rds` and the seven fitted
  keys' `data/tune/<key>_score.rds`; the seven `data/tune/<key>_grades.csv` linked, not copied (1.2 to 2.3 GB each,
  read only). Held: the three visit tables' md5s equal every summary's, record's and curve's `evidence_md5`; every grade
  table's md5 equals its record's `grades_md5`; `fish.rds` 8cf27351. `LINK_REPO` is a detached link worktree at
  193cb8aa (the published run's `link_sha` and the tracked comparison's `config_sha`).
- fresh 0.61.2 in a scratch library; the read from 0.53.0 is in `findings.md`: one call needs a change.
- #355: helper `.knw_compare_predicates()` passing `near_river_lfid = TRUE`; the worker checks both tables carry
  `linear_feature_id`; `fresh (>= 0.54.0)`. Test red before the helper, green after; red again with the argument
  dropped (fresh's own stop). Live: `data-raw/compare_fresh_check.R` on this machine's database (the published build,
  run 20261102_203300-60ab009d, wet's 2026-10-24 load), CH rearing on VICT and LKEL in one bin, fresh 0.61.2: both
  groups' `default` and tuned km equal the tracked rows (log `scripts/logs/habitat/20261219_compare_fresh_check.txt`).
- Commits: 1ee01507
- Full suite on fresh 0.61.2 (scratch library): 3,472 passed, 3 skipped, 1 failed: `test-vignette-data.R:131`, the copied
  `data/fdis/derived/fdis_sites.csv` (2de46c60, this machine's main checkout's stale copy; the method bundle pins
  081ef5be). Nothing in this plan reads it, so it was removed from both worktrees and the file's tests then pass. The
  `R/known_spawning.R` predicate md5 pinned under fresh 0.57.1 holds on 0.61.2. fresh 0.61.2 then installed to the
  shared library on m4.

## Phases 2 to 4 so far, 2026-12-20 (m4)

- Phase 2 (#203), commit 38028a6e: unseen level at the zero contrast with `unseen_level_visits` and per-fold
  `heldout_fold` (`R/tune_curve.R`), the summary's `curve_unseen_level_visits` (`0320`), the fallback stop under a
  finite prior (`R/tune_score.R`, `fallback_cols`), the nested check on the other four folds (`.tune_score_wsg(fold_of=)`,
  `spec$nested`, `knw_tune_run()`'s cache rescores a cache without it). Each test red first; mutations red.
  Harness "before" (scratchpad worktree of ea29d632, 12 workers, machine shared with another session's socket workers,
  load ~40 on 16 cores): 26.5 min for the seven keys; every key's nested-check totals equal the published
  `<key>_honest.csv` (control). Logs `scripts/logs/habitat/20261220_tune_score_nested_check-before.{txt,csv}`.
  "After" started 05:39 UTC in the background into `-after`; its numbers and the 3x cost rule are still to read.
- Phase 3: #72 (3182dd1c, `.knw_grade_edge_ok()`, the three readers, `data-raw/grade_edge_check.R`: 7 keys pass, every
  altered copy refused), #148 (b1fe786a, return and retirement tests; return red when the summary is kept), #63
  (560f2017 helper and `dist`; 9aec358d the measurement, research file, NEWS, CLAUDE.md, scripts/README).
  `data/tune/exception/` was written by a trial at b1fe786a+dirty: rerun at the final code before the PR.
- Phase 4: Bayesian review rows and article (388e1b46; check PASS on both files); backlog hand edit (this commit).
- Next: read the after-run; DEV=1 0320 from the ea29d632 worktree and the branch, each with
  `EVIDENCE_DIR=data/fdis/derived_minimal DEV_DIR=data/tune/dev_<name> PGSERVICE=fresh_local LINK_REPO=<link at 193cb8aa>`
  (copies staged in both trees); then the issue bodies (#348, #349, #63, #148, #72, #177); `git merge origin/main`
  (v0.17.1 landed; keep this branch's NEWS bullets under the development heading); rerun
  `data-raw/exception_evidence_check.R`; full suite; /code-check branch; archive; PR.

## Phase 4 and validation, 2026-12-20 (m4)

- DEV pair (c72c289c): the control reproduces every published pick; the branch picks the same rule for every key; no
  grade gate moves (WCT's curve deviance −0.013). Issue bodies of #72, #63, #148, #177, #348, #349 rewritten.
- Merged `origin/main` (v0.17.1, 239751ce): NEWS keeps this branch's bullets under the development heading.
- `data-raw/exception_evidence_check.R` rerun at the merged code (07ac7c2f): the same numbers, a clean commit named.
- Full suite on the merged branch: 3551 passed, 0 failed, 3 skipped (stages not on this machine), with
  `data/fdis/derived/fdis_sites.csv` left out of this tree (m4's main checkout holds a stale copy).
- Lint per file against the before-tree: the new lints are the `data-raw` idiom 17 scripts on main use (`say`, braces
  and semicolons on one line), one `object_usage_linter` on `.tune_nested` (new on this branch, so the installed
  package lacks it), and over-long lines the branch added, which this commit wraps.
- Public sweep: tree clean after this commit drops two home paths from the park's resume block; commit messages and
  issue and PR text clean. Tracked tables: only `data/tune/exception/`, the table decision 5 allowed (the plan's
  pathspec `data/tune/*.csv` matches into that subdirectory).
- `data-raw/bayesian_alignment_check.R` passes after the rewrap.
- Next: /code-check branch, /planning-archive, /gh-pr-push (Bump: minor).
