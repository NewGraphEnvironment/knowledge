# Findings — Backlog sweep 2026-12-22 (#507)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.


## Frozen set

The 83 issues open at step 4's re-list (2026-12-22), one a line; step 5 checks the file against them.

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
#219
#228
#238
#239
#241
#242
#243
#246
#275
#277
#285
#289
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
#442
#444
#453
#454
#455
#463
#464
#465
#466
#467
#470
#474
#477
#482
#483
#484
#486
#487
#490
#491
#492
#493
#495
#496
#498
#499
#500
#505
#506
#507

## What the pass measured (2026-12-22, `origin/main` 57105278)

- **Unplaced:** fifteen issues besides this one, all filed 2026-12-21 or 2026-12-22, none with a comment.
- **Premises, each holding on `origin/main`:**
  - #486: `NUMBER_WORDS` (`scripts/0280-literature-verify.R` line 394) starts at one. 13 data rows' quotes hold "zero":
    622, 849 to 856, 1007 to 1010.
  - #498: a `text` row with no file on disk returns `no_pdf_in_group` (line 209); the two PDF tests skip where
    `pdftotext` is missing (`tests/testthat/test-literature_verify.R` lines 95 and 115); the seven quotes read as the
    issue gives them. `.github/workflows/R-CMD-check.yaml` calls the organisation's shared workflow.
  - #492: the eleven rows carry the values and `cited_source` the issue's table gives.
  - #493: `research/coho_spawning.md` still relays Sandercock.
  - #487: neither note of data rows 865 and 866 gives the gauge record's count; `scripts/README.md` has bullets for
    `segment_low_flow_flag.R` and none for `window_low_flow.R`; the sweep's usage text states no cost, and move 64's
    branch does not add one.
  - #477: the triage rows of `RZ4AH385` and `8D6IEC4I` read `keep`, naming #477.
  - #483: the triage matches `JFFAJWDW` to a central copy by its file. Not checked: which collections the copies sit in.
  - #484: `base_attachment_path()` returns the first match of an unsorted glob; the triage and `0276` call it.
  - #495: the group library holds the title as "Fish passage assessments: Prince george forest district: Willow, tabor
    and bowron watersheds – 787 locations"; `vignettes/planning-method.bib` shows title case because Better BibTeX
    writes it so, and protects only "Prince" and "Willow".
  - #482: of 2,580 titled records, 22 DOIs sit on more than one (47 records) and 82 title-and-year pairs do (173
    records). An upper bound: the lists overlap and a shared title can be two works.
  - #496: `.tune_score_wsg()` exports three functions to its workers and passes `.tune_score_one` itself; the test's
    comment says a worker loads no package. PR #502 used a library holding its branch for that reason.
  - #499: the counts are the issue's, not rerun. The effort is summed per visit at `scripts/0230-fdis-load.R` lines 190
    and 467.
  - #500: both articles print `rule_words()` sentences in their tables; `chef` is not in `DESCRIPTION`.
  - #505, #506: both rest on move 54's write-up (PR #508, open).
  - #277: `data/fdis_species_codes.csv` is unchanged since #281, and every move it was ordered after has merged.
- **#64 and #90, ask by ask:** #90's items 1, 2, 3 and 6 are done for chinook and bull trout and wait on #426 to #429
  for the rest; item 4's compare maps and chinook figures are gone; item 5 is #398 and item 7 is #414. #64's template and
  its README are done; the coho page is #426 and the other species' are #427 to #429. Neither can close.
- **Open pull requests:** PR #508 (move 54), PR #504 (55), PR #480 (60; merged later the same day, during the Plan
  review), PR #501 (62), PR #502 (63), PR #503 (64). None
  edits `planning/backlog.md`.
