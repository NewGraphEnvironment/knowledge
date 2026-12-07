# Review round 1 (#380)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under "Mechanisms" (14 of 14), plus "A guard's scope, escape hatches, and remedies" and "Restore the bug and prove the guard fires" as read there; the "Rules that stand alone" and Security H3s not read (none names a tool or shape this diff uses).
- code-check-r.md, code-check-shell.md, code-check-spatial.md: index only; no heading names a tool this diff uses beyond what is below (0156 is a comment-only edit; no shell or spatial code changed).
- Index, diff and changed files read from file (also scripts/0270-habitat-collection-build.py `pdf_children`/`has_pdf`/`get_json`, data-raw/store_key_map.R's `parents` query, and the whole of scripts/0153-reports-to-zotero.py and data-raw/zotero_upload_check.py).

Verified by running a detached copy under the scratchpad (removed afterwards): the check passes 32 of 32; with the `collection_reports()` attachment/note skip removed, case (af) fails (`report items for 120: []`); with the `deleted` test removed from 0270's `pdf_children`, case (g) fails (`a trashed PDF counts as present`). Case (w)'s new assertions match the fake's real output (`s3-403`, `0/2 attached`). So the new assertions can fail for the defects they name and are not vacuous.

## Findings

- **[severity: fragile]** scripts/0153-reports-to-zotero.py:18-27 (the new "WHAT THE DEFAULT ATTACHES" block), scripts/README.md:258-263 — "every data file ... and exactly one PDF, the main report" is not exact: `select_docs()` builds `chosen = ([main[0]] if main else []) + data`, so a report with no PDF gets no PDF (zero, not one), and `DOC_RE` fetches `.txt` documents that neither `DATA_EXT` nor the PDF test selects, so a `.txt` is skipped silently by default (it lands in `skipped`, hence in a new item's Extra) while both texts name only "other PDFs" as skipped. The quantifier "exactly one" and the skipped-set description ("every other PDF") each cover a proxy (PDFs), not the set the code defines.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** scripts/0153-reports-to-zotero.py:24-29 — the docstring sentence "The skipped documents are listed in the new item's Extra ..." follows the sentence about a file over MAX_MB being "skipped at upload too", so it reads as covering both. It does not: only `select_docs()`'s `skipped` set goes into Extra; a size-skipped file is in `chosen`, is never listed, and shows only as `skip-<n>MB` in the status line. scripts/README.md says it correctly (Extra for "the other PDFs", size cap separately). Also scripts/README.md:262-263 says of `--all-docs` "(the size cap still holds)" with no exception, where the docstring (correctly) excepts a leading PDF, which `file_report()` exempts via `main_pdf = (u == chosen[0] and ...)`.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
