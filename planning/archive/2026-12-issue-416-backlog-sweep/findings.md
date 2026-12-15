# Findings — Backlog sweep 2026-12-14 (#416)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.

No comments but the claim. The last closed sweep (#408) closed through its pull request with no comment from the owner.

## Measurements (2026-12-14, `origin/main` d18f13c3)

- **Open issues:** 88 at step 1; 89 at step 4's re-list (#417 filed during the read). Unplaced at step 1: #411, #412,
  #413, #414 and this pass's own #416; #417 at the re-list.
- **Research-file check:** four files flagged. `research/bull_trout_tuned.md` (5,913 words) and
  `research/grayling_rearing_tuned.md` (3,159) for length: both are replaced by generated pages in #413.
  `research/flow_requirements.md` for age (verified 2026-10-09): #412. `research/field_gradient.md` (4,903 words) for
  length: #329, a single, as before. No new research issue.
- **#413's premise holds:** `research/tuning/` holds `README.md`, `chinook_rearing.md` and the blocks `_opening.md` and
  `chinook_rearing.yml` alone; the five hand-written `*_tuned.md` files it replaces are present, with
  `research/rainbow_rearing_tuned.md` and `research/habitat_thresholds_tuned.md`. `research/bull_trout_tuned.md` is
  cited by seven other research files (`bt_spawning`, `bull_trout_forms`, `bull_trout_juveniles`,
  `bull_trout_migration`, `bull_trout_redds`, `habitat_weights`, `habitat_thresholds_tuned`) and the research README; `research/habitat_thresholds_tuned.md` by
  `CLAUDE.md`, `NEWS.md`, `data-raw/vignette_chinook.R`, `tests/testthat/test-tune_repick.R` and research files.
- **#414's premise holds:** `inst/vignette-data/` holds `chinook_rearing.rds` and no other key's bundle;
  `data-raw/vignette_chinook.R` is the only per-key bundle script.
- **#412's premise holds:** `data/literature_evidence.csv` has 1,304 data rows; rows 1146 to 1304 hold 38 rows with
  `variable` `instream_flow`, `depth` or `velocity` (GR depth 17, GR velocity 16, FISH `instream_flow` 5) from 14
  sources; `data/flow_members.csv` lists 26 items, against the 40 the file's header gives the collection.
- **#411's premise holds:** `python3 planning/archive/2026-10-issue-56-public-flip/public_sweep.py tree` exits 1 with
  51 hits in 17 tracked files (host 33, private-repo 12, project-repo 5, database 1) and a line for the generated
  conventions (host 3, internal-ref 5, local-path 1, to be fixed at their source in the skills repository). Read here:
  every host hit is a two-character token the host pattern matches, used as a variable or fixture value (`tests/testthat/test-tune_score.R` 23, `tests/testthat/test-parent_read.R`
  5, `data-raw/segment_flow_resolution_check.R` 5); every private-repo hit names the `crate` package, which GitHub
  reads as public (in `DESCRIPTION`, code comments, error messages and `research/run_archive.md`); the project-repo hits are file names and
  URL slugs in the `pdf` and `url` columns of `data/bull_trout_additions.csv`, `data/coho_additions.csv` and
  `data/sturgeon_additions.csv`; the database hit is one row of
  `data/fiss_bcfishobs_class.csv`. Each is still the triage's to settle, not this pass's.
- **#417** (filed 2026-12-14 by move 35's session, split from move 35): four group items patched from their report
  repositories' citation files through `0275`, the same `data/zotero_attachment_verdicts.csv` and `0275` sitting as
  batch 58 (move 39), which also updates `peace`. Rule: a split issue joins a move other than the one it came from.
- **Reference graph:** #413 names #211 (closed), #90, #398 (move 44) and #414; #414 names #90, #211 and #398; #411
  names #232 (closed) and #56; #412 names none; #417 names #382 (move 35) and #376. No new hub.
- **Lanes on the draft:** new clashes 8–49, 27–49, 38–49, 44–46, 44–49 and 46–49, each as the draft orders them; no
  `UNKNOWN`. Coverage on the draft: every frozen issue placed but #416, the pass's own.
- **Other repos' open work:** wet ("environmental flow", "instream flow"), link ("research page", "vignette bundle"),
  fresh ("flow need") and the skills repository ("public_sweep", "check_public_render"): one hit, a design
  placeholder in fresh for non-Atlas stream networks, which bears on none of these moves.
- **Placed:** 89 of 89 frozen: 63 named in a batch's `## Order` row, 13 singles, 12 on a track only, and #416 on the
  `**Verified:**` line as the pass's own issue.

## Frozen set

#1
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
#72
#85
#90
#101
#131
#132
#139
#148
#162
#177
#180
#186
#199
#203
#209
#210
#219
#227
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
#287
#289
#291
#295
#299
#301
#302
#303
#309
#310
#312
#313
#315
#318
#320
#322
#329
#348
#349
#351
#355
#361
#365
#372
#373
#374
#375
#376
#381
#382
#384
#385
#386
#387
#391
#394
#395
#397
#398
#402
#403
#405
#407
#411
#412
#413
#414
#416
#417

## Draft diff

The draft of `planning/backlog.md` as step 5 writes it, against `origin/main` d18f13c3. `patch planning/backlog.md`
with it reproduces the draft the lanes and coverage checks read. A build on a newer `main` applies it and resolves
any hunk that no longer applies by hand, to the same text.

```diff
--- a/planning/backlog.md
+++ b/planning/backlog.md
@@ -147,6 +147,19 @@
 move 45; moves 36 and 28 wait on it; batch 46 and move 8's state name #348's wait and its method-table question; no closures · at the go
 (2026-12-12), #399 closed since the report, done in PR #409 (move 42)
 
+**Verified:** 2026-12-14 against 89 open issues · **Produced by:** a read of the four open issues the file did not
+place (#411, #412, #413, #414) and of #417, filed during the read, and their comments (none); each premise checked
+against `origin/main` d18f13c3 (`research/tuning/` holds chinook rearing's page and block alone, and the five
+hand-written files #413 replaces are all present; `inst/vignette-data/` holds no bundle per key beside
+`chinook_rearing.rds`; the evidence table holds 38 `instream_flow`, `depth` or `velocity` rows from data row 1146 on,
+33 grayling rows and 5 coded `FISH`, and `data/flow_members.csv` lists 26 items; the archived public sweep's `tree`
+scan reports 51 hits in 17 tracked files and 9 in the generated conventions below `CLAUDE.md`'s marker); the open
+work of wet, link, fresh and the skills repository on the new moves' subjects (none bears on them) · the research-file
+check, which flagged four files, all carried: `research/bull_trout_tuned.md` and `research/grayling_rearing_tuned.md`
+by #413 (move 46), `research/flow_requirements.md` by #412 (move 47) and `research/field_gradient.md` by #329; no new
+research issue · the pass's own issue, #416 · moves 46 to 49; #417 joins batch 58 (move 39); move 44 waits on move 46
+and move 26 on move 47; no closures
+
 How to use this file: `/backlog-sweep` writes it. Take the first move in **Moves** that is not
 ticked and not **waiting**; `/planning-init <umbrella>` plans it, one phase per batch, one PR.
 When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and
@@ -189,7 +202,7 @@
 | - [x] 23 | #307 | 33: two new literature stores, kokanee and sockeye, beaver and floodplain (1 issue; one member left unplaced at the gate, recorded in #307's body) | done: https://github.com/NewGraphEnvironment/knowledge/pull/363 | N | 20, 22 | fable then opus |
 | - [x] 24 | #308 | 34: the evidence gate passes again (1 issue) | done: https://github.com/NewGraphEnvironment/knowledge/pull/316 | O | — | sonnet |
 | - [ ] 25 | #309 | 35, 36: coho life history, upper Fraser coho records (3 issues) | open | P | 13, 20, 22, 23, 24, 29, 30, 31, 32, 34, 39 | opus |
-| - [ ] 26 | #310 | 37: low flow in life-stage windows (1 issue) | open | Q | 13, 20, 22, 23, 25, 29, 30, 31, 32 | opus |
+| - [ ] 26 | #310 | 37: low flow in life-stage windows (1 issue) | open | Q | 13, 20, 22, 23, 25, 29, 30, 31, 32, 47 | opus |
 | - [ ] 27 | #312 | 38, 39, 41: articles as hubs and spokes, the planning-method article, the terms a readability pass finds, where each network cuts (4 issues) | open | R | 13, 20, 22, 23, 25, 26, 29, 32 | fable then opus |
 | - [ ] 28 | #313 | 40: personal Zotero library triaged (1 issue) | open | S | 13, 20, 22, 23, 25, 26, 27, 32, 33, 34, 35, 36, 39, 40, 42, 45 | opus |
 | - [x] 29 | #343 | 42: research files folded, the second PR (3 issues) | done: https://github.com/NewGraphEnvironment/knowledge/pull/364 | I | 31 | sonnet |
@@ -202,13 +215,17 @@
 | - [ ] 36 | #374 | 54: `fraser` rebuilt through cred (1 issue) | open | W | 35, 40, 42, 45 | opus |
 | - [x] 37 | #369 | 55: `research/parameter_sets.md` folded (1 issue) | done: https://github.com/NewGraphEnvironment/knowledge/pull/393 | X | — | sonnet |
 | - [ ] 38 | #394 | 56, 57: workbook catch and effort read again, the class-3 rate on a fresh bcfishobs load (5 issues) | open | Y | — | opus |
-| - [ ] 39 | #395 | 58: `habitat_modelling` and `peace` scans OCRed, the catalogue captures merged (3 issues) | open | W | 35 | sonnet |
+| - [ ] 39 | #395 | 58: `habitat_modelling` and `peace` scans OCRed, the catalogue captures merged, the Peace reports' items from their citation files (4 issues) | open | W | 35 | sonnet |
 | - [x] 40 | #380 | 59: follow-ups from move 34's review (1 issue) | done: https://github.com/NewGraphEnvironment/knowledge/pull/400 | W | — | sonnet |
 | - [x] 41 | #383 | 60: `research/stream_temperature.md` re-verified (1 issue) | done: https://github.com/NewGraphEnvironment/knowledge/pull/401 | Z | — | sonnet |
 | - [x] 42 | #399 | 61: `0153` reads `.xlsx` and `.docx` hrefs whole (1 issue) | done: https://github.com/NewGraphEnvironment/knowledge/pull/409 | W | — | sonnet |
 | - [ ] 43 | #405 | 62: workbook outputs after move 38: site GeoPackages that reproduce, fish seen and not caught (2 issues) | open | Y | 38 | opus |
-| - [ ] 44 | #398 | 63: figures on the generated research pages (1 issue) | open | E | 13, 27 | opus |
+| - [ ] 44 | #398 | 63: figures on the generated research pages (1 issue) | open | E | 13, 27, 46 | opus |
 | - [ ] 45 | #407 | 64: already-filed reports get their missing data files (1 issue) | open | W | 42 | sonnet |
+| - [ ] 46 | #413 | 65: generated research pages for the six other fitted keys (1 issue) | open | E | — | opus |
+| - [ ] 47 | #412 | 66: `research/flow_requirements.md` re-verified (1 issue) | open | AA | — | sonnet |
+| - [ ] 48 | #411 | 67: the public sweep's tree hits triaged (1 issue) | open | AB | — | sonnet |
+| - [ ] 49 | #414 | 68: one data bundle per key, a readiness test, example groups ranked from the data (1 issue) | open | E | 8, 27, 38, 44, 46 | fable then opus |
 Tracks are separate efforts, not moves: baselines (#139, `track:baselines`: #280 done in PR #341; #281 done in PR #347; #323 done in PR #362, chinook spawning scored against bcfishpass's known
 spawning reaches, extending the parameter-set tables the habitat-map track's #276 landed in PR #325 (bcfishpass-derived, and
 so under #361's open terms); #331 done in PR #367, chinook's baselines, written into the register #280 started (`inst/method/baselines.csv`); #140 done in PR #283), speed (`track:speed`: #85,
@@ -310,13 +327,17 @@
 | 55 | #369 | `research/parameter_sets.md` folded: #369 | 1 | — | likely | no open move edits the file; a chinook promotion later rescores its tables, which revises numbers, not the fold |
 | 56 | #394 | workbook catch and effort read again: #381, #386, #387, #391 | 4 | how a fractional or estimated total is kept; whether the site tables' effort is per method or electrofishing only; whether `fished_length_m` sums over passes or takes the longest | — | one rerun of `0220`, `0225`, `0250` and the class script, in that order, on the machine holding the workbooks; #381 is #346's defect again, in a second reader |
 | 57 | #394 | the class-3 rate on a fresh bcfishobs load: #384 | 1 | how the fresh load is made and into which database; whether its reading is a table of its own | — | the same class script and sitting, after batch 56 settles the units the rate is read over |
-| 58 | #395 | `habitat_modelling` and `peace` scans OCRed, the catalogue captures merged: #385, #318, #397 | 3 | which catalogue item and which key are kept | — | one sitting with Zotero and the Web API key, one `0275` run over every `replace` row, one sync, one update and push of `habitat_modelling`, `coho` and `peace` |
+| 58 | #395 | `habitat_modelling` and `peace` scans OCRed, the catalogue captures merged, the Peace reports' items from their citation files: #385, #318, #397, #417 | 4 | which catalogue item and which key are kept | — | one sitting with Zotero and the Web API key, one `0275` run over every `replace` and `patch` row, one sync, one update and push of `habitat_modelling`, `coho` and `peace` |
 | 59 | #380 | follow-ups from move 34's review: #380 | 1 | — | likely | five small fixes to `0153`, `0156` and the upload check, landed before move 36 rewrites `0153` and `0156` |
 | 60 | #383 | `research/stream_temperature.md` re-verified: #383 | 1 | — | likely | no open move edits the file; one read of its sources |
 | 61 | #399 | `0153` reads `.xlsx` and `.docx` hrefs whole: #399 | 1 | — | likely | a regex and one case in `data-raw/zotero_upload_check.py`, landed before moves 36 and 28 edit `0153` |
 | 62 | #405 | workbook outputs after move 38: #402, #403 | 2 | whether a seen fish is a presence with `n_caught` blank or leaves the catch tables; whether observation methods and Step 3 seen fish are in scope; how such rows are found and whether a total holds the seen fish; whether a seen-only site enters `data/nfc.gpkg`; which date `0220` pins | — | one rerun of move 38's chain (`0220`, `0225`, `0250`, the class and grayling scripts) on the machine holding the workbooks, after move 38's |
 | 63 | #398 | figures on the generated research pages: #398 | 1 | where the curve and profile functions live; what a key with no bundled segments shows in place of its map; whether a promotion redraws the figures through `0335` | — | the generator move 13 builds draws every page's figures from the same tables |
 | 64 | #407 | already-filed reports get their missing data files: #407 | 1 | whether the pass that attaches the missing files writes to the group library now or waits; whether `.xlsm` joins the extensions `0153` reads | — | one count of what each filed report's EcoCat page lists against what its parent holds, then one attach pass in a sitting with the Web API key; after move 42's fix, before moves 36 and 28 edit `0153` |
+| 65 | #413 | generated research pages for the six other fitted keys: #413 | 1 | how `research/bull_trout_tuned.md` points at two pages and where `research/bt_spawning.md` is linked from; whether `research/rainbow_rearing_tuned.md` and `research/habitat_thresholds_tuned.md` stay, move to the archive or fold into `research/tuning/README.md`; one plan or one per key | — | one template and one generator write every page; the five hand-written files stop quoting numbers a promotion moves |
+| 66 | #412 | `research/flow_requirements.md` re-verified: #412 | 1 | — | likely | no open move edits the file; one read of the evidence rows, the collection and the store |
+| 67 | #411 | the public sweep's tree hits triaged: #411 | 1 | whether the sweep stays in the archive or moves to a tracked tool path; for a real identifier, if the triage finds one, whether the history is rewritten | — | one run of the scan on `main`, each hit a narrowed pattern, an allowance or a removal |
+| 68 | #414 | one data bundle per key, a readiness test, example groups ranked from the data: #414 | 1 | where the bundles live and how the bundle test pins them; whether the pages read the bundle here or a test holds the two together; the split into pieces | — | one bundle script for every key replaces the chinook one, so a page and an article cannot disagree |
 
 ### 1. Evidence-build and test fixes
 
@@ -750,7 +771,8 @@
 then a choice of how a segment says how low it gets. wet's monthly error by region and season is done, its donor
 departures run at four streams, and an open wet issue on routed PCIC's monthly shape bears on the late-summer windows.
 Gate: flag segments whose window flow lies near a threshold, or ask wet for a dry-year ratio, with the gauge table in
-hand.
+hand. #227's flags read their thresholds from `research/flow_requirements.md`, which move 47 (#412) re-verifies, so
+this move waits on move 47 (the 2026-12-14 pass).
 
 **Touches:** a new `data-raw/window_low_flow.R`, a new `data/window_low_flow_gauges.csv`, a new
 `research/window_low_flow.md`, `research/README.md`, `inst/NOTICE.md`, `CLAUDE.md`
@@ -1169,7 +1191,7 @@
 script writes a fixed path, so a second reading overwrites it unless the script changes), `data-raw/README.md`, and a
 new tracked log of the run (named here in words)
 
-### 58. `habitat_modelling` and `peace` scans OCRed, the catalogue captures merged
+### 58. `habitat_modelling` and `peace` scans OCRed, the catalogue captures merged, the Peace reports' items from their citation files
 
 - [ ] Carried by move 39, #395
 
@@ -1195,6 +1217,13 @@
 the other two stores', checked and pushed. `peace` is cred-built only once move 35 merges, which this move already
 waits on.
 
+#417 (filed 2026-12-14 by move 35, #382, split from it, so it joins this move and not that one): the group items of our
+four Peace fish-passage reports take the title, authors and date their report repositories publish in `CITATION.cff`,
+the source the owner named on #382, one `patch` row each in the attachment verdicts table, citation keys unchanged and
+each item's relations and fields read first. The same sitting and the same `0275` run as the rows above, before the
+sync and the `peace` update, so the store's item record reads the patched items. The fifth report, with no citation
+file, stays out.
+
 **Touches:** `data/zotero_attachment_verdicts.csv`, `data/peace_members.csv` (written by move 35; each replaced scan's
 note names its new attachment), and any store's members file holding a merged key (named here in words)
 
@@ -1314,6 +1343,101 @@
 
 **Touches:** `scripts/0153-reports-to-zotero.py`, `data-raw/zotero_upload_check.py`, `data-raw/ecocat_links_check.py`
 
+### 65. Generated research pages for the six other fitted keys
+
+- [ ] Carried by move 46, #413
+
+#413 (filed 2026-12-13, after move 13 landed the template, the generator and the check register in PR #410): a
+hand-written block and a generated page for each of the six other keys `0320` fits (bull trout rearing and spawning,
+coho, grayling, steelhead and westslope cutthroat rearing), each block's prose with no digit typed outside a
+placeholder and each literature row it cites read against its PDF; the research README's row for each key gains its
+link in `research/tuning/README.md`; each hand-written `*_tuned.md` file a page replaces becomes a one-line pointer,
+every reference to it updated in one pass (`research/bull_trout_tuned.md` is cited by five other bull trout research
+files, `research/habitat_weights.md` and `research/habitat_thresholds_tuned.md`). Two of the replaced files are
+flagged by the research-file check for length, `research/bull_trout_tuned.md` (5,913 words) and
+`research/grayling_rearing_tuned.md` (3,159), so this move carries both. `research/habitat_thresholds_tuned.md` is
+named by `CLAUDE.md`, `NEWS.md`, the chinook bundle script, a test and nine research files (six of the seven other
+`*_tuned.md` files, all but the chinook pointer; `research/habitat_weights.md`, `research/minimal_network_tuning.md` and the research README); whatever
+the gate chooses for it, a pointer stays at the old path, so the bundle script and the test, which move 8 edits, do not
+change in this move. Move 44 (#398) draws figures on the generated pages and redraws
+every page under `research/tuning/`, which this move adds to, and it waits on move 27, while this move waits on none:
+move 44 waits on this one, and its figures then cover seven pages, not one. After move 8's promotion every page
+under `research/tuning/` is rerun by `data-raw/tuning_reports.R` (`0335` does not run it), so once this move lands that
+rerun regenerates seven pages and holds six more blocks' expectations; no row changes for it. A row appended to the literature evidence
+table is appended only, ordered against nothing, and the lines of `CLAUDE.md` and the research README that name the
+old files change, named here in words, as do the lines of the research README. The move is its own umbrella: one issue, no umbrella filed; the plan may split
+it by key, keeping #413 as the order. Gate: how `research/bull_trout_tuned.md` points at both bull trout pages and
+where `research/bt_spawning.md` is linked from; whether `research/rainbow_rearing_tuned.md` (a key link's `default` no
+longer models) and `research/habitat_thresholds_tuned.md` (across keys) stay, move to `planning/archive/` with a
+pointer, or fold into `research/tuning/README.md`; one plan or one per key.
+
+**Touches:** `research/tuning/`, `research/bull_trout_tuned.md`, `research/coho_rearing_tuned.md`,
+`research/grayling_rearing_tuned.md`, `research/steelhead_rearing_tuned.md`,
+`research/westslope_cutthroat_rearing_tuned.md`, `research/rainbow_rearing_tuned.md`,
+`research/habitat_thresholds_tuned.md`, `research/bt_spawning.md`, `research/bull_trout_forms.md`,
+`research/bull_trout_juveniles.md`, `research/bull_trout_migration.md`, `research/bull_trout_redds.md`,
+`research/habitat_weights.md`
+
+### 66. `research/flow_requirements.md` re-verified
+
+- [ ] Carried by move 47, #412
+
+#412 (filed by the 2026-12-12 pass from the research-file check): 2,226 prose words, verified 2026-10-09 and flagged
+for age. The evidence table holds 38 more `instream_flow`, `depth` or `velocity` rows than the file names (data rows
+1146 to 1304: 33 grayling depth and velocity rows, and 5 `instream_flow` rows coded `FISH`, among them the Province's
+2022 environmental flow standard, which bears on the generic floor the file takes from Ptolemy's standards), and its
+header gives the group library's flow collection 40 items where `data/flow_members.csv` lists 26. Re-read against
+those rows, the collection, the `flow` store and the latest `0280` log; say which rows each statement rests on, and
+give it a current date. Its row of the research README says what it covers today, a line edit named here in words.
+Move 26 edits no line of this file, but its #227 flags segments against the thresholds this file states, so move 26
+waits on this move. The move is its own
+umbrella: one issue, no umbrella filed.
+
+**Touches:** `research/flow_requirements.md`
+
+### 67. The public sweep's tree hits triaged
+
+- [ ] Carried by move 48, #411
+
+#411 (filed 2026-12-12 while checking move 13's branch): the archived public sweep's `tree` scan reports hits in tracked
+files outside any branch's diff. On `origin/main` at this pass it reported 51 hits in 17 files (33 host, 12
+private-repo, 5 project-repo, 1 database) and 9 in the generated conventions below `CLAUDE.md`'s marker. Read here:
+the host hits are variable and fixture names in two tests and one check script; the private-repo hits name a package
+of ours that is now public, in `DESCRIPTION`, code comments, error messages and `research/run_archive.md`; the
+project-repo hits are file names and URL slugs in the `pdf` and `url` columns of three literature additions tables; the
+database hit is one data value of the workbook class table. Each is triaged as the issue asks: a pattern narrowed or an allowance noted in the sweep, or a real identifier
+removed; a removal from a data table, if one is needed, edits a file moves 25, 38 and 43 also edit, and is ordered
+at the gate. The conventions' hits are fixed at their source, in the skills repository, never in place. The scan reported
+the same hits again at this pass, so the recurrence rule puts it first in this pass's ranked list. The move is its own umbrella: one
+issue, no umbrella filed. Gate: whether the sweep stays in the archive or moves to a tracked tool path, which
+`CLAUDE.md` names; for a real identifier, if the triage finds one, whether the history is rewritten.
+
+**Touches:** `planning/archive/2026-10-issue-56-public-flip/public_sweep.py`
+
+### 68. One data bundle per key, a readiness test, example groups ranked from the data
+
+- [ ] Carried by move 49, #414
+
+#414 (filed 2026-12-13, item 7 of #90, left open by move 13): one script in place of `data-raw/vignette_chinook.R`
+writing a data bundle for every fitted key, which a research page and any article read, the chinook bundle rebuilt with
+every element `identical()` to the old one and the article's inline guards kept; a readiness test read from the check
+register (`inst/method/checks.csv`), each threshold that shapes its verdict a row of `inst/method/settings.csv`; and
+two or three example groups per key ranked from the data (both outcomes, a change in km each way, the bcfishobs check
+agreeing, an extent that maps legibly), the author picking. The issue measures itself as up to three pull requests:
+the plan files the first piece alone and makes #414 the umbrella if so. It edits the chinook bundle script, which move
+8's promotion cargo edits and its retune reruns, the settings register and the bundle test, which move 27's batch 39
+edits, the generator, which move 44 edits, and `data-raw/README.md`'s lines on the bundle script, which move 38's
+batch 57 edits, so it waits on those four, and on move 46, whose pages it may move to the bundle. Move 8 waits on the
+owner's word and on link, so this move inherits those waits and may be among the last. A per-key bundle is also what move 44's maps lack for every key but chinook; move 44 keeps its order and
+shows no map for those keys, as its gate already allows. Species articles come after this, one key at a time. The move
+is its own umbrella. Gate: where the bundles live and how `test-vignette-data.R` pins them; whether the research pages
+read the bundle in this move or a test holds the two to each other; the split into pieces.
+
+**Touches:** `data-raw/vignette_chinook.R`, `inst/vignette-data/chinook_rearing.rds`, `inst/method/settings.csv`,
+`tests/testthat/test-vignette-data.R`, `R/tuning_report.R`, `data-raw/tuning_reports.R`,
+`tests/testthat/test-tuning-report.R`, `research/tuning/`, `data-raw/README.md`, a new `data-raw/vignette_keys.R`, a new
+`R/key_readiness.R`, a new `tests/testthat/test-key_readiness.R`
+
 ## Singles
 
 - #51: age-0 length against degree-days, its own analysis of FDIS lengths and station temperatures
```

## Errors Encountered

| Error | Resolution |
|-------|------------|
| Plan review: 18 files (17), the project-repo hits' columns, `data-raw/README.md` missing from batch 68, move 26 reading `research/flow_requirements.md`, #398's and #395's bodies, no merge of `main` | folded; see `review-plan.md` |
| `diff --label` refused: the shell's `diff` is a wrapper over `git diff --no-index` | `/usr/bin/diff` |
