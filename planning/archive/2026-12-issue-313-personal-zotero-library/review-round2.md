# Code-check round 2 (branch, #313)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped), and from the
  rest "Test the cold/create path of idempotent code, not just the warm no-op". The other headings outside Mechanisms
  not read (the diff has no YAML, URL building, PDF, spreadsheet, dispatch, pluralisation or secrets-handling code).
- code-check-r.md: no heading read; the diff holds no R ("Copy a live SQLite database with its `-wal`" is about `db()`,
  which the branch does not change).
- code-check-shell.md: no heading read; the diff holds no shell.
- code-check-spatial.md: no heading read; the diff holds no spatial code.

## The item-key check against what it guards

The check (data-raw/zotero_library_triage.py:317-322) is computed from two inputs:

- `mine`: the item keys of the `user` rows in data/zotero_library_triage.csv as read at the start of the run (`prior`),
  every verdict and `decided_by` included;
- `live`: every `items.key` whose `libraryID` is `personal_library(con)`'s, in the guarded database copy, with **no
  `deletedItems` filter** and every item type (child attachments, notes and annotations too).

It refuses when fewer than half of `mine` are in `live`, and is skipped when `mine` is empty (the first run).

| read by the guarded code | from | covered? |
|---|---|---|
| the personal libraryID | `libraries WHERE type = 'user'`, same copy | yes: the same value `live` is read from |
| the live top-level items, their titles and DOIs (`items()`) | same copy, **trashed items excluded** (`deletedItems`, line 150) | **partly**: `live` counts a trashed item as present, so a library whose items are in the trash passes (finding 1) |
| stored files' md5 (`storageHash`) | same copy | yes |
| the base attachment folder (`base_attachment_path()`, first profile `prefs.js` the glob returns) | the machine | no, but a wrong or missing base leaves linked files unresolved, which the `lost` stop catches (measured: base stubbed to `None` stops on 176) |
| linked files' existence | the file system, `attachment_file()` | no, but covered by the `lost` / `KNOWN_ABSENT` stop (measured: `KNOWN_ABSENT` emptied stops on `DBFD76TB`) |
| linked files' bytes | the file system | no, and nothing can cover it: Zotero records no md5 for a linked file. A linked file edited on disk moves its script row's match and `central_file` with no signal. Residual, not a finding |
| the central library | same copy | not the guard's subject |
| 0276's personal rows | the same copy; `personal_library()` at 0276:389 | 0276 does not run the item-key check. It is covered per row instead: `sat_item()` refuses a key that is not a live item of the user library, so under another account every personal row fails before any write. The comment at 0276:389 still says the call stops on another account (finding 2) |
| 0276's linked-file bytes at carry time | the file system | no: the md5 is the bytes read moments earlier in `sat_files()`, so `carry()`'s recheck agrees by construction, and nothing ties them to what the triage hashed. Residual |
| the first run (no `user` rows yet) | — | skipped by design: whatever account is signed in is recorded |

Measured by importing the triage script in a separate process, wrapping `z.db()` to edit only the temporary copy it
returns, and calling `main()` with `--check` (nothing under `data/` or Zotero written; `git status` clean after):
another account (the personal libraryID replaced by a group's) is refused, "holds 0 of the 868"; every personal item
put in `deletedItems` is **not** refused.

## Findings

- **[severity: fragile]** data-raw/zotero_library_triage.py:319 — The check's `live` set reads `items` with no
  `deletedItems` filter, while `items()` (line 150) drops trashed items, so the two halves of the guard are derived from
  different populations. A personal library whose items have been moved to the trash, which is how Zotero deletes and
  how a library is emptied before the trash is emptied, passes the check even though its error message names "the
  library was emptied" as a case it refuses. Measured as above: with every personal item in the trash the run
  reaches the write with 168 rows (only the group rows), the "personal library:" summary line disappears, and `--check`
  reports only "out of date"; a run without `--check` would drop all 868 personal rows, 326 of them `hand`
  (the 273 `keep` verdicts and the merged rows' records), with exit 0. After that, 0276's `check()` refuses every run,
  groups included, because its 56 personal rows have no triage row. Deriving `live` from the same population the rows
  are built from (exclude `deletedItems`, or take the keys `items()` returns for the personal library) makes the guard
  refuse this case. This hits round 1's change (1), the replacement account check.
  - **Rule:** code-check.md "One fact derived twice" ; code-check.md "A guard that fails toward pass"

- **[severity: fragile]** scripts/0276-zotero-libraries-merge.py:389 — The inline comment says
  `z70.personal_library(con)` "stops on another signed-in account". Since round 1's change (1) it only returns the user
  libraryID and checks nothing about the account (0270's own docstring now says so). No behaviour is wrong: under
  another account each personal row fails in `sat_item()` before any write. But the comment claims a guard at a place
  that has none, which is the kind of claim a later edit relies on, for example one that skips `sat_item()` for a
  `file` row. Left over from round 1's change (1).
  - **Rule:** code-check.md "A guard that fails toward pass" (a comment stating a property is an unexecuted claim)

Index, diff and changed files read from file.
