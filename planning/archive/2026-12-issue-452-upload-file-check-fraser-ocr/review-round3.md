## Checklist read

- `code-check-python.md`: in full.
- `code-check-r.md`: read by heading. Read: "A database driver's value is not a base R type", "`paste()` with a zero-length argument", "`dbConnect(SQLite(), path)` CREATES the file", "`match()` treats NA", "`expect_message(expr, regexp)` checks only the FIRST condition", "`tempfile()` lives in the session tempdir", "A `pkg::` call in a test", "`ifelse()` with an all-NA test", "Copy a live SQLite database with its `-wal`", "Under `R CMD check`", "`$` on a list", "`nzchar(NA)`", "Base name shadowing", "testthat counts an uncaught error", "Tests that silently do not run", "`expect_message(regexp = \"...$\")`", "`normalizePath()`", "A `function(...)` mock". 118 of 136 headings not read.
- `code-check-shell.md`: no heading read (the diff has no shell code). 77 not read.
- `code-check-spatial.md`: read by heading. Read: "A GeoPackage is a SQLite database", "The same leak reaches R and OGR SQL". 99 of 101 not read.
- `code-check.md`: read by heading. Read: the prose of all 14 H3 under `## Mechanisms` (tables and evidence skipped), "A preview flag is only safe if it previews", "Documentation Staleness", "An ordered dispatch", "An assertion that matches an interpolated value". 21 of 39 not read.

index, diff and changed files read from file

## Findings

The code is clean: I found no defect in the query or the stop rule. Two sentences in the docs are false.

- **[severity: fragile]** `CLAUDE.md:362-363`, `NEWS.md:3`, `scripts/0150-store.R:29-30` and `:194` -- "cred leaves an absent PDF/file/one out, naming its citation key only in a warning after the run" is stated for both `build` and `update`. It is false for an `update` of a document the store already holds. `crd_store_update()` (cred 0.17.0) keeps that document (`keep_old`; only `removed` and `replaced` rows are dropped, and `replaced` needs the file present) and names it in a `Keeping N stored document(s) whose file cannot be read on this machine` message before it ingests, with no warning. The warning-and-leave-out path is `!here & !stored` only (and every absent file on a `build`). The function's own override message says the opposite of these four sentences ("an update keeps a document it already holds"). This hits earlier change 4: that round split absent from older copy, and the same sentence still joins build with update. Fix: "a build leaves an absent PDF out (an update keeps one the store already holds, and leaves a new one out)".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `scripts/README.md:357-358` -- "After a Web API write (`0153`, `0270`, `0275`) this covers a row that has synced, not one that has not". A row can have synced and still not be covered: synced between the upload's item creation and its file registration, it is hashless at `syncState` 0, so it is named `(no file Zotero would download: passed)` and the run goes on. The behaviour is accepted and is stated in the function header and `research/zotero_database.md`; this sentence, written for exactly the post-upload case, claims more than they do. Fix: add "or one synced before its upload finished, which passes as a stub".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Mechanism behind the earlier findings

Two shared assumptions.

1. **A sentence with two branches stands for a table with more.** What happens depends on action (build / update) x whether the store already holds the document x file (current / older / absent) x whether Zotero expects a file. Each sentence names some axes and gives the consequence of one cell to all of them. Rounds 1 and 2 split older from absent; build from update (finding 1) and synced from registered (finding 2) are the axes still joined.
2. **The guard re-derives cred's selection in its own SQL and path code.** I compared the two against the installed cred: library, trashed parent and attachment, linkMode, content type, key shared within a library, and path resolution all agree. They differ only in cred's md5 de-duplication of one item's PDFs, which cannot touch an absent file. No finding from this one.

### Sentences the diff wrote or changed

| place | what it says | verdict |
|---|---|---|
| `CLAUDE.md:359-361` | wait for the file as well as the item after `0275`/`0270`/`0153` | true |
| `CLAUDE.md:361-362` | a synced row not downloaded, or older copy at 1/4, stops and is named | true with the stub sentence that follows |
| `CLAUDE.md:362-363` | without the guard cred leaves an absent PDF out, warning after the run; reads an older copy, no warning | first half false for a held document on update (finding 1); second half true |
| `CLAUDE.md:363-365` | stub passed, override passes the rest; hash written only on download/upload | true |
| `CLAUDE.md:418` | wait for `0270`'s writes and their files | true |
| `scripts/README.md:352-355` | stops on a PDF not downloaded; names every absent or old one before cred reads | true |
| `scripts/README.md:355-357` | stub and linked file passed; override for the rest | true |
| `scripts/README.md:357-358` | covers a row that has synced | too wide (finding 2) |
| `scripts/README.md:358-359` | `ZOTERO_DIR` for check and cred | true (build and update) |
| `scripts/README.md:686` | `0150` stops on a file not downloaded | true, stubs being uploads that failed |
| `0150` header `:28-30` | cred leaves an absent one out; reads an older copy | finding 1 |
| `0150` header `:31-32` | override; `ZOTERO_DIR` | true |
| `0150` comment `:194` | cred leaves out a missing PDF and says so only at the end | finding 1 (held document on update) |
| function header `:1-3` | the post-upload case: cred leaves it out, warns after the run | true for that case (a new document) |
| function header `:6-8` | cred's row set; shared key left out, cred warns | true |
| function header `:10-17` | two stop cases; stub rule; hash | true |
| function header `:19-20` | what is not seen | true |
| function messages `:65-76` | stub / older / stop / override lines | true; "no file Zotero would download" is wrong only inside the accepted pre-registration window |
| `NEWS.md:3` | names every build-list PDF not on the machine; cred behaviour; stub; override; `ZOTERO_DIR` | cred clause is finding 1; rest true (state 5 and pre-registration are the accepted limits) |
| `research/zotero_database.md:71-82` | row before file; hash; states; hashless stored rows | true (counts verified in round 2, not re-measured here) |
| `research/zotero_database.md:84-86` | `0150` passes hashless 0/2 absent; stops 1/4 either way; 0/2 window | true |
| `research/README.md` row | what the file covers | true |
| test comments | fixture description, parent items | true. The test name at `:79` says "linked files" but its call asks for no linked file (test 1 does check the linked row is marked passed) |

### Cases of the guard's rows

Run through the function (stored and linked rows give identical verdicts). "stop" also means `ALLOW_MISSING_FILES=TRUE` passes it.

| file | hash | `syncState` | guard | cred without the guard |
|---|---|---|---|---|
| present | either | 0, 2, 3 | silent | reads the local file (update: keeps or replaces by md5) |
| present | either | 5 | silent (accepted) | reads the local file |
| present | either | 1, 4 | stop, "older file" | build reads the old copy; update keeps it if the md5 matches, else puts the old copy over the stored one |
| absent | yes | 0-5 | stop | build: out, warning. update, held: kept, message. update, new: out, warning |
| absent | no | 0, 2 | named, passed | same as the row above |
| absent | no | 1, 3, 4, 5 | stop | same as the row above |

Key: unique in the group library: the table above, whether or not another library also has it. Shared by two live items in the group library: guard silent, cred reads none and warns (an update drops any document it held for them, and `0150` lists the drop). Only in another library: not reachable, since `0150` takes its keys from group collections.
