# Code-check round 5 (#551): closing enumeration

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (all fourteen; table rows and evidence blocks skipped). The headings under "Rules that stand alone", "Security" and "Spreadsheets and PDFs" were read by index line only; none names a tool or shape this diff uses.
- code-check-r.md: 0 headings read in full. The diff changes no R code; R sources (`R/review_grade.R`, `scripts/0325-publish.R`, `scripts/0310-evidence-build.R`, `R/link_flow.R`) were read only to check claims.
- code-check-shell.md: 0 headings read in full. No index line names a tool or pattern the diff uses (Markdown prose and a Python string-replacement script).
- code-check-spatial.md: 0 headings read in full. The diff uses no spatial tool.
- index, diff and changed files read from file.

Sources checked for this round: the live bodies of #162, #348, #351, #464, #491, #541, #547, #553, #554 and NewGraphEnvironment/link#687 (fetched again 2026-12-28; each byte-identical to the copies the round was given); `planning/backlog.md` and `planning/active/backlog_edits.py` at HEAD 0ac1c15d (origin/main has not moved since: `HEAD..origin/main` is empty, and the merge brought only `CLAUDE.md`); wet's `R/wet_db_load.R` on `main` (refuses a table whose columns differ, "drop it and load again"; appends `; subset <filter>` to the comment for a partial load); link's `data-raw/discharge_wet_load.R` (`months = 0, pick_only = TRUE`); link's `planning/backlog.md` batch 25 (move 17, link#502, steps 1 to 4 for #687); `R/review_grade.R` 313-319; `scripts/0325-publish.R` 185-197; `scripts/0310-evidence-build.R` 83 and `R/link_flow.R` 73-75; `data/tune/CH_rear_grades_record.csv` `discharge_load` (wet's 2026-10-24 build, b4bbc50, no `; subset`); issue and PR states through gh (57 open issues = the 55 frozen plus #553 and #554). The backlog parser's `list` on a copy parses moves 78 and 79 as written.

Private-text check of the diff and the ten bodies: searched for home paths, host and machine names, local ports, local env and credential files, password-manager references, database service names and private repository names. Nothing found.

## Enumeration (117 rows)

`same` rows confirm round 3's verdict (round 3's table numbered these one or more lower; matched by text).

