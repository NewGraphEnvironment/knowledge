# Task: 0153's DOC_RE reads .xlsx and .docx hrefs as .xls and .doc (#399)

`scripts/0153-reports-to-zotero.py`'s `DOC_RE` lists `xls` before `xlsx` and `doc` before `docx`, with no terminator
after the extension group, so the non-greedy match stops at the shorter one and an `.xlsx` or `.docx` document of an
EcoCat report is requested under a name EcoCat does not serve. It reads as a dead link (`fetch-fail`), or, where the
page also lists the shorter name, is absent with no sign. Confirmed on the live site while planning (`findings.md`).

## Decided at the gate

No plan gate ran in the planning pane; these were decided by the planning session on 2026-12-11, the second after the
Plan review (`review-plan.md`).

- **End the match at the closing quote rather than only reorder the alternatives.** Both of the issue's options mend
  `.xlsx` and `.docx`; only a terminator also mends a name that carries a listed extension before its real one. One
  such `.xls` is real (report 16173, `FJ08-43716_Mar09.xls_<digits>_<hash>.xls`, which a reorder still cuts). With a
  terminator the order of the alternatives no longer matters, so it stays.
- **The terminator is `(?=\s*["\'])`**, which allows spaces before the quote: without `\s*` an href ending
  `.pdf "`, which today's pattern reads correctly, would be dropped. Do not add `?` or `#` to it (`#` occurs inside
  real names, case (ad)).
- **A re-run gains nothing for a report already filed, and the PR says so.** The issue's second task expects a re-file
  to attach the missing files, but `sort_reports()` puts a report whose parent holds any stored file in `filed` and
  skips it. Only a report in the re-file set (a parent with no stored file) or a new one gets them.

## Open decisions

1. **Should the reports already filed get their missing `.xlsx` and `.docx` files?** Re-running `0153` skips every
  report that already holds a file, so this fix alone reaches only new reports and ones with no file. (a) Recommended:
  not in this PR; Phase 4 files it as its own issue. (b) Add it here: a new pass that reads each filed report's EcoCat
  page and uploads the missing files to the shared Zotero group library. Phases 1 to 3 do not depend on the answer.

## Phase 1: A case that fails with today's pattern

- [ ] Add case (ag) to `data-raw/zotero_upload_check.py`, running the real `report_page()` on a stub page as
      `case_ad()` does. Hrefs are under `/pub/acat/documents/r1/`, some absolute (`https://a100.gov.bc.ca/pub/...`)
      and some root-relative, followed by ` title="..."`. Use names that need no percent-encoding.
      - Wrong today: `a.xlsx`; `b.docx`; one stem listed as both `p.xls` and `p.xlsx`; one as both `q.doc` and
        `q.docx`; `C.XLSX`; a **single-quoted** href that is an `.xlsx`; `d.pdf.zip`; `e.doc_v2.pdf`;
        `FJ08_Mar09.xls_1243_84.xls`
      - Controls that read right today and must stay right: a plain `.pdf`; a `.pdf` with a space before the closing
        quote (this one guards the `\s*`)
- [ ] Assert `report_page()`'s documents equal `sorted(z.ACAT + path for ...)` over a hand-written list of paths, and
      that the non-PDF part of `select_docs(docs)[0]` equals a **hand-written** list of the expected data URLs (a list
      derived from `docs` passes today, because truncated names still match `DATA_EXT`)
- [ ] Add (ag) to `CASES` and to the script docstring's case list
- [ ] Run it against the unchanged `0153`: (ag) fails, the other 32 pass. Save the output as
      `scripts/logs/rag/<YYYYMMDD>_zotero_upload_check_red.txt`

## Phase 2: Fix the pattern and what describes it

- [ ] In `DOC_RE` (`scripts/0153-reports-to-zotero.py`) add `(?=\s*["\'])` after the extension group
- [ ] `python3 data-raw/zotero_upload_check.py`: 33 of 33 pass. Save the output as
      `scripts/logs/rag/<YYYYMMDD>_zotero_upload_check.txt`
