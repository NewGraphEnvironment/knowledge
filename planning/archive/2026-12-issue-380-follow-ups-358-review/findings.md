# Findings — Follow-ups from #358's review: two stale headers, one definition held twice, two weak upload-check cases (#380)

## Issue context

If we do it: five small defects that knowledge#358's review found and left alone, because each was in place before the branch or was not one of its targets, are fixed. That is two headers that contradict their scripts' bodies, one definition held two ways, and two places where the upload check is weaker than it looks. If we never do: each one misleads a reader, or lets a regression pass the upload check, and none of them breaks a run today.

Found by #358's `/code-check` rounds (archive `planning/archive/2026-12-issue-358-backlog-move-34-zotero-tooling/review-round*.md`).

Plan in the issue body (all unticked):

- `scripts/0156-rag-dedup.R`: the header's OUTPUT line says the store is "deduped + reindexed + compacted", but the body says it is deliberately not compacted (the "NOT COMPACTED" note) and does not compact it. Make the header say what the body does. (round 4)
- `scripts/0153-reports-to-zotero.py`'s "WHY ALL DOCUMENTS" docstring and its `scripts/README.md` section ("with every document EcoCat serves for it attached") say every document is filed, but the default selection attaches only the main PDF and the data files. Say what the default attaches, and how to get all of them.
- Define "parent" once. `0153`'s `collection_reports()` treats any item without `parentItem` as a parent, so a standalone attachment or note carrying a report id would count as one. `data-raw/store_key_map.R` leaves out attachments and notes. On 2026-12-06 none of the nine region collections held such an item, measured on a cred snapshot. Make `0153` skip attachments and notes, as the map does. (round 3)
- `data-raw/zotero_upload_check.py`: the fake never returns a trashed child, so case (g) never reaches `0270`'s `deleted` skip in `pdf_children`, and removing that skip still passes 31 of 31. Add a trashed child to the fake and show that case (g) fails without the skip. (round 6)
- `data-raw/zotero_upload_check.py` case (w)'s failed-upload sub-case does not assert that the upload failed (for example, that `s3-403` is in the output), so a fake that stopped failing would still pass it. Assert the failure. (round 7)

## Exploration (2026-12-06, origin/main 770dfe41)

- `0156`: header lines 23-25 (`HOW:`) say "so we compact by copying the database into a fresh file" and line 29 says "compacted"; the body (lines 107-120) is "NOT COMPACTED — deliberately" and prints "not compacted". Two header sentences, not one.
- `0153` `select_docs()` (lines 93-120): default is the data files (`xls xlsx zip csv doc docx`) plus one main PDF (a name saying report/final and not appendix/attach/map/plate/figure/photo/overview, else the first non-supporting PDF, else the first PDF); `--all-docs` returns every document; `MAX_MB` (default 25) skips a file over the size, the main report exempt. The same file's policy comment (lines 93-105) already says this; only the docstring and the summary line contradict it.
- The claim "every document" appears in: `0153` line 6, lines 15-22; `scripts/README.md` lines 19, 258-259, 768; `CLAUDE.md` line 329. `scripts/README.md` line 771 ("Widening the harvest to all documents is open work") is about the harvest, not the filing, and stays.
- `collection_reports()`: a top-level item is any with no `parentItem`; a standalone `attachment` or `note` in the collection with `reportId` in its `url` or `extra` would be a parent. `store_key_map.R` selects parents with the attachment and note tables left-joined and excluded (lines 107-116).
- `pdf_children()` (`0270`, line 274): skips `d.get("deleted")`, but the fake's `children()` filters deleted children out before serving, so the skip is never reached; case (g) calls `has_pdf` and passes either way.
- Case (w) second half: `Fake({"s3": "http"})` makes `urlopen` raise a 403, which `upload()` returns as `s3-403` (0153 line 329); the case asserts only that the empty attachment is not trashed.

## Red proofs (2026-12-07, check script at 105c3552, detached worktrees)

