## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (all fourteen; table rows and evidence blocks skipped). No heading under "Rules that stand alone", "Security" or "Spreadsheets and PDFs" names a tool or shape this diff uses; not read.
- `code-check-shell.md`: read "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`" and "A failed `git fetch` leaves the comparison you make next reading stale refs" (the review's own reads); the remaining headings not read.
- `code-check-r.md`: 0 headings read; the diff changes no R code.
- `code-check-spatial.md`: 0 headings read; the diff uses no spatial tool.

Private-text check of the diff, the ten bodies and #491's: searched for home paths, host and machine names, ports, local env and credential files, password-manager references and private repository names; nothing found. `data-raw/public_sweep.py tree` and `commits`: no hits.

index, diff and changed files read from file

## Mechanism

One operational fact (what happens to the flow table at the reload, which stores a collection feeds, what the retune reruns) is restated in several places, the backlog, #491, #348, #541 and link#687, with no single source, so a fix lands in one copy and the others keep the old form. And each copy about the other repository is written from knowledge's model of it, not read from it: a bare `#348` and "backlog batch 46" mean link's own items when read in link, the rerun scope came from the retune's summary instead of #541's list, and (below) the reload's way back assumes link renames the table because knowledge suggested it, while link's own tasks and its batch 25 still say to drop it.

## Enumeration

| # | where | verdict | checked against |
|---|---|---|---|
| 1 | backlog | held | findings.md frozen set: 55 rows; 57 open now, the 55 plus #553 and #554 (gh) |
| 2 | backlog | held | #541 has 1 comment (04:00Z), #547 none, #549's one is 19:00:39Z, after the 18:57:08Z freeze; counts per findings.md; `R/review_grade.R:313-319` refuses another flow load or walk md5 (the walk is the tree's `knw_walk_md5()`, `R/build_record.R:76`); a copy of zotero.sqlite holds no group item first-authored by any of the seven |
| 3 | backlog | held | PR #552 open, head `301-large-river-flow-limits`; #549 labelled `track:habitat-map`; findings.md GO-TAKEN |
| 4 | backlog | held | #429 open; move 65 row **waiting**; link#502 open "(waiting)", link backlog row 17 **waiting**; #162 open; move 11 row waiting on the owner; the database holding the published build: `discharge` holds `fwa_v1_segment_monthly` and `fwa_v1_watershed_monthly`, no `wet_load` (queried 2026-12-28) |
| 5 | backlog | held | PR #550 merged 23:23:38Z, after the report; progress.md's go after it; only open PR is #552; of the Touches of moves 78 and 79 it edits only `research/README.md` |
| 6 | backlog | held | the wet search returns wet#387 and wet#389, carried by wet's moves #394 and #393; the link search returns link#697 (on subject) and link#700 (Elk River, westslope cutthroat) |
| 7 | backlog | held | the research-file check flags exactly seven; #329 and #426 to #429 open, titles naming those files; #553 and #554 filed |
| 8 | backlog | held | #551 |
| 9 | backlog | held | the pass agrees no closure; the closures list (claim 69) is issues already closed |
| 10 | backlog row | held | parser `list`: open, lane AG (moves 72 and 74, the low-flow lane), waits —, sonnet |
| 11 | backlog row | held | parser: open, lane AD (moves 55 and 61, evidence rows), opus |
| 12 | backlog | held | PR #548 merged, #544 closed |
| 13 | backlog | held | fresh#257 closed 2026-12-22T16:10Z; fresh#391 (windows), #392 (mouth reach), #393 (lidar) created 16:09Z, open |
| 14 | backlog | n/a | sentence fragment |
| 15 | backlog row | held | `data/segment_low_flow_run.csv` `wet_catalog_built` 2026-12-05; batch 46 holds the reload |
| 16 | backlog row | held | batch 98's gate |
| 17 | backlog | held | link batch 25 and link#687 put the reload before any wet build; link's script loads month 0 pick only (R2); `0310` reads `pcic_routed` and `wet_balance` beside `pick` (`scripts/0310-evidence-build.R:83`, `R/link_flow.R:73-75`) |
| 18 | backlog | held, see F1 | a rule for a failed check; link's own tasks drop the table, a state it does not cover |
| 19 | backlog | held, see F1 | true of the two states it names |
| 20 | backlog | held | `pg_total_relation_size`: 29 GB (30.9e9 bytes), queried 2026-12-28 |
| 21 | backlog | false | F1: "or until the old table has its name back" has no table to restore where link drops it as its own tasks say |
| 22 | backlog | held | `R/review_grade.R:317-318`; #162 edits `inst/sql/ch_dist_profile.sql` |
| 23 | backlog | held | #491 "Waits on"; #348 owed list "Land #162 ... before the retune's runs" |
| 24 | backlog | held | R2's read of `wet_db_load()`; #239 "Waits on a reload" |
| 25 | backlog | held | findings.md (accepted count) |
| 26 | backlog | n/a | heading |
| 27 | backlog | n/a | heading |
| 28 | backlog | n/a | pointer |
| 29 | backlog | held | #541 created 2026-12-27T08:26Z; its "What changed" |
| 30 | backlog | held | script reads `wet_catalog()` parts (114-122), the database only for reach and snap (141-196); run record names 2026-12-05 |
| 31 | backlog | n/a | instruction |
| 32 | backlog | held | `research/segment_low_flow.md:116-119` (24 segments, 7.66 km; four from 1,103 to 882 km²); 882/1,103 = 0.80 with `runoff_mm` unchanged (#541) |
| 33 | backlog | held | findings.md: normal 84.850 to 85.738, typical 20.708 to 19.821; segments 32.1 and 32.6 km above the Morice |
| 34 | backlog | held | findings.md basin-size line |
| 35 | backlog | held | #541: no `pcic_routed` row changed; gauge table holds HYDAT statistics and snap flags only; findings: wet 0.17.1's snap gives the tracked flags |
| 36 | backlog | held | heading at :108, last paragraph :129-134; script note :41-44; README row :32; header :3-10; table row :71 |
| 37 | backlog | held | wet#387, wet#389 open |
| 38 | backlog | held | script holds HYDAT to the run record (93-98) and needs wet 0.15.0 or later (101-102); a database for reach and snap |
| 39 | backlog | held | #541's tasks; #348's reload section; link#687 |
| 40 | backlog | held | CLAUDE.md: `data/tune/flow_window/` read by none of the three; the other flow readers under `data-raw/` write logs or research tables (`grayling_segments.R`'s register source is a gradient figure) |
| 41 | backlog | held | |
| 42 | backlog | held | |
| 43 | backlog | held | script RUN line :53 and OUTPUT :49-51 |
| 44 | backlog | n/a | heading |
| 45 | backlog | n/a | heading |
| 46 | backlog | n/a | pointer |
| 47 | backlog | held | #547 created 2026-12-28T04:18Z; `inst/method/baselines.csv` BT width and MAD rows `placeholder`, "No source gives a limit" |
| 48 | backlog | held | Zotero copy, by first author: none of the seven (title search not re-run) |
| 49 | backlog | held | `0270`'s additions input |
| 50 | backlog | held | evidence rows 98, 99, 116 quote `trotter2000Headwaterfishes`, `cited_source` Ziller 1992, Watson and Hillman 1997, Ziller 1992 |
| 51 | backlog | held | procedure |
| 52 | backlog | held | procedure; CLAUDE.md append rule |
| 53 | backlog | held | `scripts/README.md:209-213`, :768 |
| 54 | backlog | held | PR #548's files |
| 55 | backlog | held | R2: row 98 pinned by the page |
| 56 | backlog | held | link#697 open |
| 57 | backlog | held | |
| 58 | backlog | held | |
| 59 | backlog | held | `scripts/0320-tune-run.R:35`, :248, :339-355 (start from link's `default` at the build's `link_sha`); #491's bull trout paragraph says the same |
| 60 | backlog | held | #553 |
| 61 | backlog | held | labels via gh; #351 step 2; #464 "every page changes" |
| 62 | backlog | held | |
| 63 | backlog | held | |
| 64 | backlog | held | PR #548's files, bar the accepted `CLAUDE.md`/`NEWS.md` and the extra logs (plan review Gap 6); log names follow PR #548's |
| 65 | backlog | n/a | heading |
| 66 | backlog | held | as 3 |
| 67 | backlog | held | PR #389 merged, edits `R/bcfishobs_match.R` |
| 68 | backlog | held | move 29 done (PR #364); `research/bayesian_alignment.md:105` "#186 takes it" |
| 69 | backlog | held | closed_at of #537, #531, #530, #544; PRs #542, #545, #546, #548 merged; #544 created 2026-12-28 |
| 70 | #541 | held | |
| 71 | #541 | held | |
| 72 | #541 | held | #348's "The flow reload" section; link#687 open |
| 73 | #541 | held | findings.md |
| 74 | #541 | held | as 30 |
| 75 | #541 | held | as 33 |
| 76 | #541 | held | #348 Problem and Proposed |
| 77 | #541 | held | as 40 |
| 78 | #547 | held | |
| 79 | #547 | held | |
| 80 | #547 | held | |
| 81 | #547 | held | as 61 |
| 82 | #547 | held | |
| 83 | #547 | held | row 116 `cited_source` Ziller 1992 |
| 84 | #547 | held | |
| 85 | #348 | n/a | heading |
| 86 | #348 | held | #541; the table has no `area_source` (queried); 53,800 against #541's 53,833 is plan review Assumption 2 |
| 87 | #348 | held | as 17 |
| 88 | #348 | held, see F1 | as 18 |
| 89 | #348 | held, see F1 | as 19 |
| 90 | #348 | false | F1, as 21 |
| 91 | #348 | held | as 24 |
| 92 | #162 | held | as 23 |
| 93 | #162 | held | as 22 |
| 94 | #351 | held | |
| 95 | #351 | held | |
| 96 | #464 | held | |
| 97 | #464 | held | |
| 98 | link#687 | n/a | heading |
| 99 | link#687 | false (in part) | F1: "unless the old table has its name back" and "keeps that way back" hold only if link renames; the rest held (`R/review_grade.R:313`, `scripts/0325-publish.R:193-197`) |
| 100 | #553 | held | |
| 101 | #553 | held | |
| 102 | #553 | held | the research-file check: words=3459, `WORDS_MAX=3000` |
| 103 | #553 | held | PR #548 edits the file; heading at :156 |
| 104 | #553 | held | instruction |
| 105 | #553 | held | `baseline_anchoring.md:131,151`, `bull_trout_redds.md:29`, block :33 name its headings; `access_gradients.md:107`'s quote is in the file once |
| 106 | #553 | held | |
| 107 | #553 | held | |
| 108 | #554 | held | |
| 109 | #554 | held | `research/modelled_discharge.md:14-18` describe the 2026-10-19 build |
| 110 | #554 | held | header :3; the research-file check age flag |
| 111 | #554 | n/a | instruction |
| 112 | #554 | held | :17 "the database still holds `94deeb5`"; the table's comment names wet `b4bbc50`, built 2026-10-24 (queried) |
| 113 | #554 | held | |
| 114 | #554 | held | |

### Other copies of the facts the mechanism reaches

- **The reload's treatment of the old table.** Knowledge's copies (batch 46, #491, #348, link#687's knowledge section) say rename aside, never drop. Five other copies say drop: #541's "What changed" ("drop ... then load again"), #541's one comment (copy the annual pick to a side table, then drop), link#687's "What changed", link#687's own two Proposed tasks ("Drop and reload"; "Copy the old annual pick to a side table before the drop"), and link's `planning/backlog.md` batch 25, steps (2) and (3) (copy the annual pick, then drop by hand). They disagree: F1. #541's first task now defers to #348, so its own copies matter only until move 78 closes it.
- **#348's older lines** ("Reload the flow load, then rebuild the evidence"; Problem: "the database's flow load is reloaded before `0310` runs on it") say reload unconditionally, while the new section loads only where a check fails. Both lead to a table holding the new build whole, so they agree in effect.
- **Counts** (20,497; 124 of 45,529; 24 of 295 and 7.66 km; 0.887 km): the Verified block, batches 46 and 97, #541 and #348 agree. 53,800 (knowledge's copies) against 53,833 (#541, link#687) is the plan review's settled difference.
- **#162's timing**: batch 46, #162, #348's owed list and #491 agree.
- **Stores a `species/bull_trout` change updates**: batch 98 names all three; #547 says "the stores that take them". Agree.
- **Order with #351 and #464**: batch 98, #547, #351 and #464 agree.
- **fresh#257's replacements**: the backlog now names fresh#391 to #393; #71's body still points at the closed fresh#257, as it did before the pass. It is a stale pointer, not a wrong claim.

## Findings

- **[severity: fragile]** planning/backlog.md, batch 46's reload paragraph (claims 18, 19, 21), the same steps in #348's "The flow reload" (claims 88 to 90) and #491 (generated from the file), and link#687's knowledge section (claim 99): the steps cover two states of the table: link has loaded a part (rename the 2026-10-24 load aside and load whole), or link has already set that load aside under `fwa_v1_segment_monthly_20261024` (drop and replace link's part). They do not cover the state link's own plan produces. link#687's Proposed tasks and link's backlog batch 25 (steps 2 to 4, which link's plan session reads as what it has to know) say to copy only the annual pick (`month = 0 and pick`) to a side table, drop the table, and, on a host whose comment has no `; subset` (the database holding the published build has none: queried 2026-12-28), load it back whole with `wet::wet_db_load(conn, wet::wet_catalog())`. After that, all three of batch 46's checks pass, so knowledge renames and loads nothing. But the 2026-10-24 load's other months and its `pcic_routed`/`wet_balance` rows are gone, and the remedy claims 21, 90 and 99 give ("until a promotion or until the old table has its name back"; "keeps that way back") has no table to rename back. A pick-only side copy does not answer `knw_link_flow()`'s `mad_routed` and `mad_balance`, and its comment need not equal the graded `discharge_load` that `R/review_grade.R:313` and `scripts/0325-publish.R:195` compare. So `0326` and `0325` stay refused until the promotion, with no way back, and the "never dropped" the paragraph sets out to keep (29 GB that cannot be fetched again) is lost on that database. The knowledge section added to link#687 offers the rename, but the same body's tasks still say drop, so which one happens is link's choice and is not yet made. Either name this state in batch 46 and #348 (if link dropped it, only a promotion restores `0326` and `0325`, and the review map's grades wait for it), or have link's move settle rename over drop before it runs on the database holding the published build (an edit to link's batch 25 or to link#687's tasks, which is link's to make).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
