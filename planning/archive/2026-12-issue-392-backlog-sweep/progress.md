# Progress — Backlog sweep 2026-12-06 (#392)

## Session 2026-12-06

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `392-backlog-sweep-2026-12-06` off origin/main
- Scaffolded PWF baseline from issue #392 with the drafted phases
- Next: parked 2026-12-06; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#392 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `392-backlog-sweep-2026-12-06`,
parked 2026-12-06 by `/planning-init knowledge#392 park review`, branched from origin/main at 69c6ec7.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[392-backlog-sweep-2026-12-06]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-392 392-backlog-sweep-2026-12-06 and cd there
git checkout 392-backlog-sweep-2026-12-06   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 69c6ec71f1ad14538dc36b8508fffdeec62c3541 origin/main -- planning/backlog.md R/fiss_nfc.R tests/testthat/test-fiss_nfc.R man/knw_fiss_nfc.Rd R/fiss_visits.R man/knw_fiss_visits.Rd   # plan files that moved on main since the park
git diff --name-only 69c6ec71f1ad14538dc36b8508fffdeec62c3541 origin/main -- tests/testthat/test-fiss_visits.R scripts/0250-fiss-evidence.R scripts/0310-evidence-build.R data/fiss_evidence.csv   # plan files that moved on main since the park
git diff --name-only 69c6ec71f1ad14538dc36b8508fffdeec62c3541 origin/main -- data/fiss_site_species.csv data/fiss_bcfishobs_class.csv data/nfc.gpkg data/nfc_coverage.gpkg research/fdis_export.md   # plan files that moved on main since the park
git diff --name-only 69c6ec71f1ad14538dc36b8508fffdeec62c3541 origin/main -- data-raw/grayling_workbook_use.R data/gr_use_workbook.csv research/grayling_habitat.md data-raw/fiss_visits_effort_check.R   # plan files that moved on main since the park
git diff --name-only 69c6ec71f1ad14538dc36b8508fffdeec62c3541 origin/main -- data-raw/workbook_bcfishobs_class.R data-raw/README.md data/zotero_attachment_verdicts.csv scripts/0156-rag-dedup.R   # plan files that moved on main since the park
git diff --name-only 69c6ec71f1ad14538dc36b8508fffdeec62c3541 origin/main -- scripts/0153-reports-to-zotero.py data-raw/zotero_upload_check.py research/stream_temperature.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/392 --jq '.author_association, .body'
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

## Phases 1 and 2 (build), 2026-12-06

- Resumed from the park: nothing on `origin/main` moved since 69c6ec71; the owner's answers to both open decisions read
  from #392's body (move 8 waits on move 38; move 25 waits on move 39) and recorded under the decisions
- Step 5's re-list: 81 open against 81 frozen, no `GO-CLOSED`, `GO-NEW` or `GO-MERGED`; coverage check clean with
  `SWEEP_ISSUE=392`; step 6's public scan clean over the file and both umbrella drafts
- Step 7: filed #394 (move 38) and #395 (move 39), numbers written in place of the stand-ins; tick check clean on a copy;
  `lanes` prints the four clashes the report named (28–39, 28–40, 35–39, 36–40), each settled by a `waits on` edge;
  model read clean; no closures
- Step 8: `prwaits` lists no row; backlog committed
- `/code-check branch` round 4 found the new edges unwritten in their target issues' bodies: added a line to #177 (waits
  on move 38), #374 (blocked by #380), #309 (move 39), #313 (moves 39 and 40), and moved #277's and #322's order lines
  from move 32 to move 38; Order row 59 now names the files it fixes
