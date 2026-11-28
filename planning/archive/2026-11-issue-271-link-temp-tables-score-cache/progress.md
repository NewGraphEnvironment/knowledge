# Progress — Backlog move 19: link-helper temp tables analysed, the score cache keyed on its reading (#271)

## Session 2026-11-28

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `271-backlog-move-19-link-helper-temp-tables` off origin/main
- Scaffolded PWF baseline from issue #271 with the drafted phases
- Next: parked 2026-11-28; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#271 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `271-backlog-move-19-link-helper-temp-tables`,
parked 2026-11-28 by `/planning-init knowledge#271 park review`, branched from origin/main at 9eadc74.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[271-backlog-move-19-link-helper-temp-tables]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-271 271-backlog-move-19-link-helper-temp-tables and cd there
git checkout 271-backlog-move-19-link-helper-temp-tables   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- R/link_flow.R R/link_width.R R/link_regulated.R R/link_barrier_dnstr.R R/tune_run.R R/tune_score.R   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- tests/testthat/test-link_flow.R tests/testthat/test-tune_run.R CLAUDE.md data-raw/chinook_window_tune.R   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- scripts/0320-tune-run.R scripts/0322-tune-grad-extend.R NEWS.md   # plan files that moved on main since the park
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

## Phases 1 and 2, 2026-11-28
- Completed: `ANALYZE` in `knw_link_flow()` and `knw_link_width()` (regulated and barrier left: 0.6 s and 0.4 s);
  `spec` gains `cols` and `src`, no-spec branch requires `mad_pick`/`pick`; tests (call order; two-reading cache, failing
  on main for 7 assertions); docs, NEWS; `devtools::test()` 0 failures, no lint added
- Commits: see `git log` (one code commit)
- Next: `/code-check branch`, archive, PR
