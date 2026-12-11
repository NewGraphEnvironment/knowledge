# Progress — Backlog sweep 2026-12-07 (#404)

## Session 2026-12-07

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `404-backlog-sweep-2026-12-07` off origin/main
- Scaffolded PWF baseline from issue #404 with the drafted phases
- Next: parked 2026-12-07; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#404 from its parked PWF baseline. Repo knowledge (the main checkout), branch `404-backlog-sweep-2026-12-07`,
parked 2026-12-07 by `/planning-init knowledge#404 park review`, branched from origin/main at 0fffcb4.
Run these in order, and stop at the first that fails; each failure means what it says:

cd <the main knowledge checkout> && git fetch -q origin
git worktree list | grep -F '[404-backlog-sweep-2026-12-07]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-404 404-backlog-sweep-2026-12-07 and cd there
git checkout 404-backlog-sweep-2026-12-07   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 0fffcb4c198c50d028e28aa8bb4fb25053741a1e origin/main -- planning/backlog.md planning/active/task_plan.md planning/active/findings.md planning/active/progress.md   # plan files that moved on main since the park
git diff --name-only 0fffcb4c198c50d028e28aa8bb4fb25053741a1e origin/main -- scripts/0153-reports-to-zotero.py data-raw/zotero_upload_check.py scripts/0220-fiss-xls-parse-nfc.R   # plan files that moved on main since the park
git diff --name-only 0fffcb4c198c50d028e28aa8bb4fb25053741a1e origin/main -- scripts/0225-fiss-nfc-rollup.R scripts/0250-fiss-evidence.R R/fiss_nfc.R data/upce/fiss_step2_fishcoll_upce.csv   # plan files that moved on main since the park
git diff --name-only 0fffcb4c198c50d028e28aa8bb4fb25053741a1e origin/main -- data/pine/fiss_step2_fishcoll_pine.csv data/fiss_site_species.csv data/fiss_evidence.csv   # plan files that moved on main since the park
git diff --name-only 0fffcb4c198c50d028e28aa8bb4fb25053741a1e origin/main -- vignettes/tuning-chinook-rearing.Rmd R/tuning_report.R data-raw/tuning_reports.R data/peace_members.csv   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/404 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-07 or later (UTC) holds my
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

## Phase 1, 2026-12-11

- Resumed in the `knowledge-404` worktree; merged `origin/main` (move 41's tick, the only plan file that moved). The four
  open decisions were answered in #404's body (owner, 2026-12-07), each the recommended option; recorded in
  `task_plan.md`'s decisions.
- Frozen set written from `findings.md` (86). Step 5's re-list at the go: 85 open, `GO-CLOSED: #383` (move 41, PR #401),
  no `GO-NEW`, no `GO-MERGED`; #383 written under `## Closed and transferred` and on the pass's `**Verified:**` line.
- The draft diff applied to the 0fffcb4c file and merged three ways onto `main`'s (one conflict, move 41's row).
- Coverage: all 86 frozen issues placed (#404 exempt). Lanes: the five clashes the report named, each settled by its edge.
- Move 43's umbrella body drafted after the go stamp; the public scan of `planning/backlog.md` and the draft: clean.

## Phase 2, 2026-12-11

- Filed move 43's umbrella as #405, the body the report showed; `#90043` replaced by `#405` in the Moves table, the
  Order table and batch 62's carry line. `members_check.sh --list` reads #402 and #403 in batch 62.
- #395's body edited as the report showed; `members_check.sh --list` reads #385, #318 and #397 in batch 58.
- #177 (waits on move 43, #405), #313 (move 42 added) and #374 (blocked by #399) edited through `--body-file`.
- Tick check: every open move ticks cleanly on a copy. Lanes against `main`'s file: the five clashes the report named,
  each settled by a `waits on` edge (13–44 also shares `scripts/0335-promote.R`, settled by the same edge). Model read:
  every open move names a rubric word. `prwaits`: none. `free`: moves 13, 35, 38 and 42 (42 the new one, lane W).

## Validation, 2026-12-11

`/code-check branch`, five rounds (`review-round1.md` to `review-round5.md`):

| Round | Findings | Fixed | Inside previous fix? |
|---|---|---|---|
| 1 | 2: a home path in this file's resume block; move 8's owed redraw and move 43's evidence change missing from batch 46 and #177 | 2 | — |
| 2 | 1: #398's body lacked its waits on moves 13 and 27 | 1 | yes (a body round 1 edited) |
| 3 | 2 (enumeration of 15 orders and owed steps): the order with move 43 missing from #322's and #277's bodies | 2 (and #405 names both; #395 retitled) | yes |
| 4 | 1 (re-enumeration, 19 rows pass): #398 and #403 still said unplaced | 1 (and #405's wording) | yes |
| 5 | 0 (enumeration of 44 sentences in 15 bodies) | — | — |

Ended on the enumeration of round 5. Mechanism: the pass edited bodies from a recalled list, so sentences its own
placements made false survived in bodies nobody re-read. Five rounds, at the per-task bound.
