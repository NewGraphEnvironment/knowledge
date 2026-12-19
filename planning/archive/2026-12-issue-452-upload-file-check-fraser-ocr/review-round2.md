## Checklist read

- `code-check-python.md`: in full.
- `code-check-r.md`: read by heading. Read: "Tests that silently do not run", "testthat counts an uncaught error under `error`, not `failed`", "A database driver's value is not a base R type", "A `for` loop that builds `aes()`", "`paste()` with a zero-length argument returns length ONE", "Under `R CMD check`, tests run from a temp dir", "`dbConnect(SQLite(), path)` CREATES the file", "`match()` treats NA as a matchable VALUE", "`expect_message(expr, regexp)` checks only the FIRST condition", "`data.frame()` recycles a scalar", "`tempfile()` lives in the session tempdir", "A `pkg::` call in a test", "testthat 3e `expect_message()` returns the condition", "`ifelse()` with an all-NA test", "Copy a live SQLite database with its `-wal`". The rest were not read.
- `code-check-shell.md`: no heading read (the diff has no shell code).
- `code-check-spatial.md`: read by heading. Read: "A GeoPackage is a SQLite database", "The same leak reaches R and OGR SQL". The rest were not read.
- `code-check.md`: read by heading. Read: the prose of all H3 under `## Mechanisms` (tables and evidence skipped), "A preview flag is only safe if it previews", "Documentation Staleness". The rest were not read.

index, diff and changed files read from file

## Findings

- **[severity: fragile]** `CLAUDE.md:361-363` -- The sentence covers two cases, "A synced row whose file has not downloaded, or whose older file is still on disk (`syncState` 1 or 4)", and then says of both: "without that, cred leaves the PDF out and names its citation key only in a warning after the run." That is false for the second case. With the older file on disk, cred 0.17.0 finds `file.exists()` TRUE, so `crd_store_build()` ingests the old bytes and `crd_store_update()` matches the recorded md5 and keeps the document. Nothing is left out and no warning names the key. This is the silent case, and the sentence tells a reader that a missing warning means nothing went wrong. It came in with the round-1 rewording (round-1 change 1). `NEWS.md`, `scripts/0150-store.R`'s header and `R/zot_check_files.R` already say the old copy is read. Fix: add "and reads an older copy as it is, saying nothing" after the warning clause.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

Checked with no further finding:

- The ambiguous-key subquery against `.crd_zot_resolve_keys`: same library, trashed parents excluded, counted per key.
- The path resolution and attachment filters against `.crd_zot_attachments`.
- The `syncState` and `storageHash` statements against Zotero's source.
- The counts in `research/zotero_database.md`, re-measured on a copy of the database: all live group PDFs hashed and at state 2, and the hashless stored-file rows all at state 2 with no `md5` in the cached JSON.
- The new test file passes (13 expectations).
