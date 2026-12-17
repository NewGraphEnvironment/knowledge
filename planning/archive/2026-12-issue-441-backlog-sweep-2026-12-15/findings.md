# Findings — Backlog sweep 2026-12-15 (#441)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.

## The read (2026-12-15)

`NewGraphEnvironment/knowledge` is public. 82 open issues; the file placed all but ten: #441 (this sweep) and nine
read in full with their comments (none had any): #426 to #429 (tuning-pages track members, filed 2026-12-15 from #413's
gate), #431 to #433 (research-file check, filed by the first 2026-12-15 pass), #437 and #440 (filed from #374's rebuild
of `fraser`).

### Reference graph (new issues)

- #426 to #429 name #413 (their umbrella), #211, #232, #398, #73, #331; #428 names #269; #429 is the last, since it also
  replaces `research/habitat_thresholds_tuned.md`'s per-key tables.
- #431 names #266 and PR #364 (the last fold), #394 and PR #421 (move 38, which took it over), #384.
- #432 names #57, #54, #42, #226; #433 names #38, #40, #47, #48.
- #437 names #374 and #395 (move 39's OCR route); #440 names #374.
- Hub: #413, now a track umbrella (`track:tuning-pages`); its PR #436 merged 2026-12-15 15:24 UTC, closing nothing and
  ticking nothing, so move 46 stayed open in the file and #413 kept an in-flight claim naming the merged branch.

### Premises against `origin/main` 4ab6a6c1

- #431: `research_check.sh` reads `research/fdis_export.md` at 3,316 words (FLAG words). Its sections "Placement" and
  "The site span" are cited by `CLAUDE.md`, `scripts/0230-fdis-load.R`, `research/discharge_resolution.md` and
  `research/habitat_thresholds_tuned.md`. Move 43's open PR #439 edits the file.
- #432: `research/chinook_stream_size.md` verified 2026-10-15 (FLAG age); `scripts/0294-ch-mad-build.R`,
  `scripts/0295-ch-mad-use.R` and `data/ch_mad_use.csv` exist. #365's open PR #366 edits `scripts/0294-ch-mad-build.R`
  (the schema its barrier column reads, held to the evidence build's run).
- #433: `research/thermal_requirements.md` verified 2026-10-15 (FLAG age). `data/literature_evidence.csv` holds 1,304
  data rows; `temperature` 217, `air_temperature` 14, `degree_days` 39, `fish_length` 26, the last of them at data row
  1151 (#48's range), so no row of those variables was added since the file was verified.
- #437: `scripts/logs/rag/20261215_0150_374_compare_fraser.txt` reads "build list: 323 live PDFs of 296 items; skipped
  (no record in the rebuilt store): 68".
- #440: `CLAUDE.md` line 346 reads "After a Web API write (`0275`, `0270`), build only once Zotero has synced it" (no
  `0153`, no file); `scripts/0150-store.R` checks `zotero.sqlite` and the store file on disk, no build-list
  attachment's file.
- #426 to #429: `umbrella.sh list` reads #413 as `track:tuning-pages`; #413's Members table names them in order.

### Asks of an issue to close

No closure proposed, so no ask list.

### Budgets and counts

None any new batch waits on.

### Other repos' open work

- cred: `repo:NewGraphEnvironment/cred is:open` for "attachment file", "missing file", "no text", "OCR", "skipped": one
  issue, filed 2026-12-15 beside #440, asking that a build name each build-list PDF it skips because its file is not on
  disk. It is the upstream half of batch 72's gate; named in words in the file.
- link, for the tuning pages: no open issue or PR on research or tuning pages.

### In-flight state of the open moves (claims read 2026-12-15)

Claimed: #309 (move 25), #405 (move 43, PR #439 open), #412 (move 47, parked), #413 (stale: its branch's PR #436
merged), #430 (move 50, parked at `46a8d123`). Unclaimed: #177, #180, #310, #312, #313, #398, #414, and every new issue.
Open PRs: #439 (move 43), #366 (#365, habitat-map track).

### Research-file check (2026-12-15)

Six flagged, all carried: `chinook_stream_size.md` (age) #432; `fdis_export.md` (words) #431; `field_gradient.md`
(words) #329; `flow_requirements.md` (age) #412; `grayling_rearing_tuned.md` (words) #427; `thermal_requirements.md`
(age) #433. No new research issue.

### Lanes over the draft

