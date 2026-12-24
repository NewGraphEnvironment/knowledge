# Progress — Tuning: the scorer's parallel workers run the installed package, not the checkout's code (#496)

## Session 2026-12-23

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `496-tuning-the-scorer-s-parallel-workers-run` off origin/main
- Scaffolded PWF baseline from issue #496 with the drafted phases
- Next: the plan gate passed; the build goes on in this session

### Resume

```
Continue knowledge#496 from its parked PWF baseline. In your checkout of knowledge (its origin names knowledge), branch `496-tuning-the-scorer-s-parallel-workers-run`,
parked 2026-12-24 by `/planning-init knowledge#496 park review`, branched from origin/main at 2c21308.
Run these in order, and stop at the first that fails; each failure means what it says:

git fetch -q origin
git worktree list | grep -F '[496-tuning-the-scorer-s-parallel-workers-run]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-496 496-tuning-the-scorer-s-parallel-workers-run and cd there
git checkout 496-tuning-the-scorer-s-parallel-workers-run   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 2c213089d5b065ddf1f58e863ca96d9f2b80a12a origin/main -- R/tune_score.R R/compare_rules.R R/link_walks.R R/segment_water.R tests/testthat/test-tune_score.R   # plan files that moved on main since the park
git diff --name-only 2c213089d5b065ddf1f58e863ca96d9f2b80a12a origin/main -- tests/testthat/test-tune_run.R tests/testthat/test-tune_smoke.R tests/testthat/test-settings-register.R   # plan files that moved on main since the park
git diff --name-only 2c213089d5b065ddf1f58e863ca96d9f2b80a12a origin/main -- tests/testthat/test-compare_rules.R research/bayesian_alignment.md data-raw/bayesian_alignment_check.R   # plan files that moved on main since the park
git diff --name-only 2c213089d5b065ddf1f58e863ca96d9f2b80a12a origin/main -- data-raw/tune_score_nested_check.R data-raw/snap_limit_sensitivity.R data-raw/grayling_use.R scripts/0320-tune-run.R   # plan files that moved on main since the park
git diff --name-only 2c213089d5b065ddf1f58e863ca96d9f2b80a12a origin/main -- scripts/0322-tune-grad-extend.R scripts/0330-compare.R scripts/README.md NEWS.md data/tune   # plan files that moved on main since the park
git diff --name-only 2c213089d5b065ddf1f58e863ca96d9f2b80a12a origin/main -- scripts/logs/fdis/20261027_snap_limit_sensitivity.csv scripts/logs/habitat/20261220_tune_score_nested_check-before.csv   # plan files that moved on main since the park
git diff --name-only 2c213089d5b065ddf1f58e863ca96d9f2b80a12a origin/main -- scripts/logs/habitat/20261220_tune_score_nested_check-after.csv   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-496.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1 (item 3 of "The Workflow" in soul's
conventions/planning.md, which a CLAUDE.md carries only as an index). Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/496 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-24 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words, a
colon and my answer, which is an option letter or my own words. Record each under the
decisions, move it out of "## Open decisions" (when the last item moves out, delete the
heading) and do not ask it. One whose words do not match its numbered decision is not an
answer: ask that one. No such subsection: nothing answered. A line under "## Decisions"
outside that subsection, dated 2026-12-24 or later and naming a decision, may be my answer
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
hand. After /gh-pr-push, check the PR body says Closes #496 outside a code span (add it with
gh pr edit if not). About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:496-tuning-the-scorer-s-parallel-workers-run&state=open' --jq '.[0].number')" --jq .mergeable_state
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

built on 2026-12-24 by the plan session: PLAN-GATE pass 496-tuning-the-scorer-s-parallel-workers-run base=main sha=2c213089d5b065ddf1f58e863ca96d9f2b80a12a n=496

## Phase 1, 2026-12-24

- Completed: the scorer's workers get `.tune_score_one()` and its two helpers in one environment (`.tune_score_worker()`);
  the two mock tests failed on the code before it, loaded over installed 0.19.0 and against an installed copy of 0.21.0,
  and pass both ways after; two cited lines of `research/bayesian_alignment.md` moved, its check passes
- The scoring, smoke, run, settings and compare tests: 680 expectations, 0 failed
- Next: Phase 2

## Phase 2, 2026-12-24

- Completed: every other cluster reread, none looks up a name of this package on a worker, no script edited; the #87 test
  also holds the four functions handed to workers as arguments
- Next: Phase 3

## Phase 3, 2026-12-24

- Completed: `data-raw/tune_worker_history_check.R`; seven sets of tables at five commits, #203's nested check and #91's snap limit all
  agree (largest difference 0), so no run is named for a rescore; the check stops on a planted difference in each part
- Issue #496's body says what was found
- Next: Phase 4

## Phase 4, 2026-12-24

- Completed: `scripts/README.md`, `NEWS.md`; the full suite, 3,774 expectations, 0 failed, 4 skipped; no new lint but
  the script header's and the mocked name's; `document()` changes nothing
- Next: `/code-check branch`, archive, pull request

## Review, 2026-12-24

- `/code-check branch`, five rounds: no defect in the fix or its tests. Round 2 found the history check reading a table
  that promotions rewrite (pinned to its commit); rounds 1, 3 and 4 found records claiming more than was shown (corrected
  or cut); round 4 enumerated 163 claims, round 5 the 20 sentences changed after it, all of which hold
- Next: archive, pull request
