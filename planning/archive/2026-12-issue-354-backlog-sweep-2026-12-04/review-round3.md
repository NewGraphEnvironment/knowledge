# Code-check round 3 of #354

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all fourteen H3s under `## Mechanisms` (table rows skipped), and "Documentation Staleness"; 24 other headings not read (no code, config or security surface in the diff).
- `code-check-shell.md`: "`gh` CLI", "A list read page by page repeats an item when the list grows between pages"; 75 not read (the diff holds no shell).
- `code-check-r.md`: none; 136 not read (the diff changes no R; the R it cites was read on `origin/main` as a source of truth, not reviewed).
- `code-check-spatial.md`: none; 101 not read (no spatial code).
- Index, diff and changed files read from file.

## The mechanism behind rounds 1 and 2

Every defect so far comes from one assumption. A claim about something outside the sentence was written from the drafter's own earlier summary, not re-read from its source when the sentence was written. That covers a count of waits, a set of lane pairs, a machine, another issue's body and a peer repo's open work. The summaries were the report, `findings.md` and `main`'s older wording. The fixes then re-worded the summary instead of re-running the source: the parser, `gh`, or the file on `origin/main`.

The candidate set this implies, built by construction:

- every factual claim in the `+` lines of `planning/backlog.md`;
- every sentence the pass wrote into GitHub;
- the summaries those claims were copied from (`findings.md`'s "How the read was taken", the task plan's report).