| # | state | where | verdict | checked against |
|---|---|---|---|---|
| 1 | same | backlog | held | 55 frozen; 57 open now, the 55 plus #553, #554 |
| 2 | same | backlog | held | `R/review_grade.R:313-319` refuses another flow load or walk md5; counts per findings.md |
| 3 | same | backlog | held | PR #552 open on `301-large-river-flow-limits`; #549 open |
| 4 | same | backlog | held | #429 open; link#502 "(waiting)"; #162 open; #239 open |
| 5 | same | backlog | held | PR #550 merged 23:23:38Z; the only open PR is #552 |
| 6 | same | backlog | held | wet#387, wet#389 open; link#697 open (15 % gradient) |
| 7 | same | backlog | held | round 3: seven flagged; #329, #426 to #429 open; #553, #554 filed |
| 8 | same | backlog | held | #551 |
| 9 | same | backlog | held | no closure proposed |
| 10 | same | backlog row | held | parser: open, AG, —, sonnet |
| 11 | same | backlog row | held | parser: open, AD, —, opus |
| 12 | same | backlog | held | PR #548 merged, #544 closed |
| 13 | same | backlog | held | round 3: fresh#257 closed, three replacements open |
| 14 | same | backlog | n/a | fragment |
| 15 | same | backlog row (line 573) | **false since the round 4 cut** | "the database's reload stays with move 65": the reload is now link#687's and move 65 only checks it and loads where a check fails (batch 46, #541 task 1, #348). Finding F1 |
| 16 | same | backlog row | held | batch 98's gate |
| 17 | changed | backlog batch 46 | held | link batch 25 / link#687 task 1: reload before any build with `discharge_source: wet`; `area_source` added by wet's build; link's script loads `months = 0, pick_only = TRUE`, which `wet_db_load()` comments `; subset ...`; `0310` reads `pick`, `pcic_routed`, `wet_balance` (`0310:83`, `R/link_flow.R:73-75`) |
| 18 | changed | backlog batch 46 | held as a rule, short in one state | where link has not reloaded the retune's database (table without `area_source`), `wet_db_load()` refuses until the table is dropped, and the drop is not gated on the owner's answer in claim 19. Finding F2 |
| 19 | changed | backlog batch 46 | held | grade record names wet's 2026-10-24 build; link#687 task 2 copies the annual pick to a side table; the owner question sits in link#687's knowledge bullet 2. Scope "before its reload" is link's reload only (F2) |
| 20 | changed | backlog batch 46 | held | `.knw_review_build_check()` compares the live comment with the graded load; `0325:193-197` stops on a different live load; a promotion rewrites the grade records |
| 21 | same | backlog | held | `R/review_grade.R:317-318` walk md5 check |
| 22 | same | backlog | held | #348 owed list "Land #162 ... before the retune's runs" |
| 23 | same | backlog | held | `wet_db_load()` writes `discharge.wet_load` (`wet_load_record`) whoever loads |
| 24 | same | backlog | held | findings.md |
| 25 | same | backlog | n/a | heading |
| 26 | same | backlog | n/a | heading |
| 27 | same | backlog | n/a | pointer |
| 28 | same | backlog | held | #541 "What changed" |
| 29 | same | backlog | held | script reads `wet_catalog()` parts; run record names 2026-12-05 |
| 30 | same | backlog | n/a | instruction |
| 31 | same | backlog | held | `research/segment_low_flow.md` 24 segments, 7.66 km, 1,103 to 882 km² |
| 32 | same | backlog | held | findings.md: 84.850 to 85.738, 20.708 to 19.821 |
| 33 | same | backlog | held | findings.md basin-size line |
| 34 | same | backlog | held | #541: no `pcic_routed` row changed |
| 35 | same | backlog | held | round 3's line references in the research file |
| 36 | same | backlog | held | wet#387, wet#389 open |
| 37 | same | backlog | held | round 3: script holds HYDAT to the run record |
| 38 | changed | backlog batch 97 | held | #541's three tasks: reload (link#687's, the retune checking, task 1), count (ticked, in batch 46), rerun (this move) |
| 39 | same | backlog | held | CLAUDE.md: `data/tune/flow_window/` read by none of the three |
| 40 | same | backlog | held | |
| 41 | same | backlog | held | |
| 42 | same | backlog | held | |
| 43 | same | backlog | n/a | heading |
| 44 | same | backlog | n/a | heading |
| 45 | same | backlog | n/a | pointer |
| 46 | same | backlog | held | `inst/method/baselines.csv` placeholders |
| 47 | same | backlog | held | round 3 Zotero search |
| 48 | same | backlog | held | procedure |
| 49 | same | backlog | held | rows 98, 99, 116 `cited_source` |
| 50 | same | backlog | held | procedure |
| 51 | same | backlog | held | CLAUDE.md append rule |
| 52 | same | backlog | held | `species/bull_trout` feeds three stores (CLAUDE.md) |
| 53 | same | backlog | held | PR #548 |
| 54 | same | backlog | held | row 98 pinned by the page |
| 55 | same | backlog | held | link#697 open |
| 56 | same | backlog | held | |
| 57 | same | backlog | held | |
| 58 | same | backlog | held | `0320` starts from link's `default` at the build's `link_sha` |
| 59 | same | backlog | held | #553 |
| 60 | same | backlog | held | labels; #351, #464 bodies |
| 61 | same | backlog | held | |
| 62 | same | backlog | held | |
| 63 | same | backlog | held | PR #548's files |
| 64 | same | backlog | n/a | heading |
| 65 | same | backlog | held | as 3 |
| 66 | same | backlog | held | PR #389 merged |
| 67 | same | backlog | held | `research/bayesian_alignment.md` names it as still to run |
| 68 | same | backlog | held | #537, #531, #530, #544 closed; PRs merged |
| 69 | changed | #541 | held | wet `R/wet_db_load.R`: a dataset whose columns differ "is refused and left as it is: drop it and load again" |
| 70 | changed | #541 | held | #348 holds the steps; link#687 holds the owner question; link#687 and #541 say wet replaced its parts |
| 71 | same | #541 | held | |
| 72 | same | #541 | held | |
| 73 | changed | #541 | held | link#687 task 1 ("before the next build with `discharge_source: wet`"); #348 "The flow reload"; batch 46 |
| 74 | same | #541 | held | findings.md |
| 75 | same | #541 | held | as 29 |
| 76 | same | #541 | held | as 32 |
| 77 | same | #541 | held | #348 Proposed |
| 78 | same | #541 | held | as 39 |
| 79 | same | #547 | held | |
| 80 | same | #547 | held | |
| 81 | same | #547 | held | |
| 82 | same | #547 | held | as 60 |
| 83 | same | #547 | held | #553 |
| 84 | same | #547 | held | row 116 |
| 85 | same | #547 | held | |
| 86 | same | #348 | n/a | heading |
| 87 | same | #348 | held | #541; 53,800 against 53,833 is the plan review's settled difference |
| 88 | same | #348 | held | as 17 |
| 89 | changed | #348 | held as a rule, short in one state | as 18: F2 |
| 90 | changed | #348 | held | as 19 |
| 91 | changed | #348 | held | as 20 |
| 92 | same | #348 | held | as 23 |
| 93 | same | #162 | held | as 22 |
| 94 | same | #162 | held | as 21 |
| 95 | same | #351 | held | |
| 96 | same | #351 | held | |
| 97 | same | #464 | held | |
| 98 | same | #464 | held | |
| 99 | same | link#687 | n/a | heading |
| 100 | changed | link#687 | held | `R/review_grade.R:313-316`, `0325:193-197`; the escape clause is gone |
| 101 | changed | link#687 | held | grade record comment has no `; subset`; link#687 task 2 copies the annual pick alone; link batch 25 step 2 says the same |
| 102 | changed | link#687 | held | "renamed aside" names the owner's option (a), not a step; "loads only where a check fails" agrees with batch 46 and #348 |
| 103 | same | #553 | held | |
| 104 | same | #553 | held | |
| 105 | same | #553 | held | words 3,459 against 3,000 |
| 106 | same | #553 | held | |
| 107 | same | #553 | held | instruction |
| 108 | same | #553 | held | round 3's line references |
| 109 | same | #553 | held | |
| 110 | same | #553 | held | |
| 111 | same | #554 | held | |
| 112 | same | #554 | held | |
| 113 | same | #554 | held | |
| 114 | same | #554 | n/a | instruction |
| 115 | same | #554 | held | |
| 116 | same | #554 | held | "reloaded before the next retune": true whoever reloads; link#687 reloads before link's builds, which the retune waits on |
| 117 | same | #554 | held | |

