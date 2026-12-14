# Code-check round 2 of #407 (`0153 --top-up`)

## Checklist read

- code-check-python.md: in full.
- code-check-shell.md: headings on `curl`/HTTP redirects, `pipefail`, pagination ("A list read page by page repeats an item when the list grows between pages"), `gh`/API status handling; the rest (about 90 headings) not read: no shell in the diff.
- code-check.md: the prose of every H3 under `## Mechanisms` (fourteen), plus "A preview flag is only safe if it previews", "Written data outlives the fix" and the guard-scope headings; the other `Rules that stand alone` and `Security` headings not read.
- code-check-r.md, code-check-spatial.md: not read (no R, no spatial code in the diff).
- Ran `python3 data-raw/zotero_upload_check.py` in the worktree: 48 of 48 passed. Nothing in the worktree was edited.

## Findings

- **[severity: fragile]** scripts/0153-reports-to-zotero.py:506-507 (`child_files`) with 696-698 (`top_up_report`) and `trash()` 373 — a live attachment with no `md5` is read as "an empty attachment of this name", and is trashed once the name's file lands. "No stored md5" stands in for "a failed upload's residue", but it also holds a live linked-URL attachment or a link a person titled with the document's name (no `filename`, `md5` never set), and an attachment a desktop client created whose file has not synced yet. `trash(k, empty_only=True)` guards only against a file that has landed (`md5`), not against the item being a link or not an upload residue. Before the top-up this ran only on a parent with no stored file (#334 re-file); the top-up runs it on every filed parent in the shared library, so a person's link to the same document would be moved to the trash (recoverable, but silent, and the log prints "trashed empty <key>" with no mention that it was a link). A cheap guard: put a key in `empty` only when its `linkMode` is `imported_file` or `imported_url`, or leave a link in place and say so.
  - **Rule:** code-check.md "A proxy is not the property"

Everything else read with fresh eyes holds:

- `probe_size`/`classify`: 403/404/410 are `dead`, 416 is `tiny` (0 bytes), 429, 5xx, timeouts and other errors raise and read `unreachable`; every failure ends in a skip (the safe direction), never an attach. A `-1` total reads `ok` with no size, and `attach()` re-checks the size after the download.
- `child_files`: a trashed child counts only when its `md5` is set; the live branch is unchanged; paging by `start` ends on a short page. `live_children()` (the re-file path) takes only the held names, so trashed copies do not change a re-file.
- `held_md5` is `{}` (not `None`) when the parent holds nothing, so the in-page md5 hold is active; `attach()` updates it only after `uploaded` or `exists`.
- `--codes`/`--reports` narrowing: `codes &= set(ids)` leaves nothing visited when the two name different codes, silently (no printed line); this is the stated behaviour, not a defect.
- The same parent in two collections (seen in the count log: one parent in two collections for the same report) is safe: the second visit reads the fresh listing and `child_files`, which hold the first visit's attachments.
- The dry run cannot see `held-as-` (needs the bytes), so its missing set can exceed what a live pass attaches; the README states that the live log's not-attached set is the comparison, which holds.
- scripts/logs/zotero/20261214_0153_top_up_count.txt, the script, the check and the two docs carry no host, home path or private link.

index, diff and changed files read from file
