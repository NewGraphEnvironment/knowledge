# Progress — Backlog move 23: two new literature stores, kokanee and sockeye, beaver and floodplain (#307)

## Session 2026-12-04

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `307-backlog-move-23-two-new-literature-store` off origin/main
- Scaffolded PWF baseline from issue #307 with the drafted phases
- Next: parked 2026-12-04; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#307 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `307-backlog-move-23-two-new-literature-store`,
parked 2026-12-04 by `/planning-init knowledge#307 park review`, branched from origin/main at 15a08d5.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[307-backlog-move-23-two-new-literature-store]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-307 307-backlog-move-23-two-new-literature-store and cd there
git checkout 307-backlog-move-23-two-new-literature-store   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 15a08d587911e0206e8f5df5d961ec02ae6f0f5c origin/main -- planning/backlog.md scripts/0270-habitat-collection-build.py scripts/0153-reports-to-zotero.py   # plan files that moved on main since the park
git diff --name-only 15a08d587911e0206e8f5df5d961ec02ae6f0f5c origin/main -- scripts/0275-zotero-attachments-tidy.py scripts/0150-store.R scripts/0280-literature-verify.R scripts/README.md   # plan files that moved on main since the park
git diff --name-only 15a08d587911e0206e8f5df5d961ec02ae6f0f5c origin/main -- data/sockeye_kokanee_members.csv data/sockeye_kokanee_additions.csv data/coho_members.csv data/coho_additions.csv   # plan files that moved on main since the park
git diff --name-only 15a08d587911e0206e8f5df5d961ec02ae6f0f5c origin/main -- data/fdis_species_codes.csv data-raw/kokanee_presence_rules.R research/kokanee_sockeye.md research/README.md   # plan files that moved on main since the park
git diff --name-only 15a08d587911e0206e8f5df5d961ec02ae6f0f5c origin/main -- research/coho_upper_fraser.md inst/NOTICE.md CLAUDE.md planning/archive/2026-10-issue-56-public-flip/public_sweep.py   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/307 --jq '.author_association, .body'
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

## Session 2026-12-04 (resume on m4, parked again at 17:3x UTC for a login change)

- Recorded the owner's answers (A(a), B(a), C(b), D(a)) and re-planned Phases 1, 4 and 6 for C(b); corrected batch
  33's Touches line (commit c324128f, amended into one commit with the findings).
- Phase 1: member check `FREE #304`; `RFMHD7P5` re-measured (before column in `findings.md`); the 10 members' title
  pages read; the group's kokanee and sockeye items judged; link's range-layer note read; candidates confirmed and
  six PDFs fetched into this worktree's ignored `data/rag/pdf/sockeye_kokanee/`. All in `findings.md`.
- Still open in Phase 1: the existing-store search (its run was in flight at the park, below), the candidate table
  in one place, Shortreed 2001, Wood 1995, Wilson 2021 (UNBC), and the coverage check.
- Next: ask the owner once for the hand-download list (findings, "Open but refused" and "Closed"), saved into
  `data/rag/pdf/sockeye_kokanee/` of this worktree; then Phase 2.

The store-search runner, if its log has no `DONE` line (from the worktree root):

```
for st in fraser peace habitat_modelling bull_trout sturgeon; do v=TRUE; for q in "telling juvenile kokanee from juvenile sockeye in lake surveys" "kokanee and sockeye in the same lake distinguished by size, gill rakers or genetics" "kokanee above a falls or barrier that sockeye cannot pass" "kokanee introduced or stocked into a lake or reservoir"; do echo "### store=$st query=$q"; ACTION=query STORE=$st QUERY="$q" TOPK=5 VERIFY=$v Rscript scripts/0150-store.R 2>&1; echo "### exit=$?"; v=FALSE; done; done > scripts/logs/rag/20261204_query_kokanee_existing_stores.log; echo DONE >> scripts/logs/rag/20261204_query_kokanee_existing_stores.log
```

## Session 2026-12-04 (m4, third login): Phases 1 to 6 done, /code-check branch in flight