- **Research-file check:** three files flagged, all carried: `research/field_gradient.md` (#329),
  `research/flow_requirements.md` (#467, move 62), `research/grayling_rearing_tuned.md` (#427, tuning-pages track).
- **Tracks:** #462 closed with PR #469 (2026-12-22).
- **Other repos' open work:** link's move for its province-wide builds is still waiting; link has none on the coho range,
  chef none on pkgdown articles, cred none on Zotero's download states or PDF text.

## What the Plan review added (2026-12-22)

- `knowledge/fdis/v3` goes up now, from the published build: the owner's decision of 2026-12-22, in #219's body, run by
  #301's parked build, which also corrects the backlog file's three places and #491's body.
- `scripts/0230-fdis-load.R` writes both a visit's effort and `blocks_absence_of` into `sites.rds`;
  `scripts/0310-evidence-build.R` reads that file and the species-code table. The tuning reads `area_m2`
  (`R/tune_run.R` lines 303 to 305), not fishing time.
- Fished area repeats on the same rows as fishing time in 59 of #499's 67 visits, about 0.1 % of all area fished
  (the reviewer's reading of the raw export, before the repeat-survey drop; not rerun here).
- None of the 13 evidence rows quoting "zero" has a `value_min` or `value_max` of 0.
- The published chinook and other keys were scored "on 14 workers" (`scripts/logs/habitat/20261103_tune_run-*`).
- Three of our 2025 eDNA samples lie in the Willow group, all untested (PR #508's write-up); #506's body says none lies
  in the groups it lists.
- #509 was filed after the freeze (2026-12-22 19:53 UTC); the next pass places it.

## Lanes the draft makes (step 4's block, on the draft)

Eleven new clashes, no `UNKNOWN`: 54–66, 54–71 (ordered), 55–66 (ordered), 60–66, 60–70 (ordered), 62–69, 63–65, 63–68,
64–66, 65–68 (ordered), 65–70. The current file already has seven of its own. Every new move, and move 65, ticks cleanly on a copy of the draft.

## At the go (2026-12-23, `origin/main` 5b800e12)

- Re-listed 15:07 UTC: 78 open against the 83 frozen. Closed since the report: #285, #289, #453 (PR #508, move 54) and
  #454, #455, #466 (PR #480, move 60), written into the file's closed list. Filed since: #509, left for the next pass.
- `knowledge/fdis/` in the bucket holds v1 and v2 only, so move 69 stays waiting.
- The 13 evidence rows quoting "zero" are the same after PR #480's two new rows, and none has a 0 for its value.
- `research/coho_upper_fraser.md` as merged: three 2025 samples in the Willow group, all untested; no 2026 site in
  BOWR, NAZR, FRAN, STUL, LTRE or MIDR, and nothing recorded for WILL, CHES or STUR. Both outcomes and methodology articles still print
  `rule_words()` sentences in their tables.
- Umbrellas filed: #510 (move 66), #511 (move 67), #512 (move 69). Bodies edited: #277, #491, #492, #493, #505, #506.
- Checks on the written file: coverage places all 83 (#507 exempt); every open move ticks cleanly on a copy; no
  `UNKNOWN`; the clashes are the eleven the report names, less the two with move 54 and the two with move 60, and
  three of the earlier file's own (44–49, 44–65, 49–65); the scan of the file and the drafts is clean.

- After the pass was written, move 62 merged too (PR #501, 15:14 UTC): #467, #470 and #490 are closed and its row ticked by
  the merge. The next pass lists them as closed, as it does for any move merged between passes; the clash 62–69 is over.
- Code-check round 2: batch 88 edits `data/fdis_species_codes.csv`, whose md5 `inst/vignette-data/method.rds` pins, so the
  bundle joins its Touches and 65–69 (ordered) becomes a clash. Every path in the Touches of batches 84 to 90 was then
  compared with the md5 names in all the bundles (146 name lines): that is the only one. The generated research pages
  pin evidence rows 12 to 412 by line; batch 84 edits none of them (its rows are 595 and up).

## Errors Encountered

| Error | Resolution |
|-------|------------|