## Remaining copies

Searched `planning/backlog.md`, `planning/active/backlog_edits.py`, `planning/active/task_plan.md`, `findings.md`, `progress.md`, `review-plan.md` and the ten bodies for the rename step, the "name back" escape, "never drop", "the reload is the retune's" and any other sentence giving the reload to the retune.

| where | text (kind) | verdict |
|---|---|---|
| `planning/backlog.md:573` (order row 97), written by `backlog_edits.py:65` | "the database's reload stays with move 65" | contradicts the cut: F1 |
| #348 Proposed, task 1 (body line 19); Problem bullet (line 13) | "Reload the flow load, then rebuild the evidence"; "the database's flow load is reloaded before `0310` runs" | older text, not this pass's. Line 13 is passive and true. Line 19 reads as an unconditional retune reload; harmless where link reloaded (the loader replaces the scenario's rows over the new columns), and the same gap as F2 where it did not |
| link#687 knowledge bullet 2 | "Whether it is kept whole, renamed aside, is the owner's to decide" | an option put to the owner (task_plan open decision (a)), not a step; consistent |
| `planning/active/task_plan.md` 190-197 (ticked tasks of the body edits) | #541's first task "the reload is the retune's (#348) ..., and link's on every other"; #348 "rename the old table aside"; link "a suggestion to rename the old table aside instead of dropping it" | a record of what round 0 wrote, now superseded by the "old flow table" bullet under "Decided at the gate"; not a live instruction, but the archive will carry task text the bodies no longer match. Worth a one-line note on those ticks before `/planning-archive` |
| `planning/active/findings.md:31` | a renamed table's indexes do not collide | a measurement supporting open decision (a); not a step |
| `planning/active/progress.md` 112-127, `review-plan.md` 23, 28 | rename history | session log; history, correct as such |
| backlog lines 478, 488, 499, 525, 590, 819, 821, 1315, 1380, 2186 | "rename" | other subjects (articles, columns, `honest`, store documents, wet internals) |

