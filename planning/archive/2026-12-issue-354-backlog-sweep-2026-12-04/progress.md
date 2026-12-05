# Progress — Backlog sweep 2026-12-04 (#354)

## Session 2026-12-04

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `354-backlog-sweep-2026-12-04` off origin/main
- Scaffolded PWF baseline from issue #354 with the drafted phases
- Next: parked 2026-12-04; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#354 from its parked PWF baseline. Repo: the knowledge checkout, branch `354-backlog-sweep-2026-12-04`,
parked 2026-12-04 by `/planning-init knowledge#354 park review`, branched from origin/main at 3f72595.
Run these in order, and stop at the first that fails; each failure means what it says:

cd <the knowledge checkout> && git fetch -q origin
git worktree list | grep -F '[354-backlog-sweep-2026-12-04]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-354 354-backlog-sweep-2026-12-04 and cd there
git checkout 354-backlog-sweep-2026-12-04   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 3f725956543aabc9ebb1e2b56c953b9311391cd6 origin/main -- planning/backlog.md planning/active/backlog_draft.md planning/active/findings.md R/fiss_visits.R R/link_flow.R   # plan files that moved on main since the park
git diff --name-only 3f725956543aabc9ebb1e2b56c953b9311391cd6 origin/main -- scripts/0280-literature-verify.R scripts/0153-reports-to-zotero.py scripts/0150-store.R scripts/0154-corpus-tag.R   # plan files that moved on main since the park
git diff --name-only 3f725956543aabc9ebb1e2b56c953b9311391cd6 origin/main -- data/archive_index.csv data/zotero_key_map.csv research/grayling_habitat.md research/access_gradients.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/354 --jq '.author_association, .body'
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

## Phase 1, 2026-12-05 (UTC)

- Resumed in the `knowledge-354` worktree; nothing on main moved since the park (3f725956)
- The owner's answer in #354's body ("Answered at the plan gate, 2026-12-05"): move 8 opens now, after moves 13 and 27
  (option a). Recorded under "Decided at the gate"; `## Open decisions` removed; the draft's move 8 row, batch 46's
  Order row and section, and the `**Verified:**` paragraph carry it
- Step 5's re-list: no `GO-CLOSED`, no `GO-MERGED`; one `GO-NEW`, #355 (`knw_compare_rules()` and fresh 0.54.0),
  left for the next pass
- `planning/backlog.md` written from the draft; coverage check: all 88 frozen issues placed (#354 exempt)

## Phases 2 to 4, 2026-12-05 (UTC)

- Scan: `public_leak_scan` clean on `planning/backlog.md`, both umbrella drafts, the research issue's body and #177's
  and #345's edited bodies
- Filed move 33 as #357, move 34 as #358, and the research issue (the `grayling_habitat.md` fold) as #359; #356 was
  taken by someone else meanwhile
- #177 gains batch 46 and its state paragraph reads open (the owner's answer a); #345 gains #346 and drops its wait on
  #346's fix. `members_check.sh --list`: #177 lists #348 and #349 under 46, #345 lists #346 and #333 under 45, #357
  lists #353, #352, #318 under 47, #358 lists #337, #334 under 48 and #338 under 49
- `#9001`/`#9002` replaced by #357/#358 (8 places); tick check clean on a copy; `lanes` against `main`'s file prints
  exactly the report's seven new `CLASH` lines (six new pairs; 8 and 27
  already clashed on `main`, and the pass adds paths to it) and no `UNKNOWN`; model check clean; `prwaits` empty

## Code check, 2026-12-05 (UTC)

- `/code-check branch`, five rounds (`review-round1.md` to `review-round5.md`); round 2 found a defect inside round 1's
  fix and round 4 one inside round 1's #339 edit, so the loop ended on an enumeration: round 3 checked all 96 claims
  the pass wrote, round 5 the 58 state claims (56 held; the 2 that failed were fixed and their facts checked)
- Fixed in the file: batch 48's `CLAUDE.md` wait clause (cut after a second wrong rewording), wet's open work on batch
  46, #219's upload state, batch 49's key-map direction, #339's restore check (already run, per #219), move 34's wait
  on move 23 (its branch edits `0280`, not `0150`), #219's `fdis/v3` route in batch 46's gate; a home path and a
  machine fact out of the planning files
- Edited on GitHub: #348 (the evidence already reads wet), #339 (title and status), #177 (title, batch 46), #301 (the
  #339 row), #358 (the wait reason)
- Verdict: `review-verdict.md`, ended by enumeration at 9551dae9
- The owner agreed to close #339 (asked after round 4); round 6 reviewed that change (d0b08814) and found only GitHub
  text to fix: #301's `waits on` cell for #339, and #339's status and ticks, both edited. Verdict rewritten at six rounds
