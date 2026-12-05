# Progress — Backlog move 29: research files folded, the second PR (#343)

## Session 2026-12-05

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `343-backlog-move-29-research-files-folded-th` off origin/main
- Scaffolded PWF baseline from issue #343 with the drafted phases
- Next: parked 2026-12-05; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#343 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `343-backlog-move-29-research-files-folded-th`,
parked 2026-12-05 by `/planning-init knowledge#343 park review`, branched from origin/main at 54e184d.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[343-backlog-move-29-research-files-folded-th]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-343 343-backlog-move-29-research-files-folded-th and cd there
git checkout 343-backlog-move-29-research-files-folded-th   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 54e184d2c8aebd975030b917f50cbbe3f50a95dd origin/main -- research/bayesian_alignment.md research/fdis_export.md research/habitat_thresholds_tuned.md   # plan files that moved on main since the park
git diff --name-only 54e184d2c8aebd975030b917f50cbbe3f50a95dd origin/main -- data-raw/bayesian_alignment_check.R research/minimal_network_tuning.md research/README.md planning/backlog.md CLAUDE.md   # plan files that moved on main since the park
git diff --name-only 54e184d2c8aebd975030b917f50cbbe3f50a95dd origin/main -- scripts/0230-fdis-load.R research/discharge_resolution.md research/bull_trout_tuned.md research/chinook_rearing_tuned.md   # plan files that moved on main since the park
git diff --name-only 54e184d2c8aebd975030b917f50cbbe3f50a95dd origin/main -- research/habitat_weights.md research/field_gradient.md tests/testthat/test-tune_repick.R   # plan files that moved on main since the park
git diff --name-only 54e184d2c8aebd975030b917f50cbbe3f50a95dd origin/main -- vignettes/tuning-bayesian-practice.Rmd data/thresholds.csv R/tune_run.R R/tune_score.R NEWS.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/343 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-05 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words and
my option. Record each under the decisions, move it out of "## Open decisions" (when the
last item moves out, delete the heading) and do not ask it. One whose words do not match
its numbered decision is not an answer: ask that one. No such subsection: nothing answered.
Then anything task_plan.md still lists under its "## Open decisions" heading is not
settled. Ask me each before the phase that needs it, move it to the decisions once I
answer (when the last item moves out, delete the heading), and write a fork you meet
yourself under that same heading.
If echo "${CLAUDE_CODE_SESSION_ATTENDED:-}" prints 0, this run is headless and ends when a
turn ends: never end a turn to wait on a subagent, a background Bash or a Monitor. Spawn
each review (a Plan review, each /code-check round) with run_in_background: false, and go
on in the same turn once it returns. A headless run that must stop short (a fork it may
not decide) writes the fork under that heading, commits, and pushes the branch before it
ends: the coordinator reads origin, never this checkout.
Start Phase 1 and run every phase to the PR (/code-check branch, /planning-archive,
/gh-pr-push). This message is the resume instruction that starts the run-to-PR
mandate; the merge stays with me.
```

## Phase 1, 2026-12-05

- Resumed: main moved only `planning/backlog.md` since the park, merged; D1 answered in #343's body (keep per-key tables)
- Completed: `research/fdis_export.md` folded to 2,975 words, 0 issue-headed sections; one stale claim fixed (fresh#266 closed)
- Commits: this phase's commit
- Next: Phase 2, `research/habitat_thresholds_tuned.md`

## Phase 2, 2026-12-05

- Completed: `research/habitat_thresholds_tuned.md` folded to 2,449 words, 0 issue-headed sections; the published run's
  checks added from `data/compare/checks.csv`; `test-tune_repick.R` passes
- Next: Phase 3, `research/bayesian_alignment.md` and its check script

## Phase 3, 2026-12-05

- Completed: `research/bayesian_alignment.md` folded to 2,886 words; anchors current; quotes 23 → 17; the check passes
  on the file and the article
- Next: Phase 4, README rows and the citation sweep

## Phase 4, 2026-12-05

- Completed: README rows; citation sweep (no citer needed rewording); `research_check.sh` OK on all four files;
  measurement recorded in `findings.md`
- Next: Validation (tests, `/code-check branch`), archive, PR
