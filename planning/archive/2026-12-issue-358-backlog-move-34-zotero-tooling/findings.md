# Findings — Backlog move 34: Zotero tooling after move 22, every store document joined to its Zotero item (#358)

## Issue context

**If we do it:** `0280` reads Zotero through cred's guarded copy, as `0150` does, a report whose upload failed is filed again onto the item already filed, and every document in every ragnar store joins its Zotero item, the harvest stores' included. **If we never do:** the repo keeps two copies of the Zotero guard, a failed upload stays filed with no file, the harvest-named documents in `fraser` and `pine` join only through a 49-row hand map, and 11 documents named by filename join nothing.

Backlog move 34 in `planning/backlog.md`. It waits on move 23 (#307), whose branch edits `scripts/0280-literature-verify.R`, which batch 48's #337 rewrites, and the instructions file; moves 11, 25 and 28 wait on it. Run `/planning-init <this issue>` once move 23 has merged: one phase per batch, one PR. When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue naming move 34, and places it nowhere in the backlog file.

### Batch 48: Zotero tooling after move 22

**Why here:** both split from move 22 (#306, PR #340); one review of the repo's Zotero read and write code. #334's re-file is the filing batch 49 runs if the harvest reports go into Zotero first, so this batch goes first. `0280` takes `0150`'s cred floor, 0.13.0, so the repo's cred readers hold one floor.

**Touches:** `scripts/0280-literature-verify.R`, `data-raw/zotero_copy_check.R`, `research/zotero_database.md`, `scripts/0153-reports-to-zotero.py`, `data-raw/zotero_upload_check.py`, and the instructions file's guarded-copy paragraph (a line edit).

**Gate:** none.

| issue | title |
|---|---|
| #337 | 0280: read Zotero through cred's crd_zot_snapshot(), as 0150 does |
| #334 | 0153: a report whose only upload failed reads as filed and is never re-filed |

### Batch 49: Every store document joined to its Zotero item

**Why here:** split from #14 by move 22; the three stores cred did not build carry no item record. After batch 48.

**Touches:** `data/zotero_key_map.csv`, `scripts/0150-store.R` (its comments on the key map and the harvest stores, if the harvest reports go into Zotero first), `scripts/0154-corpus-tag.R`, `scripts/0156-rag-dedup.R`, `data/corpus_tags.csv`, a new `data-raw/store_key_map.R`. `0154` is also in move 11 (#180), which waits on this move: move 11 has waited on the owner's word to resume the report-priority work since 2026-09-04.

**Gate:** whether the harvest reports not yet filed go into Zotero first (`0153`), so `fraser` and `pine` are rebuilt from Zotero and carry cred's record, or stay harvest stores with a map; whether `peace` is rebuilt, renaming every document.

| issue | title |
|---|---|
| #338 | Join every store document to its Zotero item: the harvest stores, peace and the key map |

## Planning reads (2026-12-05)

- Move 23 (#307) closed; its PR #363 merged 2026-12-06 05:35 UTC. Members #337, #334, #338 read `FREE`.
- `0280` reads Zotero through its own `snapshot()` (`scripts/0280-literature-verify.R` lines 135-176); `0150`'s
  `collection_keys()` reads through `crd_zot_snapshot(tries = 6)`, retried 6 times 15 s apart on
  `cred_zot_snapshot_unstable`, and checks cred >= 0.13.0. Installed cred: 0.17.0.
- `data-raw/zotero_copy_check.R` takes `0280`'s guard by `parse()` (`r_guard()`, `fn_from()`), in the guards list
  beside cred's two and `0270`'s `db()`; the stress section gives "the scripts" 500 tries 5 ms apart.
- `0153`'s `existing_report_ids()` lists `/collections/<key>/items/top` and reads `meta.numChildren`, which counts
  trashed children; `file_report()` always creates a new parent.
- Local Zotero database through `crd_zot_snapshot()` (scratch script, not committed): 195 group items carry an
  `EcoCat reportId:`, 195 distinct ids, none on two items, 1 with no stored file (the colon form only: superseded under "Plan review" below).
- Store documents by naming kind, local copies in the main checkout (bucket mtimes match the local files):
  - `fraser` 283: 255 harvest-named, 27 key-named (all 27 in the map), 1 filename-named (`0.pdf`). Of the 255, 195
    are filed in the group, 194 with a stored file. Extents: BOWR 32, COTR 48, FRAN 80, FRAS 1, `fraser` 20, LCHL 18,
    MCGR 19, NECR 18, TABR 3, UFRA 5, WILL 11; `0153`'s `COLLECTIONS` lacks `FRAS` and `fraser`.
  - `pine` 5, all filename-named (`culling_1999_burnt_river_grayling.pdf`, `fwcp_2017_grayling_synthesis_peace.pdf`,
    `stuart_chislett_1979_grayling_sukunka.pdf`, `tredger_wightman_1977_ne_coal_barriers.pdf`,
    `guppy_2006_peace_crossing_inventory.pdf`).
  - `peace` 117: 113 key-named (1 in the map), 4 harvest-named (`MACK`, not in `COLLECTIONS`, none filed).
  - Filename-named total 6, against the issue's 11: unexplained.
- `data/zotero_key_map.csv`: 49 rows, 22 with a report id; 28 of its files are in a store (27 `fraser`, 1 `peace`).
- `0154` sets `origin_kind` to `zotero-key` where the map matched, else `harvest`; `0156` fills a missing report id from
  the map and keeps the harvest-named copy of a duplicate. `data/corpus_tags.csv` is `fraser`'s 283 documents.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| `Rscript -e` with `"\\."` inside single quotes: `'\.' is an unrecognized escape` | Wrote the probe to a scratchpad file, `[.]` for a literal dot |

## Plan review (2026-12-06, `review-plan.md`)

Probed before folding, through `crd_zot_snapshot()` and the committed tables:

- Report ids in either form (`reportId[=:]?\s*(\d+)` over parent items' `extra` and `url`): 516 parents, 480 distinct
  ids; all 255 `fraser` harvest reports filed, 254 with a stored file (FRAN 59949, `B69BRMZQ`, holds none). The
  colon-only count above (195) missed 172 items written `EcoCat reportId NNNN; extent X`.
- 29 report ids on more than one live parent, 20 of them `fraser` harvest reports.
- `data/corpus_tags.csv`: `origin_kind` 282 `harvest`, 1 `zotero-key`.
- Of the 27 key-named `fraser` rows in the hand map, 26 have a blank `report_id`; 19 of those gain one from their
  parent item, and 17 of the 19 are report ids `fraser` also holds as harvest documents.
- `git check-ignore -v data/rag` exits 1 on a symlink: `.gitignore`'s `data/rag/` matches directories only.
- The issue's 11 filename-named documents: #14 (2026-09-12) split the same 405 documents as 139 key-named, 255
  harvest-named and 11 by filename; today 140 / 259 / 6 (the review's reading).

## Batch 48, #337: `0280` through `crd_zot_snapshot()` (2026-12-06)

- Baseline `0280` from a worktree of `origin/main` (`78bbd2ab`) and the branch, each with `LOG=` in the scratchpad,
  cred 0.17.0. `~/Zotero/zotero.sqlite` (mtime 1796521488, 28,491,776 B) and `-wal` (1796521489, 24,752 B) unchanged
  before and after both runs.
- Both: exit 0; `1304 rows | none_row 60 | verified_abstract 7 | verified_ocr 117 | verified_table 337 | verified_text 783`;
  registry 81 rows, 117 quotes, all `verified_text`; research 4 files, 446 quotes (29 OCR, 417 text). The three logs
  (`.csv`, `_ip_registry`, `_research`) are byte-identical (`cmp`), and stdout differs only in the log paths. Runtime 68 s.

## Batch 48, #334: the collection listing and the re-file (2026-12-06)

- Local snapshot: three parents in an extent collection hold a trashed attachment (`TEEK5HKA` in `6MAEDJJK` and
  `E8SC2MAW`, `AHE9BFQQ` in `977GE58E`). Web API, read-only, on `AHE9BFQQ`: `meta.numChildren` 2;
  `/items/AHE9BFQQ/children` 1 (`5B62CMEX`, with md5); `?includeTrashed=1` adds `XETIXEM2` (`deleted: 1`, with md5).
  `GET /collections/977GE58E/items` (paged, 118 items, 55 top-level) lists `5B62CMEX` with `parentItem` and `md5`,
  omits `XETIXEM2`, and holds no deleted item. So the listing is `/collections/<key>/items`, one per collection; no
  per-parent read is needed until a re-file.
- `data-raw/zotero_upload_check.py`: 29 of 29 pass (`scripts/logs/rag/20261206_zotero_upload_check.txt`). Against
  `main`'s whole `0153` in a scratch copy, 23 of 29 (`..._red.txt`): (u), (w), (x), (y), (aa) and (ac) fail; (v), (z)
  and (ab) pass there, because `main` reads only `/items/top` and pages it, so they guard what the new listing could
  break. Each bites on the branch: dropping the child skip fails (z), reading one page fails (ab), and counting an
  attachment without an md5 as a file fails (w).

## Batch 48, #334 live (2026-12-06, `scripts/logs/rag/20261206_reports_to_zotero_fran_59949.txt`)

- Dry run on `fraser` (234 harvest reports in the nine extent collections; `FRAS` 1 and `fraser` 20 have none): no
  new report, FRAN 59949 to re-file onto `B69BRMZQ`, as predicted; **8 ambiguous, not the 20 predicted**. The 20 were
  `fraser` report ids on two or more live parents library-wide; the local snapshot gives 8 of them with both parents
  in their own extent's collection (BOWR 23005, 23056, 34087, 52264, 52313; MCGR 10632, 19694; WILL 214), which is
  all `0153` reads, 2 in the `fraser` extent (no collection: 14397, 19665) and 10 with the other parent outside the
  collection. The dry run's 8 are exactly the snapshot's.
- Report 59949 (Marshall 1981, *Nadina Moose Migration Study Progress Report #3*) has one document,
  `NadinaMooseMigrationStudyProgressReport#3_1666384509062_705412FABF.pdf`. Fetched by its raw href it is a 404: the
  `#` starts a fragment. Encoded (`%23`) it is a 643,439-byte PDF. That is why the report was filed with no file:
  `report_page()` now percent-encodes each href where the URL is built (case (ad)).
- Filed with `--reports FRAN:59949`: `B69BRMZQ (re-filed, 0 already held) | 1/1 attached`; its one live child
  `AN256B6I` holds md5 `41b404170653dff6c93e5e0f91f16585`, and the collection listing gives one parent for 59949.

## Batch 49: the stores and the map (2026-12-06)

- The main checkout's `fraser`, `pine` and `peace` md5s (`642d874e…`, `f8356685…`, `970dc5ca…`) are the bucket
  `log.json`'s. By naming kind: `fraser` 283 (255 harvest, 27 key-named, 1 filename: `0.pdf`), `pine` 5 (all
  filename; two of them, Stuart & Chislett 1979 and Tredger & Wightman 1977, hold no text), `peace` 117 (113
  key-named, 4 `MACK__*.pdf` harvest). 405 documents: 140 key-named, 259 harvest-named, 6 by filename.
- Filename-named, each read and found in the group: `fraser/0.pdf` is a 2016 fish presence and habitat assessment of the Batnuni area
  (`XTMQHJGT`, whose PDF `W8CW5WQ6` is stored as `WILL__52388.pdf`; text 1.00 of the store's first 400 words);
  `guppy_2006_peace_crossing_inventory.pdf` is Guppy's *Peace River Stream Crossing Structure Inventory 2006* (one
  item, `JVN2N7DW`; text 1.00); `culling_1999` `4C2MRQJ5` (0.99); `fwcp_2017` fits two items holding the same text,
  `DWW6U2TF` and `WVTFGPUT` (0.99 each), listed as `WVTFGPUT`, whose PDF carries the file name, and named in the
  duplicates issue; `stuart_chislett_1979` (no text; the one such item, `6JK88BUF`) and `tredger_wightman_1977` (no
  text; `BJBQ92HP`, whose PDF carries the file name).
- `data-raw/store_key_map.R`'s map, 405 rows: `fraser` 245 harvest by report id, 10 ambiguous (the 8 report ids
  with two parents in their extent's collection, and `fraser__14397`, `fraser__19665`, whose extent has no
  collection), 27 by attachment key, 1 listed; `peace` 112 by attachment key (one through `XDKIU3UA`, the trashed
  textless scan of Stuart & Chislett 1979 on a live item), 1 none (`KH425PGQ`, New Graph's own Parsnip report, not in
  the group library), 4 none (`MACK`, New Graph's own reports, not filed from EcoCat); `pine` 5 listed. Of the 20
  library-wide duplicate report ids, the collection-and-file rule settles 10.
- The 49 hand rows: 20 gain a report id (the 19 key-named rows the review counted, and `0.pdf`), 9 are reproduced
  (7 with no report id, `7ZIV2AZF` and `TUDPII2U` with the same one), 20 drop out naming no store document (the
  twins `0156` removed: `M2U5J9H2` 51909, `T4S54PZH` 52620, `6CKCDCRX` 24178, `JS3W3HSP` 24141, `3RNBP7TV` 24184,
  `UVWD4BUQ` 50797, `DH5I8C9K` 51911, `5Q4CUQ3E` 24181, `S6DUB8DW` 51883, `GJU6N9B9` 156, `8P32GFZJ` 24085,
  `9R6CWJCI` 11423, `7G2M7PEH` 52425, `9T4Q7TDZ` 11425, `AUDEPXK7` 11422, `4SSAWDVG` 18310, `DEN7IVDF` 35014,
  `MQMUQSR5` 8314, `PQH43NNJ` 43999, `TK5WZXSB` 8323). The hand map's `zotero_key` was the attachment key (the file
  stem); the new `item_key` is the parent item.
- Decision 1's comparison, 18 twins (the 17 key-named documents and `0.pdf`), by 5-word shingles: 11 the same
  document (≥ 0.999 of each in the other: `0.pdf`, `5B4FTHGM`, `5BIEZP77`, `6RF3BQIE`, `A3V9DXWS`, `CTQBWWZF`,
  `DTXP7D8B`, `FWBET8JJ`, `IJ8AJDWV`, `NTF6DDGF`, `VP34CQIK`), 2 different documents of one report (`P69J24RE` /
  `BOWR__52264` 0.003, `KAW3R6X7` / `BOWR__52313` 0.005), and 5 where both copies hold no text, so text cannot tell
  (`739GVVR4`, `BBV9ASC8`, `KB8IS939`, `MEIE2K79`, `PF66XB2S`). The gap between 0.005 and 0.999 sets the 0.95 rule.

## `/code-check` round 1 (batch 48)

- One finding (fragile): the paged listing can skip an item when another writer changes the collection between
  pages, and a report whose only parent was skipped would get a second parent that every later run skips as
  ambiguous. Fixed: the listing is sorted by `dateAdded`, and a new parent is created only for a report missing from a
  second listing too; case (ae). The upload check then reads 31 of 31; against `main`'s `0153`, 23 of 31 (the eight
  new-behaviour cases (u), (w), (x), (y), (aa), (ac), (ad) and (ae) fail); dropping the second listing fails (ae).

## Batch 49: the readers (2026-12-06)

- `STORE=fraser 0154` (the main checkout's store via `RAG_DIR`): `data/corpus_tags.csv` against `main`'s, same files,
  columns and row order; 27 rows change, all predicted: `origin_kind` on 27 (26 key-named rows `harvest` to
  `zotero-key`, `0.pdf` to `filename`), `report_id` on the 20 that gain one, `n_priority_rows` and `farmed` on 14 of
  those 20 (6RF3BQIE 59, CTQBWWZF 8, 0.pdf 19, P69J24RE 24, IJ8AJDWV 2, KAW3R6X7 58, VP34CQIK 24, 5BIEZP77 1,
  5B4FTHGM 9, DTXP7D8B 4, FWBET8JJ 94, KB8IS939 2, MEIE2K79 20, PF66XB2S 43).
- `STORE=fraser DRY_RUN=1 0156`, on a copy of the store in this worktree (md5 `642d874e…` before and after): 283
  documents, 11 to drop, exactly the 11 `twin_same` TRUE rows; the 2 FALSE and 5 NA twins stay.

## Follow-up issues filed (2026-12-06)

#372 (the 29 report ids on two or more parents, and the FWCP synthesis's two items), #373 (the `fraser` dedup run and
push, decision 1), #374 (`fraser` rebuild, blocked by #372 and #373), #375 (`pine` rebuild), #376 (`peace` rebuild,
with New Graph's own reports filed as items), each naming move 34 and placed nowhere in `planning/backlog.md`.

## `/code-check` rounds 2 and 3 (branch)

- Round 2 (no code bug; it reran the map, `0154` and the upload check, all byte-identical or passing): prose said the
  map joins every document to an item (15 of 405 rows are `ambiguous` or `none`) and that `0156` drops key-named
  copies (`fraser/0.pdf` is filename-named). Six sentences narrowed.
- Round 3: one sentence of round 2's class it missed (`0154`'s comment, "each"), so a defect inside a fix; `0156`
  deleted on verdicts measured on whichever store copy `RAG_DIR` named, linked by file name alone: the map now carries
  `store_md5`, and `0154` and `0156` refuse a store whose md5 differs (checked: a copy of `pine` named `fraser` is
  refused by both, the true copy reads 11 drops and `corpus_tags.csv` reproduces); CLAUDE.md called `peace` wholly
  key-named. The mechanism round 3 named: agreement on an identifier or a typical member taken as agreement on the
  whole it names (a page for the collection, "key-named" or "every" for a store, a file name for the text).

## `/code-check` round 4 (the enumeration)

- Set A, every sentence the branch added or changed in prose and comments plus 5 copies elsewhere of changed facts:
  97 claims checked, 2 wrong (case (ad)'s docstring said it shows `doc_name()` gives the name back while the case
  rebuilt the name itself; `0153`'s docstring and the README said `--dry-run` prints four sets, where the filed set is
  only a count), 21 sentences with no claim. Set B, 24 joins between two artifacts: one unguarded (B5, `report_page()`'s quoting to `doc_name()`'s unquoting,
  the same defect as case (ad)'s), the rest guarded or harmless. Fixed: case (ad)
  calls `z.doc_name()` (a `doc_name()` that returns the quoted name now fails (ad)); the two sentences say what the dry
  run prints. Upload check 31 of 31; against `main`'s `0153` 23 of 31.
- Round 5 (the fix commit): both fixes right; one more copy of the dry-run claim, case (ac)'s printed label, fixed.
- Round 6 (the enumeration of the upload check's 31 labels, its (a)-(ae) case list and its description of the fake):
  two overclaims, fixed. (w) said the empty attachment is trashed once its file lands, but no case failed the upload:
  (w) now also fails it (`s3` refused) and asserts the empty one stays live, and trashing before the upload fails (w);
  the `__main__` note named (u)-(ac) and left out (ae). The rest hold.
