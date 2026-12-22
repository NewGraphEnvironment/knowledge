# Reading Zotero's local database while Zotero runs

**Verified:** 2026-10-31; cred's guard 2026-12-03; where the guard lives 2026-12-06; rows before their files 2026-12-19 · **Issues:** #127 (built here), #440,
#122 (where WAL mode was met), NewGraphEnvironment/cred#45 (cred's reads), #306 (`0150` moved to cred's guard), #337
(`0280` moved to cred's guard) · **Produced by:** `data-raw/zotero_copy_check.R` (fixtures, interference, stress, live
reads), on SQLite 3.53.3 through RSQLite and Python's `sqlite3`; cred 0.17.0
(`scripts/logs/rag/20261203_zotero_copy_check.txt`; since #337 the check runs cred's guards and `0270`'s,
`scripts/logs/rag/20261206_zotero_copy_check.txt`)

## What is known

Zotero 10 keeps `~/Zotero/zotero.sqlite` in WAL mode: header bytes 18-19 read `02 02`, where earlier versions used a
rollback journal (`01 01`). A commit sits in `zotero.sqlite-wal` until a checkpoint copies it into the main file.
Zotero truncates the `-wal` to 0 bytes after a checkpoint, so a sync moves the `-wal`'s mtime while the main file's
stays put.

**A copy of the main file alone is silently stale.** On a fixture whose `-wal` held 3 of 8 rows, the main file alone
opened, read-write or `mode=ro`, passed `PRAGMA quick_check`, and read 5 rows. An `immutable=1` read of the live
file reads 5 too, which was cred's blind spot until cred 0.12.0 (cred#45). `quick_check` cannot tell, so it is no
test for a missed WAL.

**The main file and its `-wal`, copied together, read every committed row.** No `-shm` is needed: SQLite rebuilds the
wal-index from the pair, read-write or `mode=ro`, and from a writer in exclusive locking mode too.

**A plain read-only connection to the live file did not block** with Zotero 10 running (2026-10-31). Under the
rollback journal it did, because Zotero held an exclusive lock. The readers here still copy, which keeps them off the
live files in either mode.

## Where the guard lives

- **cred** (0.12.0 on): `crd_zot_snapshot()` copies the pair, keeps it only when both files' size and mtime (to the
  microsecond) held across the copy, unlinks a refused try's copies, and folds the `-wal` into the copy
  (`wal_checkpoint(TRUNCATE)`, then `journal_mode = DELETE`), so it returns one ordinary file. cred's own reads
  in `crd_store_build()`, `crd_store_update()` and `crd_store_check()` take that copy whenever the `-wal` holds
  anything (and stop when every try is refused), and read the live file `immutable=1` when it is 0 bytes. The keys
  `crd_search()` names fall back instead: on a refused copy cred warns (`cred_zot_snapshot_fallback`) and reads the
  live file `immutable=1`, so during a sync a key added since the last checkpoint reads `NA`. `0150` reads
  through it since #306: `collection_keys()` calls `crd_zot_snapshot(tries = 6)` up to 6 times, 15 s apart, while it is
  refused (`cred_zot_snapshot_unstable`), where its own copy tried 6 times, waiting 15 s after each refusal; cred's own reads
  in a build take cred's 3 tries 0.5 s apart.
  `0280` reads through it the same way since #337, and its three logs came out byte-identical to its own guard's on
  one Zotero state (2026-12-06).
- **`0270`'s `db()`**, which stays: `0270` is Python, and cred is an R package.

cred's guard has no `quick_check` and no check for an open rollback journal. Neither piece was found to matter in WAL
mode (below), and an open journal can exist only in rollback mode, which Zotero 10 does not use; a Zotero that went
back to a rollback journal would need it again.

**cred's guard, measured (2026-12-03, cred 0.17.0):** it reads every fixture's rows; it refuses a try during which
the main file or the `-wal` was written, and after a checkpoint between two tries reads the later state (its copy
seam hooked to copy the two files one at a time); in 90 s against the writer below it accepted 650 of 653 copies,
every one a committed state, and gave up 3 times on 3 tries. cred's read path (the snapshot, or the live file
immutable when the `-wal` is empty) accepted 653 of 653, every one committed. On the live database every guard read
what a pair read taken at the same moment read.

## What a guarded copy needs

Each piece below was measured by removing it from the three scripts' guards as they stood on 2026-10-31 (`0270`'s
`db()`, `0280`'s `snapshot()` and `0150`'s copy), of which only `0270`'s remains; cred's guard has all three:

- **Copy the `-wal` with the main file.** Without it, the copy reads 5 rows of 8.
- **Check stability.** Compare both files' mtime and size before and after the copy, and refuse the try if they
  moved. Removing the check, against a writer committing in bursts with a checkpoint every 8 pages, let 6 of 2,862
  accepted copies through that were not a committed state, in 90 s. Every one passed `quick_check`. With the check in
  place it was 0 of 2,493. A write to either file during the copy is refused every time, in deterministic cases.
- **Clear the previous try's `-wal` before each copy.** Suppose Zotero checkpoints between two tries and deletes its
  `-wal`. A stale `-wal` from the first try, left beside the newer main file, replays old pages over it and reads 8
  rows where the database holds 10, still passing `quick_check`.
- **The header change counter is no guard:** SQLite did not bump it per commit in Zotero's exclusive mode, and need
  not in WAL mode.

## An attachment row can be there before its file

Metadata sync brings an attachment's row; the file downloads separately, and was over an hour behind once (#374). Read
from Zotero 10's sync code, and on the group library on 2026-12-18 and 2026-12-19:

- `itemAttachments.storageHash` is **not** set from the server's metadata (`fromJSON` skips `md5`); it is written when
  this client downloads or uploads the file. So a row waiting for its first download has no hash.
- `syncState` is 1 (to download) or 4 (forced, a replaced file) while a download is owed, 2 (in sync) once done. A
  download that finds no file on the server also ends at 2 (`zfs.js`), and a row never uploaded stays at 0.
- Every hashless stored-file row then in the database (`linkMode` 0 or 1; 18, live or trashed) read `syncState` 2 with
  no `md5` in the server JSON Zotero had cached: stubs from uploads that never finished. The 2,202 live PDFs of the group
  library all had a hash and a file.

So "Zotero expects no file here" is `storageHash IS NULL AND syncState IN (0, 2)`, which is what `0150` passes
(`R/zot_check_files.R`, #440), and what `0280` reads as an item with no PDF when it holds an abstract-only row to its
abstract (`.knw_zot_pdf_held()`, #471). A file replaced elsewhere is the other case: its row goes to 4 while the old file is still
on disk, so `0150` stops on a row at 1 or 4 whether or not a file is there. Observed on 2026-12-19, during a run that uploaded 67 attachments: a row whose file had not arrived read hashless with
`syncState` 1, and those whose files had arrived read hashed with 2. A row synced between an upload's item creation and
its file's registration would read as a stub until the next sync.

## What a guarded copy cannot see

- A rewrite that leaves both files' mtime and size unchanged (within the clock's resolution).
- An environmental failure (a failed copy) coinciding with a refusal the check expects. The check's interference
  cases cannot tell the two apart.
