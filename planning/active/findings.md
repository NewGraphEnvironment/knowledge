# Findings — Backlog move 33: kokanee and sockeye items, duplicates merged and scans OCRed (#357)

## Decision table (Phase 1, read 2026-12-06 through the Web API and a guarded copy of the local database)

Keys cited elsewhere were searched by `git grep -I` in this repository (outside `planning/archive/`, `scripts/logs/`, `planning/active/`), in every local checkout under the repos folder, and by GitHub code search over the organisation (default branches). A dropped key a committed `.bib` or document still cites keeps building from that committed `.bib`; it fails only when the citing repo next rebuilds its bibliography from Zotero (`update_bib`), so each such repo is told (issues filed after the merge, Phase 6).

| work | kept (key) | dropped (key) | route | why |
|---|---|---|---|---|
| COSEWIC 2017 Fraser sockeye | BSV85PJ2 (`cosewic2017COSEWICassessment`) | 6GXE6L6W (`canada_etal2017COSEWICassessment`) | `merge-items` | same PDF (md5 9465ed5e...); the kept key is cited by the Fraser 2023 and 2025 reports and the reporting template; the dropped key only by `data/sockeye_kokanee_members.csv` row 3, changed to the kept key. The kept item joins `species/sockeye_kokanee` (RFMHD7P5) |
| Coxson et al. 2020, Williston | JSDILMU2 (`coxson_etal2020Ecosystemimpact`) | A56NJA3Z (`darwyns_coxson...`) | `merge-items` | same PDF (md5 01b2a69a...); the dropped key is cited nowhere; its collection is the PINE harvest's |
| First Nations information gathering 2019 | 42PRL6XM (`pearce_etal2019FirstNations`) | B4XUZZ6P (`pearce2019FirstNations`) | `patch` | no PDF on either, so `merge-items` refuses; both keys cited by other repos (the Peace 2022 to 2025 reports cite the kept key; a 2021 progress update, the 2021 Parsnip report and a 2023 proposal the dropped one), the owner chose the option "merge, keep the newer key" (2026-12-06), which named `pearce_etal2019FirstNations` as the key kept |
| Ericksen et al. 2009 Kootenai kokanee | BCBNSQ7B (`ericksen_etal2009Statuskokaneeb`) | WZJXVVJL (`...StatusKokaneea`), XBVCXFAG (`...StatusKokanee`) | `patch` | no PDF on any; the kept key is the one a nutrient-loading report cites in its text; the kept item's lower-case title is set back to the title the other two carry; takes the dropped items' two collections (INXRDEWG, ME6UMT46) beside the one it held (YA578PAX); XBVCXFAG's one-sentence abstract (a restatement of the title) is not carried to the kept item |
| Gottesfeld and Rabnett, Skeena fish populations | ZVQW88AW (`gottesfeld_rabnett2007SkeenaFish`) | MK6VKBZX (`gottesfeld_rabnett2008SkeenaFish`) | `merge-items` | same PDF (md5 64fd66a6...); both keys cited elsewhere; the owner chose the option "merge, keep the newer key" (2026-12-06), which named `gottesfeld_rabnett2007SkeenaFish` as the key kept: the one this repository's evidence rows and most reports cite (by item date the dropped 2008 item is the later one); two reports (one of them the wedzin chinook report, which cites it in 8 lines of its text) cite the dropped key |
| Schell 2003, Morice TSA overview | G47BESSB (`schell2003BriefOverview`) | 8B9ZE8HK (`schell2003BriefOverviewa`) | `merge-items` | the kept item holds the PDF and is the key every report cites; the dropped one holds no file and is cited nowhere |
| Site Card Field Guide (#318) | AXSUBBYH (`ministryofenvironment2008Reconnaissance1`) | XRGIV3UI (`...Reconnaissance1a`) | `merge-items` | same PDF (md5 4acf9edf...); the dropped key is cited nowhere |
| Stream Inventory Sample Sites (#318) | JXYDYBQF (`moe2020StreamInventory`, holds the 2020 snapshot) | 9ST67T5H (`moe2020StreamInventorya`), PBJ87XTR (`moe2019StreamInventory`) | `patch` | same URL and abstract, no child, note or tag on either dropped item; no PDF on the kept, so `merge-items` refuses |

**Left separate (#318):** RM99UAKK (`moe2024StreamInventory`, no snapshot, cited in text by the Skeena 2023 report) and TISWFWZ2 (`moe2024StreamInventorya`, holds a 2024 snapshot, md5 58ac61fe...) beside JXYDYBQF (2020 snapshot, md5 caac50a4...): the two snapshots are different captures and the cited key is not the one holding a snapshot, so a merge would trash a capture or a cited key. The issue's "two titled ... Data Catalogue" are one item (TISWFWZ2) and its snapshot attachment (ZDMAEWK7): five catalogue items, not six. #318 stays open for this remainder (its body edited, Phase 6).

## What each pair holds (Web API, 2026-12-06)

| item | type | collections | children (live) |
|---|---|---|---|
| 6GXE6L6W | book | RFMHD7P5 | CZJQVBTD pdf 9465ed5e |
| BSV85PJ2 | report | 977GE58E (Nechako, harvest) | 9Z6EGR6J pdf 9465ed5e |
| JSDILMU2 | journalArticle | 7UFY2AG3, RFMHD7P5 | RBDH3LCK pdf 01b2a69a |
| A56NJA3Z | report | B5XW948R (pine, harvest) | FK5CABQ2 pdf 01b2a69a |
| 42PRL6XM, B4XUZZ6P | report | JPYFPKLT (Fish Passage/references) | none |
| WZJXVVJL, XBVCXFAG, BCBNSQ7B | report | INXRDEWG (kootenay_lake/nutrient_restoration_program), ME6UMT46 (arrow_lake/...), YA578PAX (kootenays/kootenay_lake) | none |
| ZVQW88AW | document | D44TM44X, FWTJDD8Z (flow), RFMHD7P5, U9ZCZ6RN (habitat_modelling) | IQ89I7BK pdf 64fd66a6 |
| MK6VKBZX | report | DQP29KU7 (wedzin_kwa_chinook, in `habitat_modelling`'s list) | 75GQ6DVS pdf 64fd66a6 |
| G47BESSB | report | DQP29KU7 | 6ZUC5LL6 pdf d180a33d |
| 8B9ZE8HK | document | YCF9ICYP (bulkley) | none |
| AXSUBBYH | journalArticle | TP39CLFG (methods) | MPCCFG2S pdf 4acf9edf |
| XRGIV3UI | journalArticle | none | Y7X65TSR pdf 4acf9edf (its note is the PDF's contents list) |

The dropped copies' collections that sit in a cred-built store's list: MK6VKBZX's DQP29KU7 (`habitat_modelling`) and 6GXE6L6W's RFMHD7P5 (`sockeye_kokanee` and `habitat_modelling`), whose documents change by one attachment for COSEWIC (CZJQVBTD out, 9Z6EGR6J in) and by the dropped Gottesfeld PDF (75GQ6DVS out). So `sockeye_kokanee` and `habitat_modelling` are the stores to update; the Nechako, pine, Kootenay and bulkley collections are in no cred-built list, and the harvest stores (`fraser`, `peace`, `pine`) are not updated by `0150` (a dropped copy there waits for their next `0152` build).

**What `merge-items` and the `patch` route do not carry.** They carry collections and `dc:replaces`, no other field, so a field the dropped item holds and the kept one lacks stays on the trashed item (recoverable from the Zotero trash). Measured on the ten dropped items (2026-12-06): 6GXE6L6W holds an ISBN, an OCLC number, a place and a URL that BSV85PJ2 lacks; 8B9ZE8HK and MK6VKBZX each hold a source URL the kept item lacks (the kept items hold another); A56NJA3Z holds `extra` text (an EcoCat report number and extent) and two tags (EcoCat harvest, PINE); B4XUZZ6P holds a different title and one author; XBVCXFAG holds a one-sentence abstract. None is cited anywhere by the kept key's users, and no tracked file reads these fields.

## The seven scans (Phase 2)

Each item's one live PDF, downloaded and checked against the server's md5, then `ocrmypdf --deskew --language eng` into `data/rag/pdf/ocr352/<item>_ocr.pdf` (ignored). Words by `pdftotext`.

| item | attachment replaced | pages | words after OCR | first page |
|---|---|---|---|---|
| S3U7AMJ9 | 32SIU2QP | 7 | 1,727 | handwritten heading noisy; typed body readable (Horsefly River spawning channel text) |
| RRFVNTDV | 3SDA29ZB | 31 | 9,269 | "Endako River Flow Augmentation", contents list |
| 66P9S2H6 | B2CEUVQF | 12 | 2,859 | "Kokanee Fry Migration in the Endako River" |
| BMQQE8EM | G4GEK3ZT | 86 | 19,294 | BC Ministry disclaimer page, then the report; the item's other three children are a Word file, a zip and an OLE file typed `application/octet-stream`, which no store reads, so they stay |
| DN8J55CI | RTD3VFSZ | 4 | 125 | title block "SALMONID ENHANCEMENT PROGRAM, SOCKEYE REARING LAKES, FRASER RIVER WATERSHED, Sheet 2, FRANCOIS, FRASER & NADINA" and the lake names |
| E26IZIB8 | PQH43NNJ | 1 | 175 | title block "INTERNATIONAL PACIFIC SALMON FISHERIES COMMISSION, SOCKEYE REARING LAKES, FRASER RIVER WATERSHED, Sheet 3" and the lake names (Quesnel, Bowron, McKinley, Horsefly) |
| KUZRJC4U | HME6NJ2Z | 55 | 14,806 | "INTERNATIONAL PACIFIC SALMON FISHERIES COMMISSION, PROPOSED ARTIFICIAL SPAWNING CHANNEL" |

Both maps read a title block and the lake names a search can use, so each is replaced by its OCR (the maps rule). Their sheet numbers in Zotero's titles are 2 and 3 (the issue's table said sheets 1 and 2).

No row of `data/literature_evidence.csv` or `data/ip_model_registry.csv` quotes any of the seven, so no `0280` run follows.

## Issue context

<issue body as of 2026-12-05>

**If we do it:** each kokanee and sockeye work the group library holds more than once, and the Site Card Field Guide, is one item with one citation key, and seven scanned kokanee and sockeye reports join the `sockeye_kokanee` and `habitat_modelling` stores as text. **If we never do:** two keys stay in circulation for one work, a store built from both collections indexes the same PDF twice, and every build skips the seven scans as no text.

Backlog move 33 in `planning/backlog.md`, batch 47: kokanee and sockeye items, duplicates merged, scans OCRed (#353, #352, #318). It waits on move 23 (#307), merged. One phase per batch, one PR.

**Why here:** one sitting with Zotero and the Web API key, a person present; one sync; one `0150 ACTION=update` with the whole build list of each store whose list held a dropped copy or a scan (`sockeye_kokanee` and `habitat_modelling` at least), each pushed and its push read before any verified connect. #353 and #352 were split from #304 in move 23. #318 was a single that rides any Zotero sitting. Move 28 (#313) is also a Zotero sitting with a person present, and waits on this move.

**Gate:** which item each merge keeps (the keyed one with a PDF, and the one a committed document cites); whether the two Fraser sockeye maps are worth a document each; for #318, which of the six repeated catalogue captures is kept.

### #353: works held more than once (found in #304's inventory, 2026-12-04)

| work | items | note |
|---|---|---|
| COSEWIC 2017, Fraser sockeye assessment | 6GXE6L6W (in species/sockeye_kokanee), BSV85PJ2 | |
| Coxson et al. 2020, Williston kokanee nutrients | JSDILMU2 (member), A56NJA3Z | |
| First Nations information gathering, 2019 | 42PRL6XM, B4XUZZ6P (no PDF) | |
| Ericksen et al. 2009, Kootenai River kokanee status | WZJXVVJL, XBVCXFAG, BCBNSQ7B | none holds a PDF |
| Gottesfeld & Rabnett, Skeena fish populations and their habitat | ZVQW88AW (member), MK6VKBZX | byte-identical PDFs (md5 64fd66a6...) |
| Schell 2003, Morice TSA overview | G47BESSB, 8B9ZE8HK (no PDF) | |

Plan in the issue: choose the kept item (the keyed one with a PDF, and the one a committed document cites: grep the repositories for both keys first); merge through the Web API as CLAUDE.md describes; `0150 ACTION=update` on each store whose build list held the dropped copy, then push.

### #352: seven scans every store skips as no text

| item | citation key |
|---|---|
| S3U7AMJ9 | anonymous1970ExcerptSockeye (Francois Lake and Nadina sockeye production) |
| RRFVNTDV | aquaticeresourcesltd_2001FlowAugmentation (Endako River flow augmentation) |
| 66P9S2H6 | aquaticresourcesltd_2002KokaneeFry (Endako River kokanee fry migration) |
| BMQQE8EM | t_c_white1998KokaneeSpawning (Cluculz Lake kokanee spawning) |
| DN8J55CI | departmentoffisheriesandoceans;lwj1977MapSockeye (Fraser sockeye rearing lakes, sheet 1) |
| E26IZIB8 | internationalpasificsalmonfisheriescommission1977MapSockeye (sheet 2) |
| KUZRJC4U | internationalpacificsalmonfisheriescommission1970ProposedArtificial (Nadina spawning channel) |

Plan in the issue: OCR each as #217 did (`ocrmypdf --deskew`), check its title page, record its word count; a `replace` row each in `data/zotero_attachment_verdicts.csv`, then `0275` (dry run, live, a no-op dry run); sync Zotero, then `0150 ACTION=update` on `sockeye_kokanee` (`RFMHD7P5`) and `habitat_modelling`, then push each.

### #318: duplicate Site Card Field Guide items

| item | citation key | PDF attachment |
|---|---|---|
| `AXSUBBYH` | `ministryofenvironment2008Reconnaissance1` | `MPCCFG2S` |
| `XRGIV3UI` | `ministryofenvironment2008Reconnaissance1a` | `Y7X65TSR` |

Same file (md5 `4acf9edf47d5dfdeea1d6ef85ba88460`). Keep `AXSUBBYH` (#317's research write-up cites its key); the kept item takes the duplicate's collections and `relations: {"dc:replaces": [...]}`, then the duplicate goes to the trash. Before trashing, check no tracked file cites the `…1a` key (`git grep Reconnaissance1a`). The same search found four items titled "Stream Inventory Sample Sites" (`9ST67T5H`, `JXYDYBQF`, `PBJ87XTR`, `RM99UAKK`) and two titled "Stream Inventory Sample Sites - Datasets - Data Catalogue" (`TISWFWZ2`, `ZDMAEWK7`), which look like repeated captures of the catalogue record: read what each holds before merging any.

## What exploration found (2026-12-05, from the tree at origin/main 366c9b8d)

- **`0275` `merge-items` refuses a pair where the kept item holds no stored PDF** (`do_merge_items`: "holds no stored PDF: trashing ... could leave the work with none"). Ericksen et al. 2009 has no PDF on any of its three items, and `42PRL6XM`/`B4XUZZ6P` and `G47BESSB`/`8B9ZE8HK` each have a copy with none; the guard is right where a PDF could be lost. Plan review (2026-12-05) found only Ericksen needs another route, and the plan merges it by `patch` rows rather than changing `0275`; the others have a kept item holding a PDF and pass the guard as it stands.
- **Member files naming a duplicate**: `data/sockeye_kokanee_members.csv` row 13 (`coxson_etal2020Ecosystemimpact`, "A56NJA3Z is its duplicate") and row 34 (`gottesfeld_rabnett2007SkeenaFish`, "MK6VKBZX holds the same bytes"); `data/habitat_modelling_members.csv` row 53 and `data/flow_members.csv` row 11 name `gottesfeld_rabnett2007SkeenaFish` (ZVQW88AW). `data/sockeye_kokanee_members.csv` row 3 names `canada_etal2017COSEWICassessment` (6GXE6L6W).
- **Gottesfeld and Rabnett is already indexed twice in `habitat_modelling`**, and Schell's G47BESSB sits there too (`scripts/logs/rag/20261204_query_kokanee_existing_stores.log`, which queried only five stores: fraser, peace, habitat_modelling, bull_trout and sturgeon). Which other stores hold a dropped copy is read from each item's collections against the build lists in `scripts/README.md`, not by pulling every store.
- **None of the seven scans appears outside `data/sockeye_kokanee_members.csv`** in tracked files (outside `planning/archive/` and `scripts/logs/`), so no evidence row quotes one and no `0280` run follows their replacement.
- `ocrmypdf` and `qpdf` are on this machine's PATH. #217's OCR files sit under `data/rag/pdf/ocr217/` (ignored); a new `ocrmypdf` run writes other bytes, which `0275` refuses as an md5 mismatch, so a `replace` row's file is kept only until its live run (its `why` says so).
- Move 28 (#313) waits on this move; the backlog file's row for move 33 reads `open`, waiting on move 23 (done).

- **Plan review's other findings, folded into the plan** (review-plan.md): the seven scan keys are items, not attachments (a `replace` row needs the child's key, which `own()` checks); `merge-items` trashes the item only, so its children's trash state is read through the Web API; Zotero's `0150 ACTION=update` needs the store local and the embedder answering; `NEWS.md` has no development heading yet; the cited Gottesfeld key is the kept one, so `data/flow_members.csv` and `data/habitat_modelling_members.csv` need no key change.

## Errors Encountered

| Error | Resolution |
|-------|------------|

## Phases 3 to 5, as run (2026-12-06)

- `0275` live: 20 rows done, 0 failed; attachments added `TPUSDF4A PK33GB55 76VMN5XV PBZ7QAJ2 I8WIVQZZ 37FTNK9B WBT8FCTZ` (the seven OCR files), trashed the ten dropped items and the seven scans. The no-op dry run first read two rows not done: Zotero returns a single `dc:replaces` as a string and reorders a list of two, so the `patch` rows for 42PRL6XM and BCBNSQ7B hold the server's form; then 73 rows, 0 not done. (`merge-items` trashes the item, not its children: a child of a trashed item reads `deleted = 0` through the Web API and is hidden by its parent.)
- Zotero's local database showed the ten items in `deletedItems` and the seven files under `~/Zotero/storage` before any store read it.
- `0270 --collection sockeye_kokanee --parent 9U54XAND --dry-run`: 35 members all found, nothing to create; no live run owed. `flow` and `habitat_modelling` member files name the kept Gottesfeld key, so no run.
- `sockeye_kokanee`: 49 documents before, 56 after (8 added: the seven OCR files and BSV85PJ2's PDF; 1 dropped: 6GXE6L6W's). `habitat_modelling`: 505 before, 511 after (8 added; 2 dropped: 6GXE6L6W's and MK6VKBZX's). Each pushed, its push read (`Manifest updated`). `ACTION=check`: every row `ok` or `changed` (an item version moved since the store recorded it; `habitat_modelling` has 138 such rows, 135 from library edits before this move and 3 from kept items this move patched (G47BESSB, ZVQW88AW, JSDILMU2), `sockeye_kokanee` the two kept items this move patched), none missing or trashed.
- Retrieval from the OCR text (`sockeye_kokanee`, top 5 to 8 chunks): "Endako River kokanee fry migration counts" returns only 66P9S2H6 (an OCR'd scan); "Nadina River spawning channel sockeye" returns KUZRJC4U and S3U7AMJ9 (OCR'd scans) beside BSV85PJ2 and others; "kokanee spawning in the Nechako lakes" returns BMQQE8EM (the OCR'd Cluculz report) beside Endako and Fraser-lake reports that were already in the store. The query logs carry the results, not the query text; the queries are these three.
- `habitat_modelling`'s update also skipped three other scans (`departmentoffisheriesandoceans1996Fraserriver`, `donas_newman2007BulkleyRiver`, `stanislawski1997FallWinter`): filed as knowledge#385, naming move 33.
- The harvest stores (`fraser`, `peace`, `pine`) are not updated by `0150`, and `data/zotero_key_map.csv` names two sets of them: A56NJA3Z's PDF (FK5CABQ2) in `peace` (the PINE extent is filed under Peace), which stays under a trashed item until `peace` is next rebuilt (#376); and the seven scan items' harvest PDFs in `fraser` (`FRAN__*`, `NECR__11556`, `BOWR__43999`), which hold the pre-OCR scans as documents with no text until `fraser` is next rebuilt. No attachment this move added is in the key map.
- Issues filed, one in each repository whose `.Rmd` files cite a dropped key (six: two for the Gottesfeld 2008 key, three for the `pearce2019FirstNations` key, one for `moe2020StreamInventorya`, which a 2023 report cites in its methods text; their `.bib` keeps building and an `update_bib` rebuild stops on the missing key). Repositories holding a dropped key only as a stale `.bib` entry were not filed.