- [ ] Check the terminator is what carries the mid-name names: in a scratch copy of `scripts/` and `data-raw/`, with no
      terminator and the alternatives only reordered longest first, (ag) still fails
- [ ] Cut the three parenthetical statements that an `.xlsx` or `.docx` href is read short, keeping the sentences they
      sit in: `0153`'s docstring ("WHAT THE DEFAULT ATTACHES"), its selection-policy comment above `DATA_EXT`, and the
      `0153` section of `scripts/README.md`. Then `grep -rn "399" scripts/*.py scripts/README.md data-raw/*.py` finds
      no statement of the bug as present behaviour

## Phase 3: Measure on live EcoCat pages (reads only, no Zotero call)

- [ ] Write `data-raw/ecocat_links_check.py` (committed, so the counts can be re-derived). It loads `0153` with
      `importlib.util.spec_from_file_location`, setting a dummy `ZOTERO_API_KEY` first, and never calls `z.api`. For
      every distinct `report_id` in `data/*/fiss_xls_manifest.csv` (219 on 2026-12-11, report 16173 among them) it
      fetches the page once with `z.fetch`, then reads it three ways:
      - **new:** `z.report_page(rid)`, with `z.fetch` replaced by a function returning those bytes
      - **old:** today's pattern, copied into the script, encoded as `report_page()` does
        (`z.ACAT + urllib.parse.quote(m, safe="/%")`)
      - **parser:** stdlib `html.parser.HTMLParser`; each `href`, `.strip()`ped; keep those containing
        `/pub/acat/documents/r\d+/` and ending (case ignored) in a listed extension; map each to
        `z.ACAT + urllib.parse.quote(h[h.index("/pub/acat/documents/"):], safe="/%")`
- [ ] Pass conditions, each reported by the script:
      - new = parser on every fetched page. A mismatch caused by **where the match ends** changes `DOC_RE`. Any other
        (an HTML entity such as `&amp;`, an apostrophe in a name, which neither old nor new matches) predates this
        issue: record it in `findings.md`, file it as an issue, leave `DOC_RE` alone
      - every old URL absent from new is listed as one of: a truncation of a new URL; a truncation of an href whose
        real extension is not listed (`.xlsm`), or of text that is no href; or a **lost link**, which changes `DOC_RE`
      - a page that fails to fetch (403s are common, see `0200`) is counted and listed, never counted as agreeing
- [ ] For every URL in new but not old, send a range request (`bytes=0-1023`): each must answer 200 or 206, and any
      other answer is listed and explained before the PR. Request the short name the old pattern cut it to as well,
      counting apart those where the short name is itself a document on the page (a same-stem pair)
- [ ] If `DOC_RE` changes here: add the failing href to (ag) first, see it fail, fix, rerun the 33 cases and the
      reorder check, then rerun this phase whole
- [ ] Save the output as `scripts/logs/rag/<YYYYMMDD>_ecocat_doc_links.txt` (public: no local paths) and put the
      counts in `findings.md`: pages read and failed, changed URLs by extension. If no `.docx` turns up, say its proof
      is the offline case only

## Phase 4: Say what a re-run gains

- [ ] Take the owner's answer to the open decision (the issue body's last `### Answered at the plan gate`
      subsection). On (a): file the follow-up issue, attaching the `.xlsx` and `.docx` files that filed reports are
      missing. Phase 3 counts FISS-linked EcoCat pages, not what is filed in Zotero, so do not quote its numbers as the
      number of attachments missing
- [ ] Correct the second task in #399's body: a re-run reaches new and re-file reports only
- [ ] PR body says the same, links the follow-up, and carries `Bump: patch`

## Validation

- [ ] Tests pass (`python3 data-raw/zotero_upload_check.py`; no R code changes)
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Proof of the fix: case (ag) red on the old pattern and green on the new one (Phases 1 and 2), and the live pages'
documents matched whole as an independent HTML parser reads them (Phase 3). Under (a), nothing writes to the Zotero
library.
