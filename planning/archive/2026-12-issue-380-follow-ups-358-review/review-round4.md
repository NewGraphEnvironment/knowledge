# Review round 4 (#380)

## Checklist read

- Index (scratchpad `ck/index`), the diff (`git diff 770dfe41...HEAD -- scripts CLAUDE.md data-raw`, and the whole-branch diff file) and the changed files read from file: the whole of scripts/0153-reports-to-zotero.py, data-raw/zotero_upload_check.py, scripts/0156-rag-dedup.R, the 0153 and 0156 sections and step list of scripts/README.md, CLAUDE.md's "An EcoCat report is several documents", plus scripts/0270-habitat-collection-build.py (`pdf_children`, `has_pdf`) and data-raw/store_key_map.R (the `parents` query).
- code-check-python.md: read in full. code-check.md: read as printed the Mechanisms H3s "A proxy is not the property", "A guard's scope, escape hatches, and remedies", "Verification that reads its own output", "One fact derived twice", "A fixture that cannot reach the failure mode" and "Restore the bug and prove the guard fires" (the opening of each; the rest of each section is evidence tables); the other Mechanisms H3s name no shape this diff uses. code-check-r.md, -shell.md, -spatial.md: index only (0156 is a comment-only edit; no R, shell or spatial code changed).
- Order followed: I built my sentence set from the diff and walked the code (DOC_RE, `select_docs`, `file_report`, `attach`, `upload`, `collection_reports`, 0156's body, 0270's `pdf_children`, the fake's `/children` branch) BEFORE opening review-plan.md and review-round1..3.md; I then read the plan and the three round files and compared (last section).
- Ran made-up input in an isolated interpreter (`python3 -I`, a scratchpad file, nothing in the checkout): DOC_RE and `select_docs()` copied as printed, on hrefs `A.XLS b.xlsx c.DOCX d.TXT e.kmz f.PDF g.xlsm h.zip` -> returned `A.XLS b.xls c.DOC d.TXT f.PDF g.xls h.zip` (`.kmz` not found; `.xlsx` and `.docx` read as `.xls`/`.doc`; `.xlsm` read as `.xls`). `select_docs()` on: one PDF plus a `.txt` -> the PDF chosen, `.txt` skipped; two supporting-named PDFs plus an `.xls` -> the first supporting PDF and the `.xls`; a `Final_report.pdf` among others -> only it; a `.zip` and a `.txt` with no PDF -> the `.zip` only. Ran `python3 data-raw/zotero_upload_check.py` from the repo root: 32 of 32 pass (read-only; it writes nothing).
- index, diff and changed files read from file.

## Clean

No issues found. Every sentence and comment line the branch wrote or changed in prose is true against the code path that produces its fact, and each quantifier covers the branches it names.

## Enumeration

Set: every prose sentence or comment line written or changed by the diff (0153 docstring and policy comment and `collection_reports()` docstring; 0156 header; README; CLAUDE.md; the check's docstring and case docstrings), plus the other tracked copies (outside planning/archive/ and scripts/logs/) of the facts: (A) what the default attaches, (B) what Extra lists, (C) the size cap and its exemption, (D) `--all-docs`, (E) tiny and fetch-fail, (F) 0156 and the store's size, (G) what a parent is, (H) what the check's fake serves. 31 members.

| # | where | sentence | fact | verdict |
|---|---|---|---|---|
| 1 | 0153 docstring, lines 5-6 | "the report's main PDF and its data files attached (every document with --all-docs)" | A, D | true; "every document" is qualified in member 9 two paragraphs down (DOC_RE's set) |
| 2 | docstring, WHY MORE THAN THE FIRST PDF | harvest takes the first PDF; data files dropped; the first PDF is not always the main report | A | true (matches CLAUDE.md and README's report-52264 case) |
| 3 | docstring, "of the documents DOC_RE finds ... (pdf zip xls xlsx doc docx csv txt; it reads an .xlsx or .docx href as .xls or .doc, #399)" | A | true: DOC_RE's alternation, and the probe above (also `.xlsm` -> `.xls`, not claimed) |
| 4 | docstring, "every data file (xls xlsx zip csv doc docx)" | A | true: DATA_EXT selects all six; xlsx/docx never arrive because of #399, named in the same sentence |
| 5 | docstring, "and one PDF chosen as the main report (none when the page lists no PDF)" | A | true: `chosen = ([main[0]] if main else []) + data`; probe: no PDF -> none |
| 6 | docstring, "Every other document DOC_RE found is left out: the other PDFs (...) and any .txt file" | A | true: the found set is PDFs, the six data extensions, `.txt`; probe: `.txt` always skipped |
| 7 | docstring, "listed in the new item's Extra with the EcoCat link; a re-file ... writes no Extra, so there the EcoCat report page is the list" | B | true: `extra` is built only in the `else` of `if parent`, always with the link, the "Not attached" line when `skipped` is non-empty (names cut to 40 characters, not claimed) |
| 8 | docstring, "A chosen file over MAX_MB (25 by default) is skipped at upload, the main report excepted, and shows only as `skip-<n>MB` in the status line" | C | true: `attach()` fetches, then (tiny test, then) `len > MAX_MB*1048576` unless `exempt_size`, which is `u == chosen[0] and .pdf`: the main PDF in the default; it is in `chosen`, so not in Extra or the "skipped" count |
| 9 | docstring, "--all-docs attaches every document DOC_RE found; the MAX_MB cap still applies, except to a leading PDF" | D, C | true: `select_docs(all_docs=True)` returns `list(docs), []`; `chosen[0]` is the first sorted URL, exempt only when it ends `.pdf` |
| 10 | docstring, "In either mode a document EcoCat does not serve, or one under 512 bytes, is not attached (`fetch-fail`, `tiny/failed`)" | E | true: `attach()`'s first two returns, ahead of the size test and the upload, in both modes, main PDF included |
| 11 | policy comment, "ALL data files (.xls/.xlsx/.zip/.csv/.doc/.docx; DOC_RE reads an .xlsx or .docx href as .xls or .doc, #399)" | A | true |
| 12 | policy comment, "ONE PDF as the MAIN report -- prefer a filename saying report/final and not appendix/attach/map/plate/figure/photo/overview, else the first PDF not so named, else the first PDF; no other PDF is taken" | A | true: the three branches of `select_docs()` in order (probe: Appendix1+Map+xls -> Appendix1; Final_report beats zz.pdf); "so named" = a supporting name, the only reading under which branch 2 differs from branch 1; "no other PDF" holds for the default, the mode the comment is about |
| 13 | policy comment, "hard size guard: skip any single file over MAX_MB, the main report excepted" | C | true (member 8) |
| 14 | policy comment, "Documents the selection leaves out are listed in a NEW item's Extra ...; a re-file writes no Extra, and a file skipped for size shows only as `skip-<n>MB` in the status line" | B, C | true (members 7, 8) |
| 15 | `collection_reports()` docstring, "A parent is a top-level item (no `parentItem`) that is not trashed, an attachment or a note" | G | true: order in code is `deleted`, then `parentItem`, then the new `attachment`/`note` skip |
| 16 | same, "matches data-raw/store_key_map.R, which holds the same definition in SQL (the whole library, attachments and notes left out); tied by this note, not shared code" | G | true: the SQL excludes `deletedItems`, `itemAttachments`, `itemNotes` rows, library-wide; no `parentItem` test, which is equivalent because in Zotero only attachments, notes and annotations are children (annotations have no `url`/`extra` the reader matches) |
| 17 | same, "A standalone attachment is skipped silently (case (af)); a note is skipped by the same test and not tested, since a real note carries neither a url nor an Extra" | G, H | true: the blob reads `url` and `extra` only; a real note item has neither; the skip adds no output |
| 18 | same, first paragraph "Report ids are read from parent items only, in Extra and url ... a child whose title carries 'reportId' is never read as a report" | G | true, meaning unchanged |
| 19 | 0156 header, "DuckDB will not shrink the file on delete, and the store is not compacted afterwards (see "NOT COMPACTED" below)" | F | true: no copy or `COPY FROM DATABASE` runs; the "NOT COMPACTED" note exists at the end |
| 20 | 0156 header, "OUTPUT the store, deduped + reindexed, NOT compacted ... Backup written alongside" | F | true: `ragnar_store_build_index`, then the "not compacted" message; backup copied before the delete (written only when something is dropped and not in a dry run, which the line does not claim otherwise) |
| 21 | README step list, "0153 file the reports to Zotero (main PDF + data files)" | A | true |
| 22 | README 0153 section: "main report PDF and its data files ... every `xls xlsx zip csv doc docx` file (an `.xlsx` or `.docx` link is read as `.xls` or `.doc`, #399) and one PDF (...; else the first such PDF; else the first PDF; none when the report has no PDF)" | A | true; "else the first such PDF" parses two ways, and only the "PDF not named like a supporting one" reading is not the first branch again, so it is the one meant (rounds 2 and 3 judged it the same way) |
| 23 | README, "Every other document (the other PDFs, `.txt` files) is left out and listed in a new item's Extra with the EcoCat link (a re-file writes no Extra)" | A, B | true (members 6, 7) |
| 24 | README, "a chosen file over `MAX_MB` (25) is skipped at upload, the main report excepted" | C | true (member 8) |
| 25 | README, "`--all-docs` attaches every document the report page lists as pdf, zip, xls, xlsx, doc, docx, csv or txt (the size cap still holds, except to a leading PDF)" | D, C | true: the extension list is DOC_RE's, "as xlsx" is the #399 read named earlier in the same bullet |
| 26 | README, "In either mode a document EcoCat does not serve, or one under 512 bytes, is not attached" | E | true (member 10) |
| 27 | README Pitfalls and CLAUDE.md, "`0153` files the main PDF and the data files to Zotero (every document with `--all-docs`)" / "every document its page lists with `--all-docs`" | A, D | true as summaries; DOC_RE's extension boundary is stated in the 0153 docstring and the README section above; "its page lists" is over-general only if EcoCat pages list file types DOC_RE does not find, which no sentence of the branch measures and the README bullet states (over-specific-but-true) |
| 28 | check docstring, "`serve_trashed` (off by default) makes the `/children` read serve trashed children as well: it stands in for the API changing, a guard on 0270's `deleted` skip, and is not a model of today's behaviour" | H | true: read only in the `/items/<key>/children` branch (collection listing, `/top`, single-item reads untouched); default `False`; 0270's docstring records the API omitting trashed children |
| 29 | check docstring, "The re-filing cases (u)-(ac), (ae) and (af) run 0153's own `__main__` block" and case (g) "(a trashed child PDF with an md5 does not count as a PDF present, with the `/children` read made to serve it, so 0270's `deleted` skip is reached; a live stored PDF beside it does count)" | H | true: u..ac, ae, af each call `run_main` ((ad) calls `report_page()` directly); (g) asserts the served list is exactly the trashed child, then both `has_pdf` results |
| 30 | check docstring, (w): "when the upload fails (`s3-403`, `0/2 attached`), the empty one is left live" | H | true: S3 mode `http` raises 403 for both chosen documents; the case asserts both strings and that the empty item is not deleted |
| 31 | check docstring, (af): "a standalone attachment ... not a parent: filed as a new item with nothing attached under the attachment, and beside a real parent holding a stored file it makes no second parent (`1 filed`, `0 ambiguous`, no writes); a standalone note ... not tested" | G, H | true against the case body (A: one new report item, nothing under the attachment, both documents live; B: `1 filed` and `0 ambiguous` in the header, `fake2.writes` empty) |

Quantifier words tested against the branches they cover:

- "every data file": all six DATA_EXT extensions are chosen; subject only to members 8 and 10, both stated beside it.
- "one" / "none" PDF: default only; zero when no PDF, one otherwise, never two (`main[0]`).
- "Every other document ... left out": the found set minus `chosen` is exactly the other PDFs and `.txt` files (nothing else exists in the set).
- "only" in "shows only as `skip-<n>MB`": the size skip is in `res`, not `skipped`, so never in Extra or the "N skipped" count.
- "no Extra" on a re-file: `extra` is built only on the create path.
- "In either mode": default and `--all-docs`; `attach()`'s first two returns do not look at the mode.
- "except to a leading PDF" / "the main report excepted": `exempt_size` is `chosen[0]` ending `.pdf`; the main PDF in the default, the first sorted URL in `--all-docs`, and no file at all when `chosen[0]` is a data file.
- "none" for a "no report id read from children"; "not compacted": no branch of 0156 compacts.
- "both" / "neither" / "each": none used in a sentence the branch wrote beyond (af) A and B, each asserted.

Survivors outside the set, judged not defects: planning/active/task_plan.md's "Decided at the gate" ("exactly one PDF", "caps every file but the main report", "`--all-docs` ... skips nothing") and findings.md line 20 are the plan record as decided before rounds 1-3 corrected the code text (the plan is archived as the record; the PR body is where the final wording lives); planning/backlog.md 113 and 1157-1162 describe the defects as they stood; README's "Widening the harvest to all documents is open work" and the `--all-docs` help string are accepted.

## Against rounds 1 to 3

- Round 1's findings (exactly one PDF / PDF-only skip set; Extra read as covering the size skip; `--all-docs` cap without the leading-PDF exception) are closed: members 5, 6, 8, 9, 24, 25.
- Round 2's findings (xlsx/docx truncation; policy comment on Extra and the size bullet; tiny and fetch-fail) are closed: members 3, 4, 10, 11, 14, 26. #399 is named in the prose and not re-raised.
- Round 3's findings (the policy comment's third PDF branch; "every document, whatever its name" against DOC_RE's extension list) are closed: members 12, 9, 25.
- Members my set has that no round file listed individually: `.xlsm` read as `.xls` by the same DOC_RE mechanism as #399 (not claimed anywhere, so no finding); the equivalence of `store_key_map.R`'s SQL to the `parentItem` test (member 16, round 2 compared the two without that step); the `.PDF`/`.TXT` upper-case cases through `re.I` and `.lower()` (member 6, probed); the survivors in planning/active. None is a sentence still untrue against the code.
