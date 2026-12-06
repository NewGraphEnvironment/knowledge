# Findings — Backlog move 33: kokanee and sockeye items, duplicates merged and scans OCRed (#357)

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
