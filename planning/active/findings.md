# Findings — research/zotero_database.md: re-verify against the Zotero and cred in use (#575)

## Issue context

**If we do it:** store builds rest on a check of how Zotero keeps its database now. **If we never do:** the file describes Zotero as read on 2026-10-31, and a change in how it writes would show first as a store missing papers.

Move 86 of `planning/backlog.md`, batch 105, which holds the detail. It waits on nothing: start it with `/planning-init <this issue>`. When the plan finds that it is more than one pull request's work, it carries the first piece and files each other piece as its own issue naming move 86, and places it nowhere in the backlog file.

The research-file check flags `research/zotero_database.md` for age: it was verified on 2026-10-31, with later readings to 2026-12-19. The cred installed is the version already measured (0.17.0, 2026-12-31), so Zotero is the likelier change: it was 10.0.7 at the first measurement (2026-10-31), the later logs do not name their version, and 10.0.11 is installed (2027-01-02).

- [ ] `data-raw/zotero_copy_check.R` rerun on the Zotero and cred installed, with its log, and the file names the Zotero version this time
- [ ] Each statement read against the scripts and the cred version it names, and against that log
- [ ] The live file's header bytes and a plain read-only open of it read by hand with Zotero open: the check's log does not show the first, and the check does not make the second
- [ ] What the file says of an attachment whose file has not arrived read again in the installed version's own sync code, which the check does not reach. Three scripts act on that reading, `R/zot_check_files.R`, `R/literature_verify.R` and `scripts/0270-habitat-collection-build.py`: if it has changed, the change to the code is filed as an issue of its own
- [ ] A current `**Verified:**` date, and `research/README.md`'s row agrees

Found by the backlog pass of 2026-12-31 (#572) and placed by the pass of 2027-01-02 (#580).

## Claims of `research/zotero_database.md`, and what settles each

Listed 2027-01-02, before any reading. Line numbers are the file's at 36cf4240. "Log" is this run's copy check,
"hand" the hand-read log, "code" a file and function read, "history" a dated account that is not re-measured.

| # | line | claim | settled by |
|---|---|---|---|
| 1 | 12 | Zotero 10 keeps the database in WAL mode, header bytes 18-19 `02 02` | hand |
| 2 | 12-13 | earlier versions used a rollback journal (`01 01`) | history; log (rollback fixture) |
| 3 | 13 | a commit sits in the `-wal` until a checkpoint | log (fixtures) |
| 4 | 14 | Zotero truncates the `-wal` to 0 bytes after a checkpoint | code (`db.js`) |
| 5 | 14-15 | so a sync moves the `-wal`'s mtime and not the main file's | code (`db.js`); hand (sizes, mtimes) |
| 6 | 17-18 | main file alone opens rw or ro, passes `quick_check`, reads 5 of 8 | log (fixtures) |
| 7 | 18-19 | an `immutable=1` read of the live file reads 5 too | log (fixtures) |
| 8 | 19 | which was cred's blind spot until 0.12.0 | history |
| 9 | 19-20 | `quick_check` cannot tell | log (fixtures) |
| 10 | 22-23 | the pair reads every row; no `-shm` needed; rw or ro; exclusive writer too | log (fixtures) |
| 11 | 25 | a plain read-only connection did not block | hand |
| 12 | 26 | under the rollback journal it did, on Zotero's exclusive lock | history; code (`db.js`) |
| 13 | 26-27 | the readers here copy, which keeps them off the live files in either mode | code (installed cred; repo grep) |
| 14 | 31-33 | what `crd_zot_snapshot()` does | code (cred) |
| 15 | 33-35 | build, update and check copy when the `-wal` holds anything, else read `immutable` | code (cred) |
| 16 | 35-37 | `crd_search()`'s fallback, its warning class, and a new key reading `NA` | code (cred) |
| 17 | 37-40 | `0150`'s `collection_keys()`: tries = 6, up to 6 times, 15 s apart | code (`0150`) |
| 18 | 39 | where its own copy tried 6 times | history |
| 19 | 39-40 | cred's own reads take 3 tries 0.5 s apart | code (cred) |
| 20 | 41-42 | `0280` reads the same way; its logs came out byte-identical (2026-12-06) | code (`0280`); history |
| 21 | 43 | `0270`'s `db()` stays, being Python | code (`0270`) |
| 22 | 45 | cred's guard has no `quick_check` and no journal check; neither found to matter in WAL mode | code (cred); history |
| 23 | 45-47 | an open journal exists only in rollback mode, which Zotero 10 does not use | code (`db.js`) |
| 24 | 49-50 | cred's guard reads every fixture's rows | log |
| 25 | 50-51 | it refuses a try written during the copy, and reads the later state after a checkpoint | log (interference) |
| 26 | 51-53 | stress: accepted, gave up, every accepted copy committed; read path | log (stress) |
| 27 | 53-54 | on the live database every guard read what a pair read did | log (live guards) |
| 28 | 58-60 | measured on the three guards of 2026-10-31, only `0270`'s remaining; cred's has all three | code (`0270`, cred) |
| 29 | 61 | without the `-wal`, 5 of 8 | log (fixtures) |
| 30 | 62-65 | without the stability check 6 of 2,862, with it 0 of 2,493; a write during a copy is refused | history; log (interference) |
| 31 | 66-68 | a stale `-wal` replays old pages (8 where 10) | history; log (checkpoint case) |
| 32 | 69-70 | the header change counter is no guard | history |
| 33 | 74 | the row syncs before the file; once over an hour behind | history |
| 34 | 74-75 | read from Zotero 10's sync code and the group library on two dates | code (installed); hand |
| 35 | 77-78 | `storageHash` not set from server metadata; written on download or upload | code |
| 36 | 79 | `syncState` 1 or 4 while a download is owed, 2 once done | code |
| 37 | 79-80 | a download finding no file on the server ends at 2 | code (`zfs.js`) |
| 38 | 80 | a row never uploaded stays at 0 | code (file check) |
| 39 | 81-82 | 18 hashless stored rows, all at 2, no `md5` in the cached JSON | hand |
| 40 | 82-83 | 2,202 live group PDFs, all with a hash and a file | hand |
| 41 | 85-87 | the stub rule, and what `0150` and `0280` do with it | code (the two R files) |
| 42 | 87-88 | a replaced file goes to 4 with the old file on disk; `0150` stops at 1 or 4 | code |
| 43 | 88-89 | 2026-12-19, 67 uploads: waiting rows hashless at 1, arrived hashed at 2 | history |
| 44 | 89-90 | a row synced mid-upload would read as a stub | code |
| 45 | 94 | a rewrite leaving mtime and size unchanged is not seen | code (cred, `0270`) |
| 46 | 95-96 | a failed copy coinciding with an expected refusal | code (check, `0270`, cred) |
