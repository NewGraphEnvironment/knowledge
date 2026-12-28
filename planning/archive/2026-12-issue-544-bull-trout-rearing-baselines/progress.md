# Progress — Bull trout rearing: baseline gradient, width and discharge values (#544)

## Session 2026-12-28

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `544-bull-trout-rearing-baseline-gradient-wid` off origin/main
- Scaffolded PWF baseline from issue #544 with the drafted phases
- Next: parked 2026-12-28; paste the block under ### Resume into a fresh session

## Session 2026-12-28, resumed

- Merged origin/main (0.23.4). Of the plan's files only `CLAUDE.md`, `NEWS.md` and `research/README.md`'s `fdis_export.md`
  row had moved, none of them where this plan edits, so the plan stands
- Recorded the owner's answers, 1(a) and 2(a); no open decision is left
- #139's order and decisions re-read: the literature comes before the rows, and this tuning's pick sets `link`'s flow
  numbers; neither changes the plan

## Phases 1 and 2 in progress, 2026-12-28

State, so that a fresh context can go on without the conversation:

- **Done:** every row read (`findings.md`); the literature pass; the control run, identical to the published tables on
  every rule of both keys (`scripts/logs/habitat/20261228_tune_table_compare-bt-{rear,spawn}-control.txt`)
- **Filing:** three rows added to `data/habitat_modelling_additions.csv` (with an `override` column); the dry run would
  create those three and nothing else; the live `scripts/0270` run was started at 04:08 UTC with `ZOTERO_API_KEY_FILE` set
- **Next, in order:** (1) once Zotero has synced the three items and their files, read their citation keys and run
  `python3 planning/active/scratch_rows.py <rich key> <dunham_rieman key> <rieman_mcintyre key>` once: it corrects nine
  notes and appends rows 1311 to 1329 (it refuses a table that does not hold 1,310 rows). (2) Update the `md5` of rows 95,
  105 and 124 and the "read against its PDF" date in `research/tuning/blocks/bull_trout_rearing.yml`. (3) The register's
  three rows and its three new tests are written in the working tree, uncommitted until those rows exist: they cite 1311,
  1312, 1317, 1319, 1320, 1321, 1323 and 1324. (4) `KEYS=BT_rear Rscript data-raw/tuning_reports.R`, restore-the-bug
  runs, `scripts/0280` (OCR cache copied in). (5) Update and push the `habitat_modelling` store alone (pulled to
  `data/rag/`): `0150 ACTION=update` with the build list in `scripts/README.md`, then `push`
- **Phase 2 still to do:** the proposed run (`START=register DEV_DIR=data/tune/dev_bt_baseline`, started 04:08 UTC) against
  the control, `KEY=BT_rear data-raw/baseline_repick.R` (it refuses until the cited rows exist), and
  `data-raw/tune_anchor_check.R` on both directories after the rows are committed, so the logs name a clean commit
- `data/fdis/derived_minimal`, `data/fdis/build/fish.rds` and the OCR cache are staged copies; `LINK_REPO=../link`

## Finished, 2026-12-28

Phases 1 to 3 landed in `c7fee4cb`, `5e297616`, `55e1c822` and `d3ed7d61`; five code-check rounds in `6d168eb6` to `1976f2ab`
(`review-verdict.md`). The owner kept 15 % when asked again during the review. The request to `link` is drafted and not filed.

### Resume

```
Continue knowledge#544 from its parked PWF baseline. In your checkout of knowledge (its origin names knowledge), branch `544-bull-trout-rearing-baseline-gradient-wid`,
parked 2026-12-28 by `/planning-init knowledge#544 park review`, branched from origin/main at 70df2d5.
Run these in order, and stop at the first that fails; each failure means what it says:

