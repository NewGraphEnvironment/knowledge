## Outcome

`0153`'s `DOC_RE` listed `xls` before `xlsx` and `doc` before `docx` with no terminator, so the non-greedy match cut an
`.xlsx` or `.docx` href to `.xls` or `.doc`, names EcoCat does not serve. The pattern now ends at the closing quote
(`(?=\s*["\'])`, spaces allowed before it), which also reads names that carry a listed extension before their real one.
Case (ag) in `data-raw/zotero_upload_check.py` fails on the old pattern (32 of 33) and passes on the new (33 of 33), and
a copy with the alternatives only reordered still fails it on the mid-name hrefs. The statements of the bug were cut
from `0153`'s docstring, its policy comment and `scripts/README.md`. A re-run attaches the newly read files only for a
new report or one whose parent holds no stored file; an already-filed report is skipped, so that backfill (and an
`.xlsm` gap the measurement found) is knowledge#407, decided by the owner at the plan gate (option a).
`data-raw/ecocat_links_check.py` is the committed measurement on live pages. `/code-check branch` ran four rounds; round 3
found a defect inside round 2's fix, so an enumeration ended it (round 4's 117 cells and a 48-cell recheck).

## Measurement

219 EcoCat report pages (every report in the five `fiss_xls_manifest.csv` files), 0 failed to fetch. The new pattern
reads exactly the documents an HTML parser reads on every page. It reads 57 URLs the old pattern did not: 56 `.xlsx`
and 1 `.xls` with a mid-name extension (report 16173). EcoCat serves all 57 (range request 206) and answers 404 for all
57 short names the old pattern asked for, so each was a `fetch-fail` before. No `.docx` appears on these pages, so
its proof is the offline case only. One old URL is the truncation of an `.xlsm` href (report 49120), outside the listed
extensions; that gap predates #399 and is in #407. What is not measured: how many filed reports lack one of these files
(these are pages the manifests link to, not what the library holds). Wrong turns kept in `findings.md` and
`progress.md`: the plan's first terminator `(?=["'])` would have dropped a link with a space before the quote.

## Evidence

`scripts/logs/rag/20261212_zotero_upload_check*` (the red run and the green run) and
`scripts/logs/rag/20261212_ecocat_doc_links.txt`.

Closed by: the pull request for branch 399-0153-s-doc-re-reads-xlsx-and-docx-hrefs
