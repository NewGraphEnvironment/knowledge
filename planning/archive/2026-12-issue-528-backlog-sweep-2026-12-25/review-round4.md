Round 4 of the branch review: every sentence round 3's fix wrote or changed, listed by script (61), then the other copies of each changed fact.

## Checklist read

- code-check-python.md: in full (9 headings).
- code-check.md: the prose of all 14 headings under Mechanisms (table rows skipped), and "Documentation Staleness"; the other headings not read.
- code-check-r.md, code-check-shell.md, code-check-spatial.md: no section read; the diff holds no R, no shell script and no spatial code.

index, diff and changed files read from file

## Findings

- **[severity: bug]** planning/backlog.md:2150-2153 (the same text in planning/active/backlog_pass.py:96-99, planning/active/task_plan.md:147-151 and #529's "Why here") — for the group `4ICU2XDB;87KUWYF3` the route given is the wrong way round, and the count before it is short by one.
  - `4ICU2XDB` is cited by no document either. Its key stands in this repository's `data/habitat_modelling_members.csv:56` (a build list), in one archived plan's working tables in another repository, and in one bibliography file: the same standing as `JQ79N33U` and `TV74532E`, by the test `research/zotero_libraries.md` states ("Who cites what"). Read by exact key in every local checkout, and by a code search of the organisation. So four records in the ten are uncited, not three.
  - "So citing the other copy's key frees it" therefore sends the plan to change `87KUWYF3`'s key on 77 rows of `data/literature_evidence.csv`, and in two members lists, to a key nobody cites. The two records' PDFs differ (different md5), so each of the 77 quotes and pages would then be checked against another file. Merging `4ICU2XDB` into `87KUWYF3` changes one row, in `data/habitat_modelling_members.csv`, which the Touches line does not name.
  - For `PJKEP8P6` and `DSV49VIG` the sentence is right: reports elsewhere cite `9CKC9KTU` and `YYK6JRBL`.
  - Rounds 2 and 3 both changed the count sentence, and round 3 wrote the other, so cut rather than reword. Words that can go, in all four copies: "Three records in the ten are cited by no document:" (in #529 and the plan, "Three records in the ten that citations hold are cited by no document:"), leaving "#521 merges …"; and ", so citing the other copy's key frees it". What is left is true. Add `data/habitat_modelling_members.csv` to the three Touches lists.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** planning/backlog.md:2153-2155 (the same in backlog_pass.py:99-101, task_plan.md:49-51 and 153-154, and #529's next paragraph) — "The 67 touch no store, but #521's side items can: `5F63ZQUX` and `3H7AW369` are both in `fraser`" no longer covers the move. Round 3 added four of #482's groups to its work, and settling three of them trashes, or replaces, records that six other stores read: `PJKEP8P6` (`habitat_modelling`, `sockeye_kokanee`), `DSV49VIG` (`bull_trout`, `bull_trout_grayling`, `coho`, `habitat_modelling`) and the `4ICU2XDB;87KUWYF3` pair (`habitat_modelling`, and `coho` and `temperature` where `87KUWYF3` is the one to go). The reason given, a merge that hands a file to a record, also leaves out a merge that trashes the record a store reads. The next clause does ask the plan to name its stores, so this misleads on the size of the work and the pushes rather than breaking it. Stores read from the listing script's `--detail` run of today.
  - Words that can go: "but #521's side items can: `5F63ZQUX` and `3H7AW369` are both in `fraser`, and" (in #529, the sentence "#521's side items can: … changes that store."), leaving "The 67 touch no store" and the instruction that the plan names the stores it updates and pushes.
  - **Rule:** code-check.md "Documentation Staleness"

- **[severity: fragile]** #482's body, second paragraph — a copy of the gate the fix missed. It still says "move 73's plan gate decides whether this issue closes with them recorded in `data/zotero_duplicate_groups.csv`", "them" being all 13 groups. The gate is now whether #482 closes once four are settled and the other nine are recorded. #482 has no task for the four, and #521's tasks do not name them, so a reader of either member issue would record all 13 and close. Words that can go: "; move 73's plan gate decides whether this issue closes with them recorded in `data/zotero_duplicate_groups.csv`", since #529 holds the gate.
  - **Rule:** code-check.md "Documentation Staleness"

## Enumeration

Sentences 1 to 12 are planning/active/task_plan.md, 13 to 29 planning/backlog.md, 30 to 41 #303, 42 to 45 #491, 46 to 54 #520, 55 to 61 #529. A fragment is a changed line inside a longer sentence, read with the whole of it.

| n | sentence | verdict | source read |
|---|---|---|---|
| 1 | the Nazko moves neither folds nor pick; four of the 13 can be settled here | holds | measured (below the table); `data/zotero_duplicate_groups.csv`, 13 `left` rows: three by citation and the note group |
| 2 | whether #520 closes is the owner's | holds | #520, last sentence of its measurement section, the same |
| 3 | the plan's row for move 73 | holds | planning/backlog.md:531 and #529, the same gate; 4 + 9 = 13 (3 citation groups and the note group; 7 citation groups and the 2 with different report ids) |
| 4 | `merge-items` leaves a note behind unless the row names it | holds | `0275` `do_merge_items()`, lines 326 to 332 and 351 to 353: moves only named keys, tests `parentItem` alone |
| 5 | Touches, 92 | wrong | all ten added paths exist, and a grep for the three citation keys finds no other tracked file outside planning and logs; `data/habitat_modelling_members.csv`, the one file the cheaper merge changes, is missing. Finding 1 |
| 6 | 13 still hold more than one record | holds | the 13 `left` rows |
| 7 | three records in the ten are cited by no document | wrong | `4ICU2XDB` is a fourth. Finding 1. The rest holds: no PDF in `TV74532E`'s group; `patch` rows, `scripts/README.md` 791 to 792 |
| 8 | four can be settled: three by the key, one by its note | wrong | "cited only by this repository" holds for all three keys (code search outside this repository: 0, 0, and one hit that is the longer key of `4ICU2XDB`); "so citing the other copy's key frees it" is the wrong route for `87KUWYF3`. Finding 1. The note is on `ZBQX4NDZ` alone, and no document cites either copy |
| 9 | the other nine stay for the table's reasons | holds | seven citation groups, each with two or more keys cited, at least one of them only outside this repository; two with different report ids |
| 10 | read what only the copy to go holds | no claim | instruction, unchanged |
| 11 | 11 of the 67 hold a note | holds | `--detail` recounted: 67 groups, 141 records, 18 with no PDF, 11 with a note, none in a store; `0275 --dry-run` does every read and no write |
| 12 | to decide at the plan gate | holds | #511's body, "Answered at the plan gate", 3: b; the archived plan's decision 3, "no, go ahead unattended", and its push task |
| 13 | the Order row of batch 92 | holds | as 3 and 12 |
| 14 | an evidence build on that release adds the Nazko's visits | holds | link v0.116.0's release text ("the only presence cell that moves"); `.tune_population()` keeps visits in range: 51 more |
| 15 | none caught coho; the wider range moves neither folds nor pick | holds | `R/tune_score.R` 119 and 222; measured |
| 16 | do not credit a move to it | holds | follows from 15 |
| 17 | when #520 closes | holds | #520, #491 and #303 agree |
| 18 | moves 68 and 69 have merged | holds | Moves table; #491 |
| 19 | read what only the copy to go holds | no claim | instruction, unchanged |
| 20 | 11 of the 67 hold a note | holds | as 4 and 11 |
| 21 | #482's own tasks are done, 13 left | holds | #482 body, three ticked tasks |
| 22 | #521 merges three records | holds | #521 body; the words before it, on the count, are 7's. Finding 1 |
| 23 | four of the 13 can be settled here | wrong | as 8. Finding 1 |
| 24 | the other nine stay | holds | as 9 |
| 25 | the 67 touch no store, but #521's side items can | wrong | true of the 67 and of `fraser`, but the four groups the move now settles reach six other stores. Finding 2 |
| 26 | more than one pull request's work | no claim | instruction, unchanged; it matches #529 |
| 27 | the gate | holds | as 3 and 12 |
| 28 | members | holds | #529's table |
| 29 | Touches, 92 | wrong | as 5. Finding 1. The move-order parser reads the longer list: move 73 is still free beside every open move but 74 |
| 30 to 38 | #303's title, opening, problem and first two tasks | no claim | not changed by the pass; #303 has no saved earlier body, so the script lists them |
| 39 | the third task, on #520 | holds | as 15; "if that is still open" fits 17 |
| 40, 41 | the last task and the wait | no claim | not changed by the pass; link#490 is open |
| 42 | #491's opening | no claim | only the title line was added in the comparison; the text is the earlier body's |
| 43 | the build adds the Nazko's visits | holds | as 14 |
| 44 | the wider range alone moves neither | holds | as 15 |
| 45 | if #303 comes first, #520 closes there | holds | as 17 |
| 46 | #520, if we do it | holds | as 15 |
| 47 | #520, if we never do | holds | as 15 |
| 48 | heading, the range alone cannot move the pick | holds | as 15 |
| 49 | the scorer keeps only groups with both outcomes | holds | `knw_tune_score()`, line 119, before `.tune_score_wsg()` deals the folds |
| 50 | the same groups and the same folds, five seeds | holds | measured |
| 51 | what the section said, and where it came from | holds | the saved earlier body; the fold function on the whole population changes 44 of the 92 shared groups |
| 52 | the population | holds | measured: 6,184 visits, 1,211 with coho, 92 groups; 6,235, 1,211, 93 |
| 53 | a move comes from something else that build changes | holds | as 15 |
| 54 | whether #520 stays open is the owner's | holds | as 2 |
| 55 | #529's title and opening | no claim | the title line was added in the comparison; the opening is unchanged |
| 56 | three records in the ten | wrong | as 7. Finding 1 |
| 57 | four of the 13 can be settled here | wrong | as 8. Finding 1 |
| 58 | the other nine stay | holds | as 9 |
| 59 | 11 of the 67 hold a note | holds | as 4 and 11 |
| 60 | Touches | wrong | as 5. Finding 1 |
| 61 | to decide at the plan gate | holds | as 3 and 12 |

61 sentences: 36 hold, 9 wrong (5, 7, 8, 23, 25, 29, 56, 57, 60), 16 make no claim or were not changed.

**The measurement, made again here** on the published evidence (its md5s are the coho rearing summary's), through `.tune_base()`, `.tune_population()` and `.tune_modelled()`: with the Nazko put in range the scorer's rows are the same 4,628 visits in 63 groups, and the folds are identical on seeds 54 to 58; the published folds in `data/tune/CO_rear_groups.csv` come back from them. With the same rows and folds every later step is the same.

**Every path takes that cut.** `knw_tune_smoke()` (`R/tune_smoke.R` 82), `knw_tune_score()` (119) and `knw_tune_curve()` (`R/tune_curve.R` 95) each call `.tune_modelled()`; the bootstrap, the four more seeds and the nested check run inside `knw_tune_score()` on its rows; `knw_tune_run()`'s floor and power counts read groups with both outcomes; `scripts/0320-tune-run.R` scores only through `knw_tune_run()`, `DEV=1` included. Only the reported population moves (`visits_in`, `groups`).

**Other copies of each changed fact**, read by claim in planning/backlog.md, task_plan.md, backlog_pass.py, findings.md and the bodies of #303, #482, #491, #520, #521, #527, #529 and #530:

| fact | copies | agree |
|---|---|---|
| the Nazko and the folds | backlog.md, backlog_pass.py, task_plan.md, #303, #491, #520 | yes |
| when #520 closes | backlog.md, backlog_pass.py, task_plan.md, #303, #491, #520 | yes |
| the four groups and the nine | backlog.md (Order row and section), backlog_pass.py, task_plan.md, #529 | yes with each other; #482 not. Finding 3 |
| the gate on #482 | the same, and #482 | #482 not. Finding 3 |
| the uncited records | backlog.md, backlog_pass.py, task_plan.md, #529, #521 | #521 names its three without counting, so it holds; the others are finding 1 |
| notes and `merge-items` | backlog.md, backlog_pass.py, task_plan.md, #529 | yes; #521 says to read what only the copy to go holds |
| batch 86 unattended | backlog.md, backlog_pass.py, task_plan.md, #529 | yes; batch 86's own row asks the question, as it was put |
| the stores | backlog.md, backlog_pass.py, task_plan.md, #529 | yes with each other. Finding 2 |

`backlog_pass.py`, rerun on the file at e0c57f43 with 529, writes planning/backlog.md byte for byte. #527 and #530 hold none of these facts.