No copy of "until it has its name back" remains anywhere searched.

### Open decision (task_plan "## Open decisions", item 1) against link#687

- "the load the published grades were made on holds every month and source": the grade records' `discharge_load` names wet's 2026-10-24 build with no `; subset`, and `wet_db_load()` adds `; subset` to any partial load. Held.
- "wet no longer publishes it": link#687 ("wet replaces its published parts in place") and #541. Held.
- "link#687's tasks copy its annual pick to a side table and drop the table": link#687 tasks 1 and 2; link's backlog batch 25 steps 2 and 3. Held.
- "renaming it aside keeps all 29 GB": round 3's `pg_total_relation_size`, 29 GB. Held.
- "Asked on link#687": its knowledge bullet 2 says the owner decides. Held.
- "(b) ... as link#687's tasks say", "If not answered: ... (b)": agree with link's tasks.
- Note, not a finding: if the owner picks (a), the instruction link's operator follows is link's backlog batch 25 step 2, which names a side table "that names it" (the load); that text, not only link#687, would need the change, or a side copy and a renamed table could want one name (round 4's F1 state).

## Findings

- **[severity: fragile]** `planning/backlog.md:573` (order row 97; written by `planning/active/backlog_edits.py:65`), claim 15 — the row's reason still says "the database's reload stays with move 65". Since the round 4 cut the reload is link#687's: batch 46 says link's move reloads first and the retune checks what it left, #541's first task says "The reload is NewGraphEnvironment/link#687's", and batch 97 (claim 38) says "the reload is link's own issue's". A reader of the order table, the one place a session scans for what a batch carries, gets the opposite of the batch text. Reword to "the reload is link's (its issue on the reload), and move 65 checks what it left", in `backlog_edits.py` and the file together.
  - **Rule:** code-check.md "Written data outlives the fix"

- **[severity: fragile]** `planning/backlog.md:1236-1238` (batch 46; `backlog_edits.py:78-80`; #491 line 89, byte-identical), #348 "The flow reload" second task (body line 28), claims 18, 19, 89, 90 — "Where a check fails, it loads the table whole" covers the state where link's reload has not reached the database the retune runs on and the table still holds wet's 2026-10-24 load (no `area_source`, so check 1 fails). There `wet_db_load()` refuses until the table is dropped (wet's own message; #541's "What changed" says the same), and the drop deletes the load whose fate the text leaves to the owner, a load wet no longer publishes (about 29 GB). The owner's question is scoped to "on link's issue, before its reload", so nothing in the steps makes the retune's own load wait for that answer; #348's older task 1 ("Reload the flow load", unconditional) reaches the same state. The state is reachable wherever the retune reads a copy of link's build on another database that link's reload does not cover. Add one clause: where the table still holds the load the published grades were made on, the owner's answer on link#687 applies before this load too (and #541's "read #348's steps and link#687 first" then holds end to end).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
