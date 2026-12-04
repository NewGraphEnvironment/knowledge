# Progress — Score the example parameter sets in bcfishpass's parameters/ folder with our tests, on chinook spawning and rearing (#276)

## Session 2026-12-02

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `276-score-the-example-parameter-sets-in-bcfi` off origin/main
- Scaffolded PWF baseline from issue #276 with the drafted phases
- Next: parked 2026-12-02; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#276 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `276-score-the-example-parameter-sets-in-bcfi`,
parked 2026-12-02 by `/planning-init knowledge#276 park review`, branched from origin/main at c55971f.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[276-score-the-example-parameter-sets-in-bcfi]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-276 276-score-the-example-parameter-sets-in-bcfi and cd there
git checkout 276-score-the-example-parameter-sets-in-bcfi   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only c55971f0662121c3948b0fe2ea590b05127e5731 origin/main -- R/tune_score.R R/tune_run.R R/rule_in.R R/tune_grid.R R/bfp_rule_in.R tests/testthat/test-tune_score.R   # plan files that moved on main since the park
git diff --name-only c55971f0662121c3948b0fe2ea590b05127e5731 origin/main -- tests/testthat/test-bfp_rule_in.R data-raw/chinook_window_tune.R data-raw/bcfishpass_sets_read.R   # plan files that moved on main since the park
git diff --name-only c55971f0662121c3948b0fe2ea590b05127e5731 origin/main -- data-raw/bcfishpass_sets_score.R scripts/0320-tune-run.R data/tune/CH_rear_tune.csv data/tune/CH_rear_groups.csv   # plan files that moved on main since the park
git diff --name-only c55971f0662121c3948b0fe2ea590b05127e5731 origin/main -- data/tune/CH_rear_summary.csv data/tune/CH_rear_honest.csv data/tune/CH_spawn_summary.csv data/tune/bcfishpass_sets/   # plan files that moved on main since the park
git diff --name-only c55971f0662121c3948b0fe2ea590b05127e5731 origin/main -- research/bcfishpass_parameter_sets.md research/README.md inst/NOTICE.md CLAUDE.md NEWS.md scripts/README.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/276 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-02 or later (UTC) holds my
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

## Session 2026-12-02 (resume to PR)

- Resumed from the park; main merged clean (docs only moved). Spawning decided by Al at the resume: option (b),
  follow-up #323 against bcfishpass's known spawning reaches.
- Phase 1: `data-raw/parameter_sets_read.R` (first committed as `bcfishpass_sets_read.R`, f4813f2d); NOTICE and #76.
- Phase 2: `knw_tune_score()` returns `group_dev` and `group_null` (741d2ed6); `.set_rule_in()` (ac6dfea4).
- Phase 3: readings and verdict rule committed before any score (6464baa6).
- Phase 4: first run stopped after its control passed, at Al's word to name the scripts for what they do
  (dbdf00c3); rerun at b942fe64 and again at 12478e42 after review (score tables byte for byte); results bb185fdf.
- Phase 5: write-up, research README row, CLAUDE.md, scripts README, NEWS, #276 body (bb185fdf).
- Validation: 485 tests, 0 failed; three new lints (two the house header line, one installed-package lag);
  `/code-check branch` ten rounds, ended on an enumeration (7ccc63aa).
