# Review round 4 for #357 (2026-12-06)

## Checklist read

- code-check-python.md: in full (no Python changed; none of its rules applies).
- code-check.md: "One fact derived twice", "Verification that reads its own output", "A guard's scope, escape hatches, and remedies", "Serialization loses meaning silently" and "Written data outlives the fix", read from the index and the full-text headings.
- code-check-r.md, code-check-shell.md, code-check-spatial.md: index only; no R, shell or spatial code changed.
- CLAUDE.md "One discipline: everything here is public" and feature-workflow.md "Public-repo text describes the package, and points nowhere private", applied to every tracked text the branch adds (review files and the 17 logs included).
- index, diff and changed files read from file

## The enumerated set (a), 69 units

Built by construction from `git diff da530db1...HEAD` and from `git show` of the round 1 to 3 fix commits, not from the earlier review files: the 20 new verdict rows (`why` and `fields` cells), the 4 changed note cells of `data/sockeye_kokanee_members.csv`, findings.md (decision table 8, "Left separate" 1, "What each pair holds" 12, collections paragraph 1, scans table and its two sentences 8, "Phases 3 to 5, as run" 9), task_plan.md "Answered" bullets 2, the NEWS bullet 1 (nine claims), `scripts/README.md` 2 passages, the `CLAUDE.md` sentence 1. Every sentence the round 1 to 3 fixes changed is inside that set (the harvest-store bullet, the Ericksen row and verdict `why`, the Pearce row, the NEWS cut-back, the sheet-3 note). Every quantifier and number in them was checked, and each fact's copies were grepped (item key, citation key, md5, count) over the tracked tree.

## Measured against the artifacts (b), the claims that hold

Probes, all read-only: Web API GETs of every item, child (`includeTrashed`), collection, relation, date and abstract the rows and tables name; `rg -w` over every checkout under the repos folder (Rmd, qmd, bib separately) for the ten dropped keys and the kept ones; `gh api search/code` and `gh search issues` over the organisation; the 17 logs; `pdftotext`, `pdfinfo` and `md5` on the seven `ocr352` files; a read-only copy of the `fraser` store; `gh repo list` for visibility against all added text.

