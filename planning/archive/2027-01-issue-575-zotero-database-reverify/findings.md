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

## Phase 2 readings (2027-01-02)

From `scripts/logs/rag/20270102_zotero_hand_read.txt`.

- A plain read-only open of the live file was refused as locked, three times each from RSQLite and `python3`, with the
  `-wal` unchanged for 60 s before and across them. NewGraphEnvironment/cred#45 records the same refusal from late
  November 2026. The file's "did not block" (2026-10-31) is in no log; only the #127 plan review's fold records it.
  `xpcom/db.js` did not change between 10.0.7 and 10.0.11, so the difference is unexplained.

## Phase 3: Zotero 10.0.11's installed code (`omni.ja`, paths under `chrome/content/zotero/xpcom/`)

Read from code, not observed.

- `data/item.js` `fromJSON`: `md5` and `mtime` fall to the ignored cases, so metadata sync sets neither column.
- `storageHash` (`attachmentSyncedHash`) is written at: `storage/storageLocal.js` on a processed download and on a
  conflict resolved for the local copy (the server's `md5`); `storage/zfs.js` (a download skipped because the hash
  matches, an upload that finds the server's file the same, a finished upload); `storage/webdav.js` (same two kinds);
  `server/server_localAPI.js` (a file uploaded through the local API). A download skipped because the mtime matches
  (`zfs.js`) sets `syncState` 2 and no hash.
- States (`storageLocal.js`): 0 to upload, 1 to download, 2 in sync, 3 force upload, 4 force download, 5 in conflict.
  - 0: the schema default, and `resetAllSyncStates()` for a file on disk.
  - 1: `sync/syncLocal.js` `_checkAttachmentForDownload()` (a server `mtime` and no local file);
    `_checkForUpdatedFile()` (file missing); `storage/storageEngine.js` (an upload with no file);
    `data/item.js` `deleteAttachmentFile()`; `resetAllSyncStates()` for a missing file.
  - 2: a download or upload done; a 404 on download (`zfs.js` line ~97); a pathless row.
  - 3 and 4: a conflict resolved for the local or the server copy; 4 also `_checkAttachmentForDownload()` (server
    `mtime` differs and a file is here).
  - 5: an upload that finds the server holds another file (`zfs.js`, `webdav.js`).
- `_checkAttachmentForDownload()` returns early where the server sends no `mtime`, so a row never uploaded is not
  marked by metadata sync.
- `storageLocal.js` `checkForUpdatedFiles()` selects imported files and URLs at `syncState` 0 or 2;
  `_checkForUpdatedFile()` returns 1 for one whose file is missing, and 2 for one with no path.
- It runs from `storageEngine.js` (a files-editable library: a full scan when `needsFullScan()` asks; on macOS that is
  once per library until the file event journal resets) and from `fileChangeWatcher.js` for items whose storage folder
  changed.
- `storageEngine.js` then downloads rows at 1 and 4 under at-sync downloading (`on-sync`); as needed, only 4.
  So a hashless row with no file at 0 or 2 that a check reaches goes to 1, and at-sync ends at 2 (404) in the same file
  sync; as needed it stays at 1 until the file is opened, and `0150` would stop on it.
- All 18 hashless rows have a `storage:` file name, sit in files-editable libraries and read 2.
- `schema.js` and `resource/schema/userdata.sql`, 10.0.7 to 10.0.11: a migration step renumbered (130 to 131), a
  full-text table drop made conditional, a markup-marker cleanup and a build-mismatch report. No change to the tables or
  columns the readers query. `db.js` and everything under `storage/` and `sync/` that handles these columns: unchanged
  (the one new file under `sync/` is the marker cleanup).
- `db.js`: `PRAGMA main.locking_mode=EXCLUSIVE`, then `journal_mode=WAL`. `_canUseWAL()` is false on macOS for
  afpfs, smbfs, webdav and nfs, a read-only volume or no byte-range locks, and `_downgradeDatabaseFromWAL()` then sets a
  rollback journal. `wal_checkpoint(TRUNCATE)` runs in the idle observer (300 s) and at close; an automatic checkpoint
  does not truncate, so the `-wal` is not 0 bytes after every checkpoint.
- State 5 in the readers: `R/zot_check_files.R` and `0270` `file_state()` do not count it; `R/literature_verify.R`
  does. Filed as knowledge#582, with the stub rule and the comments the readings contradict.

### cred's immutable read

Probe on a fixture (RSQLite 3.53.3): a WAL database with an empty `-wal`, opened `immutable=1`; 100 rows fetched, then
one transaction updated all 50,000 and `wal_checkpoint(TRUNCATE)` ran. The rest of the read returned new values: 114
old, 49,886 new, no error. So the hazard is measured on a fixture, not observed against Zotero. Filed as
NewGraphEnvironment/cred#85.

## Phase 4: verdict on each claim (2027-01-02)

"Log" is `20270102_zotero_copy_check.txt`, "hand" is `20270102_zotero_hand_read.txt`.

| # | verdict | evidence |
|---|---|---|
| 1 | holds | hand: `0202` |
| 2 | holds, extended | log: rollback fixture; `db.js` goes back to rollback where WAL cannot be used |
| 3 | holds | log: fixtures |
| 4 | revised | `db.js`: truncates in the idle observer and at close, not after every checkpoint |
| 5 | revised | same; hand: main file mtime older than the `-wal`'s |
| 6, 7, 9, 10 | holds | log: fixtures |
| 8 | holds, extended | cred still reads `immutable` when the `-wal` is empty (cred#85) |
| 11 | revised | hand: refused as locked |
| 12 | holds | `db.js`: exclusive locking mode |
| 13 | revised | `.crd_zot_connect()` reads the live file when the `-wal` is empty; the repo's scripts copy |
| 14, 15, 16, 19 | holds | installed cred 0.17.0: `crd_zot_snapshot()`, `.crd_zot_connect()` (reached by build, update, check), `.crd_zot_key_from_path()` |
| 17, 20, 21 | holds | `0150` and `0280`: `tries = 6` in a loop of 6, 15 s apart; `0270` is Python |
| 18, 28, 32 | dated, not re-measured | history |
| 22 | holds | cred's function body; "found to matter" is 2026-10-31's |
| 23 | revised | `db.js`: rollback only where WAL cannot be used |
| 24, 25 | holds | log: guards, interference |
| 26 | revised figures | log: 773 of 773 for each of the three, none gave up |
| 27 | holds, new date | log: 7,997 both ways |
| 29 | re-measured | log: `main_rw` on `wal_pending` reads 5 |
| 30, 31 | dated, not re-measured | the removals; the refusal of a written file and the later state hold in the log |
| 33, 43 | dated | history |
| 34 | revised | installed code and hand readings of this date |
| 35 | revised | also conflict resolution and the local API; an mtime-matched skip writes none |
| 36 | holds, extended | 3 and 5 added |
| 37 | holds | `storage/zfs.js` |
| 38 | revised | the file check moves it to 1 |
| 39 | holds, new date | hand: 18, all at 2 |
| 40 | revised count | hand: 2,160 |
| 41 | holds as code, qualified | `R/zot_check_files.R`, `R/literature_verify.R`; knowledge#582 |
| 42 | holds | `R/zot_check_files.R` |
| 44 | holds | no server `mtime` until the upload is registered |
| 45, 46 | holds | cred's and `0270`'s size and mtime comparison; the check's interference cases |

### Added by the branch review (2027-01-02)

- In rollback mode `crd_zot_snapshot()` has no journal check either: on a fixture with an open, spilled transaction it
  accepted a copy holding 19,893 rows that were then rolled back. cred#85 now says so.
- A row left at 1 under as-needed downloading is tried when the attachment is opened (`zoteroPane.js` calls
  `Zotero.Sync.Runner.downloadFile()`), and the 404 sets 2.
- Claim 23's revision is superseded by the first point.
