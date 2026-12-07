## Outcome

Five follow-ups that #358's review left alone are fixed, all in scripts, a data-raw check and docs. `0156`'s header no longer says the store is compacted (its body deliberately does not compact it). `0153`'s header, "WHY" docstring, policy comment, `scripts/README.md` and `CLAUDE.md` say what the default attaches (every data file the page lists and one PDF chosen as the main report; the other PDFs and `.txt` files are left out; `--all-docs` attaches every document the page lists), what a new item's Extra lists, and the size cap. `collection_reports()` skips a top-level attachment or note, matching `data-raw/store_key_map.R`'s SQL; the two definitions are matched by a note, not shared. In `data-raw/zotero_upload_check.py` the fake can serve trashed children (`serve_trashed`, off by default) so case (g) reaches `0270`'s `deleted` skip, case (w) asserts `s3-403` and `0/2 attached`, and new case (af) holds a standalone attachment carrying a report id to be no parent. What we learned: the review found `DOC_RE` reading `.xlsx` and `.docx` hrefs as `.xls` and `.doc`, which no claim in #380's prose could be true beside; it is filed as knowledge#399. The `deleted` guard in `collection_reports()` is an unreached skip of the same kind as (g) and is left for a later issue.

## Measurement

The upload check went from 31 of 31 to 32 of 32. Each new or changed case was proved by restoring its defect in a detached worktree: removing 0270's `deleted` skip fails (g); `{"s3": "url"}` in place of the 403 fails (w) on the new assertion and passes the old one; (af) fails on the unmodified `0153` in both sub-cases and again with the attachment and note filter removed. `/code-check branch` ran four rounds, each finding prose claims short of the pipeline (DOC_RE, select_docs, file_report, attach) and no code or test defect; rounds 2 and 3 each found one in prose an earlier round had reworded, so round 4 was an enumeration of 31 prose members, each walked against the code, and was clean.

## Evidence

`findings.md` (red proofs, the facts the wording rests on, grep survivors) and `review-round1.md` to `review-round4.md`, `review-verdict.md`.

Closed by: the pull request for branch 380-follow-ups-from-358-s-review-two-stale-h
