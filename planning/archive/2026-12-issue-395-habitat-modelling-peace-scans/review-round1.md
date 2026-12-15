# Review round 1 of #395

## Checklist read

- code-check-python.md: in full (0275 is Python; no finding applies).
- code-check-r.md: headings read for `readr`/CSV, `tryCatch`, `utils`, duckdb and logging (about 12 of about 190 headings; the rest name tools this diff does not use).
- code-check-shell.md: headings read for `git`, `gh`, heredoc and `aws s3` (about 6 of about 100; the rest name tools this diff does not use).
- code-check-spatial.md: not applicable (no spatial code in the diff); index scanned only.
- code-check.md: the prose of every H3 under `## Mechanisms` (14 of 14: guard that fails toward pass, fixture, proxy, verification that reads its own output, guard scope, shared harness, restore the bug, shared working tree, wrapper exit, zero-length, probe broken, written data outlives the fix, serialization, one fact derived twice), plus "Documentation Staleness" and "A link to a repo-hosted artifact".
- index, diff and changed files read from file

## What was checked

- All 20 new `replace` rows: item/attachment/new-file mapping, page and word counts in each `why` against `pdfinfo` and `pdftotext` of the local OCR files (all 20 equal), and the 17 `peace_members.csv` notes against the live 0275 log's added-attachment order and the rows' old attachment keys (17 of 17 equal).
- 0275 paths the new rows use: `do_replace` (done when the named file exists and the old attachment is trashed), `do_patch` (exact field comparison; creators dicts, a string `dc:replaces`), `do_relabel` (done when the attachment's `parentItem` equals the value). Row order (relabel, patch, trash) is the order that re-runs as `done`; the no-op log shows 142 rows, 0 not done.
- The re-quoted research passage: 0280 splits quotes on `...`, so the leading ellipsis is handled; the 2026-12-14 research log row for line 141 is `verified_ocr`; status counts in both 0280 logs equal the 2026-12-06 logs (1,304 and 446 rows, same split).
- Store counts in NEWS and README (53 to 55, 208 to 209, 98 to 115, 511 to 514) against `20261215_0150_395_added_dropped.txt` and the update logs (equal; no drops).
- Logs searched for home paths, host names, credentials, addresses: none found except the two items below.

## Findings

- **[severity: fragile]** scripts/logs/rag/20261215_0150_395_{check_bull_trout_grayling,check_coho,check_habitat_modelling,check_peace,push_bull_trout_grayling,push_coho,push_habitat_modelling,push_peace,update_bull_trout_grayling,update_coho,update_habitat_modelling,update_peace}.log, line 2 of each (and lines 16, 18, 36, 103, 11 in some) — each prints the macOS per-user temporary directory (a per-user temporary path, a machine- and user-specific local path) from duckdb's "keeps downloaded extensions and secrets in a temporary directory" notice. No earlier committed log carries a per-user temporary-directory path (earlier ones show only a generic `/tmp/Rtmp...`), so this is the first of its kind in a public repo, and the findings text says the plan read the new logs for "host names and home paths" before committing. A local path of this kind is what CLAUDE.md's public discipline excludes ("home paths"); replace the path with the same generic form earlier logs use before the logs are pushed.
  - **Rule:** none
- **[severity: fragile]** planning/active/progress.md:344, 348, 350 (diff-file line numbers 349, 353, 355 of the "Resume" block) — the resume block names the owner's checkout by a home-relative path (a home-relative checkout path) and a sibling worktree path (a relative path), a local path in `planning/active`, which CLAUDE.md holds to "no client or project identifiers and no home paths" from 2026-10-16. The author's findings record the public sweep's `local_path 2` baseline as coming from this block, so it is known and unchanged, but it is still in tracked public text and will move to `planning/archive/` as it stands. Delete or generalise the block before archiving.
  - **Rule:** none

## Not findings (checked and held)

- `data/zotero_attachment_verdicts.csv` rows 124 to 150: every row parses; each `why` states what 0275 does; the rewritten `JXYDYBQF` row says what the new rows do and no longer says the other two items stay.
- `research/grayling_movements.md:141` and its header date: consistent with the re-verification logs.
- `NEWS.md`: every figure matches the logs and the verdict rows.
