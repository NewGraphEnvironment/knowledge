# Findings — Rebuild fraser through cred from the group library (#374)

## Issue context

**If we do it:** `fraser` is built by cred from the group library, so every document carries its Zotero item record and `0150 ACTION=check` can read it. **If we never do:** `fraser` stays a harvest store that joins its items only through `data/zotero_key_map.csv`.

## Problem

Decision 2 of backlog move 34 (#358): the three stores cred did not build are not rebuilt in #358; one issue per store. Every `fraser` harvest report is filed in the group library (all 255, each with a stored file since #358 re-filed FRAN 59949 onto `B69BRMZQ`), so a cred build from the extent collections can replace the harvest store. A rebuild names every document by its attachment path, so `0154`, `0156` and the map, which read harvest names for the watershed group, need to read the group another way first.

## Plan

- [x] Blocked by #372 (the duplicate parents merged) and #373 (the `fraser` dedup run and push) (done in PR #418).
- [x] Blocked by #380 (backlog move 40: five fixes to `0153`, `0156` and `data-raw/zotero_upload_check.py`, which land before this issue rewrites `0153` and `0156`; added by the 2026-12-06 pass, #392).
- [x] Blocked by #399 (done in PR #409; backlog move 42: `0153` reads `.xlsx` and `.docx` hrefs whole, which lands before this issue rewrites `0153`; added by the 2026-12-07 pass, #404).
- [ ] Blocked by #407 (backlog move 45: already-filed reports get the data files an `.xlsx` href cut to `.xls` kept from them, which also edits `0153`, so it lands before this issue rewrites `0153`; added by the 2026-12-12 pass, #408).
- [ ] Decide how a cred-built `fraser` carries the watershed group that the harvest names carry now (`0154`, `0156`, `0161` read it), before the build.
- [ ] Build from the nine extent collections and the other members `fraser` holds, compare document counts and texts with the harvest store, push, and rerun `data-raw/store_key_map.R`.
  The harvest store holds 75 documents whose `documents.text` is empty (counted before and after #382's dedup, 2026-12-07): read them in the comparison as textless scans, as `peace`'s 17 were (#397), not as documents the rebuild lost.

Found by backlog move 34 (#358), batch 49 (#338).

## Planning probes, 2026-12-14 (local Zotero through cred's snapshot, m4)

- `data/zotero_key_map.csv` (store_md5 `1ea95f22`, the bucket manifest's): 272 `fraser` documents, 255 harvest
  (`report_id` join) and 17 key-named (`attachment_key` join), 265 distinct items. Harvest extents: BOWR 32, COTR 48,
  FRAN 80, FRAS 1, `fraser` 20, LCHL 18, MCGR 19, NECR 18, TABR 3, UFRA 5, WILL 11.
- `0153`'s nine extent collections are the children of `regions/fraser` (`XC9H2B6Q`, under Fisheries/regions).
  `regions/fraser` and its nine children hold 339 live items, 295 with a PDF, 298 PDFs, all with a stored file; all 265
  of `fraser`'s items are among them. The nine children alone: 297 items, 266 with a PDF, 269 PDFs.
- 30 documents join items in no extent collection: 19 `fraser__<id>`, 1 `FRAS__<id>`, 10 key-named. Those items sit
  in `regions/fraser` (some also in `peace`, `mackenzie`, `species/chinook`).
- 5 items sit in two or three extent collections (BOWR/TABR/WILL, BOWR/TABR, BOWR/WILL, MCGR/WILL); in each case the
  harvest name's extent is one of them.
- `data/corpus_tags.csv` writes the name's extent as written (20 rows `fraser`, lower case) and 17 rows `NA` (the
  key-named documents).
- Bucket manifest: `fraser` 272 documents, 22,132 chunks, `nomic-embed-text` 768, md5 `1ea95f22`; `peace` 115 and
  `pine` 5, same embedder. `peace` went 98 to 115 on 2026-12-15 by move 39's OCR route (PR #424, open at the park).
- cred 0.17.0 here. A cred-built store keeps `cred_items` (origin_id, item_key, library, attachment_key,
  item_version, item_modified): the item per document, with no report id or group.
- Readers of the harvest name: `0152` (dedup of an ingest), `0153 --from-store`, `0154` (group, report id,
  `origin_kind`), `0156` (twin rule through the map), `data-raw/store_key_map.R` (extent for an ambiguous parent).
  `0161` reads none: its `code` comes from the farm targets. Only `0154`, `0156`, `0150` and the map script read
  `data/zotero_key_map.csv`; nothing tracked reads `data/corpus_tags.csv`.

- Plan review probe (cred snapshot, 2026-12-14): of the 298 build-list PDFs, 90 carry harvest-shaped attachment
  names (BOWR 28, `fraser` 25, MCGR 20, WILL 10, UFRA 4, TABR 3), so a base-name test misreads them; 264 of the 265
  items hold a live PDF, `HESXZD5I` (`FRAN__16181.pdf`, report 16181) holding only two `.xls`; `2ZK7KDZI` is
  `WILL__23772.pdf`, whose scan PR #424's live `0275` run replaced with an OCR.

## Errors Encountered

| Error | Resolution |
|-------|------------|

## Phase 0, 2026-12-15 (m4)

- Owner's answers in #374's body (`### Answered at the plan gate, 2026-12-15`): 1a, 2a, 3a, 4a, 5a.
- Harvest `fraser` pulled from the bucket: md5 `1ea95f22`, the manifest's (272 documents, 22,132 chunks, pushed
  2026-12-07) and every key-map row's `store_md5`. Archived to
  `archive/knowledge/rag/fraser_harvest_1ea95f228cde3f865bb1ce00e6dd3f71.duckdb`, version
  `vnOHPCo55_ZALAl3djGhMRMmINZcgt7b`, 313,012,224 bytes, read back equal; row `rag_fraser` in `data/archive_index.csv`
  (`scripts/logs/rag/20261215_374_archive_fraser_harvest.log`). A tune reader picks rows by key and the evidence
  restore by `evidence_id`, so a row keyed `rag_fraser` with no evidence id is read by neither.
- cred 0.17.0; Ollama serves `nomic-embed-text`.
- Decision 4a: report 16181's one PDF (the harvest's `FRAN__16181.pdf`) attached to `HESXZD5I` through 0153's own
  `attach()` (attachment `62ITANK2`, md5 `5c53270a`; `scripts/logs/rag/20261215_374_attach_HESXZD5I.log`). After it
  the build list holds 296 items with a live PDF, 299 PDFs; all 265 of `fraser`'s items hold one.

## Phase 1, 2026-12-15 (m4)

- Baseline: `data-raw/store_key_map.R` at `b8b86886`, unchanged, rewrote `data/zotero_key_map.csv` byte for byte.
- The harvest group check as planned ("the name's extent among the item's collections for every item in an extent
  collection") would have stopped on one document, so it was narrowed to what it is for: a name whose extent is an
  extent code must sit in that extent's collection (234 of 234 do); a name whose extent is not one (`fraser` 20,
  `FRAS` 1) is printed with what its item's collections give. 20 read `fraser` (19 `fraser__`, the `FRAS__` one),
  and one, `fraser__<id>`, reads WILL: its item sits in the WILL collection, so the rebuild moves it from `fraser`
  to WILL. The region's code is read as the extent collections' one parent's name (`regions/fraser`, `XC9H2B6Q`).
- The rerun on the harvest `fraser`: every column equal to the baseline, the new `watershed_group_code` the name's
  extent on all 255 harvest rows and blank on the 17 key-named (`scripts/logs/rag/20261215_store_key_map_harvest.txt`).
- `0154` on the harvest `fraser` with the new map: `data/corpus_tags.csv` byte-identical; with a map row removed it
  stops before writing.
- `pine` (5 documents, cred-built): the map's cred branch gives 5 `cred_item` rows, blank groups (none of its items
  sits in a `fraser` collection); with one `cred_items` row deleted from a copy it stops on the one-to-one check and
  writes nothing. `0154` on `pine` against a temporary map holding those rows: 5 rows, `origin_kind` `cred`, keyed by
  `origin_id`, report ids from the map.

