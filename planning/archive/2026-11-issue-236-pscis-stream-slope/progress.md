# Progress — Backlog move 15: PSCIS stream slope against link's gradient (#236)

## Session 2026-11-28

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `236-backlog-move-15-pscis-stream-slope-again` off origin/main
- Scaffolded PWF baseline from issue #236 with the drafted phases
- Next: parked 2026-11-28; paste the block under ## Phase 1 and 2, 2026-11-29

- Resumed after merging origin/main (nothing the plan names moved in a way that changes it). Members check: `FREE #235`.
- Owner answered Open decision 1: option (a). Filed link#529; the script reproduces link 0.78.2's PSCIS match.
- `STREAM_SLOPE` settled from the 2011 field guide (p. 12): a clinometer reading either side of the culvert, side and
  length unrecorded. Negatives dropped, zeros kept.
- `data-raw/pscis_gradient_check.R` run on the database's host (`PGSERVICE=<entry>`): three runs stopped late on two bugs
  (an array parameter, the walk-cache attribute's shape) before a clean run; a fourth after adding the name test;
  a fifth from the linted commit reproduced the fourth's log line for line below the header. Log
  `scripts/logs/habitat/20261129_pscis_gradient_check.txt` (knowledge c85e18e).
- Placement reproduces link exactly where link's output can be checked (10,121 of 10,121 barrier rows; 11,492 of 11,492
  leftover working picks). Spot check of five crossings' segments above and below against `fresh_default.streams` by
  hand: all five correct.
- Stream branch rank r 0.581 against the published parent gradient (FDIS 0.678); 0.711 on confirmed crossings within
  25 m. Written up in `research/field_gradient.md`; README row, fdis_export pointer, NOTICE line, NEWS bullet.
- Tests: 468, 0 failed, 4 skipped (machine-local evidence absent in the worktree). Nothing in `R/` changed.
- Commits: 5ac54f8, a4aa941, 87f3645, 3b37b1f, ae9efda, c85e18e.
- Next: /code-check branch, archive, PR.

## Validation, 2026-11-29

- /code-check branch: four rounds (four reviewer agents), ended on an enumeration. Round 1: six findings (funnel
  population, "beats the full segment", link-cut test, tie wording, one-way barrier check, a local service name).
  Round 2: three, one inside round 1's fix (the barrier count's population). Then a first claim enumeration fixed four
  more. Round 3: the mechanism (a statistic read as its label): the zero slopes gather at open-bottom structures,
  unconfirmed crossings and larger streams; the script now reads every stratum again on slopes above 0, and the
  write-up was rewritten from that log (published gradient 0.685 on slopes above 0, about FDIS sites' 0.678). Round 4:
  four labels inside round 3's rewrite (bridges for OBS, the stream-order clause cut, "mostly", enumeration gaps).
  Third enumeration by construction: 17 claims, none above its source. Verdict `review-verdict.md` at a5184c0.
- The log was rerun after each code change; each rerun's diff against the previous log held only the intended lines.
- Commits: 11f6097, fbd286c, 39f7db1, 9612c53, 84a19d8, 54beef8, a5184c0.

### Resume into a fresh session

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
