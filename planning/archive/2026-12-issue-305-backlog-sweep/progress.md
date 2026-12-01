# Progress — Backlog sweep 2026-11-29 (#305)

## Session 2026-11-30

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `305-backlog-sweep-2026-11-29` off origin/main
- Scaffolded PWF baseline from issue #305 with the drafted phases
- Next: parked 2026-11-30; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#305 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `305-backlog-sweep-2026-11-29`,
parked 2026-11-30 by `/planning-init knowledge#305 park review`, branched from origin/main at a7a0320.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[305-backlog-sweep-2026-11-29]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-305 305-backlog-sweep-2026-11-29 and cd there
git checkout 305-backlog-sweep-2026-11-29   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only a7a0320cf636e487fe4bb051dadf58fe0e5545eb origin/main -- planning/backlog.md planning/active/backlog_draft.md scripts/0270-habitat-collection-build.py   # plan files that moved on main since the park
git diff --name-only a7a0320cf636e487fe4bb051dadf58fe0e5545eb origin/main -- scripts/0153-reports-to-zotero.py scripts/0150-store.R data-raw/zotero_copy_check.R data/zotero_key_map.csv   # plan files that moved on main since the park
git diff --name-only a7a0320cf636e487fe4bb051dadf58fe0e5545eb origin/main -- scripts/README.md CLAUDE.md research/README.md data/literature_evidence.csv research/zotero_database.md   # plan files that moved on main since the park
git diff --name-only a7a0320cf636e487fe4bb051dadf58fe0e5545eb origin/main -- scripts/0280-literature-verify.R inst/NOTICE.md data/coho_additions.csv data-raw/coho_upper_fraser_records.R   # plan files that moved on main since the park
git diff --name-only a7a0320cf636e487fe4bb051dadf58fe0e5545eb origin/main -- research/coho_upper_fraser.md R/nuseds_records.R scripts/0340-nuseds-build.R data/nuseds_README.md data/nuseds_release.csv   # plan files that moved on main since the park
git diff --name-only a7a0320cf636e487fe4bb051dadf58fe0e5545eb origin/main -- tests/testthat/test-nuseds.R _pkgdown.yml tests/testthat/test-pkgdown-navbar.R vignettes/tuning-method.Rmd   # plan files that moved on main since the park
git diff --name-only a7a0320cf636e487fe4bb051dadf58fe0e5545eb origin/main -- vignettes/tuning-stream-splits.Rmd vignettes/tuning-bayesian-practice.Rmd vignettes/tuning-chinook-rearing.Rmd   # plan files that moved on main since the park
git diff --name-only a7a0320cf636e487fe4bb051dadf58fe0e5545eb origin/main -- data-raw/vignette_bib.R inst/method/settings.csv inst/method/pipeline.csv data-raw/vignette_method.R   # plan files that moved on main since the park
git diff --name-only a7a0320cf636e487fe4bb051dadf58fe0e5545eb origin/main -- inst/vignette-data/method.rds tests/testthat/test-vignette-data.R data-raw/zotero_library_triage.py   # plan files that moved on main since the park
git diff --name-only a7a0320cf636e487fe4bb051dadf58fe0e5545eb origin/main -- data/zotero_library_triage.csv scripts/0276-zotero-libraries-merge.py data/zotero_library_merges.csv   # plan files that moved on main since the park
git diff --name-only a7a0320cf636e487fe4bb051dadf58fe0e5545eb origin/main -- data/zotero_attachment_verdicts.csv research/zotero_libraries.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/305 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-11-30 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words and
my option. Record each under the decisions, move it out of "## Open decisions" (when the
last item moves out, delete the heading) and do not ask it. One whose words do not match
its numbered decision is not an answer: ask that one. No such subsection: nothing answered.
Then anything task_plan.md still lists under its "## Open decisions" heading is not
settled. Ask me each before the phase that needs it, move it to the decisions once I
answer (when the last item moves out, delete the heading), and write a fork you meet
yourself under that same heading.
Start Phase 1 and run every phase to the PR (/code-check branch, /planning-archive,
/gh-pr-push). This message is the resume instruction that starts the run-to-PR
mandate; the merge stays with me.
```

## Build, 2026-12-01

- Resumed on the parked branch; nothing in the plan's files moved on `origin/main` (still a7a0320c). #305's body
  (OWNER) answered both open decisions "a" (2026-12-01): #81 closes, moves 13 and 8 gain their waits. That is the go.
- Step 5: re-listed 71 open against 71 frozen, no `GO-CLOSED`, `GO-NEW` or `GO-MERGED`; the draft copied over
  `planning/backlog.md` (its last line, #81's closure, had been cut mid-sentence: completed); coverage: all 71 placed.
- Step 6: seven umbrella bodies drafted after the go stamp; the scan of the file, the bodies, the research issue and
  the plan files ran clean.
- Step 7: filed the umbrellas, moves 22 to 28 as #306, #307, #308, #309, #310, #312, #313 (two `gh issue create`
  calls failed with a GraphQL error and filed nothing, checked before each retry; move 28 went through the REST API),
  and the research issue #311; each filed body read back identical to its draft. Numbers written in place of 9022 to
  9028; tick check clean on a copy; lanes print exactly the report's pairs, each waiting as reported; models valid.
  #81's closure reason commented, the issue left open for the PR to close.
- Step 8: no row waits on a PR; committed with `planning/active/backlog_draft.md` removed.
- `/code-check branch` round 1 (3 findings, all reproduced and fixed): #223 closed 2026-11-21, before the 2026-11-24
  pass (the Verified line and the closed list said "since the last pass"); the Verified paragraph listed "`0150`'s
  push prints cred's whole merged manifest" as a checked premise, true only below cred 0.9.0, now stated as the floor;
  batch 32 drops `0150`'s copy of the guard that `research/zotero_database.md` names, so the file joins its Touches
  (here and in #306's body) and move 22 waits on move 24, which edits it too. The plan's report is left as the record
  the owner read.
- Round 2 (3 findings, all reproduced and fixed; the first inside round 1's fix): `0150` checks cred 0.5.0 only before a
  build or update and no version before a push, so the Verified line, batch 32, Order row 32 and #306 now ask for the
  floor on every action, the push's included; batch 31's Touches gains `0275` and `0276`, which compare `upload()`'s
  return, so move 28 (which edits `0276`) waits on move 22; #272's body gains `research/grayling_life_history.md` on
  batch 29's Touches, as the file has it.
- Round 3 (asked for the mechanism; 2 findings, both reproduced and fixed): Touches lines were written from the member
  issues' words, not from what the last PR of the same kind changed. Batch 40 gains `CLAUDE.md`, `scripts/README.md`,
  `0153` and `0275` (PR #298, the batch #295 split from, edited them; `CLAUDE.md` and `scripts/README.md` still name the
  five satellite libraries and #295), which makes move 28 clash with 13, 20, 23, 25 and 27: by the plan's rule (the
  latest new move waits) it now waits on 13, 20, 22, 23, 25 and 27. Batch 39 gains `research/bayesian_alignment.md`
  (PR #300 kept its label tables in step) and `tests/testthat/test-settings-register.R`; no new clash. #312's and
  #313's bodies match. Every `CLASH` pair `lanes` prints is now ordered one way.
- Round 4 (the enumeration: every file each new batch's work must change, every added fact, every `CLASH` pair, every
  umbrella body; 2 findings, both reproduced and fixed): batch 37 adds a tracked table at the root of `data/`, so it
  touches `CLAUDE.md` too (here and in #310), which orders move 26 before 27 and 28 and puts 22 in 26's waits directly;
  batch 29's Moves row, Order row and section now say PR #293 merged its first PR on 2026-11-28 (closing #261, #265,
  #268, #269) and that #272's plan settled both gates. Every `CLASH` pair is ordered and `waits on` has no cycle.
- Round 5 (re-ran round 4's clash, umbrella and affected-row enumeration on the fixed file; 2 findings, both in notes
  I had added to umbrella bodies, both cut rather than reworded): #313's note listed move 28's waits without 26, and
  now points at the file's `waits on` cell; #310's note said `CLAUDE.md`'s `data/` list names "each" root table, which
  seven tracked CSVs disprove, and is gone (`CLAUDE.md` stays on the Touches line, on the merged PRs' evidence). The
  file itself held on every row.
