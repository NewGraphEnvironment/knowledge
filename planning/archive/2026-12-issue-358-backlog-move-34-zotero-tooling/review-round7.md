## Checklist read

Read: the fix commit d4043598 (`git show HEAD`; same content as the r7diff.txt in the scratchpad);
`data-raw/zotero_upload_check.py` in full around the change (docstring case list lines 1-72, `Fake`
including `urlopen`'s `s3` modes, `install()`, `report()`, `doc_attachment()`, `run_main()`,
`live_docs()`, cases (u)-(ae), `CASES` and the `__main__` loop); `scripts/0153-reports-to-zotero.py`
`file_report()` (lines 421-472), plus the `trash()` and `upload()` docstrings. code-check.md headings
from the ck4 index. Index, diff and changed files read from file.

## What was checked

1. **The new sub-case of (w) does what its entry claims.** `Fake({"s3": "http"})` makes
   `Fake.urlopen` raise `HTTPError 403` for the S3 PUT, so `attach()` returns `s3-403; attachment
   <key> trashed` (the new attachment, not the pre-existing empty one). Run directly, the
   sub-case's 0153 output reads `FRAN 102: K0000001 (re-filed, 0 already held) | 0/2 attached ...
   [s3-403; attachment K0000003 trashed, s3-403; attachment K0000004 trashed]`, and afterwards
   the empty attachment `K0000002` (`report_102.pdf`) is live (`deleted` unset) while the two
   attachments the failed uploads created are trashed. So the re-file is attempted, both uploads
   fail at S3, and the assertion `not fake2.items[empty2]["data"].get("deleted")` checks the
   pre-existing empty attachment of that name, as the comment says. This matches
   `file_report()`: the empty-attachment trash runs only when `r in ("uploaded", "exists")`.
   The docstring's (w) entry ("the empty one trashed once the file of its name lands") is now
   tested in both directions; the label is a summary of the first half and claims nothing the case
   does not test.
2. **`install()` cannot leak.** It rebinds `z.api`, `z.fetch`, `urllib.request.urlopen` and
   `z.report_page`. Every later case (x, y, z, aa, ab, ac, ad, ae) calls `install()` with its own
   fake first, and the `__main__` loop restores `urllib.request.urlopen` in `finally` after every
   case. The per-run state (`hide_once`, `after_listing`, `pending`, `fill`) lives on the `Fake`
   instance, and `fake2` is discarded. A second `install()` inside one case is the same pattern
   every case already uses, so no state carries forward.
3. **`python3 data-raw/zotero_upload_check.py`**: 31 of 31 passed.
4. **Mutation (in a detached worktree, removed afterwards):** `file_report()`'s
   `if r in ("uploaded", "exists"):` was replaced by `if True:`, so each empty attachment of a
   document's name is trashed whatever the upload's outcome. Result: `FAIL (w) ... trashed the
   empty attachment after a failed upload`, 30 of 31. The guard fires, and only (w) catches it.
   The script read the copy's 0153 (the failure appeared only in the copy). The worktree was
   removed and the main tree is clean.
5. **The (u)-(ac) and (ae) sentence:** `run_main` is called by u, v, w, x, y, z, aa, ab, ac and ae.
   (ad) calls `z.report_page` directly and does not call it. The sentence now matches.

Observation (not a finding): the sub-case does not itself assert that the upload failed (for
example `"s3-403" in out2`), so a change that stopped the re-file being attempted would pass this
assertion without testing anything. The first half of (w) and case (u) would fail in that case,
and the mutation above shows the assertion fires on the defect it targets, so I am not raising
it as a defect.

## Clean
