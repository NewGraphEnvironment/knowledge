## Checklist read

- code-check-python.md: in full.
- code-check.md, code-check-r.md, code-check-shell.md, code-check-spatial.md: by heading, only the sections naming a pattern this diff uses (regex and `re.match`/`$` anchoring in Python, URL percent-encoding and `urllib.parse`, "A guard that fails toward pass", "A fixture that cannot reach the failure mode", "Restore the bug and prove the guard fires", "Written data outlives the fix", "One fact derived twice", "A guard's scope, escape hatches, and remedies"); the remaining headings (R, shell, spatial specifics) were not read, being outside the diff's tools.
- Changed files: scripts/0153-reports-to-zotero.py (diff plus `DOC_RE`, `select_docs`, `report_page`), data-raw/zotero_upload_check.py (diff plus case (ag)), data-raw/ecocat_links_check.py (in full), scripts/README.md (diff), scripts/logs/rag/20261212_ecocat_doc_links.txt and the two zotero_upload_check logs (read), planning/active/findings.md (read).
- index, diff and changed files read from file.

Probes, in a scratch worktree of HEAD (removed afterwards): `python3 data-raw/zotero_upload_check.py` gives 33 of 33 passing, case (ag) included. With the `(?=\s*["'])` terminator removed from `DOC_RE`, case (ag) fails and the run is 32 of 33, and its output matches the committed `*_red.txt` log, so the guard fires on the old pattern and the red log is genuine. `data-raw/ecocat_links_check.py` compiles and its `z.fetch`, `z.UA`, `z.ACAT` and `z.report_page` references all exist in 0153. The network script was not run.

## Findings

## Clean

No issues found.

Checked and found sound:

- The terminator `(?=\s*["'])` cannot cross a quote, so it cannot widen a match past one href. Cases (ad) (a space and `#` in a name) and (af), and the other eleven names in (ag), still pass.
- No other consumer of `DOC_RE` exists. `0200` parses hrefs separately and the `wf_*.js` harvests use a `.pdf`-only grep.
- The live log is consistent with its claims. new equals the parser on 219 of 219 pages and the range requests answer 206 for all 57 new URLs. The one `.xlsm` href (report 49120) is reported honestly as a pre-existing gap that the new pattern no longer reads as a truncated `.xls`.
- The statements of the bug are removed from 0153's docstring and comment and from scripts/README.md. The retained quantifier text ("every `xls xlsx zip csv doc docx` file") is true after the fix.
