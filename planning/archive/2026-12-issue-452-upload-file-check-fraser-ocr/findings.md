# Findings — Backlog move 53: a build checks an upload's file is on disk; fraser's 68 scans OCRed (#452)

## Issue context

Move 53 of `planning/backlog.md` (state `open`, no earlier work). Members: #440 (batch 72) and #437 (batch 73).

- #440: in #374 a PDF attached through the Web API (`0153`'s `attach()`) reached the local Zotero as an attachment row
  with no file for over an hour; the cred build run in between left it out and printed only "Ingesting N PDF(s)".
  Proposed: add `0153` to CLAUDE.md's "build only once Zotero has synced it" and check each uploaded attachment's file
  exists under `~/Zotero/storage/<attachment key>/`, or have `0150 ACTION=build|update` list the absent ones.
- #437: 68 PDFs of `fraser`'s build list have no text; 62 are the only PDF of their item (33 farmed). Route: `ocrmypdf
  --deskew`, `0275` `replace` rows (move 39's), `0150 ACTION=update STORE=fraser`, check, push, `data-raw/store_key_map.R`,
  `0154`. The 68 are listed in the issue body with item, citation key and attachment key.

## Read at plan time (2026-12-18, origin/main 786f5290)

- `scripts/0150-store.R` (270 lines): `collection_keys()` reads a cred snapshot of `zotero.sqlite` and returns citation
  keys of live PDF attachments; it already lists "members left out" (no key, no live PDF) but never looks at the
  file. A build over an existing store lists what it dropped (`doc_origins()` before and after); a first build has
  nothing to compare, which is the #374 case.
- Move 50's edit of the script (PR #446, logs sanitized) merged 2026-12-16.
- cred's open issue on a skipped PDF ("A build skips a PDF whose file is missing locally without naming it") is
  open; cred 0.17.0 is installed here.
- `ocrmypdf` and `tesseract` are installed on this machine, and `~/Zotero` is here.
- Move 39's archive (`planning/archive/2026-12-issue-395-habitat-modelling-peace-scans/README.md`) is the worked
  route: 20 scans OCRed, 27 rows applied, four stores updated and pushed, its checks read `changed` for kept documents
  whose items were edited after their record.
- `fresh` and `link` installs are stale here (0.57.1 -> 0.61.2, 0.78.1 -> 0.112.2) but nothing in this move uses them.

## Phase 1 measurements (2026-12-18, m4)

- Installed cred 0.17.0 ingests live PDF attachments of any `linkMode` but 3, so linked files too (the plan said
  `IN (0, 1)`; the function mirrors cred). A build does name a missing file, `Skipping N missing file(s): <keys>`, in
  R's deferred warnings after the run (line 404 of `scripts/logs/rag/20261215_0150_374_build_fraser.log`), so #440's
  "nothing named the gap" is wrong; an update warns `missing or unreadable` for a new one and keeps a stored one.
- Build lists today: 0 absent files in all 14 stores (fraser 296 keys/323 PDFs, pine 5/5, peace 115/115,
  habitat_modelling 514/514, coho 55/55, bull_trout_grayling 209/209, bull_trout 173/173, sturgeon 84/85,
  westslope_cutthroat 84/84, sockeye_kokanee 56/56, temperature 55/55, flow 43/43, fish_passage 25/25, statistics
  68/68); no linked files; all 2,202 live group PDFs hashed, `syncState` 2.
- Zotero 10 does not set `storageHash` from server metadata, so the plan's stub rule ("no hash: name and go on") would
  have passed #374's row. The 18 hashless rows in the database are all `syncState` 2 with no server md5 (stubs). The
  stop rule reads `syncState`: a stub is hashless with `syncState` 0 or 2; a download owed is 1 or 4. **This changes
  the wording of the owner's answer 1** ("a row Zotero holds no file hash for" goes on) to keep its stated effect.
  Source reading and `research/zotero_database.md`. Observe a fresh upload's row in Phase 2.
- Side finding, to file: `0280` treats a hashless row as a stub (`pdf_items`), so it reads a not-yet-downloaded PDF as
  not held.
- Guard proofs: `scripts/logs/rag/20261218_0150_440_guard_{hashed,todownload,replaced,present,stub,override}.log`, on a
  scratch Zotero directory (a snapshot copy of the database and symlinks to pine's five attachments). Thirteen mutations
  of the function are each caught by the test file.
- Code-check round 1: a file replaced elsewhere (`syncState` 4) keeps its old copy on disk and passed; it now stops, as
  does any row at 1 or 4. A citation key on two live items is left out, as cred reads neither.

## Phase 2 (2026-12-18)

- `FREE #437`. Re-measured: 323 build-list PDFs of 296 items, `fraser` holds 255, the 68 absent from its item record are
  exactly #437's table (62 items with no other document); every file present, none encrypted, 0 words; 5,069 pages,
  1.16 GB. No research file or evidence row cites any of the 68 keys, so `0280` is not needed.
- Group file storage is unlimited, so the quota step is settled. `fraser` pulled: md5 `3436cf01`, equal to the manifest.
- Public sweep before: `tree` only the two home paths of the parked resume block (removed), `commits` no hits.

- OCR: `ocrmypdf --deskew --language eng` over the 68, all exit 0, page counts equal. 10 outputs were over twice their
  scans' size (104 MB of scans became 1,027 MB; six of them hold JPEG2000 images, four none). Without `--deskew` the same
  10 are 106 MB, each 2.1 to 11.8 times smaller, with 224,837 words in all against 224,516, so those 10 use
  `ocrmypdf --language eng` (mechanism choice; shown at the upload stop).
  67 outputs hold 79 to 116,961 words; all 68 are 1.15 GB. 151 pages under 8 words, looked at on contact sheets: blank
  backs, dividers, maps, air-photo mosaics, photo plates; no sideways text page. `GRMM2EGV` (a 42 x 32 inch vector
  interpretive map whose labels are strokes, not text) has no words and stays out; its item has another document.
- `0275 --dry-run`: 67 would upload and trash, 142 done, 0 failed (`scripts/logs/rag/20261218_0275_437_dryrun.log`).

- Live `0275` run 2026-12-19: 67 replaced, rerun 0 not done; a fresh snapshot reads 67 new keys live with their files,
  bytes equal to the local OCR, and 67 old keys trashed (#217). Mid-upload, one row read hashless at `syncState` 1 with
  no file: the #440 shape, seen on a live row.

- `fraser` updated: 255 to 322, the added origins equal to the 67 new attachments, each with chunks (1 to 1,962,
  18,598 in all), 0 dropped, `ACTION=check` 322 `ok`. Pushed: bucket md5 `3436cf01` to `1c833ec1`. No other store's build
  list takes in any of the 67 items, so decision 2 updated none.
- Key map and tags: 67 rows added each; kept key-map rows change only `store_md5`; 62 of the 67 items had no other
  document, 33 of them farmed, as #437 said. `DSMDURFR` has no report id.

## Errors Encountered

| Error | Resolution |
|-------|------------|
