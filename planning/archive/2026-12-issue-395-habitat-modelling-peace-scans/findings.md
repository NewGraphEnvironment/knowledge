# Findings — Backlog move 39: habitat_modelling and peace scans OCRed, the catalogue captures merged, the Peace reports' items from their citation files (#395)

## Issue context

**If we do it:** three scanned reports join `habitat_modelling` (and two of them `coho`), and 17 join `peace`, as text,
and the Stream Inventory Sample Sites catalogue page is one reference with one key, and the group items of our four Peace fish-passage reports carry the
title, authors and date their report repositories publish. **If we never do:** every build of
those stores skips the 20 scans as "no text", and the catalogue page keeps three items and three keys.

A backlog move: `planning/backlog.md` orders it (move 39), after move 35, which also writes the attachment verdicts table.
Start it with `/planning-init <this issue>`, one phase per batch, one pull request. When the plan finds that a batch, or
one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue
naming move 39, and places it nowhere in the backlog file.

## Batch 58: habitat_modelling and peace scans OCRed, the catalogue captures merged, the Peace reports' items from their citation files

Why here: move 33's recipe and its kind of sitting: Zotero and the Web API key, a person present; one sync, then one
`0150 ACTION=update` with the whole build list of `habitat_modelling` and of `coho`, each pushed and its push read before
any verified connect. #318 is the part of move 33's batch 47 it left open. #397 adds the 17 `peace`
scans move 35's rebuild skipped, by the same recipe and in the same sitting: one `0275` run over every `replace` and `patch` row,
then `peace`'s whole build list updated and pushed beside the other two. #417 (split from move 35, so it joins this
move) patches four Peace report items from their report repositories' citation files, one patch row each in the
attachment verdicts table, in the same 0275 sitting and before the peace update.

Touches: `data/zotero_attachment_verdicts.csv`, `data/peace_members.csv`, and any store's members file holding a merged key.