## Phase 3's retirement, 2026-12-15 (done before the build: nothing in the build reads them)

- `0153 --dry-run --top-up --codes TABR,UFRA` printed the same before and after `--from-store` and `ids_from_store()`
  went (10 reports visited, 0 missing); `--from-store` is now an unknown argument.
- `data-raw/zotero_upload_check.py`'s case (ar) asserted `--top-up --from-store` was refused by 0153's guard; with
  the flag gone argparse refuses it, which `refused()` rejects as no guard, so that assertion went with the guard:
  49 of 49 pass (`scripts/logs/rag/20261215_zotero_upload_check.txt`).

## Phase 2: the first build and comparison, 2026-12-15 (m4)

- Build (`scripts/logs/rag/20261215_0150_374_build_fraser.log`, 14:15 to 14:31 UTC): 339 members, 42 left out (41
  items with no live PDF, web pages and records `fraser` never held, and the standalone `RNK37IM8`
  `Chronology-NFCP.pdf`, which no keyed item holds), 296 keys, 298 PDFs ingested (`HESXZD5I`'s file had not synced),
  230 documents, 32,502 chunks, md5 `641a344e`. cred's no-text warning is cut in the log, as expected.
- Comparison (`scripts/logs/rag/20261215_0150_374_compare_fraser.txt`): 200 of 272 harvest documents paired; 190
  with text on both sides, overlap median 0.82; 10 textless harvest scans now paired with text (the move 39 OCRs,
  `2ZK7KDZI` among them). 67 harvest items have no rebuilt document, none unexplained: 60 held only textless harvest
  documents, 7 have their filed PDF in the skipped set while the harvest read text from its own (COTR 52263, FRAN
  2477, 3238, 3366, 3377, 29525, 16181). Added: 29 items `fraser` never held, 1 other PDF of a held item. Skipped
  set: 69 PDFs.
- The 33 pairs under 0.5, read by their opening text: 15 are one document read by two readers (tables as pipes,
  spacing: fraser 12119, 54210, 52440; BOWR 11422, 52264, 52313; MCGR 10632, 24184; COTR 17718, 32532; FRAN 521,
  13641, 42699; NECR 62942; `AR3EUPPU`); 18 are another document of the report: the harvest took an appendix, field
  forms, a lake inventory or a cross-section sheet and 0153 filed the main report (COTR 157, 137, 271, 1888, 8109,
  52094, 52364, 54067; LCHL 139, 141, 144, 226, 3090, 10629; FRAN 17353, 23817; NECR 1889, 24366). Put to the owner
  as open decision 6.

## Phase 2: decision 6a carried out, 2026-12-15 (m4)

- The 24 items' harvest documents found on their EcoCat pages by 5-word shingles of the harvest text in each PDF's
  `pdftotext` (21 by the rule "best at least 0.3 and twice the runner-up"; COTR 157, COTR 52364 and LCHL 144 picked by
  their opening text) and attached through 0153's `attach()`: 17 uploaded, 7 `exists` (bytes the server held)
  (`scripts/logs/rag/20261215_374_attach_harvest_docs.log`). Zotero then synced them and `HESXZD5I`'s file.
- `ACTION=update` (`scripts/logs/rag/20261215_0150_374_update_fraser.log`): 25 added, none dropped; 255 documents,
  37,829 chunks, md5 `3436cf01`. Build list: 323 PDFs of 296 items, 68 skipped as no text.
- Comparison rerun (`..._compare_fraser.txt`; the first build's is `..._compare_fraser_build1.txt`): 207 of 272
  harvest documents paired, overlap median 0.86; the 65 unpaired all textless scans; 60 items with no rebuilt document,
  each holding only textless harvest documents, none unexplained; 16 pairs under 0.5, the 15 one-document reader
  differences and `HESXZD5I` (its one PDF, 1.14M characters read against the harvest's 336k). Rebuilt documents:
  207 paired, 19 other PDFs of held items, 29 items `fraser` never held.
- `ACTION=check`: 255 rows `ok`.
- Pushed (`scripts/logs/rag/20261215_0150_374_push_fraser.log`, 15:13 UTC): the manifest's `fraser` entry reads 255
  documents, 37,829 chunks, md5 `3436cf01`, 511,979,520 bytes, `head_sha` `c4cfc1aa`, each equal to the local file.

## Phase 3, 2026-12-15 (m4)

- `data-raw/store_key_map.R` trimmed to cred-built stores: on the rebuilt `fraser` it writes the Phase 1 version's
  rows without `twin` and `twin_same` (empty on every cred row). The map: 255 rows, 234 items, all `cred_item`, every
  document a group (BOWR 19, COTR 52, FRAN 63, LCHL 22, MCGR 13, NECR 37, TABR 4, UFRA 7, WILL 8, `fraser` 24, and 6
  joined: `BOWR;WILL` 3, `BOWR;TABR`, `BOWR;TABR;WILL`, `MCGR;WILL` 1 each), 33 with no report id (items carrying
  none) (`scripts/logs/rag/20261215_store_key_map.txt`).
- `0154` on the rebuilt store (`scripts/logs/rag/20261215_0154_374_corpus_tag.txt`): 255 rows against the harvest
  run's 272. Every tag is more frequent (habitat-recon 83 to 105, hydrology 20 to 48, water-quality 23 to 44,
  fish-sampling 38 to 58). Report ids 258 to 201: the 60 that leave are the items whose harvest documents were all
  textless, which held no tags; 33 of them were farmed, so farmed report ids read 163 to 130. They return when their
  scans are OCRed (the follow-up issue).

## Validation, 2026-12-15

- `devtools::test()`: 0 failed, 0 errors, 3,091 passed, 4 skipped (each a machine-local input absent here).
- `/code-check branch`: six rounds, ended on an enumeration (`review-verdict.md`). Round 1: 0161 and a joined farm
  code. Rounds 2 to 5: copies of changed facts in the prose (2, 5, 9 and 4 stale), rounds 3 to 5 each finding one
  inside the previous fix; the EcoCat gotcha's store clause and the build-list description, each found short twice,
  were cut to their verified claims. Round 6: 23 copies at HEAD, none stale.
- `public_sweep.py tree` at the base e0eafede and at HEAD: the same counts once the consumed resume block (two home
  paths) left `progress.md`; `commits`: no hits.
