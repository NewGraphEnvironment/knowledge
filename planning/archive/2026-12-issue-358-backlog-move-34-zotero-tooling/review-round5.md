## Checklist read

Index, diff and changed files read from file: `ck4/index` (the code-check headings), the fix diff (`r5diff.txt`,
`git show HEAD`), and the files the commit touched: `data-raw/zotero_upload_check.py` (case (ad), its docstring and
the case table), `scripts/0153-reports-to-zotero.py` (docstring, `doc_name()`, `__main__` loop),
`scripts/README.md` (the 0153 bullet), `planning/active/findings.md` (the round-4 entry) and
`planning/active/review-round4.md` (Set A, Set B, Findings).

## What was checked

1. **The dry-run sentences against 0153's `__main__` (lines 522-555).** A dry run prints, per collection: the header
   line with the targeted count and the counts of filed, new, re-file and ambiguous; one `ambiguous <id>: parents
   <keys> (skipped)` line per ambiguous report; `new: <ids>` (or `-`); one `re-file <id> onto <key>` line per re-file;
   and at the end `filed 0 report(s)`. The filed set's ids are never printed. The docstring (lines 49-51) and the README
   (line 267) now say exactly this. Both hold. (In a dry run the `new` ids come from one listing, since the second
   listing is skipped. That only matters when something writes between pages, and round 2 already recorded it.)
2. **Case (ad) against `doc_name()`.** `doc_name()` (0153:395-397) is `unquote(last segment)[:120]`. Case (ad) now
   calls `z.doc_name(docs[0])`, and `z` is 0153 loaded through 0270, so the case exercises the function itself.
   `python3 data-raw/zotero_upload_check.py` gives 31 of 31. In a detached worktree (removed after) with `doc_name()`
   changed to return the quoted segment, (ad) fails (`name: 'Progress%20Report%20Final%233_1666.pdf'`), 30 of 31.
   With main's `0153` in a detached worktree (removed after): 23 of 31, which matches findings.md.
3. **Other copies.** A grep outside `planning/archive` and `scripts/logs` for "four sets", "prints the sets", "gives
   the name back", `doc_name`, and dry run / dry-run turned up:
   - 0153:27 "falls in one of four sets, printed per collection" holds: the header line carries every set's count.
   - zotero_upload_check.py:53 (the (ac) docstring) holds.
   - zotero_upload_check.py:58 ("doc_name() gives the name back") is now true.
   - 0153:174 holds.
   - zotero_upload_check.py:608 is one remaining copy (finding 1).
4. **Nothing else in the fix commit.** Each changed line in the three code and doc files is one of the two fixes. The
   new findings.md entry has one misstatement (finding 2). review-round4.md and findings.md carry no host, path,
   credential or client.

## Findings

1. **[fragile]** `data-raw/zotero_upload_check.py:608` — case (ac)'s label, printed on every run's PASS/FAIL line,
   still says "a dry run prints the sets with parent keys and writes nothing". That is almost word for word the README
   sentence round 4 judged wrong in part (A30): the filed set is printed only as a count. This line was added on the
   branch, but round 4's Set A did not enumerate it. It should match the case's own docstring (line 53): "a dry run
   prints the new, re-file and ambiguous sets with parent keys and writes nothing".
   - **Rule:** `code-check.md "Documentation Staleness"`
2. **[fragile]** `planning/active/findings.md:191` — "Set B, 24 joins between two artifacts: none unguarded." This
   contradicts review-round4.md's B5, which records the `report_page()` → `doc_name()` round trip as **unguarded**
   (the same defect as finding 1 there). The record should say one join was unguarded and is now guarded by the (ad)
   fix.
   - **Rule:** none
