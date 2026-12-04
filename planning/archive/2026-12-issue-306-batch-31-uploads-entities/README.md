## Outcome

Batch 31 of backlog move 22 (#306): #286 and #278. `0153`'s shared `upload()` no longer leaves an empty attachment
after a failed upload. After any failure past the attachment's creation it reads the attachment back, and trashes it
only where no file can have landed (a failure at S3, or a 4xx); where the outcome is unknown (an unreadable read-back,
a 5xx or dropped connection at authorization or registration) it leaves the attachment, and `trash(empty_only=True)`
refuses one holding a file at its own read. `0270` trashes an empty attachment shaped like `upload()`'s own, named as a
stored PDF of the item and over an hour old, so a rerun clears one an earlier failure left. `crossref_item()` decodes
the journal name; the one group item holding `&amp;` (PCNQD8KE) was patched through `0275`. What was learned: the
Web API's `numChildren` counts trashed children while the children listing omits them, so `0153` re-files nothing
after a failed upload (filed as #334); and the four review rounds each found the same mechanism one axis over, a server
state read once taken as settled, which ended only on an enumeration of the 37 places the code infers server state
before a write. Batch 32 (#130, #290, #14) continues on its own branch with a fresh plan, per decision 3 in
`task_plan.md`.

## Measurement

- `numChildren` counts trashed children: two group items read 2 and 3 with one live child each; the children listing
  omits trashed children unless `includeTrashed=1` (2026-12-03). This turned the plan's feared second parent item into
  a stranded report (#334), and made the plan's test (g) green on the old code.
- One group item with an HTML entity in its journal name, title, volume, issue or pages, and no live PDF attachment
  without a stored file (read through cred 0.17.0's `crd_zot_snapshot()`).
- `0270` on the coho collection: dry run before the edits, dry run after and the live run are line for line the same
  (40 members, 21 additions; `exists 21 | member 61 | no-pdf 6 | pdf 55`), so the live run wrote nothing.
- `data-raw/zotero_upload_check.py`: nine of ten red on the code before the change, (g) green as measured; twenty of
  twenty green at the end, each case added in review failing on the code before its fix.

## Evidence

`scripts/logs/rag/20261203_*`

## Owed

- Mark move 22 done in `planning/backlog.md` with the PR link once merged (the move's row and its state cell).

Closed by: the pull request for branch 306-backlog-move-22-0270-s-uploads-and-entit
