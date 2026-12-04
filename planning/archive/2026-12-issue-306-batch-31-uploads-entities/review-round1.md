# Code-check round 1, #306 (batch 31), 2026-12-03

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (14 headings, table rows and evidence blocks skipped);
  no heading under "Rules that stand alone" or "Security" names a shape this diff uses beyond those; the rest not read.
- code-check-r.md, code-check-shell.md, code-check-spatial.md: no heading's index line names a tool, shape or pattern
  this diff uses (it changes Python scripts, a CSV row and prose), so 0 sections read in each, every heading skipped.

Checks run: `python3 data-raw/zotero_upload_check.py` from the repo root (10 of 10 pass); every changed `.py` file and
the other two `upload()` callers (`0275`, `0276`) parse under the system Python 3.9.6 (`ast.parse`). `0275` and `0276`
compare `upload()`'s return to `("uploaded", "exists")` only, as does `0153`'s `file_report()`, so the new status
suffixes reach no parser.

## Findings

- **[severity: fragile]** scripts/0270-habitat-collection-build.py:271-301, 370-373 and 398-401: an attachment
  missing its `md5` is treated as one a failed upload left, and is trashed whenever the item holds any other stored
  PDF. But a missing `md5` only means "no file registered on the server yet", which also covers two other cases.
  (1) An attachment a Zotero desktop client or the Connector added, whose file upload is still pending or failed
  (the client syncs the item first and the file after it; the API reports `md5` null until the file is registered).
  (2) An attachment another process's `upload()` has created and not yet registered (a concurrent `0270`, `0275` or
  `0276`). Nothing checks that the empty attachment is a copy of the stored PDF: the gate is that "some other stored
  PDF exists", not that this attachment's document survives, so a supplementary PDF in case (1) is trashed as well.
  Once the trash is emptied (Zotero's default auto-empties after 30 days), sync erases the file from the only client
  that holds it, which is permanent loss. The measurement shows none today (`scripts/logs/rag/20261203_zotero_entity_measure.txt`:
  0 live PDF attachments with no stored file), so this is a risk for future runs, not damage already done. A narrower
  predicate is available for the case #286 is about: `0153`'s `upload()` sets `title == filename` on an
  `imported_file` attachment and the listing returns `dateAdded`, so the cleanup could be limited to attachments of
  that shape that are older than a set age, rather than every PDF attachment without an md5.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** scripts/0153-reports-to-zotero.py:304-306 (with `trash()`, 227-237): the decision to trash
  reads the attachment once through `_stored_md5()`, which returns `None` both for "no file stored" and for "could
  not read" (a non-200, an exhausted 429/503 retry, a raised `URLError`). An unreadable read therefore takes the
  destructive branch. `trash()` then does its own GET, and if that one succeeds it PATCHes `deleted: 1` without
  looking at the `md5` it has just read. The path is reached exactly when the connection dropped mid-registration
  (case (d), and case (e)'s landed-then-lost response), which is also when the readback is most likely to fail and
  the next GET to succeed. Result: an upload that landed is trashed and reported as a failure. In `0270`, `0275` and
  `0276` the next run uploads again, leaving a trashed duplicate. In `0153`, `existing_report_ids()` counts the
  trashed child (`numChildren` includes trashed children, findings; #334), so the report is skipped from then on
  with its only file in the trash. Treat unreadable as a third state: trash only when a successful read shows no
  `md5` (or a different one), e.g. by having the trash step refuse an item whose `md5` it reads equals the bytes'.
  - **Rule:** code-check.md "A guard that fails toward pass"

index, diff and changed files read from file
