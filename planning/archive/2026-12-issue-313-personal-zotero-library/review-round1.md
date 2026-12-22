# Code-check round 1 (branch, #313)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows skipped), and from the rest "Test the
  cold/create path of idempotent code, not just the warm no-op", "Documentation Staleness", and the `## Security`
  headings "Process Visibility", "Secrets in Committed Files", "Firewall Defaults", "Credentials". The other 25
  headings outside Mechanisms not read (no YAML, URL, PDF, spreadsheet, dispatch or pluralisation code in the diff).
- code-check-r.md: no heading read; the diff holds no R. (The one near miss, "Copy a live SQLite database with its
  `-wal`", is about `db()`, which the branch does not change.)
- code-check-shell.md: no heading read; the diff holds no shell.
- code-check-spatial.md: no heading read; the diff holds no spatial code.

Index, diff and changed files read from file.

## The account token against what it guards

`ACCOUNT` (scripts/0270-habitat-collection-build.py, `personal_library()`) is PBKDF2-SHA256 of `str(value)` of the
one `settings` row `setting = 'account' AND key = 'userID'` of the guarded database copy. What the guarded code reads,
in the triage (`items()` on the personal library) and in 0276 (`sat_files()`, `do_copy()`, `do_upload()`):

| read by the guarded code | from | covered by the token? |
|---|---|---|
| the user library's libraryID | `libraries WHERE type = 'user'` of the same copy | indirectly: one user library per database, and the copy is the one whose `userID` was hashed. Local data kept from an earlier account through an account switch would pass (Zotero asks; not probed) |
| the personal items, their fields and attachment rows | the same database copy | yes, to the extent above |
| stored files (`linkMode` 0/1) | `storageHash` (triage); bytes under `~/Zotero/storage/` re-checked against `storageHash` (0276) | yes: the recorded md5 is in the database |
| the base attachment folder | `base_attachment_path()`: the first `~/Library/Application Support/Zotero/Profiles/*/prefs.js` (unsorted glob) holding `baseAttachmentPath` | **no**: machine-local, and with two profiles the glob order picks it |
| linked files' existence and bytes (`linkMode` 2) | the file system, through `attachment_file()` | **no**: Zotero records no md5 for a linked file, so the bytes read are the only evidence, and which files resolve depends on the machine |

So the token settles "this database is the account's library", and the rows also depend on two inputs it does not
cover: the base folder and the linked-file tree on the machine running it. Findings 1 and 3 are those inputs; finding
2 is about the token itself.

## Findings

- **[severity: fragile]** data-raw/zotero_library_triage.py:157-175 (`items()`), :340-345 (the unfound count) —
  A linked file that does not resolve is read as no file, and the run proceeds and writes. Script rows are rewritten
  in full each run, so on a machine where the linked-file tree is absent or the base folder differs, the personal
  rows change silently: match kinds fall from `pdf_md5` to `title`/`none`, script `present` rows go undecided, and
  `central_file` goes blank, which `held()` counts as held (`"" in ("same", "")`), so a `part`/`none`/`other` row
  reads as held. Measured by running the script's `main()` with `base_attachment_path` stubbed to `None` and `OUT`
  pointed at a scratch copy (nothing under `data/` written): 172 of the 868 personal rows changed, 3 became
  undecided, exit 0; the only signal is the line "177 linked files resolve nowhere on this machine". The same
  direction already applies on this machine to one row: `user,AWQ4PUVF` (triage line 381) reads `central_file`
  blank only because its linked PDF (attachment `DBFD76TB`) is the one of 177 that resolves nowhere, so it counts as
  held without anyone knowing whether the central copy `RHKW5Y3X` holds that file; `research/zotero_libraries.md`'s
  "the central library holds every file of every `present` row that is worth keeping" rests on it. A read that could
  not resolve is a third state beside "file" and "no file"; refusing a write (or at least `--check` passing) when
  `unfound` is non-empty and differs from what the file was written with, or carrying an unresolved file as its own
  `central_file` value, would keep the rows from describing the machine instead of the library.
  - **Rule:** code-check.md "A guard that fails toward pass" ; code-check.md "A proxy is not the property"

- **[severity: security]** scripts/0270-habitat-collection-build.py:189-193 (`ACCOUNT_SALT`, `ACCOUNT`) — The
  comment, the triage docstring, CLAUDE.md and research/zotero_libraries.md say the account id "is in no tracked
  file" because only a slow hash of it is. The input is a Zotero user id, a sequential integer from a space of the
  order of ten million, and the salt is fixed and tracked beside the hash, so the hash is reversed by enumeration:
  one guess took 0.158 s on one core here (600,000 rounds), so 10^7 guesses is about a day on this machine's cores
  and much less on a GPU. The tracked value therefore publishes the id to anyone who spends that, which the repo's
  rule (no account id in any tracked file) is meant to prevent, and the docs claim the opposite. If that matters,
  the expected value has to stay out of the tree (an untracked local file or variable the guard reads, refusing when
  it is absent); a stronger hash of the same input cannot fix it. The value is already in the branch's pushed
  commits, so a change would also need the history question decided.
  - **Rule:** none

- **[severity: fragile]** scripts/0276-zotero-libraries-merge.py:1283-1288 (`sat_files()`), with :1336-1358 (`carry()`)
  and :1566-1578 (the triage write) — A personal item's linked file that `attachment_file()` cannot find is dropped
  from the item's files without a word, so a `copy` or `upload` row with a blank `files` cell carries whatever did
  resolve (possibly nothing), `carry()` returns done, the note "Merged ... from the personal Zotero library" or "File
  carried" is posted, and a `copy` row's triage verdict is rewritten to `hand` `present` "merged into the central
  library ... (#295)" although the file was never uploaded. A named key in `files` that does not resolve is refused
  by `chosen()`, so only the blank-cell (every file) case is open. The live run did not hit it: in
  scripts/logs/zotero/20261221_0276_personal_live.txt every `copy` and `upload` row shows a held, uploaded or
  existing attachment except `RCTEYLHY`, a webpage whose triage row has no file (pdfs 0, `central_file` blank). It
  is open for any later personal row, or a rerun of a not-yet-done row, on a machine without the linked-file tree,
  which the docstring's "run where ... signed in to the account" does not exclude. Counting the item's linked
  attachments and refusing the row when any does not resolve would close it.
  - **Rule:** code-check.md "A guard that fails toward pass" ; code-check.md "Written data outlives the fix"
