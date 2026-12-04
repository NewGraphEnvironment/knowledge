# Code-check round 2 (#306, batch 31)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped); under
  "Rules that stand alone", "A preview flag is only safe if it previews" (0270's dry-run path); 24 of its other
  H3s outside Mechanisms not read (none names a tool or shape the diff uses).
- `code-check-r.md`: 0 of 136 headings read; the diff has no R.
- `code-check-shell.md`: 0 of 77 headings read; the diff has no shell.
- `code-check-spatial.md`: 0 of 101 headings read; the diff has no spatial code.

Also run: `python3 data-raw/zotero_upload_check.py` (Python 3.9.6): 15 of 15 passed. I read 0275's and 0276's calls to
`upload()`: both refuse anything but `uploaded` or `exists`, and both refuse an md5-less attachment on their next run.
I also checked the appended verdicts row (it sits at the end of the file, its quoting is valid, and it ends in a
newline). The host labels in `planning/active/` and one log under `scripts/logs/rag/` match the precedent in 116
files of `planning/archive/` and `scripts/logs/` on main, which the repo's rules allow there, so I did not flag them.

## Findings

- **[severity: fragile]** `scripts/0153-reports-to-zotero.py:312-322` (`upload()`): a failed registration (step 4)
  is read back and, finding no md5, trashed at once. That holds only while a failure means the server never
  registered the file. A gateway 502 or 504 (only 503 is retried by `api()`), or a connection dropped after the
  request was sent (`RemoteDisconnected`, `ConnectionResetError`), leaves the registration unresolved: the backend
  may still be processing it. The read-back can then land before the registration commits, and `trash()`'s own read
  as well, so the PATCH `deleted: 1` goes through and the registration then completes on an attachment already in
  the trash. The result is a landed upload in the trash. In `0270` a rerun uploads again, which md5 dedup makes
  cheap. In `0153` the report's only PDF sits in the trash while `numChildren` counts it, so the report is never
  re-filed (#334's stranding). This is round 1's class (an unknown state read as "no file"), one axis over: round 1
  handled a read-back that fails, not one that succeeds too early. The case is narrow (a slow registration plus a
  gateway timeout or dropped connection), and the earlier steps are unaffected: after a failure at authorization or
  S3, registration was never sent, so trashing is safe there. One fix: treat a registration-step failure other than
  a definite 4xx as unknown, as the UNREAD path does (leave the attachment for 0270), or wait before the read-back
  on that step only. Case (c) of `zotero_upload_check.py` uses a plain 500, so it cannot reach this.
  - **Rule:** code-check.md "Zero-length, empty, and unset are three different things"

index, diff and changed files read from file
