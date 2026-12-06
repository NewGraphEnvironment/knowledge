# Plan review of #358 (backlog move 34), 2026-12-06

Blockers raised: 1
Owner forks: 2

A Plan agent reviewed `task_plan.md` against #358, #337, #334, #338 and the code, read-only. The planner probed each
finding marked "probed" below before folding it in. Verdicts: **folded** (the plan changed), **declined** (with
the reason).

## Blockers and assumptions that did not hold

1. **Report ids are written two ways** (Assumption). The plan counted only `EcoCat reportId:`; 172 live items carry
   `EcoCat reportId NNNN; extent X`. Probed: counted in either form, all 255 `fraser` harvest reports are filed, 254
   with a file. **Folded:** the report-id regex in both batches, and Open decision 1 restated (nothing is unfiled).
2. **Report ids on several parents** (Assumption). Probed: 29 report ids sit on more than one live parent, 20 of them
   `fraser`'s. **Folded:** `0153`'s ambiguous set, the map's duplicate rule (no refusal), and a follow-up issue for the
   duplicates.
3. **`corpus_tags.csv` byte-identical cannot pass** (Acceptance). Probed: `origin_kind` reads 282 `harvest` and 1
   `zotero-key` today, so pattern-based kinds move 27 rows; and 19 key-named rows gain a report id from their parent
   item (the review said 20), moving `report_id`, `n_priority_rows` and `farmed`. **Folded:** the check now expects
   exactly those rows.
4. **`0156`'s dry run would drop 17 documents** (Acceptance). Probed: 17 of the 19 report ids are harvest documents in
   `fraser`. **Folded:** Open decision 1 (owner fork: an EcoCat report is several documents, so a key-named copy may be
   other text).
5. **Blocker: the `data/rag` symlink is not ignored.** Probed: `git check-ignore -v data/rag` exits 1 on a symlink.
   **Folded:** a real `data/rag/` with `ocr/` copied in; stores read in place, read-only.
6. **"For reads only" is false** (`0280` writes OCR sidecars; a verified connect replaces files). **Folded** with 5.
7. **`/items?itemKey=` is no listing of children.** **Folded:** the fallback is `/children` per parent holding no file.

## Gaps

8. **The re-file needs the parent's children at attach time.** **Folded:** `file_report()` re-reads
   `/items/<parent>/children` and matches `0153`'s own file name rule.
9. **Live empty attachments left beside a re-file.** **Folded:** trashed with `trash(empty_only=True)` once the
   same-named file lands.
10. **Report ids read only from parents.** **Folded.**
11. **Main loop and dry-run output unspecified.** **Folded:** three sets, parent keys printed.
12. **The fake lacks a collection route, paging and EcoCat stubs.** **Folded.**
13. **`scripts/README.md`'s `0153` section and `research/README.md` line 12.** **Folded** into batch 48.
14. **Copy check's orphaned `fn_from()` and stale comments.** **Folded**, lines named.
15. **`0.pdf` has no identity; one `pine` file fits two items.** **Folded:** read each before listing it.

## Other assumptions

16. **The research wording on which guards were measured.** **Folded:** the three scripts' guards as of 2026-10-31.
17. **`vignette_method.R` refuses uncommitted code, not output.** **Folded.**
18. **The 11 against 6.** **Folded** into Phase 2's measurement box (#14's split of the same 405 documents), and the
    issue's claim about `pine`.
19. **Findings miscount (29 map rows in a store, 20 naming none).** **Folded** into Phase 2's hand-row accounting.

## Acceptance checks that could not fail

20. **The live `0153` check passes on `main`** (`B69BRMZQ` has no child at all). **Folded:** said so; only the landing
    is the live test, and the trashed-child case is the fake's.
21. **The probe could not see trashed children.** **Folded:** probe a collection holding an item whose `numChildren`
    exceeds its live children.
22. **The `0280` diff: Zotero moving between runs; `on.exit` at top level; the baseline worktree; the red check.**
    **Folded**, each.

## Scope

23. **Phase 2's preamble was false for options (b).** **Folded:** the preamble is gone, and each decision's (b) says
    what it does.
24. **Decision 3 (the map's shape) is mechanism.** **Folded:** decided in the plan. The review's further option, `pine`
    rebuilt from its keys, is in Open decision 2.
25. **NEWS and backlog ticks.** **Folded:** no NEWS bullet, no tick on the branch.
26. **Batch 49 is more than one PR.** **Folded:** the batch carries the map and its readers, and files the rest.

## Files the plan names

```
scripts/0280-literature-verify.R
scripts/0150-store.R
data-raw/zotero_copy_check.R
research/zotero_database.md
research/README.md
CLAUDE.md
scripts/README.md
scripts/0153-reports-to-zotero.py
scripts/0270-habitat-collection-build.py
data-raw/zotero_upload_check.py
data/zotero_key_map.csv
data-raw/store_key_map.R
data-raw/vignette_method.R
scripts/0154-corpus-tag.R
scripts/0156-rag-dedup.R
data/corpus_tags.csv
data/priority_farmed_all.csv
.gitignore
scripts/logs/rag/
```