- Phase 1: store search recorded (20 hybrid queries; readable `_hits.log`), candidate table, coverage; owner's hand
  downloads (10) and Hyatt 2018 fetched. Phase 2: `data/sockeye_kokanee_{members,additions}.csv` (35 members, 26
  additions). Phase 3: `0270` dry, live, dry (no `would`); `RFMHD7P5` 10 to 63 items, 58 with a PDF.
  Phase 4: store built (49 documents; 7 scans owed OCR, #352), check ok, four queries, pushed (ETag match);
  `habitat_modelling` 465 to 505 documents (40 added, all from `RFMHD7P5`), pushed (ETag match).
  Phase 5: `data-raw/kokanee_presence_rules.R` (reproduces link's five counts; rule 126 present, 11 undecided of
  137), `research/kokanee_sockeye.md` (26 quotes; full `0280` gate exits 0, 446 research quotes), meaning audit in
  findings. Phase 6: docs, backlog split (#275 unplaced), issue bodies #304/#307/#275, follow-ups #352 (OCR) and #353
  (duplicates).
- Fixed a log collision: `20261204_push_habitat_modelling.log` was #306's; restored, this branch's renamed `_rfmhd7p5`.
- Merged origin/main (e1185416), clean; tests 2,806 passed, 0 failed.
- `0280` runs from a scratch library holding link 0.105.0 and crate 0.24.0 (`R_LIBS=`), leaving m4's link 0.78.1.
- Commits: 33b0295c to e1185416 (see `git log`).
- Next: `/code-check branch` round 1 spawned 18:33 UTC, findings to `planning/active/review-round1.md`; then
  rounds 2 and 3 (floor), the verdict (4b), `/planning-archive`, `/gh-pr-push`. Owed after merge: link's kokanee
  issue body (rule, counts, pointer), Price et al. 2019's PDF by hand.
- Code-check round 1 (review-round1.md): 7 claim errors and 1 fragile definition, all accepted and fixed (SK variant has no
  lake test; the lake-above-barrier row is a stand-in for link's alternative; the search sentence; the user-defined barrier
  clause removed; Wilson scoped to the reservoir's native kokanee; Wood stated as a hypothesis; the ten groups re-described;
  unmatched lakes read as not on the list). Script labels updated, log rerun. Next: confirm 0280 single-file passes on the
  edited file, then round 2 (to review-round2.md), round 3, verdict, archive, PR.
- After round 1's fixes: 0280 single-file 26/26 verified_text. The committed full-gate log (scripts/logs/habitat/20261204_literature_verify*.csv) predates those fixes: rerun the full gate (R_LIBS=<scratch lib with link v0.105.0>) and commit its log before the PR. Commit 4381bdd0.

## Session 2026-12-05 (m4, resume to PR)

- Merged origin/main (#354, #342 landed), clean. Full `0280` gate rerun after round 1's fixes on the merged tree
  (`R_LIBS=` scratch library with link 0.105.0 and crate 0.24.0): exit 0; 1,304 evidence rows, 117 registry quotes,
  446 research quotes, every coverage cell filled. Against the 2026-12-04 run the evidence and registry logs are
  byte-identical and the research log differs only in `research/kokanee_sockeye.md`'s line numbers, so the
  2026-12-04 logs this branch added are replaced by `scripts/logs/habitat/20261205_literature_verify*.csv`.
- `/code-check branch` rounds 2 to 5 (`review-round2.md` to `review-round5.md`): round 2 found 2 defects inside round
  1's fixes (48ee50d5); round 3 named the mechanism (a sentence held true because its quote or count is true, the
  source's qualifier dropped, each fix reaching only the copy pointed at) and enumerated 164 claims, 11 failing, 9
  findings, fixed with decision D written into #307's body and batch 33's Touches label corrected (cab522cc; the body's
  "Before the merge" task ticked); round 4 re-enumerated 89 rows over those fixes, 2 failing inside them (6da50aab);
  round 5 enumerated 34 rows, 2 failing in one sentence, which was cut (330e5d73). Both cut passages are recorded for the
  owner in `findings.md`. Full `0280` gate rerun after the cuts, exit 0 (cbb60f04). Verdict: enumeration, 5 rounds.
- Downloads checked: the owner's ten PDFs of 2026-12-04 were already taken in; Price et al. 2019 is not there, so it
  stays owed by hand.
