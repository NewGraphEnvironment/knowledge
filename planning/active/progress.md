# Progress — Backlog move 15: PSCIS stream slope against link's gradient (#236)

## Session 2026-11-28

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `236-backlog-move-15-pscis-stream-slope-again` off origin/main
- Scaffolded PWF baseline from issue #236 with the drafted phases
- Next: parked 2026-11-28; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#236 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `236-backlog-move-15-pscis-stream-slope-again`,
parked 2026-11-28 by `/planning-init knowledge#236 park review`, branched from origin/main at 9eadc74.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[236-backlog-move-15-pscis-stream-slope-again]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-236 236-backlog-move-15-pscis-stream-slope-again and cd there
git checkout 236-backlog-move-15-pscis-stream-slope-again   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- planning/active/task_plan.md planning/active/findings.md planning/active/progress.md planning/backlog.md CLAUDE.md   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- .gitignore R/site_gradient.R R/link_place.R R/link_walks.R R/build_record.R R/db_latency.R R/parent_read.R R/tune_run.R   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- R/tune_grid.R scripts/0230-fdis-load.R scripts/0310-evidence-build.R data-raw/site_gradient_check.R   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- data-raw/grayling_segments.R data-raw/pscis_gradient_check.R data/thresholds.csv data/thresholds_groups.csv   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- data/tune/BT_rear_tune.csv data/tune/BT_spawn_tune.csv data/tune/CH_rear_tune.csv data/tune/CO_rear_tune.csv   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- data/tune/GR_rear_tune.csv data/tune/ST_rear_tune.csv data/tune/WCT_rear_tune.csv inst/NOTICE.md inst/method/settings.csv   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- NEWS.md research/README.md research/fdis_export.md research/minimal_network_tuning.md research/field_gradient.md   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- scripts/logs/habitat/20261103_site_gradient_check.txt   # plan files that moved on main since the park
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