Each claim is checked below against its source: parser output (run on the branch file and on `main`'s file with `BACKLOG_ROOT`), `origin/main` 3f725956 (code-identical to 09fd5291: only `planning/backlog.md` differs), or `gh`.

## Enumeration

### `planning/backlog.md`, the new `**Verified:**` paragraph (lines 69-82)

| claim | source checked | verdict |
|---|---|---|
| 88 open issues | `gh issue list` now 92 = 88 + #355, #357, #358, #359, all filed after the frozen set | holds |
| 10 issues the file did not name, as listed | parser `unplaced` on `main`'s file; the list has 10 | holds |
| `knw_fiss_visits()` keeps only `EF` and sums seconds over every Step 2 row | `R/fiss_visits.R:49`, `:63` | holds |
| `0280` keeps its own `snapshot()` | `scripts/0280-literature-verify.R:148`, `:176` | holds |
| `0153`'s `existing_report_ids()` reads `numChildren` | `scripts/0153-reports-to-zotero.py:171`, `:189` | holds |
| `data/zotero_key_map.csv` holds 49 rows | 50 lines with the header | holds |
| the archive's latest batch, of 2026-11-29, holds `fdis_sites.csv` at `081ef5be…`, the copy the bundle pins; the seven before it `2de46c60…` | `data/archive_index.csv` (7 earlier batches: 10-30, 11-03, 11-04, 11-05, 11-13, 11-18, 11-20); `method.rds` `meta$md5_local` = `081ef5be…` | holds |
| the evidence build already reads wet's discharge | `scripts/0310-evidence-build.R:306`, `:311` (`knw_link_flow()` on `discharge.fwa_v1_segment_monthly`) | holds |
| `v0.7.0`'s fwapg reading is link's build token | `data/thresholds.csv` `link_tokens` all `q-fwapg` (43 rows); grade records `token_flow` | holds |
| link's open work: retune of GR, RB, KO MAD minima on wet's discharge; province-wide parent-gradient build | link#343, link#490 open | holds (not exhaustive: link#480, link#540 and link#346 are also open on the thresholds, and none is quantified away) |
| cred's and wet's open work on the new batches' subjects: none open | `gh` search, cred and wet | **fails**: Finding 1 |
| research-file check flagged fourteen files; `research/grayling_habitat.md` at 3,985 words | the research-file check on the branch, `RESEARCH_NOW=2026-12-04`: 14 FLAG, grayling 3985 | holds |
| "since #280 and #281 added to it" | the same check: 2,421 before PR #341, 3,305 after, 3,985 after PR #347 | holds |
| the other thirteen carried as before | 5 folds (moves 29, 30), 4 re-verifies (move 31), #329, 3 `_tuned` files (#211) = 13 | holds |
| moves 33 and 34; #346 joins batch 45, which opens move 32; #348 and #349 as batch 46; #318 to batch 47; #339 on habitat-map, #351 on access | parser `list`; the file's sections and track line | holds |
| #281 done in PR #347; no closures | PR #347 merged 2026-12-04T17:29Z, closing #281 | holds |
| move 8 opens on the owner's word at this pass's gate (2026-12-05), after moves 13 and 27 | #354's "Answered at the plan gate, 2026-12-05", option a; row 8 waits on 12, 13, 19, 27, 32 (13 itself waits on 32) | holds |

### Moves rows

| claim | source checked | verdict |
|---|---|---|
| row 8: batches 13, 23, 46, 6 issues; state open; waits 12, 13, 19, 27, 32 | #177's tables (3+1+2); parser `list` reads `open` | holds |
| row 11 waits gains 34 | `lanes`: CLASH 11 34 `scripts/0154-corpus-tag.R` | holds |
| row 25 gains 34 | CLASH 25 34 `scripts/0280-literature-verify.R` | holds |
| row 28 gains 33, 34 | CLASH 28 33 (the verdicts table), CLASH 28 34 (`0153`) | holds |
| row 32: 2 issues, open, waits 23, 29 | #345's table; parser reads `open`; CLASH 23 32, CLASH 29 32 | holds |
| rows 33, 34: umbrellas #357, #358, 3 issues each, wait on 23 | `gh` bodies; CLASH 23 34; 23 33 FREE, an order only (move 23 builds `sockeye_kokanee`) | holds |
| every CLASH involving a changed or new move is ordered | the branch's `lanes` against every row's `waits on` | holds |
| tick | `tick` on a copy for #177, #345, #357, #358: each ticks exactly its batches (13, 23, 46 / 45 / 47 / 48, 49) | holds |
| `next`, `free`, `prwaits` | `next` = #307; `free` = #307, #342; `prwaits` empty | holds |

### Track lines

| claim | source checked | verdict |
|---|---|---|
| #219's code merged in PR #319 "and its two uploads wait on Al's word" (in the line this pass rewrote) | #219's body: `knowledge/thresholds/v1` uploaded 2026-12-04, task ticked; #301's member row says the same | **fails**: Finding 2 |
| #339 is now a restore check, and the archive's batch of 2026-11-29 holds the pinned copy | `data/archive_index.csv`; #339's body | holds in the file. #301's member row for #339 is stale: Finding 3 |
| #351: appended rows into `data/literature_evidence.csv` and a reading in `research/access_gradients.md`, so it is ordered against nothing | no open move's Touches names `research/access_gradients.md` (only ticked batch 14 does); evidence rows are appends; #132's members table lists #351 | holds (step 1 of #351 may add an `inst/NOTICE.md` row, also an append) |

### Order rows 45 to 49

| claim | source checked | verdict |
|---|---|---|
| members, counts and gates of rows 45 to 49 | #345, #177, #357, #358 bodies | holds: every member and gate matches; row 48's gate `—` matches #358's "none" |

### Batch 45

| claim | source checked | verdict |
|---|---|---|
| #346 filed 2026-12-04 from #281's code review; #333's body names it as its first task | #346 created 2026-12-04T15:41Z, "Found by #281's code review"; #333's body, first task | holds |
| `0250`'s own reading of electrofishing | `scripts/0250-fiss-evidence.R:138` `method_of()` | holds |
| the counts #281 recorded: `data/gr_use_workbook.csv` from `data-raw/grayling_workbook_use.R`; sentences of `research/grayling_habitat.md` that cite #346 | the script writes the csv (`:270`); `research/grayling_habitat.md:234` cites #346 | holds |
| the fix moves the evidence recipe, so the rebuild rides batch 46 | #346 ("a new evidence build, which is a retune decision") | holds |
| #281 landed in PR #347 | `gh` | holds |
| Touches paths | each exists on `origin/main`; parser prints no UNKNOWN | holds |

### Batch 46

| claim | source checked | verdict |
|---|---|---|
| #348 and #349 filed at the owner's ask at the plan gate of link's move that reads the thresholds (2026-12-04) | both bodies: link#480's plan gate, 2026-12-04 | holds |
| #348's keys: BT, CH, CO, ST rearing MAD floors and every near-river pair | #348 | holds |
| `q-fwapg` is link's token; the evidence's flows already come from wet's table | as in the Verified paragraph | holds |
| #349: every key on the full build once re-modelled, its own `EVIDENCE_DIR`, BT spawning first; a new tag if a pick moves | #349 | holds |
| the owner gave the word at the 2026-12-04 pass's gate (option (a), 2026-12-05); after moves 13 and 27; the promotion still on the owner's word | #354 | holds |
| #346's fix changes the evidence recipe, so this batch's build waits on it (an order) | `lanes` FREE 8 32; row 8 waits on 32 | holds |
| a promotion appends to `data/archive_index.csv`, which #339 only reads | `scripts/0335-promote.R:141`, `:154` | holds |
| "link's open work: its own retune …, and its province-wide parent-gradient build" (the only peer work batch 46 names) | `gh` | names link only: wet's open work on this subject is Finding 1 |
| Touches paths, and `CLASH 8 13`, `CLASH 8 27` | exist; parser | holds |

### Batch 47

| claim | source checked | verdict |
|---|---|---|
| #353: six works held more than once | #353's table, 6 rows | holds |
| #318: six repeated catalogue captures | #318: 4 + 2 | holds |
| #352: seven scans, `ocrmypdf --deskew` as #217, `replace` rows through `0275` (dry, live, no-op dry) | #352 | holds |
| `sockeye_kokanee` and `habitat_modelling` at least | #352's plan | holds |
| split from #304 in move 23 (2026-12-04); #318 a single since the 2026-12-03 pass | `gh`; `main`'s Singles | holds |
| move 28's batch 40 writes the verdicts table | CLASH 28 33 | holds |
| "move 28 waits on ten moves" | row 28 | true of the final row, though the ten include moves 33 and 34 (added by this ordering) and ticked moves 20 and 22; no consequence |
| Touches: verdicts table, `data/habitat_modelling_members.csv`, `data/flow_members.csv` | local Zotero copy: of the duplicates' citation keys, only `gottesfeld_rabnett2007SkeenaFish` is in a tracked members file, and it is in exactly those two | holds. A `sockeye_kokanee` members file that move 23 writes may also hold a merged key; move 33 already waits on move 23, so no lane changes |

### Batch 48

| claim | source checked | verdict |
|---|---|---|
| `0150`'s retry and cred floor 0.13.0; #337 asked 0.12.0 | `scripts/0150-store.R:62`, `:89`-`:92`; #337 | holds |
| `data-raw/zotero_copy_check.R` tests `0280`'s guard; `research/zotero_database.md` names #337 | `data-raw/zotero_copy_check.R:31`, `:148`; `research/zotero_database.md:4`, `:39` | holds |
| #334: live attachments with a stored file, one listing per collection, attach to the filed parent; a fake beside `data-raw/zotero_upload_check.py` | #334; the file exists | holds |
| "the rule above, written for a track item or single" | `planning/backlog.md:155`-`:157` | holds |
| moves 29 to 31's quote checks run on whichever copy is on `main` | `lanes` FREE 29/30/31 vs 34 | holds |
| "#337 and #334, both split from move 22" | #334 says "Found by backlog move 22" | wording only |

### Batch 49

| claim | source checked | verdict |
|---|---|---|
| #338 split from #14 by move 22 | #338 | holds |
| the three stores cred did not build carry no item record, "and their documents join their Zotero items only through a 49-row hand map" | `data/zotero_key_map.csv`; `scripts/0154-corpus-tag.R:88`-`:97`; the instructions file | **overstated**: Finding 4 |
| eleven documents named by filename join nothing | #338 (the store files are not on `origin/main`) | holds against its source |
| `0150`'s comments on the key map and the harvest stores | `scripts/0150-store.R:48`-`:51` | holds |
| move 23 in flight, edits `0150` | #307 label `in-flight`; CLASH 23 34 | holds |
| `0154` in move 11, whose #3 records the farm decision | batch 17's prose and Touches; CLASH 11 34 | holds |

### Closed line

| claim | source checked | verdict |
|---|---|---|
| #281 closed 2026-12-04, done in PR #347 | `gh` | holds |

### GitHub text the pass wrote

| claim | source checked | verdict |
|---|---|---|
| #357: waits on move 23; move 28 waits on it; Touches; gate; table | parser; batch 47 | holds |
| #358: waits on move 23 (edits `0150`); moves 11, 25 and 28 wait on it | parser `list` | holds |
| #358: "harvest-named documents in `fraser` and `pine` join only through a 49-row hand map, and 11 documents named by filename join nothing" | #338; `data/zotero_key_map.csv` | follows #338, its source. The map holds no harvest-named file name (0 of 49); see Finding 4 |
| #358: batch 49's "`0154` … move 11, which waits on this move … since 2026-09-04" | row 11 | holds |
| #359: 3,985 against 3,000; past the limit with PR #341, the rest with PR #347 | the research-file check, before and after each merge | holds |
| #359: the files that name it (`research/README.md`, `research/baseline_anchoring.md`, `CLAUDE.md`, `data-raw/README.md`, `inst/NOTICE.md`, `NEWS.md`) | `git grep grayling_habitat` outside `planning/` | holds |
| #177 state: open, after moves 13 and 27; waits on 12, 13, 19, 27 and 32 | parser; #354 | holds |
| #177 batch 46: waits on move 32 and on move 13; Touches; gate | parser; batch 46 | holds |
| #345 paragraph 2: waits on move 29 and on move 23, which edits `CLAUDE.md` and `scripts/README.md` | CLASH 29 32, CLASH 23 32 | holds |
| #345 batch 45: Touches, #281 landed in PR #347, the extra gate question, moves 27, 13, 25, 26 and 28 wait on this move | parser; `gh` | holds |
| #348's "Found at the 2026-12-04 backlog pass" paragraph | `scripts/0310-evidence-build.R:306`, `:311`; grade records' `token_flow` | holds |
| #339's "Status at" paragraph: batch `20261129T005822Z-df34a038`, evidence `cf4f0020…`, beside the seven earlier batches' `2de46c60…` | `data/archive_index.csv` | holds |
| #339's new title | the file's track line | holds |

### The summaries the claims were copied from

| claim | source checked | verdict |
|---|---|---|
| `planning/active/findings.md:20`: "cred and wet have nothing open on a snapshot, a store's item record or the annual discharge" | `gh`: wet#279 "Mean annual discharge on link's minimal network…" | **fails**: Finding 1 |
| `planning/active/findings.md:23`-`:24` and `planning/active/progress.md`: seven changed CLASH lines, six new pairs | `lanes` diff, `main` against branch: 8-13, 11-34, 23-34, 25-34, 28-33, 28-34 new; 8-27 widened | holds |
| `planning/active/task_plan.md`: move 25 "already waits on nine moves", move 28 "on eight" | `main`'s rows | holds |
| `planning/active/task_plan.md:128` (move 34): cred and wet have no open work on these subjects | cred has only cred#78 (a vignette); wet has nothing on Zotero or stores | holds for move 34's subjects |
| placement 40 + 12 + 12 + 23 + 1 = 88; 12 singles | sum; the Singles section's 12 bullets | holds |

## Findings

- **[severity: bug]** `planning/backlog.md:77` — The new `**Verified:**` paragraph says the pass read "cred's and wet's [open work] on the new batches' subjects (none open)". Its source, `planning/active/findings.md:20`, says wet has nothing open on "the annual discharge". Both are false.
  - `wet#279`, "Mean annual discharge on link's minimal network, so thresholds are tuned on the discharge link classifies on", is open. It was filed 2026-12-04T04:53Z, before the pass, and its subject is batch 46's #348.
  - Its premise is that knowledge tunes on fwapg's discharge. That is the premise this pass's own paragraph in #348 overturns ("the evidence build already reads wet's table"). So wet may build something knowledge no longer needs, and nobody is told.
  - `wet#266`, wet's move 28, in flight, refits and republishes wet's balance, which reloads the segment flows that batch 46's evidence build reads. The instructions file's "The segment flows can change under a run" is this case.
  - Batch 46 (`planning/backlog.md:827`-`:829`) and #177's batch 46 name only link's open work. Move 8's plan will start without either wet issue in view, and can retune on a wet load that is about to be replaced.
  - The negative was copied from `findings.md` into the backlog without a search run against a known positive. A title search for "annual discharge" in wet returns #279.
  - **Rule:** code-check.md "A guard that fails toward pass" ; code-check.md "The probe is broken before the world is"
- **[severity: fragile]** `planning/backlog.md:140` — This pass rewrote the habitat-map track line to insert #339, and kept "#219's code merged in PR #319 and its two uploads wait on Al's word".
  - #219's body ticks the thresholds upload: `knowledge/thresholds/v1` was uploaded 2026-12-04 and checked against its manifest. #301's member row says the same. Only `knowledge/fdis/v3` still waits.
  - The rewritten line now says one of those uploads is outstanding when it is done. It sits beside #339's text, which turns on the v3 upload.
  - **Rule:** code-check.md "Written data outlives the fix"
- **[severity: fragile]** #301's body, `## Members`, the #339 row (outside the diff, but it is the track umbrella the file places #339 under) — The row still reads "Store the `fdis_sites.csv` with #231's site span … in the run archive", waiting on "#219's `knowledge/fdis/v3` upload".
  - The pass changed what #339 is in three places: its title, its body's "Status at" paragraph, and the file's track line, which now calls it a restore check of a copy the archive already holds.
  - The pass did not touch the member row that a track reader goes by, so the umbrella and the file now describe two different asks.
  - **Rule:** code-check.md "Written data outlives the fix"
- **[severity: fragile]** `planning/backlog.md:880`-`:881` — Batch 49 says "the three stores cred did not build (`fraser`, `pine` and `peace`) carry no item record, and their documents join their Zotero items only through a 49-row hand map".
  - `origin/main`'s `data/zotero_key_map.csv` has 49 rows, and every file name in it is a key-named attachment file. None of the 49 is a harvest-named `<EXTENT>__<reportId>` file, and 22 rows carry a report id.
  - `scripts/0154-corpus-tag.R:88`-`:97` and the instructions file ("A key-named store needs `data/zotero_key_map.csv` to join the farm") both use the map to join key-named files to report ids.
  - So `peace`'s key-named documents reach their items by name, without the map, and no harvest-named document of `fraser` or `pine` appears in it. The sentence also contradicts the next one: eleven documents join nothing.
  - #338, the source, scopes the claim to the harvest documents of `fraser` and `pine`. #358 follows #338. The batch's compression widens it to every document of all three stores.
  - The gate this batch puts to the owner (file the harvest reports into Zotero, or keep a map) turns on what the map joins today. I am less sure of this finding than the others: I read the map and the code that reads it, not the store files, which are not tracked.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

Outside the diff, for the owner: #219's body, the `PUBLISH=TRUE 0299` task, names a machine and a worktree on it (kind: host name). #219 is a public repo's issue, and this pass did not write that text.
