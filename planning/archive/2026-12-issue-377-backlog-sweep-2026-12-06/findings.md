# Findings — Backlog sweep 2026-12-06 (#377)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.

## What the read measured (2026-12-06, `origin/main` 78bbd2ab)

- 87 open issues; the file names every one but #369, #371 to #377 (`backlog_moves.sh unplaced`). #377 is this sweep.
- #369: `research_check.sh` reads `research/parameter_sets.md` at 5,125 prose words (limit 3,000).
- #371: `umbrella.sh next NewGraphEnvironment/knowledge#301` refuses #219's waits-on cell
  (`#365 merged (for knowledge/fdis/v3)`); for #232, #180 and #177 it prints "has no ## Members table". #177 and #180
  hold `### Batch <n>. <name>` headings with `issue | title` tables; #232 holds `## Batch 20: ...`. No coordinator lease
  queues any of the three (`coordinator_lease.sh show --all`).
- #372 to #376: filed 2026-12-06 by move 34's build (#358), as its gate decided (decision 1: the `fraser` dedup run and
  push its own issue; decision 2: one rebuild issue per store). Each reads `data-raw/store_key_map.R` or the key map's
  `twin_same` column; neither is on `main` (`data-raw/store_key_map.R` absent), and move 34's branch on origin holds
  only its planning files, so its build is unpushed. They therefore wait on move 34, and join moves other than it (the
  split rule).
- #374's body: blocked by #372 and #373; it edits how `0154`, `0156` and `0161` read the watershed group. Move 11
  (batch 17) edits `0154`, `0161` and `0162`.
