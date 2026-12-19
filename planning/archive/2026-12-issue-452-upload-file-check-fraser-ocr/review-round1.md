## Checklist read

- `code-check-python.md`: in full.
- `code-check-r.md`: read by heading. Read: "A database driver's value is not a base R type", "`paste()` with a zero-length argument returns length ONE", "Under `R CMD check`, tests run from a temp dir", "`dbConnect(SQLite(), path)` CREATES the file", "`expect_message(expr, regexp)` checks only the FIRST condition", "`tempfile()` lives in the session tempdir", "A `pkg::` call in a test", "testthat 3e `expect_message()` returns the condition", "`ifelse()` with an all-NA test", "Copy a live SQLite database with its `-wal`". 123 headings not read.
- `code-check-shell.md`: no heading read (the diff has no shell code). All not read.
- `code-check-spatial.md`: read by heading. Read: "A GeoPackage is a SQLite database", "The same leak reaches R and OGR SQL". 96 headings not read.
- `code-check.md`: read by heading. Read: the prose of all 14 H3 under `## Mechanisms` (tables and evidence skipped), "A preview flag is only safe if it previews", "Documentation Staleness". 23 headings not read.

index, diff and changed files read from file

## What the guard's token stands for, against what cred reads

The token is: the key list from `collection_keys()`, the library id, `zotero_dir`, and per row "is the file there" plus "`storageHash` / `syncState` say a file is expected". Compared with the installed cred 0.17.0 (`.crd_zot_resolve_keys`, `.crd_zot_attachments`, `.crd_zot_pdf_sources`, `crd_store_build`, `crd_store_update`):

| input cred reads | covered by the check? |
|---|---|
| library the keys resolve in | yes |
| trashed parent, trashed attachment, web link, content type | yes, same filters |
| path resolution (`storage:`, linked path, `zotero_dir`) | yes, same rule |
| file exists | yes |
| file is the CURRENT one (`syncState` of a row whose file is present) | **no**, finding 1 |
| key matching more than one item in the library (cred reads none of them) | **no**, finding 2 |
| file readable (`crd_store_update()` treats an `md5sum` failure as missing) | no; not filed, no route to it found |
| md5 de-duplication of an item's PDFs | not needed for absent files (cred does not de-duplicate them) |
| the database as it is when cred takes its own, later copy | no; the gap is seconds, not filed |
| rows not yet synced; row synced before its upload finished | no; documented and accepted |

## Findings

- **[severity: bug]** `R/zot_check_files.R:44` — only absent files are considered (`att <- att[!file.exists(file), ]`), so a row whose download is still owed but whose OLD file is on disk passes with no line. That is the normal shape of `syncState` 4: Zotero's `_checkAttachmentForDownload` sets `fileExists ? "force_download" : "to_download"` (`syncLocal.js`), and conflict resolution sets force-download with the local file present too. So when an attachment's file is replaced in place (same attachment key, edited or re-uploaded on another machine) and the metadata has synced but the file has not, a build or update reads the old bytes and records the item's new version. Confirmed with a made-up database: a present file at `syncState` 4 gives zero rows listed. Consequences: `CLAUDE.md:361` ("A synced row whose file has not downloaded stops `0150 ACTION=build|update`, which names it"), `scripts/README.md:352` and `:685` are false for this case. `R/zot_check_files.R:13` ("a new row waiting for its file has none (syncState 1, or 4 for a replaced file)") points the wrong way: an absent row at 4 is not something that code path produces (a new row is 1), so the `FORCED01` fixture does not cover the real state-4 case. Fix: also list and stop on a present file whose row is at `syncState` 1 or 4 (no live group PDF is in either state today, so it would not stop a current build), with an override message that says such a file IS read, in its old form.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** `R/zot_check_files.R:6` and `:22-33` — "The rows are the ones cred ingests for a citation key" does not hold for a key carried by more than one live item in the library. `.crd_zot_resolve_keys` leaves such a key unresolved, so cred reads none of its files, while the guard queries by key value and lists all of them; an absent one stops the run with "let Zotero finish syncing", which cannot clear it, and `ALLOW_MISSING_FILES=TRUE` then waives every other absent file along with it. Confirmed with a made-up database (two items, one key: both listed, run stops). The group library holds no duplicate key today, so nothing stops on it now. Fix: drop keys that match more than one item before the stop (or name them as ambiguous).
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** `research/zotero_database.md:81` — "Every hashless row then in the database (... live or trashed) read `syncState` 2" is false. A read-only copy of the database also holds hashless linked-file and web-link rows (`linkMode` 2 and 3) at `syncState` 0. The statement is true only of hashless stored-file rows (`linkMode` 0 and 1); say so, since the sentence is the measured basis for the stub rule.
  - **Rule:** none
