# Progress — Backlog move 20: research files folded into topic statements (#272)

## Session 2026-11-28

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `272-backlog-move-20-research-files-folded-in` off origin/main
- Scaffolded PWF baseline from issue #272 with the drafted phases
- Plan review ran and its corrections are folded in (review-plan.md)
- Next: parked 2026-11-28; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#272 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `272-backlog-move-20-research-files-folded-in`,
parked 2026-11-28 by `/planning-init knowledge#272 park review`, branched from origin/main at 9eadc74.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[272-backlog-move-20-research-files-folded-in]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-272 272-backlog-move-20-research-files-folded-in and cd there
git checkout 272-backlog-move-20-research-files-folded-in   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- research/chinook_window_flow.md research/database_builds.md research/minimal_network_tuning.md   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- research/rainbow_rearing_tuned.md research/README.md research/chinook_stream_size.md research/baseline_anchoring.md   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- research/habitat_thresholds_tuned.md data-raw/chinook_window_tune.R data-raw/chinook_window_flow.R data-raw/README.md   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- R/link_flow.R scripts/README.md CLAUDE.md vignettes/tuning-stream-splits.Rmd   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
One exception: anything task_plan.md lists under its "## Open decisions" heading is not
settled. Ask me each before the phase that needs it, move it to the decisions once I
answer (when the last item moves out, delete the heading), and write a fork you meet
yourself under that same heading.
Start Phase 1 and run every phase to the PR (/code-check branch, /planning-archive,
/gh-pr-push). This message is the resume instruction that starts the run-to-PR
mandate; the merge stays with me.
```

## Phases 1 to 5, 2026-11-28
- Completed: folded #261, #265, #268 and #269 (2,717, 2,873, 2,948 and 2,161 prose words, no issue-headed sections); `rule_block()` moved to `### The verdict rule` and proved `identical()` against `267fcd06`; README rows; filed #292 for `grayling_life_history.md`; #272's body names the three-PR split
- Commits: 8b363726, then the #265, #268 and #269 folds
- Next: `/code-check branch`, `/planning-archive`, `/gh-pr-push`
