# Progress — Backlog move 26: low flow in life-stage windows (#310)

## Session 2026-12-15

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `310-backlog-move-26-low-flow-in-life-stage-w` off origin/main
- Scaffolded PWF baseline from issue #310 with the drafted phases
- Next: parked 2026-12-15; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#310 from its parked PWF baseline. Repo the main knowledge checkout, branch `310-backlog-move-26-low-flow-in-life-stage-w`,
parked 2026-12-16 by `/planning-init knowledge#310 park review`, branched from origin/main at 2caf890.
Run these in order, and stop at the first that fails; each failure means what it says:

cd the main knowledge checkout && git fetch -q origin
git worktree list | grep -F '[310-backlog-move-26-low-flow-in-life-stage-w]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-310 310-backlog-move-26-low-flow-in-life-stage-w and cd there
git checkout 310-backlog-move-26-low-flow-in-life-stage-w   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 2caf8908b0840b4744d93f64355797b5a82a44d0 origin/main -- data/life_history_timing.csv R/timing.R data-raw/segment_window_flow.R data-raw/window_low_flow.R   # plan files that moved on main since the park
git diff --name-only 2caf8908b0840b4744d93f64355797b5a82a44d0 origin/main -- data/window_low_flow_gauges.csv data/literature_evidence.csv research/window_low_flow.md research/README.md   # plan files that moved on main since the park
git diff --name-only 2caf8908b0840b4744d93f64355797b5a82a44d0 origin/main -- research/chinook_window_flow.md research/modelled_discharge.md research/flow_requirements.md inst/NOTICE.md CLAUDE.md   # plan files that moved on main since the park
git diff --name-only 2caf8908b0840b4744d93f64355797b5a82a44d0 origin/main -- tests/testthat/test-data-dir.R data-raw/public_sweep.py   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/310 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-16 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words, a
colon and my answer, which is an option letter or my own words. Record each under the
decisions, move it out of "## Open decisions" (when the last item moves out, delete the
heading) and do not ask it. One whose words do not match its numbered decision is not an
answer: ask that one. No such subsection: nothing answered. A line under "## Decisions"
outside that subsection, dated 2026-12-16 or later and naming a decision, may be my answer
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
hand. After /gh-pr-push, check the PR body says Closes #310 outside a code span (add it with
gh pr edit if not), wait for the PR's checks in one foreground Bash call with a deadline,
and on a failing check read its --log-failed, then fix it or write its cause in the PR body
as a Blocked by line naming what must land first; say which in your last message.
A headless run that must stop short (a fork it may not decide) writes the fork under that
heading, commits, and pushes the branch before it ends: the coordinator reads origin,
never this checkout.
Start Phase 1 and run every phase to the PR (/code-check branch, /planning-archive,
/gh-pr-push). This message is the resume instruction that starts the run-to-PR
mandate; the merge stays with me.
```

## Phase 1, 2026-12-16

- Merged origin/main (v0.15.0, #405); only `CLAUDE.md` of the plan's files moved, in entries this plan does not touch. Recorded the owner's gate answers (1a, 2a).
- Members check: `FREE #227`. Installed wet 0.13.1 (3600344). Downloaded HYDAT 2026-10-19 into a private cache.
- Wrote and ran `data-raw/window_low_flow.R`: 208 gauges, 62,000 window-years, 1,109 summary rows; the log names the commit, wet's version and commit, the site table's pin and HYDAT's release, and holds no home path; a rerun gave byte-identical output; one row recomputed by hand.
- Commits: e0814e9, 952af8f, and the commit carrying the tables and log.
- Next: Phase 2, the write-up.

## Phases 2 and 3, 2026-12-16

- The log gained the medians by basin size, and with them an era check (the 10th percentile over 1981–2010 alone, and the median first year), after small streams were seen to fall much further and their records to start in the late 1990s; the tables stayed byte-identical through both reruns.
- Wrote `research/window_low_flow.md`, every figure checked against the log or the table (several first-draft sentences corrected: the chinook migration range, the large-river share, the monthly error's basin-size scope, the cause of 08EE003's 18 normal years). Its row in `research/README.md`; pointers in `chinook_window_flow.md`, `modelled_discharge.md` and `flow_requirements.md`; HYDAT's row in `inst/NOTICE.md` (OGL-Canada, read from the Water Survey of Canada's catalogue record, ef2161a8, which covers the historical data at 7,600 stations; the catalogue holds no record named HYDAT); the tables in `CLAUDE.md`.
- Filed #448, the segment piece (decision 1a), and put its number into the write-up and the README row.
- `public_sweep.py tree`: no hits, after scrubbing three home paths from `planning/active/`.
- Next: Validation (tests, /code-check branch), archive, PR.

## Code-check, 2026-12-16

- Round 1 (5 findings, all fixed): the write-up named the wrong run commit; the ice share was claimed for all incubation windows; wet's July–August +17 % read as every basin size; no record of the database behind the placement (now `placement_md5`); `WET_SITES_SHA` unchecked (now 40 hex only).
- Round 2 (2 findings, both fixed): a planning note named the run's machine and its service entry, folded into the commit that added it (rebase above the merge, before any push; every later sha rewritten and re-pointed in the round files); the lake flag taken where wet refused the snap (now NA). The logged run is now at cd140b5.
- Round 3 (5 findings, all fixed; two inside round 2's fixes: the reproduction claim not re-verified after the rerun changed the gauges table, and the fold orphaning the intermediate run records' commits, accepted as history). Round 4 checked the enumeration (3 findings, all fixed: NEWS's scope words, the reproduction claim's run record, a log line). Ended on the enumeration of 15 places (`review-enumeration.md`); verdict at 8b5d5ee.
- Tests: `devtools::test()` 3,267 passed, 0 failed, 4 skipped (absent local data).