`BACKLOG_ROOT=<repo> backlog_moves.sh lanes <draft>`, rc 0. New against the current file:
`CLASH 28 53: data/zotero_attachment_verdicts.csv`, `CLASH 43 52: research/fdis_export.md`,
`CLASH 50 53: scripts/0150-store.R`; each settled by a `waits on` (task plan). `free` on the draft names #309, #405,
#412, #430 and move 51's stand-in.

### Probed after the Plan review (2026-12-15)

- `umbrella.sh next NewGraphEnvironment/knowledge#413` prints `TOFILE 1`: #413's Members table puts the order number
  in the first cell, which the parser reads as the member.
- `backlog_moves.sh prwaits` over the draft lists nothing: move 44's new state names no pull request, so `unwait` never
  opens it; the state cell says the next pass does.
- PR #366 (#365) edits `R/run_ledger.R` and `tests/testthat/test-run_ledger.R` and reads `dirty`; move 50's Touches
  names both.
- #398's body still reads "Blocked by backlog move 46 (#413)"; the gradient track text (backlog.md line 272) and #277's
  single line name moves 38 and 43 only.

## Umbrella drafts

### Move 51

Title: `Backlog move 51: research/chinook_stream_size.md and research/thermal_requirements.md re-verified`

```markdown
**If we do it:** `research/chinook_stream_size.md` and `research/thermal_requirements.md` say what holds as of a
current date, so a reader can rely on them. **If we never do:** both keep a `**Verified:**` date of 2026-10-15, and the
research-file check flags them at every pass.

Move 51 of `planning/backlog.md`. Start it with `/planning-init <this issue>`: one phase per batch, one pull request.
When the plan finds that a batch, or one of its members, is more than one pull request's work, it carries the first
piece and files each other piece as its own issue naming move 51, and places it nowhere in the backlog file.

## Batch 70: `research/chinook_stream_size.md` and `research/thermal_requirements.md` re-verified

**Why here:** one read of each file's sources in one pull request, one session; no open move edits either file, so the
move waits on none. #365's pull request (#366) edits `scripts/0294-ch-mad-build.R`, which #432 reads, so the re-read
takes the script as `main` holds it then.

**Touches:** `research/chinook_stream_size.md`, `research/thermal_requirements.md`; their rows of `research/README.md`.

**Decided at the gate:** nothing open.

| issue | title |
|---|---|
| #432 | research/chinook_stream_size.md: re-verify against its sources |
| #433 | research/thermal_requirements.md: re-verify against its sources |
```

### Move 52

No umbrella filed: #431 is its own umbrella, as moves 46 and 47 were.

### Move 53

Title: `Backlog move 53: a build checks an upload's file is on disk; fraser's 68 scans OCRed`

```markdown
**If we do it:** a store build after a Web API upload waits for each uploaded attachment's file, not only its item, and
the 68 scanned PDFs of `fraser`'s build list join the store as text, so 62 reports become searchable. **If we never
do:** a build run between an upload's metadata sync and its file's download can drop a PDF with no line naming it, and
those 62 reports stay out of every search of `fraser`.

Move 53 of `planning/backlog.md`. Start it with `/planning-init <this issue>`: one phase per batch, one pull request.
When the plan finds that a batch, or one of its members, is more than one pull request's work, it carries the first
piece and files each other piece as its own issue naming move 53, and places it nowhere in the backlog file.

## Batch 72: A build checks an upload's file is on disk

**Why here:** one edit to `scripts/0150-store.R`, after move 50 edits it; batch 73's update is the first that needs it.

**Touches:** `scripts/0150-store.R` (and a function under `R/` with its test, if the plan puts the check there); the
lines of `CLAUDE.md` and `scripts/README.md` on a build after a Web API write.

**To decide at the plan gate:** whether `0150 ACTION=build|update` lists the build-list attachments whose file is
absent under `~/Zotero/storage/` and stops, or only the sentence changes (`0153` added, the file named), the listing
left to cred's open issue asking that a build name each PDF it skips for a missing file.

| issue | title |
|---|---|
| #440 | Check an uploaded attachment's file is on disk before a store build |

## Batch 73: `fraser`'s 68 scans OCRed

**Why here:** one sitting with Zotero and the Web API key: OCR with `ocrmypdf --deskew`, `0275` replace rows (move 39's
route), then `fraser`'s update through batch 72's check, written through move 50's log filter; then check, push,
`data-raw/store_key_map.R` and `0154`. The live library writes and the push want a person present, as batch 58's did.

**Touches:** `data/zotero_attachment_verdicts.csv`, `data/zotero_key_map.csv`, `data/corpus_tags.csv`, `NEWS.md`, the
run logs; `fraser`'s counts where `CLAUDE.md` and `scripts/README.md` quote them.

**Decided at the gate:** nothing open; a PDF OCR leaves without text is listed in #437 with its reason.

| issue | title |
|---|---|
| #437 | OCR the 68 fraser PDFs cred skips as no text |
```