Decided at the gate: (to be set at this move's plan gate) whether the two catalogue snapshots are one reference, which
item is kept, and which key a report citing `moe2024StreamInventory` ends on, after a search of every repository for the
three keys.

| issue | title |
|---|---|
| #385 | OCR the three habitat_modelling scans every build skips as no text |
| #318 | Merge the duplicate catalogue captures of Stream Inventory Sample Sites in the group library |
| #397 | OCR the 17 peace scans the cred rebuild skips as no text |
| #417 | Align the four Peace fish passage reports' group items with their CITATION.cff |

## Read 2026-12-14 (read-only: Web API GETs, a Zotero snapshot, the local storage files, the bucket manifest)

### Members

`members_check.sh`: #385, #318, #397 and #417 all `FREE`. No member carries a comment.

### #385: the three habitat_modelling scans

| item | citation key | collections | attachment | pages | words | md5 (8) |
|---|---|---|---|---|---|---|
| `I6DF7I8T` | `departmentoffisheriesandoceans1996Fraserriver` | `coho` (`ZPUIT73I`) | `CQ9VAS24` | 22 | 0 | `28594a90` |
| `IU42WVBF` | `donas_newman2007BulkleyRiver` | `coho`, `bulkley` (`YCF9ICYP`, in no store's list) | `UD6X6FVN` | 149 | 0 | `62109848` |
| `86WEZZQF` | `stanislawski1997FallWinter` | `grayling` (`GELFSUTU`) | `T8ZGQI5Q` (`download.pdf`) | 105 | 0 | `785f0e74` |

`grayling` is in the build lists of `habitat_modelling` and `bull_trout_grayling`.

`stanislawski1997FallWinter` is quoted: `data/literature_evidence.csv` data rows 1201, 1268 and 1269, and
`research/grayling_movements.md` lines 141, 143, 193, 195, 197, 199 and 201, all `verified_ocr` in the 2026-12-06 `0280`
logs. No row or file quotes the other 19 scans. No `baselines.csv` source or research tuning page names those three rows.

### #397: the 17 peace scans

Each item has one live PDF, the attachment the issue names, on disk, not encrypted or signed, 0 words.

| item | attachment | pages | md5 (8) |
|---|---|---|---|
| `2ZK7KDZI` | `AG4ZUSRD` | 141 | `7f883f7c` |
| `5QCIPC7N` | `H8R75VIT` | 28 | `d98aa88b` |
| `6ZJI548F` | `R78ZHNDA` | 25 | `b51d36ce` |
| `8CKZZ3SD` | `DBPTJDVQ` | 80 | `eb60a422` |
| `A9TBZXMD` | `KQ47XRPI` | 1 | `6540ffab` |
| `ADRBI9CM` | `8DXEKSF8` | 122 | `485a9f70` |
| `EWUFJHF4` | `HAI4CFF6` | 42 | `6bfdc84a` |
| `FJF8A496` | `RI2ZRZTT` | 120 | `017582ca` |
| `FVEGEEEG` | `I7TQRS75` | 363 | `51473464` (112 MB; qpdf: "file is damaged", reconstructs its xref) |
| `HAC9H6GR` | `9RREGRG8` | 45 | `ef3df74c` |
| `K8S3EA9T` | `KHK3I2KB` | 72 | `89a50c3a` |
| `NC9INRQS` | `W7IPM9NC` | 9 | `8013a1da` |
| `QTDBACII` | `UUPF5T78` | 89 | `47300d2d` |
| `T9UUU77J` | `8J3K34R9` | 19 | `9e29d5d4` |
| `VV5AAIF5` | `HE7J2I8C` | 8 | `86ed8151` |
| `W3EXGIIR` | `DSXXHG2Z` | 12 | `9a2d5cd7` |
| `Z46MDIER` | `BB78D9NH` | 7 | `f7306ea3` |

Total 1,183 pages; with #385's 276, 1,459. `TU9SEDAI` (`peace`) is the only store-list collection any of them is in.
None of the 20 items or the #318 pair has a row in `data/zotero_library_triage.csv`.

### #318: the three catalogue items

All `webpage`, creator `MoE`, url `https://catalogue.data.gov.bc.ca/dataset/stream-inventory-sample-sites`.

| item | key | date, accessed | collections | snapshot | relations |
|---|---|---|---|---|---|
| `JXYDYBQF` | `moe2020StreamInventory` | 2020, 2020-06-18 | `JPYFPKLT`, `PDDHJYKU` | `6APQ637U` (`caac50a4`) | replaces `9ST67T5H`, `PBJ87XTR` |
| `TISWFWZ2` | `moe2024StreamInventorya` | 2024, 2024-11-07 17:52Z | `PDDHJYKU` | `ZDMAEWK7` (`58ac61fe`), titled "... - Datasets - Data Catalogue" | none |
| `RM99UAKK` | `moe2024StreamInventory` | 2024, 2024-11-07 16:44Z | none | none | none |

Who cites each key (GitHub code search of default branches, a grep of the local checkouts, and the report files read):

- `moe2020StreamInventory`: in the text of the Parsnip 2021 report and the Peace 2022 report (methods).
- `moe2024StreamInventory`: in the text of the Skeena 2023 report (one appendix).
- `moe2024StreamInventorya`: no report's text; only bibliography files exported from the library.
- `moe2020StreamInventorya` (already dropped by #357): the Peace 2023 report's text; #357 handled its swap.

Code search does not index everything, so the build greps again before it trashes anything.

The existing verdicts row on `JXYDYBQF` (file line 65) is a `patch` that sets `collections` and `dc:replaces` whole. A
new merge onto `JXYDYBQF` must rewrite that row, or a re-run of `0275` undoes it. `merge-items` cannot do this merge: it
refuses a kept item with no stored PDF, and these hold HTML snapshots.

### #417: the four report items against their `CITATION.cff` (each default branch, read over the API)

| item | title now | `CITATION.cff` title | authors | date now | `date-released` |
|---|---|---|---|---|---|
| `CQXEXDQ8` | PEA-F22-F-3577-DCA Restoring Fish Passage in the Peace Region | Restoring Fish Passage in the Peace Region 2021 | Irvine, Allan | 2022 | 2022-11-10 |
| `K9GF8QAW` | Restoring Fish Passage in the Peace Region - 2022 - PEA-F23-F-3761-DCA | Restoring Fish Passage in the Peace Region 2022 | Irvine, Allan; Winterscheidt, Mateo | 2023 | 2023-08-16 |
| `YYXBQE24` | Restoring Fish Passage in the Peace Region - 2023 | Restoring Fish Passage in the Peace Region 2023 | Irvine, Allan; Winterscheidt, Mateo | 2024 | 2025-05-15 |
| `DD8VHZGY` | Restoring Fish Passage in the Peace Region - 2024 | Restoring Fish Passage in the Peace Region 2024 | Irvine, Allan; Schick, Lucy | 2025 | 2026-04-21 |

Items now hold `Irvine` with an empty first name. All four have `relations` empty. Their `url`s point at the older
GitHub Pages address, not the `CITATION.cff` one; the issue does not ask for that.

### Stores (bucket manifest, and the main checkout's local files)

| store | documents | chunks | bucket md5 (8) | main checkout's local md5 (8) |
|---|---|---|---|---|
| `habitat_modelling` | 511 | 90,745 | `5f0e1741` | `eb826420` |
| `coho` | 53 | 10,059 | `f49860b5` | none |
| `bull_trout_grayling` | 208 | 31,255 | `23594d79` | `a961692d` |
| `peace` | 98 | 14,908 | `adb6539b` | `970dc5ca` |

`0275 --dry-run` on the committed verdicts: 115 rows, 0 not done, 0 failed. cred 0.17.0, ragnar 0.4.0, ocrmypdf 17.4.2,
the embedder answering.

## Run 2026-12-15 (Phases 1 to 3)

- Gate: the owner answered #318 on the issue body, `a`: two references. `TISWFWZ2` merged into `RM99UAKK` (it takes
  the snapshot `ZDMAEWK7`, the collection and `dc:replaces`); `JXYDYBQF` unchanged but its row's `why` rewritten.
  A fresh search before trashing (GitHub code search, every local checkout, files read) found `moe2024StreamInventorya`
  only in bibliography files exported from the library (a package's `references.bib`, an app bundle), in no report's text.
- Phase 1 baselines: four stores pulled from the bucket, md5s equal the manifest (`coho` f49860b5, `peace` adb6539b,
  `bull_trout_grayling` 23594d79, `habitat_modelling` 5f0e1741); documents 53, 98, 208, 511; none holds any of the 20
  scans (the grayling scan included). Origin sets saved before the update in the session scratch directory. `0275`
  baseline 115 rows, 0 not done. Public sweep `tree` baseline: db 1, host 33, local_path 2 (the parked resume block in `progress.md`, removed by code-check round 1: 0 since), private_repo 12,
  project_repo 5. All 20 local PDFs matched the server's md5s.
- Phase 2: `ocrmypdf --deskew --language eng`, 20 outputs, every page count equals its source's. The 363-page
  damaged-xref file OCRed in 64 s to 56,167 words. Pages with under 8 words, all looked at (montages): blank
  backs, divider pages, maps, photo plates, forms; no sideways text page. Title pages read: each is the item's report.
  Words per scan are in the verdict rows' `why`.
- Phase 3: 27 rows appended (20 `replace`, 4 `patch` for the Peace reports, `relabel` + 2 `patch` for #318) and one `why`
  rewritten; `0275` dry run 27 not done, live 27 applied 0 failed, no-op dry run 142 rows 0 not done. Read back through
  the Web API: each new attachment's md5 equals the local file's, each old one trashed, citation keys unchanged, the four
  report items hold their new title, creators and date with the attachments' file names unchanged, `ZDMAEWK7` is a child
  of `RM99UAKK`, `TISWFWZ2` is deleted. The 20 new files are on disk. `2ZK7KDZI` also keeps its `.xls` attachment.
- Phase 4: `0280` over the committed tables on the new OCR file: status counts identical to 2026-12-06's (1,304 evidence
  rows: 783 text, 337 table, 117 OCR, 7 abstract, 60 none; 446 research quotes: 417 text, 29 OCR). Data rows 1201, 1268
  and 1269 still verify, on the same PDF pages (56, 53, 53). One research quote (line 141) failed: the fresh OCR reads
  "It" as "lt", so it was re-quoted in place from "..." onward (the passage and its values unchanged); its header's
  `Verified` date moved to 2026-12-14. No evidence value changed.
- Phase 5: each store pulled equal to the bucket manifest (md5s as in Phase 1) just before its update. `0150 ACTION=update`
  with each whole build list: `coho` 53 to 55, `bull_trout_grayling` 208 to 209, `peace` 98 to 115, `habitat_modelling`
  511 to 514; every update reported 0 replaced and 0 removed, and the origin sets diffed before and after
  (`scripts/logs/rag/20261215_0150_395_added_dropped.txt`) hold exactly the expected scans and no drop. All 20 new
  documents have chunks in every store that holds them (4 to 1,137 each; `..._new_document_chunks.csv`). Pushed one at a
  time from the pushed branch head; each manifest md5, document and chunk count equals the local file's. `ACTION=check`:
  `peace` 111 ok and 4 `changed`, the four patched Peace report items as expected; `coho` 42 ok and 13 changed,
  `bull_trout_grayling` 98 ok and 111, `habitat_modelling` 367 ok and 147: kept documents whose items were edited since
  their record was written (an update records no newer item version), none of them one of the 20 scans' items. Their
  check logs print the Zotero storage path from its `Zotero/` folder down, the home-directory prefix removed.
- Phase 6: `data/peace_members.csv` notes carry each replaced scan's new attachment beside its old name (17 rows; no
  members file holds a catalogue key); `scripts/README.md` and `NEWS.md` say the 20 scans are text in their stores; a grep of
  `scripts/README.md`, `CLAUDE.md`, `research/` and the repository's tracked text found no sentence the update makes false
  (the earlier NEWS entry that names the 17 scans as skipped is history). Public sweep `tree` after the change: db 1,
  host 33, local_path 2, private_repo 12, project_repo 5, the Phase 1 counts (local_path is 0 after round 1's removal of the resume block); `commits` no hits.
