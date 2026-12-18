# Findings — Backlog move 53: a build checks an upload's file is on disk; fraser's 68 scans OCRed (#452)

## Issue context

Move 53 of `planning/backlog.md` (state `open`, no earlier work). Members: #440 (batch 72) and #437 (batch 73).

- #440: in #374 a PDF attached through the Web API (`0153`'s `attach()`) reached the local Zotero as an attachment row
  with no file for over an hour; the cred build run in between left it out and printed only "Ingesting N PDF(s)".
  Proposed: add `0153` to CLAUDE.md's "build only once Zotero has synced it" and check each uploaded attachment's file
  exists under `~/Zotero/storage/<attachment key>/`, or have `0150 ACTION=build|update` list the absent ones.
- #437: 68 PDFs of `fraser`'s build list have no text; 62 are the only PDF of their item (33 farmed). Route: `ocrmypdf
  --deskew`, `0275` `replace` rows (move 39's), `0150 ACTION=update STORE=fraser`, check, push, `data-raw/store_key_map.R`,
  `0154`. The 68 are listed in the issue body with item, citation key and attachment key.

## Read at plan time (2026-12-18, origin/main 786f5290)

- `scripts/0150-store.R` (270 lines): `collection_keys()` reads a cred snapshot of `zotero.sqlite` and returns citation
  keys of live PDF attachments; it already lists "members left out" (no key, no live PDF) but never looks at the
  file. A build over an existing store lists what it dropped (`doc_origins()` before and after); a first build has
  nothing to compare, which is the #374 case.
- Move 50's edit of the script (PR #446, logs sanitized) merged 2026-12-16.
- cred's open issue on a skipped PDF ("A build skips a PDF whose file is missing locally without naming it") is
  open; cred 0.17.0 is installed here.
- `ocrmypdf` and `tesseract` are installed on this machine, and `~/Zotero` is here.
- Move 39's archive (`planning/archive/2026-12-issue-395-habitat-modelling-peace-scans/README.md`) is the worked
  route: 20 scans OCRed, 27 rows applied, four stores updated and pushed, its checks read `changed` for kept documents
  whose items were edited after their record.
- `fresh` and `link` installs are stale here (0.57.1 -> 0.61.2, 0.78.1 -> 0.112.2) but nothing in this move uses them.

## Errors Encountered

| Error | Resolution |
|-------|------------|