git fetch -q origin
git worktree list | grep -F '[544-bull-trout-rearing-baseline-gradient-wid]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-544 544-bull-trout-rearing-baseline-gradient-wid and cd there
git checkout 544-bull-trout-rearing-baseline-gradient-wid   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 70df2d58a9e09d00b0545a2e0bbbe6f6fa680a5b origin/main -- inst/method/baselines.csv R/baselines_register.R tests/testthat/test-baselines-register.R   # plan files that moved on main since the park
git diff --name-only 70df2d58a9e09d00b0545a2e0bbbe6f6fa680a5b origin/main -- tests/testthat/test-tuning-report.R data/literature_evidence.csv data/bt_rear_use_curve.csv data/tune/BT_rear_tune.csv   # plan files that moved on main since the park
git diff --name-only 70df2d58a9e09d00b0545a2e0bbbe6f6fa680a5b origin/main -- data/tune/BT_spawn_tune.csv data/tune/BT_rear_summary.csv scripts/0320-tune-run.R scripts/0280-literature-verify.R   # plan files that moved on main since the park
git diff --name-only 70df2d58a9e09d00b0545a2e0bbbe6f6fa680a5b origin/main -- R/tune_grid.R R/tuning_report.R data-raw/baseline_repick.R data-raw/tune_table_compare.R data-raw/tune_anchor_check.R   # plan files that moved on main since the park
git diff --name-only 70df2d58a9e09d00b0545a2e0bbbe6f6fa680a5b origin/main -- data-raw/tuning_reports.R research/habitat_literature.md research/baseline_anchoring.md research/README.md   # plan files that moved on main since the park
git diff --name-only 70df2d58a9e09d00b0545a2e0bbbe6f6fa680a5b origin/main -- research/bull_trout_juveniles.md research/bull_trout_forms.md research/flow_requirements.md   # plan files that moved on main since the park
git diff --name-only 70df2d58a9e09d00b0545a2e0bbbe6f6fa680a5b origin/main -- research/thermal_requirements.md research/tuning/bull_trout_rearing.md research/tuning/blocks/bull_trout_rearing.yml   # plan files that moved on main since the park
git diff --name-only 70df2d58a9e09d00b0545a2e0bbbe6f6fa680a5b origin/main -- CLAUDE.md NEWS.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-544.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1 (item 3 of "The Workflow" in soul's
conventions/planning.md, which a CLAUDE.md carries only as an index). Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Where findings.md holds a "## Frozen set" the plan is a backlog sweep: its waits rest on
other moves' branches and pull requests, so the re-read at the sweep's step 5 decides
whether they stand, not the diff lines above.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/544 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-28 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words, a
colon and my answer, which is an option letter, with that option's words after it in
brackets, or my own words. Record each under the
decisions, move it out of "## Open decisions" (when the last item moves out, delete the
heading) and do not ask it. One whose words do not match its numbered decision is not an
answer: ask that one. No such subsection: nothing answered. A line under "## Decisions"
outside that subsection, dated 2026-12-28 or later and naming a decision, may be my answer
written another way: show it to me beside its decision and ask, never record it unasked.
The lines of an "### Open at park, " subsection that repeat the plan's open decisions,
or say none was left open, are the questions as I was asked them, never an answer.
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
hand. After /gh-pr-push, check the PR body says Closes #544 outside a code span. This line
writes the body to PR_BODY_EDIT.md in the git dir and prints it:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:544-bull-trout-rearing-baseline-gradient-wid&state=open' --jq '.[0].number')" --jq '.body // ""' > "$F.new" && mv "$F.new" "$F" && cat "$F"
If that failed, run it again. If the body lacks it, add the line to that file, then send it back:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && [ ! -e "$F.new" ] && [ -s "$F" ] && gh api -X PATCH "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:544-bull-trout-rearing-baseline-gradient-wid&state=open' --jq '.[0].number')" -F body=@"$F" --jq .html_url
About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:544-bull-trout-rearing-baseline-gradient-wid&state=open' --jq '.[0].number')" --jq .mergeable_state
Re-read it while it says unknown; dirty is a conflict, which starts no run: merge the base
in and push, never wait. Then count the head's Actions runs, check runs and statuses:
gh api "repos/NewGraphEnvironment/knowledge/actions/runs?head_sha=$(git rev-parse HEAD)" --jq .total_count
gh api "repos/NewGraphEnvironment/knowledge/commits/$(git rev-parse HEAD)/check-runs" --jq .total_count
gh api "repos/NewGraphEnvironment/knowledge/commits/$(git rev-parse HEAD)/status" --jq ".statuses | length"
All three 0 about 3 minutes after the push: read why. Look in the workflow files at the PR's
head for a pull_request trigger whose branches: and paths: filters reach this PR, and in the
head commit's message for a tag that skips CI. No such trigger, or such a tag: say so in your
last message and do not wait. A trigger that reaches it and no tag: the checks are late, so
wait for them. Where you cannot tell: say in your last
message that no check had started by then, and do not wait; the merge reads the checks
again. With any count above 0, or checks that are late, wait in foreground Bash calls whose timeout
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
