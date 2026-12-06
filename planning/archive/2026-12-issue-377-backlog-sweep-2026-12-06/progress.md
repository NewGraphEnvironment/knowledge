# Progress — Backlog sweep 2026-12-06 (#377)

## Session 2026-12-06

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `377-backlog-sweep-2026-12-06` off origin/main
- Scaffolded PWF baseline from issue #377 with the drafted phases
- Next: parked 2026-12-06; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#377 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `377-backlog-sweep-2026-12-06`,
parked 2026-12-06 by `/planning-init knowledge#377 park review`, branched from origin/main at 78bbd2a.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[377-backlog-sweep-2026-12-06]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-377 377-backlog-sweep-2026-12-06 and cd there
git checkout 377-backlog-sweep-2026-12-06   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 78bbd2abe6755c66b2e871e7d4c1d2955acf61a0 origin/main -- planning/backlog.md research/parameter_sets.md data-raw/parameter_sets_score.R data-raw/parameter_sets_spawn_score.R   # plan files that moved on main since the park
git diff --name-only 78bbd2abe6755c66b2e871e7d4c1d2955acf61a0 origin/main -- data/zotero_key_map.csv data/corpus_tags.csv data/zotero_attachment_verdicts.csv data/grayling_members.csv   # plan files that moved on main since the park
git diff --name-only 78bbd2abe6755c66b2e871e7d4c1d2955acf61a0 origin/main -- scripts/0150-store.R scripts/0152-rag-add-harvest.R scripts/0153-reports-to-zotero.py scripts/0154-corpus-tag.R   # plan files that moved on main since the park
git diff --name-only 78bbd2abe6755c66b2e871e7d4c1d2955acf61a0 origin/main -- scripts/0156-rag-dedup.R scripts/0161-priority-farm-reconcile.R scripts/README.md research/README.md CLAUDE.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/377 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-06 or later (UTC) holds my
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

## Phases 1 to 3 (step 8), 2026-12-06

- Resumed with nothing moved on `origin/main` since the park. Decision 1 was answered in #377's body (the build does
  #371) and is recorded in the plan.
- Step 5: re-listed 89 open issues against the 87 frozen. None closed; #380 and #381 were filed since the report
  (`GO-NEW`, left for the next pass); no move waited on a merged PR. Wrote `planning/backlog.md` from the parked
  draft, which matches findings' diff applied to `main`. Coverage: all 87 frozen issues placed.
- Step 6: the public scan read the file, the umbrella draft and the research body clean. A sentence repeated in the
  umbrella body ("Move 36 ... waits on this move") was dropped; nothing else differs from the body the report showed.
- Step 7: filed #382 (move 35's umbrella) and #383 (re-verify `research/stream_temperature.md`); every `#9001`
  became #382. The tick check passed on a copy, `lanes` printed the seven new pairs and no other, and the model check passed.
- #371: in #301, #219's waits-on cell now reads `#365 merged`, with the note in the piece cell (`umbrella.sh next`:
  rc 0, ends RUNNING #365). `umbrella` was dropped from #177, #180 and #232 (`umbrella.sh list` no longer names
  them). The closure reason was commented on #371, which is left open for the PR to close.
- Code-check round 1 (branch): clean. Meanwhile PR #378 (move 30) merged and main ticked it. Merged origin/main, and
  recorded #264, #292 and #344 (closed at 17:49 UTC by PR #378) under `## Closed and transferred` as step 5 applies a
  `GO-CLOSED`; `unplaced` against the frozen set again prints only #377.
- Code-check round 2: clean. Round 3 found that #382's start line said "once move 34 has merged" while its own
  waits-on, its Moves row and batch 52 name moves 33 and 34. Fixed in #382's body ("once moves 33 and 34 have
  merged") and in the report's copy of it and its ranked line in `task_plan.md`.
- Code-check round 4 (the mechanism: one fact, what a move waits on, held in several copies): its enumeration found
  every copy the pass wrote in agreement, and one older copy stale: batch 47 counted move 28's waits as ten, which
  this pass made twelve. Fixed.
- PR #379 (move 34) merged at 18:07 UTC and main ticked it. Merged origin/main: the one conflict, the Moves table,
  was resolved by keeping main's ticked row 34 and this pass's rows 35 to 37. Recorded #334, #337, #338 and #358 under
  `## Closed and transferred`; `unplaced` against the frozen set prints only #377, and `lanes`, `free` and `tick` (on
  a copy) accept the file.
- Code-check round 5 (the merge resolution and move 34's closures): clean. The loop ended clean after five rounds, with no
  defect found inside an earlier fix (rounds 3 and 4 each found one in text the pass wrote first or left stale).
