# Findings — 0153: attach the .xlsx and .docx files that already-filed reports are missing (#407)

## Issue context

If we do it: the EcoCat reports already filed in the group library gain the `.xlsx` workbooks (and any `.docx` or `.xlsm` file) that `0153` could not attach before #399, so the FPCI form spreadsheets that carry per-site "no fish captured" comments are there. If we never do: a filed report keeps only what its first run attached, because a re-run skips it.

The issue's Plan: count, for the filed reports, the data files their EcoCat page lists against the attachments their parent holds; a pass that attaches the missing data files onto the existing parent (a write to the shared group library, so it waits for the owner's word); decide on `.xlsm` (report 49120).

The issue has no comments beyond the in-flight claim.

## Exploration (2026-12-13, origin/main d18f13c3)

- `sort_reports()` (`scripts/0153-reports-to-zotero.py`) puts a report whose single parent holds a stored file in `filed`; the main loop visits only `new` and `refile`. A top-up is the visit to `filed` that this never makes.
- `file_report(..., parent=k)` already does what a top-up needs for a re-file: reads the parent's live children (`live_children()`: names held with a stored file, and empty attachments by name), drops a chosen document whose name is held, attaches the rest with `attach()`, and trashes an empty attachment of a name once its file lands. A top-up differs in what it chooses (data files only) and in which set it visits.
- `select_docs()` chooses the main PDF plus every data file (`DATA_EXT`). A top-up must not take the PDF: a filed report's PDFs were chosen at its first filing, and `0275` and the twice-filed merges trashed some on purpose.
- `DOC_RE`'s extension list is `pdf zip xls xlsx doc docx csv txt`; `.xlsm` is not read (the pre-#399 pattern read it as `.xls`, which EcoCat does not serve). `DATA_EXT` lacks it too.
- `data-raw/zotero_upload_check.py` has a fake group library (`add`, `children`, `in_collection`, `api`, `fetch`) and one case per behaviour of the main loop, the re-file cases among them; the top-up cases fit beside them. `data-raw/ecocat_links_check.py` reads the live pages of every report the FISS manifests list, which is the example of a polite page read (one fetch per page).
- The count reads every parent in a collection, not only the FISS manifests' reports (#399's count): `collection_reports()` lists them, and the report ids come from a store's origins or `--reports`.
- No `scripts/logs/zotero/` directory exists yet.

## Results (2026-12-14)

- The count over the nine collections took about 4 min (not hours): 247 filed reports, 54 with a data file missing, 75 files as rows and 72 distinct (reports 214, 14725 and 59227 sit in two collections as one parent). 40 `.zip`, 26 `.xls`, 6 `.xlsx`, one each `.xlsm`, `.doc`, `.docx`. The gap is mostly `.zip` shapefiles and `.xls` that an earlier run left (a dead link, a size cap, an older filing), not only the `.xlsx` that #399 freed.
- 60 distinct files attachable (about 180 MB); 11 over the 25 MB cap (782 MB, 128 to 138 MB `.zip` among them); 1 dead (a `.xls` EcoCat does not serve). No trashed copy of a data file, no parent carrying several reports, no page failed or empty; 2 LCHL reports have no stored file (re-file).
- The live pass attached 60 files to 45 reports with no failed or unsettled upload; the second dry run's missing set equals the 12 files the log names as not attached.
- `includeTrashed=1` on `/items/<key>/children` returns trashed children on the real API (3 of 3 trashed attachments probed read-only); the plain read omits them.
- The pages list extensions `DOC_RE` does not read (`.mdb`, `.dbf`, `.e00`, `.tif`, `.kmz`, `.accd`, `.c39`, `.dat`, `.gif`, `.tiff`): in the count log by report id, none attached.

## Review (3 rounds)

R1 (seven fragile findings, fixed): the probe read every HTTP error as dead; a failed upload's trashed attachment would have read as a trashed copy; `--codes` and `--reports` combined wider than either; the in-page md5 hold was not updated; a 206 with no total fell back to Content-Length 1; a stale docstring. R2 (one): the empty-attachment cleanup would trash a person's linked-URL attachment (now imported files only). R3: clean; the mechanism was a state inferred from one proxy field (`md5` present or absent, the HTTP error class) where several real states share it; every read of `md5`, `deleted`, `linkMode`, name and status was walked. A same-size mutant swapped back within one second leaves a stale `.pyc` that a later run loads: delete `__pycache__` after a mutation check.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| A mutation check's restored file failed a case that had passed | a stale `__pycache__` of the same-size mutant (mtime and size match); cleared it |

## Plan review (2026-12-13)

Folded into `task_plan.md`; the verdicts are in `review-plan.md`. The two points that changed the plan most: `ids_from_store()` reads only `CODE__<id>.pdf` origins (`data/zotero_key_map.csv` classes fraser 255 harvest / 27 zotero-key / 1 filename, peace 4 / 113 / 0, pine 0 / 0 / 5), so a top-up cannot take its reports from the stores and reads the collections through `collection_reports()`; and a dry run that reads names cannot say which files a live pass will fail to attach, so the check after the live pass compares the second dry run's missing set with the live log's not-attached set, and a Range probe gives sizes without downloads.
