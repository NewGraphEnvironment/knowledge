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
  `~/Projects/repo`; Phase 2 confirms by whole key and across the organisation.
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
- The account check: a plain sha256 of the account id (a short integer) is reversed by trying every value, so the
  script holds PBKDF2-SHA256 of it, 600,000 rounds (0.16 s on m4), salt `knowledge#313 personal library`.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| A grep over every file of every checkout ran past 300 s and wrote nothing | Grep the tracked `.bib` files of each checkout (`git ls-files '*.bib'`), under a minute |