- cred: one open issue (a vignette), none on store builds.
- Research-file check: nine flagged; `research/stream_temperature.md` (verified 2026-10-06, flag `age`) is new and no
  issue names it (search `"stream_temperature"` in the repo's issues: none). The other eight are carried (task_plan.md).
- Draft checks, after the Plan review was folded in: `lanes` (rc 0; seven new pairs, all settled by `waits on`), `free` (moves 30, 33, 34, 37; 30, 33 and 34
  already in flight), `unplaced` against the frozen set (prints only #377). Placed count by hand: 50 in batch sections,
  13 singles, 22 on tracks, #371 closed, #377.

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
#211
#219
#227
#228
#232
#238
#239
#241
#242
#243
#246
#264
#275
#277
#285
#287
#289
#291
#292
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
#333
#334
#337
#338
#344
#345
#346
#348
#349
#351
#352
#353
#355
#357
#358
#359
#361
#365
#369
#371
#372
#373
#374
#375
#376
#377

## The draft, as a diff against `main` 78bbd2ab's `planning/backlog.md`

Move 35's umbrella is the stand-in `#9001` until step 7 files it. Apply with `patch planning/backlog.md` from the repo
root, only if `main`'s file has not moved; otherwise write the same additions by hand.

```diff
--- planning/backlog.md
+++ planning/backlog.md
@@ -94,6 +94,16 @@
 claimed during the go (2026-12-06, 05:53 to 05:55 UTC); move 32 parked its plan after #345's body gained batch 51, so
 it carries batch 51 and builds after move 30
 
+**Verified:** 2026-12-06 against 87 open issues · **Produced by:** a read of the 7 open issues the file did not name
+(#369 and #371 to #376) and their comments; each premise checked against `origin/main` 78bbd2ab (`research/parameter_sets.md`
+at 5,125 prose words; `umbrella.sh next` refuses #301's waits-on cell for #219 and finds no `## Members` table in #177,
+#180 or #232; `data-raw/store_key_map.R` and the key map's `twin_same` column, which #372 to #376 read, are on move 34's
+branch, not yet on `main`); cred's open work on store builds (none open) · the research-file check, which flagged nine
+files: one new issue, to re-verify `research/stream_temperature.md` (verified 2026-10-06, flagged for age), filed for the
+next pass to place, and the other eight carried as before · the pass's own issue, #377 · moves 35 to 37; #372 to #376,
+split from move 34 at its gate, join moves 35 and 36; #369 is move 37, its own umbrella; #371 done by this pass's PR;
+moves 11 and 28 wait on move 36, and move 28 on move 35, which waits on move 33
+
 How to use this file: `/backlog-sweep` writes it. Take the first move in **Moves** that is not
 ticked and not **waiting**; `/planning-init <umbrella>` plans it, one phase per batch, one PR.
 When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and
@@ -121,7 +131,7 @@
 | - [ ] 8 | #177 | 13, 23, 46, 50: promotion cargo, tuning-code fixes, retunes on wet's discharge and link's full network, the comparison on current fresh (7 issues) | open: the owner's word for the next full retune came at the 2026-12-04 pass's gate; #349's run waits on link's re-model of its full build, and the promotion on the owner's word after the candidates | E | 12, 13, 19, 27, 32 | fable then opus |
 | - [x] 9 | #178 | 14: fish-passage literature, the access track's first piece (1 issue) | done: https://github.com/NewGraphEnvironment/knowledge/pull/237 | C | — | fable then opus |
 | - [x] 10 | #179 | 16, 22: library, keys and our own prose; OCR of the scanned PDFs (2 issues; two of batch 16's members and the rest of #13 left unplaced at the gate, recorded in #179's body) | done: https://github.com/NewGraphEnvironment/knowledge/pull/252 | C | 9 | opus |
-| - [ ] 11 | #180 | 17: report-priority pipeline for any group (3 issues) | **waiting** on Al's word to resume the report-priority work, parked 2026-09-04 | C | 10, 34 | opus |
+| - [ ] 11 | #180 | 17: report-priority pipeline for any group (3 issues) | **waiting** on Al's word to resume the report-priority work, parked 2026-09-04 | C | 10, 34, 36 | opus |
 | - [x] 12 | #231 | 19: article wording and one method-bundle rebuild (3 issues) | done: https://github.com/NewGraphEnvironment/knowledge/pull/300 | E | — | opus |
 | - [ ] 13 | #232 | 20: one research page per key (3 issues) | open | E | 10, 12, 20, 22, 23, 29, 30, 31, 32 | fable then opus |
 | - [x] 14 | #233 | 21: window flow follow-ups (2 issues) | done: https://github.com/NewGraphEnvironment/knowledge/pull/257 | G | — | fable then opus |
@@ -138,13 +148,16 @@
 | - [ ] 25 | #309 | 35, 36: coho life history, upper Fraser coho records (3 issues) | open | P | 13, 20, 22, 23, 24, 29, 30, 31, 32, 34 | opus |
 | - [ ] 26 | #310 | 37: low flow in life-stage windows (1 issue) | open | Q | 13, 20, 22, 23, 25, 29, 30, 31, 32 | opus |
 | - [ ] 27 | #312 | 38, 39, 41: articles as hubs and spokes, the planning-method article, the terms a readability pass finds, where each network cuts (4 issues) | open | R | 13, 20, 22, 23, 25, 26, 29, 32 | fable then opus |
-| - [ ] 28 | #313 | 40: personal Zotero library triaged (1 issue) | open | S | 13, 20, 22, 23, 25, 26, 27, 32, 33, 34 | opus |
+| - [ ] 28 | #313 | 40: personal Zotero library triaged (1 issue) | open | S | 13, 20, 22, 23, 25, 26, 27, 32, 33, 34, 35, 36 | opus |
 | - [x] 29 | #343 | 42: research files folded, the second PR (3 issues) | done: https://github.com/NewGraphEnvironment/knowledge/pull/364 | I | 31 | sonnet |
 | - [ ] 30 | #344 | 43: research files folded, the last PR (2 issues) | open | T | 29, 31 | sonnet |
 | - [x] 31 | #342 | 44: research files re-verified (4 issues) | done: https://github.com/NewGraphEnvironment/knowledge/pull/356 | U | — | sonnet |
 | - [ ] 32 | #345 | 45, 51: the workbook second source, its effort read, `research/grayling_habitat.md` folded after it (3 issues) | open | I | 23, 29, 30 | opus |
 | - [ ] 33 | #357 | 47: kokanee and sockeye items: duplicates merged, scans OCRed (3 issues) | open | V | 23 | sonnet |
 | - [ ] 34 | #358 | 48, 49: Zotero tooling after move 22, every store document joined to its Zotero item (3 issues) | open | W | 23 | opus |
+| - [ ] 35 | #9001 | 52, 53: `fraser`'s twice-filed reports merged and copies dropped; `pine` and `peace` rebuilt through cred (4 issues) | open | W | 33, 34 | opus |
+| - [ ] 36 | #374 | 54: `fraser` rebuilt through cred (1 issue) | open | W | 35 | opus |
+| - [ ] 37 | #369 | 55: `research/parameter_sets.md` folded (1 issue) | open | X | — | sonnet |
 Tracks are separate efforts, not moves: baselines (#139, `track:baselines`: #280 done in PR #341; #281 done in PR #347; #323 done in PR #362, chinook spawning scored against bcfishpass's known
 spawning reaches, extending the parameter-set tables the habitat-map track's #276 landed in PR #325 (bcfishpass-derived, and
 so under #361's open terms); #331 done in PR #367, chinook's baselines, written into the register #280 started (`inst/method/baselines.csv`); #140 done in PR #283), speed (`track:speed`: #85,
@@ -240,6 +253,10 @@
 | 49 | #358 | every store document joined to its Zotero item: #338 | 1 | whether the unfiled harvest reports go into Zotero first; whether `peace` is rebuilt, renaming every document | — | after batch 48's re-file fix, through which the harvest reports would be filed |
 | 50 | #177 | the comparison on current fresh: #355 | 1 | — | likely | the move's candidate comparison (`0330`) is the first run that needs it; a unit test checks the fix |
 | 51 | #345 | `research/grayling_habitat.md` folded: #359 | 1 | — | likely | batch 45's #346 rewrites the file's workbook-effort sentences first; one read of the file serves both |
+| 52 | #9001 | `fraser`'s twice-filed reports merged, copies dropped: #372, #373 | 2 | a report id whose parents are both cited by a committed document: which key stays; whether the merges are recorded as `merge-items` rows | — | one sitting with Zotero synced: the merges through the Web API, the dedup run and push, then one rerun of the key map; #374 is blocked by both |
+| 53 | #9001 | `pine` and `peace` rebuilt through cred: #375, #376 | 2 | how New Graph's own five reports enter the group library from their report repos; whether Tredger & Wightman 1977 is OCRed before the build; whether `pine` is built from a new collection or from keys | — | after batch 52, whose FWCP merge changes one of `pine`'s keys; the same build-check-push chain, and the key map rerun once after the stores move |
+| 54 | #374 | `fraser` rebuilt through cred: #374 | 1 | how a cred-built `fraser` carries each document's watershed group, which `0152` to `0156` and `0161` read from harvest names now | — | blocked by batch 52; it changes what moves 11's and 28's scripts read, so both wait on it |
+| 55 | #369 | `research/parameter_sets.md` folded: #369 | 1 | — | likely | no open move edits the file; a chinook promotion later rescores its tables, which revises numbers, not the fold |
 
 ### 1. Evidence-build and test fixes
 
@@ -945,7 +962,85 @@
 brings `research/README.md` into the move, which move 30's folds also edit, so move 32 now waits on move 30 as well.
 
 **Touches:** `research/grayling_habitat.md`, `research/README.md`
+
+### 52. `fraser`'s twice-filed reports merged, copies dropped
+
+- [ ] Carried by move 35, #9001
+
+#372 and #373, split from move 34 (#358) at its gate (2026-12-06) and found by its batch 49. #372: 29 report ids sit on
+more than one live parent item in the group library, 20 of them `fraser`'s (8 skipped by `0153` as ambiguous), and one
+work outside the list holds two items (the FWCP 2017 grayling synthesis, whose cited key is the one kept, so the key map
+script's hand-joined entry for `pine`'s copy is repointed to it, and #375's key list follows); each duplicate is merged into the item kept through the Web API, by the
+instructions file's merge recipe, the kept item being the one a committed document cites, and the key map's rerun leaves
+no `fraser` row `ambiguous`. #373: `0156` drops the 11 key-named `fraser` documents the map marks `twin_same`, and the
+store is checked (283 documents to 272, no orphaned embeddings, a query returns), tagged again (`0154`) and pushed,
+reading the push's result before any verified connect. Both read `data-raw/store_key_map.R` and the map's `twin_same`
+column, which move 34 writes, so the move waits on it. A merge recorded as a `0275` `merge-items` row writes the
+attachment verdicts table, which move 33 (in flight) and move 28 also write, so move 35 waits on move 33 and move 28 on
+move 35. Gate: a report id whose parents are both cited by a committed document; whether the merges are recorded as
+`merge-items` rows.
+
+**Touches:** `data/zotero_key_map.csv`, `data/corpus_tags.csv`, `data-raw/store_key_map.R`,
+`data/zotero_attachment_verdicts.csv`, `data/grayling_members.csv`
+
+### 53. `pine` and `peace` rebuilt through cred
+
+- [ ] Carried by move 35, #9001
+
+#375 and #376, split from move 34 at its gate (one rebuild issue per store). #375: `pine` built by `0150 ACTION=build`
+from its five citation keys, each document checked for text (Tredger & Wightman 1977 OCRed first where its PDF has none),
+pushed, and its rows dropped from the key map script's checked list once cred records them. #376: New Graph's own five
+reports that join nothing in `peace` filed as group items from their report repos, then `peace` built from its items'
+keys (all 117 documents renamed), counts and texts checked against the current store, pushed, and the map rerun. Once
+both stores are cred-built, the instructions file's lines on stores outside Zotero storage and on `peace` being
+key-named change, and `scripts/README.md`'s store build lines gain `pine` and `peace`, line edits named here in words.
+An OCR goes through a `replace` row in the attachment verdicts table and `0275`, as Stuart & Chislett 1979's did.
+After batch 52, in the same sitting: its FWCP merge changes one of `pine`'s five keys. Gate: how New Graph's own
+reports enter the group library (the reference convention keys one of our reports by its repository name, so the plan
+settles which key a group item carries); whether Tredger & Wightman 1977 is OCRed before the build; whether `pine` is
+built from a new collection (`0150 ACTION=build` takes collections) or from a keys input to `0150`.
 
+**Touches:** `data-raw/store_key_map.R`, `data/zotero_key_map.csv`, `scripts/0150-store.R`,
+`data/zotero_attachment_verdicts.csv`
+
+### 54. `fraser` rebuilt through cred
+
+- [ ] Carried by move 36, #374
+
+#374, split from move 34 at its gate (one rebuild issue per store). Every `fraser` harvest report is filed in the group
+library, so a cred build from the nine extent collections and the other members `fraser` holds can replace the harvest
+store. A rebuild names each document by its attachment path, so `0154`, `0156` and `0161`, which read the watershed
+group from harvest names, read it another way first, and so do `0152` (which dedups an ingest by its harvest name) and
+`0153` (whose `--from-store` reads harvest names out of a store); the instructions file's and `scripts/README.md`'s
+lines on `fraser` as a harvest store change, line edits named here in words; then the build, a comparison of document counts and texts with the
+harvest store, the push, and a rerun of the key map. Blocked by #372 and #373 (batch 52), so the move waits on move 35.
+It changes what move 11's report-priority scripts read (`0154`, `0161`), so move 11, parked on the owner's word, waits
+on it, and what move 28's `0153` reads, so move 28 waits on it too. The move is its own umbrella: one issue, no umbrella filed. Gate: how a cred-built `fraser` carries each
+document's watershed group.
+
+**Touches:** `scripts/0154-corpus-tag.R`, `scripts/0156-rag-dedup.R`, `scripts/0161-priority-farm-reconcile.R`,
+`scripts/0152-rag-add-harvest.R`, `scripts/0153-reports-to-zotero.py`, `scripts/0150-store.R`, `data-raw/store_key_map.R`, `data/zotero_key_map.csv`, `data/corpus_tags.csv`
+
+### 55. `research/parameter_sets.md` folded
+
+- [ ] Carried by move 37, #369
+
+#369 (filed by the 2026-12-05 pass): `research/parameter_sets.md` is 5,125 prose words against the research-file check's
+3,000, since #323's chinook spawning sections (PR #362). The fold keeps the path and every heading another file cites
+(`research/habitat_literature.md` cites its "Spawning" heading; `CLAUDE.md`, `NEWS.md`, `research/README.md`,
+`scripts/README.md` and the three `data-raw/parameter_sets_*.R` scripts name the file), leads with what is now known for
+rearing and spawning together, and drops the sections stacked by the issue that added them; `research/README.md`'s row
+says what the file now covers, a line edit named here in words, extending the rule above to a move's batch as batch 48
+did, which keeps the move free of the moves that edit that file. Three blocks stay word for word, at `###`, each ending
+where it ends now: `### The verdict rule`, which `data-raw/parameter_sets_score.R` refuses to run without, and `### The
+spawning readings` and `### The spawning verdict rule`, which `data-raw/parameter_sets_spawn_score.R` holds the same
+way; the check is each block read by the scripts' own extractors before and after the fold. No open move edits the
+file. The move is its own umbrella: one issue, no
+umbrella filed. A chinook promotion (move 8) stales the rearing tables the file reports: a rescore that revises
+numbers, not the fold.
+
+**Touches:** `research/parameter_sets.md`
+
 ## Singles
 
 - #51: age-0 length against degree-days, its own analysis of FDIS lengths and station temperatures
@@ -1002,3 +1097,6 @@
 - #263, #266, #267, #343: closed since the report, done in PR #364 (move 29)
 - #304, #307: closed since the report, done in PR #363 (move 23)
 - #331: closed since the report, done in PR #367 (baselines track)
+- #371: closed by this pass's PR: #301's waits-on cell for #219 reads `#365 merged`, its note moved into the row's piece cell; #177, #180 and
+  #232 lose the `umbrella` label (they are backlog moves, which this file orders; move umbrellas filed since carry none),
+  and `members_check.sh` already reads their batch headings
```

## Errors Encountered

| Error | Resolution |
|-------|------------|
| Plan review: `members_check.sh` already reads `### Batch <n>.` headings, so the heading rewrite the first draft planned for #177 and #180 was dropped | Probed with `--list` on #177 |
| `umbrella.sh next 301` printed its usage | Name the umbrella repo-qualified: `NewGraphEnvironment/knowledge#301` |