- Ten dropped into eight kept; five `merge-items` and five `patch` drops; every kept item holds the union of collections and the `dc:replaces` its row says; kept items are in every collection their dropped copy was in.
- Dropped keys cited in report text: the Gottesfeld 2008 key by two repositories (one citing it on 8 lines), `pearce2019FirstNations` by three (two checked out locally, one by code search), `moe2020StreamInventorya` by one; the other seven dropped keys by no text. Six issues exist, one per citing repository; knowledge#385 exists and names move 33. The `.bib` hits for `canada_etal2017...` and the others are bibliography entries, not text.
- Counts: 49 to 56 and 505 to 511, 8 added in each, the dropped attachments, three skipped scans, "changed" rows 2 and 138 (the log lists 139 lines with the word, one being its summary), both pushes "Manifest updated"; the 0270 dry run finds all 35 members; word counts 1,727 / 9,269 / 2,859 / 19,294 / 125 / 175 / 14,806, pages and md5s of the seven OCR files; the map sheets read their title blocks, Sheet 2 and Sheet 3 and the lake names.
- Item types, dates, md5s (9465ed5e, 01b2a69a, 64fd66a6, 4acf9edf, caac50a4, 58ac61fe), "no child" for 8B9ZE8HK, the Pearce pair, the three Ericksen items and the three dropped catalogue items; same URL and abstract for the stream-inventory trio; access dates 2020 and 2024 behind "2020 snapshot" and "2024 snapshot".
- `do_merge_items` refuses a kept item with no stored PDF, as the README says; the live run printed the trashed attachment keys the findings list.
- Public-repo discipline (c): no home path, host or machine name, credential path, port, URL or `name#N` of a private repository in the added text or the logs (the `/User...` text in the query logs' tibble cells is a truncated column, accepted earlier). The only private repository name in added text is a Zotero collection name (findings.md:31) that `scripts/README.md` already carried at the base commit. `vca_refs` in the push logs' store list has precedent in committed logs at the base.
- (d) The merge left the 20 verdict rows, the README and CLAUDE.md passages, and the members file intact; NEWS.md reads the development heading above 0.10.3; no conflict marker remains in any tracked file outside `planning/archive/`.

## Findings

1. **[fragile]** `planning/active/findings.md:129` (the harvest-stores bullet of "Phases 3 to 5, as run"): "The only dropped attachment `data/zotero_key_map.csv` names is A56NJA3Z's PDF (FK5CABQ2) ... No other attachment this move dropped or added is in the key map." The key map has seven `fraser` rows (origin_kind `harvest`, join `report_id`) whose item keys are the seven scan items S3U7AMJ9, RRFVNTDV, 66P9S2H6, BMQQE8EM, DN8J55CI, E26IZIB8 and KUZRJC4U, and one of the files is the very file name of a scan this move trashed: the key map's `BOWR__43999.pdf` for E26IZIB8 is the filename of the trashed attachment PQH43NNJ (Web API). A read-only copy of the `fraser` store holds all seven as documents with one chunk and no text, so the `fraser` store keeps the pre-OCR copies of the seven replaced scans until it is rebuilt. The bullet was written from a search for attachment keys only, and so records a smaller stale set than exists. Fix: say that `peace` holds A56NJA3Z's PDF and that `fraser` holds seven harvest documents joined to the seven scan items (empty text, the replaced scans' counterparts), both waiting for their rebuilds.
   - **Rule:** code-check.md "One fact derived twice"

2. **[bug]** `planning/active/findings.md:12` (Ericksen row): "takes the dropped items' three collections". The two dropped items hold two collections between them (WZJXVVJL INXRDEWG; XBVCXFAG ME6UMT46); the kept item already held the third (YA578PAX) and ends with three (the 0275 dry run: `['YA578PAX'] -> ['INXRDEWG', 'ME6UMT46', 'YA578PAX']`). The verdict row's wording ("takes their collections") is right; this table copy is not.
   - **Rule:** code-check.md "One fact derived twice"

3. **[bug]** `planning/active/findings.md:18` ("Left separate (#318)") and `planning/active/task_plan.md:23`: "#318 stays open for this remainder (its body edited, Phase 6)" and "its body is edited to the remainder". #318's body was last updated 2026-12-02 (before this work), still lists the six captures and the merge instruction for the Site Card Field Guide pair, and says nothing of the remainder; no phase checkbox in task_plan.md lists the edit. The record states as done something not done (the PR must also not carry `Closes #318`). Fix: edit the body now (the two merged captures, the three that stay and why) or write "to be edited".
   - **Rule:** code-check.md "One fact derived twice"

4. **[fragile]** `data/zotero_attachment_verdicts.csv:64` and `:67` (XBVCXFAG and PBJ87XTR rows): "replaced by BCBNSQ7B (the row above)" and "replaced by JXYDYBQF (the row above)". The row above each is the other dropped item's row (WZJXVVJL, 9ST67T5H), not the kept item's; only B4XUZZ6P's and WZJXVVJL's wording is literally true. `why` is a record read alone, row by row.
   - **Rule:** code-check.md "Serialization loses meaning silently"

5. **[fragile]** `data/zotero_attachment_verdicts.csv:60` (42PRL6XM `why`) and `planning/active/findings.md:11`: "the one the recent Peace reports cite ... the older proposals and reports citing the dropped key". The kept key is cited by the Peace 2022, 2023, 2024 and 2025 reports; the dropped key by a Peace 2023 proposal (written for the 2023 season, after the 2022 report), a 2021 progress update and a 2021 report. "Older" does not hold for the 2023 proposal against the 2022 report that cites the kept key. Fix: name the citing documents by kind and year as the table above does ("a 2023 proposal, a 2021 progress update and a 2021 report"), or drop "older".
   - **Rule:** code-check.md "One fact derived twice"

6. **[fragile]** `NEWS.md:3`: "the seven scanned kokanee and sockeye reports are replaced by their OCR (125 to 19,294 words each)". Two of the seven are single-sheet map sheets of 125 and 175 words, which `scripts/README.md` (changed in the same branch) calls "five reports and two Fraser sockeye rearing-lake map sheets". The word range is right; "reports" is the issue title's word, not the measured set's.
   - **Rule:** code-check.md "One fact derived twice"

## Not findings (checked and left)

- Items trashed by `merge-items` keep their children at `deleted = 0` (accepted); the owner's choices of the kept key are chat decisions not checkable here; "20 rows done" in findings.md for a live log whose summary line prints the pre-run "20 not done" is the same count read after the run.
- The first no-op dry run (two rows not done, then a clean one) has no log of its own; only the clean one is kept, as the findings say.
- `planning/active/progress.md` holds only the park entry and no per-phase entries; findings.md carries the phases' record, so the reboot questions are answerable from the files.