## Draft

The pass as `planning/backlog.md` will hold it, against `origin/main` 4ab6a6c1, with `#9051` and `#9053` standing in
for the two filed umbrellas. Apply with `patch -p1` from the repo root; it round-trips to the draft the lanes were
read on.

```diff
--- a/planning/backlog.md
+++ b/planning/backlog.md
@@ -180,2 +180,21 @@
 the next pass
+
+**Verified:** 2026-12-15, a second pass, against 82 open issues · **Produced by:** a read of the nine open issues the
+file did not place (#426 to #429, #431 to #433, #437, #440) and their comments (none); each premise checked against
+`origin/main` 4ab6a6c1 (`research/fdis_export.md` at 3,316 prose words and `research/chinook_stream_size.md` and
+`research/thermal_requirements.md` verified 2026-10-15; the evidence table holds no `temperature`, `air_temperature`,
+`degree_days` or `fish_length` row after data row 1151, #48's; `scripts/0150-store.R` checks no build-list attachment's
+file on disk; `scripts/logs/rag/20261215_0150_374_compare_fraser.txt` lists the 68 skipped PDFs) and against the open pull
+requests of move 43, which adds to `research/fdis_export.md`, and of the habitat-map track's #365, which edits
+`scripts/0294-ch-mad-build.R`, which #432 reads, and `R/run_ledger.R` and its test, which move 50 edits; #413's pull
+request (PR #436) merged 2026-12-15 without ticking move 46, and #413 now carries `track:tuning-pages`, its four other
+keys filed as #426 to #429; cred's open work on a build that skips a missing file without naming it (one issue, filed
+beside #440, the upstream half of batch 72's gate; search `repo:NewGraphEnvironment/cred is:open missing file`) · the
+research-file check, which flagged six files, all carried: `research/chinook_stream_size.md` by #432 and
+`research/thermal_requirements.md` by #433 (move 51), `research/fdis_export.md` by #431 (move 52),
+`research/grayling_rearing_tuned.md` by #427 (the tuning-pages track), `research/flow_requirements.md` by #412 (move 47)
+and `research/field_gradient.md` by #329; no new research issue · the pass's own issue, #441 · moves 51 to 53; move 46
+ticked for PR #436, and #413 named as the tuning-pages track with #426 to #429 its members; move 44 waits on the track's
+last page; move 28 waits on move 53, since both write `data/zotero_attachment_verdicts.csv`; the gradient track's #322
+and the single #277 come after move 52's fold, and #365 and move 50 one after the other; no closures
 
@@ -225,3 +244,3 @@
 | - [ ] 27 | #312 | 38, 39, 41: articles as hubs and spokes, the planning-method article, the terms a readability pass finds, where each network cuts (4 issues) | open | R | 13, 20, 22, 23, 25, 26, 29, 32 | fable then opus |
-| - [ ] 28 | #313 | 40: personal Zotero library triaged (1 issue) | open | S | 13, 20, 22, 23, 25, 26, 27, 32, 33, 34, 35, 36, 39, 40, 42, 45 | opus |
+| - [ ] 28 | #313 | 40: personal Zotero library triaged (1 issue) | open | S | 13, 20, 22, 23, 25, 26, 27, 32, 33, 34, 35, 36, 39, 40, 42, 45, 53 | opus |
 | - [x] 29 | #343 | 42: research files folded, the second PR (3 issues) | done: https://github.com/NewGraphEnvironment/knowledge/pull/364 | I | 31 | sonnet |
@@ -241,5 +260,5 @@
 | - [ ] 43 | #405 | 62: workbook outputs after move 38: site GeoPackages that reproduce, fish seen and not caught (2 issues) | open | Y | 38 | opus |
-| - [ ] 44 | #398 | 63: figures on the generated research pages (1 issue) | open | E | 13, 27, 46 | opus |
+| - [ ] 44 | #398 | 63: figures on the generated research pages (1 issue) | **waiting** on the tuning-pages track's last page, #429, so the figures are drawn once over every key's page; the next pass opens this row once #429 closes | E | 13, 27, 46 | opus |
 | - [x] 45 | #407 | 64: already-filed reports get their missing data files (1 issue) | done: https://github.com/NewGraphEnvironment/knowledge/pull/423 | W | 42 | sonnet |
-| - [ ] 46 | #413 | 65: generated research pages for the six other fitted keys (1 issue) | open | E | — | opus |
+| - [x] 46 | #413 | 65: generated research pages for the six other fitted keys (1 issue; the four keys after bull trout became the tuning-pages track) | done: https://github.com/NewGraphEnvironment/knowledge/pull/436 | E | — | opus |
 | - [ ] 47 | #412 | 66: `research/flow_requirements.md` re-verified (1 issue) | open | AA | — | sonnet |
@@ -248,2 +267,5 @@
 | - [ ] 50 | #430 | 69: store logs written sanitized, the cred-built stores' checks read ok (2 issues) | open | W | 39 | sonnet |
+| - [ ] 51 | #9051 | 70: `research/chinook_stream_size.md` and `research/thermal_requirements.md` re-verified (2 issues) | open | AC | — | sonnet |
+| - [ ] 52 | #431 | 71: `research/fdis_export.md` consolidated (1 issue) | open | Y | 43 | sonnet |
+| - [ ] 53 | #9053 | 72, 73: a build checks an upload's file is on disk; `fraser`'s 68 scans OCRed (2 issues) | open | W | 50 | sonnet |
 Tracks are separate efforts, not moves: baselines (#139, `track:baselines`: #280 done in PR #341; #281 done in PR #347; #323 done in PR #362, chinook spawning scored against bcfishpass's known
@@ -254,3 +276,5 @@
 `track:habitat-map`, formerly `track:publish`, which folded in #220: #219's code merged in PR #319, `knowledge/thresholds/v1` uploaded 2026-12-04, and its `knowledge/fdis/v3` upload waits on Al's word, one of its two routes being move 8's evidence rebuild; #365, in
-flight, makes `0299` publish v3 from the restored published build, the route batch 46's gate names as going up
+flight, makes `0299` publish v3 from the restored published build (its open pull request also edits `R/run_ledger.R` and
+`tests/testthat/test-run_ledger.R`, which move 50 edits, so the two land one after the other, the second merging `main` in
+and running that test), the route batch 46's gate names as going up
 first, so it comes before that upload; #361, the terms of
@@ -271,3 +295,3 @@
 move 32, `CLAUDE.md` in moves 13, 25 to 28 and 32), so it runs beside none of those moves: move 29 folded
-`research/fdis_export.md` first (#266, PR #364), so #322 adds to the folded file, and #322 and move 32 ran one after the other, as #322 and moves 38 and 43 now do; #71 a member; its windows and lidar wait on fresh#257). Move 9 split into the
+`research/fdis_export.md` first (#266, PR #364), so #322 adds to the folded file, and #322 and move 32 ran one after the other, as #322 and moves 38 and 43 now do; move 52 folds the file again (#431) after move 43, and #322 adds to that fold after it; #71 a member; its windows and lidar wait on fresh#257). Move 9 split into the
 two on 2026-11-18, at its gate. A track item or single that only adds or rewords a row of `research/README.md`
@@ -275,3 +299,3 @@
 merges second merges `main` in; the orders written here are for files where the order changes the work (a fold, a
-re-verify, a code change). Timing (#243, `track:timing`, 2026-11-19): #240 first, in move 16; then #241 (Skeena
+re-verify, a code change). Tuning pages (#413, `track:tuning-pages`, 2026-12-15): its first piece merged in PR #436 (move 46: the generator writes a true page for every fitted key, bull trout's two pages); then one page per key, in this order: #426 (coho rearing), #427 (grayling rearing, which also takes `research/grayling_rearing_tuned.md`, flagged for length, out of `research/`), #428 (steelhead rearing) and #429 (westslope cutthroat rearing, last, since it also replaces `research/habitat_thresholds_tuned.md`'s per-key tables with links); each edits `research/tuning/`, the research README and the instructions file's line on the pages, so the members run one at a time, and move 44 waits on #429. Timing (#243, `track:timing`, 2026-11-19): #240 first, in move 16; then #241 (Skeena
 groups, the BULK and MORR chinook rows among them) and #242 (Fraser and Thompson groups), each after #240.
@@ -361,2 +385,6 @@
 | 69 | #430 | store logs written sanitized, the cred-built stores' checks read ok: #419, #420 | 2 | #419's route, a filter the three scripts share or a cred issue for relative origins; #420's route, a rebuild now or a cred issue for an update that records current item versions; which stores are rebuilt | — | one store sitting: the rebuilds are the first logs written through the fix and committed as written; after move 39, which pushed the same stores, before move 36, which edits the same scripts |
+| 70 | #9051 | `research/chinook_stream_size.md` and `research/thermal_requirements.md` re-verified: #432, #433 | 2 | — | likely | one read of each file's sources in one pull request, one sonnet session; no open move edits either file |
+| 71 | #431 | `research/fdis_export.md` consolidated: #431 | 1 | — | likely | after move 43, whose open pull request adds to the file; the gradient track's #322 and the single #277 add to the folded file after it |
+| 72 | #9053 | a build checks an upload's file is on disk: #440 | 1 | whether `0150` lists the build-list attachments with no file on disk before a build or update, or only the instructions file's sentence changes, the listing left to cred's open issue on naming a skipped missing file | — | one edit to `0150`, after move 50 edits it; the check batch 73's update is the first to need |
+| 73 | #9053 | `fraser`'s 68 scans OCRed: #437 | 1 | none of the work's own; a person present for the live `0275` writes and the push, as batch 58 had | — | one sitting with Zotero and the Web API key: OCR, `0275` replace rows, then `fraser`'s update through batch 72's check and move 50's sanitized logs |
 
@@ -1335,3 +1363,5 @@
 move 13; it edits the chinook article, which move 27's batches 38 and 39 also edit, so it waits on move 27 too.
-It draws figures on the six pages move 46 (#413) generates, so it waits on move 46 as well (the 2026-12-14 pass). A
+It draws figures on the six pages move 46 (#413) generates, so it waits on move 46 as well (the 2026-12-14 pass). Move 46
+merged with bull trout's two pages (PR #436) and the other four keys became the tuning-pages track, so it waits on that
+track's last page, #429, too, and the next pass opens it once #429 closes (the 2026-12-15 second pass). A
 promotion (move 8) rescores the curve tables the figures read, so the figure-age test then fails until the figures are
@@ -1370,3 +1400,3 @@
 
-- [ ] Carried by move 46, #413
+- [x] Carried by move 46, #413 (merged in https://github.com/NewGraphEnvironment/knowledge/pull/436; the four keys after bull trout are the tuning-pages track)
 
@@ -1491,2 +1521,69 @@
 
+### 70. `research/chinook_stream_size.md` and `research/thermal_requirements.md` re-verified
+
+- [ ] Carried by move 51, #9051
+
+#432 and #433 (filed by the first 2026-12-15 pass from the research-file check), both verified 2026-10-15 and flagged for
+age. #432: 1,877 prose words; its figures come from `scripts/0294-ch-mad-build.R` as it stood before #57 and
+`scripts/0295-ch-mad-use.R`, frozen on the published v2 visit table, and its header points to #54's rule, which later
+retunings replaced; re-read it against those scripts, `data/ch_mad_use.csv`, `data/thresholds.csv` and
+`research/tuning/chinook_rearing.md`, saying which statements are of the frozen v2 build and which hold now. The
+habitat-map track's #365 has an open pull request editing `scripts/0294-ch-mad-build.R` (the schema its barrier column
+reads), so the re-read takes the script as `main` holds it then. #433: 2,333 prose words over the evidence table's
+`temperature`, `air_temperature`, `degree_days` and `fish_length` rows (none added after data row 1151, #48's, at this
+pass), the group's temperature collection and the `temperature` store; re-read against them and the latest `0280` log.
+Each file gets a current `**Verified:**` date and its research README row says what it covers today, line edits named
+here in words. No open move edits either file, so the move waits on none.
+
+**Touches:** `research/chinook_stream_size.md`, `research/thermal_requirements.md`
+
+### 71. `research/fdis_export.md` consolidated
+
+- [ ] Carried by move 52, #431
+
+#431 (filed by the first 2026-12-15 pass from the research-file check): 3,316 prose words, over the 3,000-word limit since
+move 38's additions (PR #421); #266 folded it under the limit in PR #364. Revise each statement in place, delete what a
+later finding superseded, and keep each measurement's date and its issues on the header line. Its "Placement" and "The
+site span" headings stay (the issue allows either; this pass keeps them), since the instructions file,
+`scripts/0230-fdis-load.R`, `research/discharge_resolution.md` and `research/habitat_thresholds_tuned.md` cite them by
+name; a plan that moves one adds those files to this batch. Move 43's open pull request adds the workbook's seen fish to
+the file, so this move waits on move 43 and folds what it lands; the gradient track's #322 and the single #277 add to the
+folded file after it. Its row of the research README says what it covers today, a line edit named here in words. The
+move is its own umbrella: one issue, no umbrella filed.
+
+**Touches:** `research/fdis_export.md`
+
+### 72. A build checks an upload's file is on disk
+
+- [ ] Carried by move 53, #9053
+
+#440 (filed 2026-12-15 from #374's rebuild of `fraser`): a PDF attached through the Web API (`0153`'s `attach()`) reached
+the local Zotero as an attachment row with no file for over an hour, and the cred build run in between left it out with
+no line naming it; the store comparison caught it. The instructions file's sentence on building after a Web API write
+names `0275` and `0270`, not `0153`, and covers the item, not its file. cred has an open issue asking that a build name
+each build-list PDF it skips for a missing file (searched `repo:NewGraphEnvironment/cred is:open missing file`). Gate:
+whether `0150 ACTION=build|update` lists the build-list attachments whose file is absent under `~/Zotero/storage/` and
+stops, or only the sentence changes (`0153` added, the file named), the listing left to cred. A plan that puts the check
+in a function under `R/` with a test adds those files here. It waits on move 50, which edits `scripts/0150-store.R`
+first. The lines of the instructions file and `scripts/README.md` on a build after a Web API write change, named here in
+words.
+
+**Touches:** `scripts/0150-store.R`
+
+### 73. `fraser`'s 68 scans OCRed
+
+- [ ] Carried by move 53, #9053
+
+#437 (filed 2026-12-15 from #374's rebuild): 68 PDFs of `fraser`'s build list carry no text, so cred skips them; 62
+are the only PDF of their item. OCR each with `ocrmypdf --deskew` and replace it in the group library by `0275` `replace`
+rows, the route move 39 took for `peace` and `habitat_modelling`; once Zotero has synced every replaced file (batch 72's
+check), `0150 ACTION=update STORE=fraser` with its whole build list, then `ACTION=check`, the push, `data-raw/store_key_map.R`
+and `0154`. A PDF OCR leaves without text is listed in the issue with its reason. It runs after batch 72, whose check its
+update is the first to need, and after move 50, so its logs are written through #419's filter. The live library writes
+and the push want a person present, as batch 58's did. `fraser`'s document counts quoted in the instructions file and
+`scripts/README.md` move with it, named here in words.
+
+**Touches:** `data/zotero_attachment_verdicts.csv`, `data/zotero_key_map.csv`, `data/corpus_tags.csv`, `NEWS.md`, and,
+named here in words, the run logs
+
 ## Singles
@@ -1514,3 +1611,3 @@
   part of its gate; after move 29 too, since `research/fdis_export.md` states the table's blocks and so changes with
-  it, and one after the other with moves 38 and 43 and #322, which also add to that file (model: opus)
+  it, and one after the other with moves 38 and 43 and #322, which also add to that file, and after move 52, which folds it again (#431) (model: opus)
 - #329: fold `research/field_gradient.md` into one topic statement once the gradient track's #320 and #322, which
```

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
#320
#322
#329
#348
#349
#351
#355
#361
#365
#398
#402
#403
#405
#412
#413
#414
#419
#420
#426
#427
#428
#429
#430
#431
#432
#433
#437
#440
#441

## At the build (2026-12-17)

- Re-list against the frozen 82: 76 open; `GO-CLOSED` #227, #287, #309, #310, #402, #403, #405, #412, #419, #420, #430
  (PRs #445, #443, #439, #446, #450, read from each issue's closing pull request); `GO-NEW` #442, #444, #447, #448, #449.
- `backlog_moves.sh unplaced` did not flag #289 or #285 after move 25 merged: batch 36's section, not ticked, names them
  in prose, so the tool counts them placed although no open Moves row carries batch 36. Placed as move 54 (#453).
- `lanes` after placing move 54: `CLASH 26 54` (`inst/NOTICE.md`, the instructions file), `CLASH 27 54`, `CLASH 28 54`
  (the instructions file, `scripts/README.md`); settled by move 54 waiting on 26, 27 and 28 (owner, 2026-12-17).
- The draft diff applied with no reject after main's ticks of moves 25 and 47; the second merge of main conflicted on
  the Moves rows 43, 44 and 50 to 54, resolved by taking main's ticks and this pass's rows.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| `gh_rest.sh: No such file` after a 36-hour wait | soul's published tree moved; recompute `T` with `soul_published_tree` each block |
