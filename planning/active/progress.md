# Progress — Backlog move 17: layers for report repos (the no-fish layer, a snapshot pull, a planning-method vignette) (#248)

## Session 2026-11-28

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `248-backlog-move-17-layers-for-report-repos` off origin/main
- Scaffolded PWF baseline from issue #248 with the drafted phases
- Next: parked 2026-11-28; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#248 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `248-backlog-move-17-layers-for-report-repos`,
parked 2026-11-28 by `/planning-init knowledge#248 park review`, branched from origin/main at 9eadc74.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[248-backlog-move-17-layers-for-report-repos]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-248 248-backlog-move-17-layers-for-report-repos and cd there
git checkout 248-backlog-move-17-layers-for-report-repos   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- scripts/0220-fiss-xls-parse-nfc.R scripts/0250-fiss-evidence.R scripts/0210-fiss-xls-fetch.R R/fiss_parse.R   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- tests/testthat/test-fiss_parse.R scripts/README.md CLAUDE.md research/bt_spawning.md inst/NOTICE.md   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- scripts/0225-fiss-nfc-rollup.R data/nfc.gpkg data/nfc_coverage.gpkg data/cotr/fiss_xls_reconcile.csv   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- data/lnth/fiss_xls_reconcile.csv data/unth/fiss_xls_reconcile.csv data/upce/fiss_xls_reconcile.csv   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- data/pine/fiss_xls_reconcile.csv data/fiss_evidence.csv   # plan files that moved on main since the park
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