| Case | Defect restored | Result |
|---|---|---|
| (g) | `deleted` skip removed from `pdf_children` (0270) | FAIL (g) "a trashed PDF counts as present"; 30 of 32 passed ((af) was still red on the unmodified 0153 in that worktree) |
| (w) | `{"s3": "url"}` in place of the 403 (empty attachment left live, no `s3-403`) | FAIL (w) "the upload did not fail as the fake makes it fail" |
| (af) A | unmodified 0153 | FAIL: `report items for 120: []` (the lone standalone attachment read as a parent, documents filed under it) |
| (af) B | unmodified 0153 | `1 targeted \| 0 filed \| 0 new \| 0 to re-file \| 1 ambiguous`, parents K0000001,K0000003 |
| (af) | `itemType in (attachment, note)` skip removed from 0153 after the fix | FAIL (af) `report items for 120: []`; 31 of 32 |

With the fix: 32 of 32. The old check script passed 31 of 31 with the `deleted` skip removed (the issue's own measurement); not re-run.

## Facts the wording rests on (read from the code, 2026-12-07)

- A file over `MAX_MB` is skipped inside `attach()` and shows only as `skip-<n>MB` in the status line; `select_docs()`'s `skipped` (the Extra list, new items only) holds the documents the selection leaves out.
- `--all-docs` ignores the selection, not `MAX_MB`; only `chosen[0]` when it is a PDF is exempt from the cap.

## Grep survivors (Phase 3)

`git grep -i -E "all documents|every document|files all of them|all of the report|record is complete|compact"` outside `planning/archive/`, `scripts/logs/`, `planning/active/`. Rewritten: `0153` lines 6, 15-30, `scripts/README.md` lines 19, 258-262, 772, `CLAUDE.md` line 330, `0156` lines 25 and 29. Survivors, by reason: `0156`'s "NOT COMPACTED" note and its `message` (the body, true); `0150-store.R` line 31, `CLAUDE.md` lines 322 and `scripts/README.md` line 361 (cred 0.8.1's compacting update); `CLAUDE.md` 270, `scripts/README.md` 290, 323, 351 and `0154` line 87 ("every document" of the store, not of a report); `scripts/README.md` line 774 (the harvest, "Widening the harvest to all documents is open work"); `0153` line 528 (the `--all-docs` help string, true); `planning/backlog.md` 113, 273, 958, 1157-1158 (history and the move's own description); `CLAUDE.md`'s synced convention blocks (`/compact-prep`, compaction of the session); `data-raw/site_gradient_check.R` (a function named `compact`), `data/rag_priorities.gpkg`, `research/bull_trout_redds.md` and `research/grayling_spawning.md` (substrate compaction), `scripts/wf_farm_priority.js` (a "compact" target form).

## Declined, for a later issue

The `deleted` guard at `collection_reports()` (0153) is an unreached skip too: the fake's collection listing never serves trashed children, and serving them there changes the meaning of cases (u) and others. Named in the PR body.

## Found by the review

- Round 2: `DOC_RE` (0153) reads an `.xlsx` or `.docx` href as `.xls` or `.doc` (alternatives not longest first, no terminator); pre-existing, outside #380's text-and-test remit, filed as [knowledge#399](https://github.com/NewGraphEnvironment/knowledge/issues/399). #380's prose names it rather than claiming every data file is attached.

## The review (`/code-check branch`, 4 rounds)

Rounds 1 to 3 each found a prose claim about what `0153` attaches that was short of the pipeline (DOC_RE -> select_docs -> file_report -> attach): "exactly one PDF" and "every other PDF" (round 1); the .xlsx/.docx read, the policy comment's Extra sentence, the tiny and fetch-fail branches (round 2, #399 filed); select_docs()'s third branch and "every document" against the extensions DOC_RE finds (round 3). Rounds 2 and 3 each found a defect in prose an earlier round had reworded, so round 4 was the enumeration: 31 prose members built from the diff, each walked against the code, every quantifier tested; Clean. No code or test defect in any round; the new assertions were proved red by restoring each defect (Red proofs, above).

## Errors Encountered

| Error | Resolution |
|-------|------------|
