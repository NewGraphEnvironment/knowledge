# Findings — 0153's DOC_RE reads .xlsx and .docx hrefs as .xls and .doc (#399)

## Issue context

If we do it: `0153` requests `.xlsx` and `.docx` EcoCat documents under the names EcoCat serves, so the spreadsheets it
already means to attach (the FPCI forms) are no longer fetched under a truncated name. If we never do: every `.xlsx` and
`.docx` document of a report stays unattached in both modes, and each reads as a dead link (`fetch-fail`) or is silently
absent.

### Problem

`scripts/0153-reports-to-zotero.py`'s `DOC_RE` lists `xls` before `xlsx` and `doc` before `docx`, with no terminator
after the extension group, so the non-greedy match stops at the shorter one:

```python
DOC_RE.findall('<a href="/pub/acat/documents/r1/a.xlsx"><a href="/pub/acat/documents/r1/b.docx"><a href="/pub/acat/documents/r1/c.pdf">')
# ['/pub/acat/documents/r1/a.xls', '/pub/acat/documents/r1/b.doc', '/pub/acat/documents/r1/c.pdf']
```

`select_docs()` and `DATA_EXT` then treat `a.xls` as a data file and request it. Measured 2026-12-07 on the regex alone;
whether EcoCat serves `.xls` for an `.xlsx` document was not tested. Found by `/code-check` round 2 on #380.

### Plan

- [ ] Order the alternatives longest first (`xlsx|xls`, `docx|doc`) or end the group at a quote, and add a case to
  `data-raw/zotero_upload_check.py` (the `report_page()` read, as case (ad) does) that fails with the old pattern
- [ ] Say in the PR what an already-filed report gains on a re-run (a re-file onto its parent attaches the `.xlsx` files
  the first run could not)

## Exploration, 2026-12-11

**EcoCat does not serve the short name** (one report, 16842, read 2026-12-11). Its page lists
`KA06_24504-fixed_1508121994335_8121905353.xlsx`. A range request for that name answered HTTP 206 with the xlsx content
type; the same name ending `.xls` answered 404.

**The page's links** are double-quoted absolute hrefs followed by a `title` attribute:
`<A href="https://a100.gov.bc.ca/pub/acat/documents/r16842/<name>.xlsx" title="By Downloading, ...">`. On that page the
old pattern reads the workbook as `.xls`; the pattern with `(?=["\'])` reads all three documents whole.

**What a re-run does to a filed report: nothing.** `sort_reports()` (`scripts/0153-reports-to-zotero.py`) puts a report
whose one parent holds any attachment with a stored file in `filed`, and the main loop never visits it. A report whose
main PDF uploaded while its workbook failed is therefore never revisited. The module docstring says so ("A report with
SOME of its chosen documents attached reads as filed too"). Only `new` and `re-file` reports reach `file_report()`.

**Other readers of EcoCat links are not affected.** `scripts/0200-fiss-xls-enumerate.R` parses the page's `href`
attributes and matches `\.xls[x]?$`. The `wf_*.js` harvests grep for `.pdf` only, and `[^"]+` is greedy.

**Population for the live measurement:** the tracked `data/*/fiss_xls_manifest.csv` files list 232 distinct workbook
URLs, 56 of them `.xlsx`, on 56 reports. None of those names is over `doc_name()`'s 120-character cut (longest 117).

**The old pattern cuts 57 of those 232 URLs:** the 56 `.xlsx`, and one `.xls` whose name carries `.xls` mid-name
(report 16173), which reordering the alternatives would not mend. The manifests cover 219 reports.

**A bare closing-quote terminator would lose links** the old pattern reads: a space before the quote, or a query string
or fragment after the extension (synthetic hrefs; none seen on the one live page).

**Baseline:** `python3 data-raw/zotero_upload_check.py` passes 32 of 32 on `origin/main` 235f0534, with no network.

**Files that state the bug and need the sentence removed:** `scripts/0153-reports-to-zotero.py` (docstring and the
selection-policy comment) and `scripts/README.md` (the `0153` section).

## Live measurement, 2026-12-12 (`data-raw/ecocat_links_check.py`, log `scripts/logs/rag/20261212_ecocat_doc_links.txt`)

- **Pages:** 219 reports (every `report_id` in the five `fiss_xls_manifest.csv` files) read once; 0 failed to fetch.
- **new = parser on all 219 pages**: 0 mismatches where the match ends, 0 of another kind. `DOC_RE` needed no change
  beyond the terminator.
- **57 URLs read by the new pattern and not the old**: 56 `.xlsx` and 1 `.xls` (report 16173's mid-name extension).
  No `.docx` turned up on these pages, so the `.docx` proof is the offline case (ag) only.
- **EcoCat serves all 57** (range request answers 206) **and none of the short names the old pattern asked for**
  (57 of 57 answer 404). So under the old pattern every one of them was a `fetch-fail`. No same-stem pair among them (the script counts them since round 2 of the review).
- **Old URLs absent from new:** 57 truncations of a new URL, and 1 truncation of an href whose extension is not listed:
  report 49120 lists `Lethal_fish_sampling_FJ12-77784_1444087387028_4086859039.xlsm`, which the old pattern read as
  `.xls` (not served) and the new one does not read at all. An `.xlsm` workbook is a gap that predates #399 and is
  named in the follow-up issue; `DOC_RE`'s extension list is not widened here.
- **Not measured:** how many filed reports lack one of these files. These are the pages the manifests link to, not what
  the Zotero library holds.
