# Findings — Backlog move 28: personal Zotero library triaged (#313)

## Issue context

**If we do it:** the personal library's items are triaged against the central library and its merges carried, so no group key answers from the personal library. **If we never do:** about 280 personal items stay untriaged and 11 several-PDF items unsettled.

Backlog move 28 in `planning/backlog.md` (batch 40). Run `/planning-init <this issue>`.

It waits on the moves its row in `planning/backlog.md` lists. The 2026-12-06 pass (#392) added move 39 (#395), which also writes `data/zotero_attachment_verdicts.csv`, and move 40 (#380), which fixes `scripts/0153-reports-to-zotero.py` first. The 2026-12-07 pass (#404) added move 42 (#399), which fixes `0153`'s `DOC_RE` first, for the same file. The 2026-12-12 pass (#408) added move 45 (#407), which attaches the data files already-filed reports lack and also edits `0153`. The 2026-12-15 second pass (#441) added move 53 (#452), which also writes `data/zotero_attachment_verdicts.csv` (its `0275` replace rows for `fraser`'s OCRed scans).

When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue naming move 28, for the next `/backlog-sweep` to place in another move.

## 40. Personal Zotero library triaged

**Why here:** one sitting with Zotero and the Web API key, Al present (split from move 21).

**Touches:** `data-raw/zotero_library_triage.py`, `data/zotero_library_triage.csv`, `scripts/0276-zotero-libraries-merge.py`, `data/zotero_library_merges.csv`, `data/zotero_attachment_verdicts.csv`, `research/zotero_libraries.md`, `CLAUDE.md`, `scripts/README.md`, `scripts/0153-reports-to-zotero.py`, `scripts/0275-zotero-attachments-tidy.py` (`CLAUDE.md` and `scripts/README.md` name the five satellite libraries and #295, and `0153` and `0275` address only group items). Through these files this move waits on the moves its row's `waits on` cell names in `planning/backlog.md`.

**Gate:** whether a personal item that is only reading is discarded or kept where it is.

| issue | title |
|---|---|
| #295 | Triage the personal Zotero library against the central library |








## Probe of the local database, m4, 2026-12-19

Read through `0270`'s guarded copy with the triage script's own `items()`, `index()`, `match()` and `central_file()`.

- The personal library (libraryID 1, `user`) holds 868 live top-level items: 280 journal articles, 228 standalone
  attachments, 128 reports, 92 documents, 91 web pages, 33 books and 16 others; 143 collections.
- Matched against group 4733734: 293 by bytes, 56 by DOI, 223 by title, 2 by title prefix, 294 none (#295's count on
  2026-11-21 was about 280).
- `central_file` over all 868: 289 + 89 + 3 `same`; 4 `part` (bytes), 10 + 1 + 1 `other`, 123 + 1 `none` (none of
  them matched but 1), 169 + 124 + 51 + 1 blank (no stored file). Of the 294 unmatched, 125 hold a stored file.
- **Corrected by the plan review:** the linked files below were read by their raw paths. Rebased onto the base
  attachment path (`~/zotero/storage` in Zotero's prefs) by `0270`'s `local_pdf()` rule, 170 of the 177 resolve on m4;
  7 resolve nowhere. The two bullets after this one count what the raw read saw.
- Attachments: 207 stored PDFs and 72 other stored files (`linkMode` 0), 203 and 58 imported from URLs (1), **177
  linked PDFs (2)** and 20 linked URLs (3). No linked file resolves on m4: 158 paths are absolute Windows paths under
  `D:\New_Graph\References\zotero\<account>\storage\`, 18 are relative to an unset base directory and 1 names a
  storage folder on a Mac. Spotlight finds no copy of that folder on m4.
- Of the 11 several-PDF items #295 lists (from #126), 7 still hold several stored PDFs; 4 read 0 stored PDFs now
  (their PDFs are linked files). Against the central library: 3 `part`, 2 `same`, 1 unmatched (2 PDFs, none held), and
  the 4 with no stored PDF matched by title or DOI.
- `fish_passage` (`YK5IUK37`, 33 items): 12 by DOI, 11 by title, 5 by bytes, 1 by title with another file, 4 unmatched
  (3 with a file the central library lacks).
- Citation keys: 588 distinct keys (640 items: 52 keys are each held by two personal items), 216 of them keys the
  group library does not hold; 190 distinct keys (240 items) among the 294 unmatched. 81 of those 190 appear (substring match) in a tracked `.bib` of a local checkout under
  the workstation's checkouts directory; Phase 2 confirms by whole key and across the organisation.
- The Web API key reads and writes the personal library as well as the groups (`/keys/current`).

## Phase 1: the triage script reads the personal library, m4, 2026-12-21

`data-raw/zotero_library_triage.py` now reads the user library as `user`, its linked files hashed through `0270`'s
`attachment_file()` (factored out of `local_pdf()`, unchanged in behaviour). The 168 group rows come out byte for byte
as before (`cmp` of the file's first 169 lines with the copy taken before the run), `--check` reads current, a second
run writes nothing. Run time 1.7 s (hashing the linked files).

- No group library holds a linked file (`linkMode` 2), so hashing them cannot move a group row. No personal linked
  file carries a `storageHash`; every personal stored file but 2 does.
- 868 personal rows: 385 by bytes, 18 by DOI, 172 by title, 2 by title prefix, 291 none. Against the probe of
  2026-12-19 (before linked files were hashed: 293, 56, 223, 2, 294): 92 more by bytes.
- `central_file` over the 868: `same` 471 (380 bytes, 87 title, 3 DOI, 1 unmatched), `part` 6, `other` 28, `none` 181
  (150 of them unmatched), blank 182 (140 unmatched). 151 unmatched rows hold a file.
- 65 `present` rows are not held: 31 `none`, 28 `other`, 6 `part` (Phase 2 reads each).
- 7 linked files resolve nowhere on m4 (the plan review's count).
- The account check: a first version held a slow hash (PBKDF2) of the signed-in account id; code-check round 1 showed a
  sequential id is recovered from it by trying every value in about a day, so it was dropped before any push and
  taken out of the branch's history. The script now holds the personal library to the item keys the file records
  (refused when fewer than half are live), which needs no secret: item keys are random.

## Phase 2: verdicts for the personal rows, m4, 2026-12-21

All 868 personal rows are decided: 579 `present`, 273 `keep`, 16 `merge`. Item keys only below; the titles were read
in the terminal and in scratch files outside the tree.

- **Linked files, second pass.** Six of the seven linked files the plan review found nowhere are on m4: Windows drops
  a trailing dot from a folder name (`...Ltd.\` is `...Ltd/` on disk), and one path had lost its leading `/`.
  `0270`'s `attachment_file()` now reads both; one linked file is found nowhere (`DBFD76TB`, not on disk; its item
  `AWQ4PUVF` is `present`). Four rows gained a file their central copy lacks (`AG2R28Q3`, `IN2FJ37R`, `TGCQZ2DB`,
  `WAW96M6M`), each an upload; one other moved from a title match to a byte match. The group rows are unchanged.
- **The cited set is 14 keys, not 81.** Every local checkout's tracked `.bib`, `.Rmd`, `.qmd` and `.md` files were
  searched by whole key (`git grep -w -F`), and the 39 organisation repositories with no local checkout were cloned
  shallow, documents only (one is empty), and searched the same way. A key counts as cited where a repository holds it
  in a `.bib` other than knitr's `packages.bib` and cites it in a document; mentions in knowledge's own planning text
  and in two private coordination repositories are not citations. Software keys are apart: `R-*` and the second keys
  knitr's `write_bib()` writes from a package's `citation()` (`knitr2014`, `sf2018`, ...), which a document cites
  through `packages.bib`, never Zotero. The probe's 81 were substring matches in any `.bib`.
  - 8 cited keys sit on unmatched items: 7 carried (`merge`), and 1 found held under a longer title (`Z8RFIESS`).
  - 7 sit on items the central library holds under another key: decision 3's list (Phase 3), 6 of them matched by the
    script and 1 found by hand (`Z8RFIESS`).
- **Duplicate pairs.** All 50 unmatched pairs are software citations (R packages' `citation()` entries imported twice):
  both items of each are `keep`. The 2 matched pairs each name one central copy.
- **Found under another title (by hand).** A second pass matched central titles inside the unmatched items' file text
  (the first three pages), and a fuzzy pass compared titles (`difflib` ratio at least 0.85; it found only other
  versions of project working files). `KHRI3JZZ`, `Z8RFIESS` (same text, other bytes), `2JM7758W` (the same web
  snapshot byte for byte; bytes are matched for PDFs only) and `NK7UC87J` (the central title is misspelt) are
  `present`. `8D6IEC4I` and `RZ4AH385` hold the report the central record `AQQGPKSX` should hold (it holds another
  document of the same project, and is in the `peace` store's collection): both `keep`, filed as #477. `ABXSG95R`
  matched volume II of a two-volume guide whose volume I it is: reading.
- **The 65 matched rows not held**, read file against file (pages, words, the share of 5-word runs each way; an OCR of
  one page against the central text for a scan with no text; embedded images for scans and map sheets):
  - 31 `none`: the central copy holds no file: an `upload` row each (`SSYALXLN` is the same paper as `MTIW3SK4`, so it
    is a same-document row and only `MTIW3SK4` uploads).
  - 34 rows the same document: identical text in other bytes (9), the central file holding all of this one's text and
    more (4), the same typeset paper (2), a scan with no text whose OCR of a page matches the central text on that page
    (4: 0.95, 0.82, 0.75, 0.71 of 4-word runs), another snapshot of one web page (4), the journal's web page of a
    paper the central copy holds as PDF (1), an earlier revision of the central copy's office file (2), a part row whose
    extra file is another version (2), and three of #126's items whose central record is the merged PDF (`LGTNLGTI`
    re-pointed to `TPHPJQN7`, `DF6VJK54` to `I2VNABDE`, `KLK78XXT` to `QSU68BDU`; every page image byte for byte).
  - `U7CY93QK`: its file is another work filed under the paper the central copy holds: `keep`.
  - `FUB8I6M3`: the central copy holds only its web snapshot: an `upload` (its PDF).
  - No personal file was a better copy than the central one, so no `0275` replace row.
- **#295's 11 several-PDF items**, against the central record: 7 `present` whose files the central copy holds, by
  bytes (4) or in #126's merged PDF (3); 2 same document with another version; 1 carried as its main report only
  (`G23PWR7Z`; its appendix table and the table filed as `PTKR4B85` stay); 1 `present` whose two linked files resolve
  only on the new rule and whose report is uploaded (`TGCQZ2DB`; the map sheet stays).
- **Decision 2's carried set (16):** 7 cited, 3 from the personal fish passage collection and 6 reports on BC
  freshwater fish and their habitat; the 3 standalone attachments among them get a record read from the file
  (`fields`). Collections are in Phase 3.
- **Decision 4 counts 5 items, not 3.** Hashing the linked files matched two more items of the personal fish passage
  collection to central copies outside the central Fish Passage tree. The answer (file them under
  `Fisheries/Fish Passage/references` too; nothing removed, no store reads that collection) holds for all five.
- **No store changes.** No carried copy, upload or filing lands in a collection a store reads (checked against every
  `COLLECTIONS=` list in `scripts/README.md`); the one reader of the wrong central file is #477's.
- **Keep reasons.** 123 software citations; 146 reading (decision 1), which covers personal and project working files
  as well; 4 specific (`U7CY93QK`, `PTKR4B85`, and #477's two).

## Phase 3: the merges carried, m4, 2026-12-21

- `0276 --dry-run --only <the 56 personal rows>`: every row named, none failed. Live, first one row of each kind never
  run before (a standalone file with a record made from it, a web page copy, a linked-file upload, a `file` row), read
  back through the Web API (record, children, note, collections), then all 56: 35 uploads, 16 copies, 5 filings,
  none failed, 6.4 min (06:11 to 06:17 UTC). The logs are `scripts/logs/zotero/20261221_0276_personal_live*.txt`
  (ids only). No book section, video or program was among the carried items.
- The sync brought every new item and file to m4 within about 5 minutes of the run's end (checked against the local
  database, every central item the log names holding a downloaded stored file).
- The rerun: every personal row held, none to merge, the 16 copies now matched by bytes; the group rows unchanged byte
  for byte; `--check` current; a second run writes nothing.
- Decision 3: the 7 carried cited items came out with the personal library's own key (Better BibTeX derives it from
  the same fields), so their citing reports need nothing. The 7 cited keys on works the central library already held
  change at their reports' next bibliography rebuild; two of them change year too (the central record is a later
  snapshot of a web catalogue). The list of reports and keys is kept privately (report names can name a client);
  `xciter` was not needed, since the comparison reads the local database and the citing repositories directly.
- No store update: no collection a store reads changed.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| A grep over every file of every checkout ran past 300 s and wrote nothing | Grep the tracked `.bib` files of each checkout (`git ls-files '*.bib'`), under a minute |
| `pdfimages -all` on a 137 MB one-page map sheet ran past the 120 s tool limit | Let it finish in the background (about 4 min); the images were removed after |
