# Plan review for #399 — 2026-12-11

Blockers raised: 1
Owner forks: 1

A read-only Plan agent reviewed the baseline draft against the issue and the code. Each finding was probed (the three
candidate patterns run on synthetic hrefs, and the manifests counted) before it was folded in. What held: 32 cases at
baseline; 56 `.xlsx` URLs on 56 reports, longest name 117 characters; a reorder-only fix still fails on a mid-name
extension; a re-run skips filed reports.

## Findings and verdicts

1. **Blocker: Phase 3's "new = parser" would not hold as written, and its remedy pointed the wrong way.** The parser
   returns decoded, unencoded hrefs while `report_page()` percent-encodes; `&amp;` stays in a regex match; a name with
   an apostrophe is matched by neither the old nor the new pattern. "A page that does not meet that changes the pattern"
   would have had the builder widen `DOC_RE` for these. **Folded:** the parser set is defined exactly, and only a
   mismatch in where the match ends changes `DOC_RE`. Reproduced: `A&amp;B.pdf` and `O'Brien.pdf`. No manifest name
   holds an apostrophe.
2. **Gap: `(?=["\'])` drops links today's pattern reads.** Reproduced: `s.pdf ` (space before the quote), `q.pdf?x=1`
   and `s2.pdf#page=2` match nothing. **Folded:** `(?=\s*["\'])`, a control in case (ag), and Phase 3 lists every lost
   link. `?` and `#` stay out of the terminator.
3. **Acceptance: "every old match is in the new set or truncates one" fails on correct behaviour.** Reproduced:
   `m.xlsm` and `n.pdf.jpg` are read short by the old pattern and correctly not at all by the new. **Folded** as a third
   class.
4. **Acceptance: the range requests had no pass condition.** **Folded:** 200 or 206 for every newly read URL, same-stem
   pairs counted apart, failed page fetches listed.
5. **Gap: the live population left out the one real mid-name case.** Reproduced: the old pattern cuts 57 manifest URLs,
   56 `.xlsx` and report 16173's `.xls`. **Folded:** Phase 3 reads all 219 reports, and (ag) uses that name's shape.
6. **Acceptance: some of case (ag)'s sub-cases pass before the fix.** Plain `.pdf`, a single-quoted `.pdf`, and a
   `select_docs()` check derived from the returned list. **Folded:** controls labelled, the single-quoted href is an
   `.xlsx`, the expected data list is hand-written.
7. **Ordering: a pattern change in Phase 3 had no way back through Phase 2.** **Folded.**
8. **Gap, builder mechanics:** how to fetch a page once yet call `report_page()`, how to load a hyphenated script, no
   named log or script, a loose grep instruction. **Folded:** `data-raw/ecocat_links_check.py`, logs under
   `scripts/logs/rag/`, exact grep.

## Owner fork

Whether to backfill `.xlsx` and `.docx` files onto reports already filed (a write to the shared group library; the
issue's text expected them to be gained). Written under `## Open decisions` in `task_plan.md`, not decided here.

## Files the plan names

scripts/0153-reports-to-zotero.py
data-raw/zotero_upload_check.py
data-raw/ecocat_links_check.py
scripts/README.md
scripts/0200-fiss-xls-enumerate.R
data/cotr/fiss_xls_manifest.csv
data/lnth/fiss_xls_manifest.csv
data/pine/fiss_xls_manifest.csv
data/unth/fiss_xls_manifest.csv
data/upce/fiss_xls_manifest.csv
