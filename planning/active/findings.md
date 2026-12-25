# Findings — Backlog sweep 2026-12-25 (#528)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.


## What the pass measured (2026-12-25)

- 57 open issues; the file leaves five unplaced: #482, #520, #521, #527 and this pass's own #528.
- `data-raw/zotero_duplicate_groups.py`, rerun: 2,563 live records, 83 groups of 178 records, 16 in scope and all settled (3
  different, 13 left), 0 merges not carried out. The other 67 groups hold 141 records.
- Stores reading the records #521 names beside the 67: `5F63ZQUX` and `3H7AW369` in `fraser`. The three copies it would merge
  away (`GGQI5PI7`, `JQ79N33U`, `TV74532E`) are in no store; the groups they sit in hold records read by
  `habitat_modelling`, `sockeye_kokanee`, `coho`, `bull_trout` and `bull_trout_grayling`. Only `GGQI5PI7` carries an attachment.
- Of the 13 groups left, 7 are held because our documents cite both copies, 3 because they cite the others of three or four, 2
  by different EcoCat report ids and 1 by a note.
- Of the 67, 18 hold no PDF on any record (7 no attachment at all) and 11 hold a record with a note; `0275`'s `merge-items`
  refuses a kept record with no stored PDF, and its `patch` rows merge such a group (`scripts/README.md`).
- wet 0.15.0 (released 2026-12-25) carries `area_source`. The published catchment tree's manifest reads built
  2026-12-25T08:20:51Z; the monthly flows' is unchanged, 2026-12-05T01:46:19Z.
- `data/segment_low_flow_run.csv` names the catchment tree of 2026-12-04T22:59:28Z. `data-raw/segment_low_flow_flag.R` is the
  repo's only reader of `wet_segment_traits()`. Its last run gives 24 of the reach's 295 segments an area from further down
  the river, five of them in another size class at the main-flow tree's area, and 0 km of changed outcome.
- link 0.116.0 (released 2026-12-25) marks coho present in the Nazko group, so #520's first wait is met.
- The research-file check flags six files; only `research/fdis_export.md` (3,472 words) has no open issue.
- The database holding the published build has no `discharge.wet_load`, so #239 waits.
- Closed since the 2026-12-24 report and not yet in the file's closed list: 18 issues, all completed, listed by the script.

## Frozen set

The issues open at step 4's re-list (2026-12-25), one a line; step 5 checks the file against them.

#3
#4
#11
#15
#16
#33
#51
#63
#64
#70
#71
#85
#90
#101
#131
#132
#139
#148
#162
#180
#186
#199
#209
#210
#228
#238
#239
#241
#242
#243
#246
#275
#301
#302
#303
#320
#322
#329
#348
#349
#351
#361
#398
#413
#414
#426
#427
#428
#429
#464
#482
#491
#505
#520
#521
#527
#528
