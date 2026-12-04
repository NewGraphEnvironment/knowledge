# Progress — Grayling: propose link's default from the evidence, start the baselines register, and retune from it (#280)

## Session 2026-12-03

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `280-grayling-propose-link-s-default-from-the` off origin/main
- Scaffolded PWF baseline from issue #280 with the drafted phases
- Next: parked 2026-12-03; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#280 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `280-grayling-propose-link-s-default-from-the`,
parked 2026-12-04 by `/planning-init knowledge#280 park review`, branched from origin/main at 8bb4b42.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[280-grayling-propose-link-s-default-from-the]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-280 280-grayling-propose-link-s-default-from-the and cd there
git checkout 280-grayling-propose-link-s-default-from-the   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 8bb4b42a4f0ba734589ad384219ea2fc3475811e origin/main -- inst/method/baselines.csv tests/testthat/test-baselines-register.R tests/testthat/test-settings-register.R R/tune_grid.R   # plan files that moved on main since the park
git diff --name-only 8bb4b42a4f0ba734589ad384219ea2fc3475811e origin/main -- R/tune_run.R R/tune_repick.R R/tune_anchor.R R/run_ledger.R scripts/0320-tune-run.R scripts/0325-publish.R   # plan files that moved on main since the park
git diff --name-only 8bb4b42a4f0ba734589ad384219ea2fc3475811e origin/main -- scripts/0336-archive.R data-raw/tune_anchor_check.R data-raw/grayling_segments.R data/tune/GR_rear_tune.csv   # plan files that moved on main since the park
git diff --name-only 8bb4b42a4f0ba734589ad384219ea2fc3475811e origin/main -- data/tune/GR_rear_summary.csv data/thresholds.csv data/literature_evidence.csv data/gr_use.csv inst/method/settings.csv   # plan files that moved on main since the park
git diff --name-only 8bb4b42a4f0ba734589ad384219ea2fc3475811e origin/main -- research/grayling_habitat.md research/baseline_anchoring.md research/README.md CLAUDE.md NEWS.md .Rbuildignore   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/280 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-04 or later (UTC) holds my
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

## Phase 1, 2026-12-04
- Resumed headless in the knowledge-280 worktree; merged origin/main (NEWS.md only among plan files). Owner's answers
  1 (a), 2 (a), 3 (a) recorded.
- The register, its checker and test; full suite and R CMD check clean.
- Commits: 2b79dbdc

## Phase 2, 2026-12-04
- `knw_tune_run()` per-key `grid_args` (plan corrected: one list reached every key) and `0320 START=register`;
  control reproduces the published table exactly; the proposed start moves no score or pick; offline repick agrees.
- Commits: 5a376654, e7d10f15

## Phase 3, 2026-12-04
- Research write-up, anchoring after, README, CLAUDE.md, NEWS; link#580 filed; #280 and #139 bodies edited.
- Commits: 45009ad3 and the commit carrying this entry
- Next: /code-check branch, /planning-archive, /gh-pr-push

## Validation, 2026-12-04
- `/code-check branch`: four rounds (05:49-06:21 UTC). Round 1: 3 findings; round 2: 7, two inside round 1's fixes;
  round 3: 6, ended on an enumeration of every sentence and every NULL/skip path; round 4: clean over round 3's
  changes. Fixes in fafbbd30, 14bba1bc, 59a48753; logs regenerated on the final register (md5 14534ba3, knowledge
  59a48753). Full suite after: 2,761 passed, 0 failed, 3 skipped.
- Owed after the archive: re-point link#580's evidence links to the final commit (round 4).
