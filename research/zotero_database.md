# Reading Zotero's local database while Zotero runs

**Verified:** 2027-01-02, on Zotero 10.0.11 and cred 0.17.0; a reading dated earlier below was not taken
again · **Issues:** #127 (built here), #575 (re-verified), #582 (sync states the readers miss),
NewGraphEnvironment/cred#45 (cred's reads), NewGraphEnvironment/cred#85 (cred's `immutable` read), #306 (`0150` moved
to cred's guard), #337 (`0280` moved to cred's guard), #440 (a row before its file), #122 (where WAL mode was met) ·
**Produced by:** `data-raw/zotero_copy_check.R` (fixtures, interference, stress, live reads;
`scripts/logs/rag/20270102_zotero_copy_check.txt`), on SQLite 3.53.3 through RSQLite and 3.51.0 through the `python3`
it ran; the readings it does not make (`scripts/logs/rag/20270102_zotero_hand_read.txt`); and Zotero's installed code

## What is known

Zotero 10 keeps `~/Zotero/zotero.sqlite` in WAL mode: header bytes 18-19 read `02 02`, where earlier versions used a
rollback journal (`01 01`). Zotero 10 goes back to a rollback journal where WAL cannot be used (on macOS a network or
read-only volume, or one without byte-range locks; read from its `xpcom/db.js`). A commit sits in `zotero.sqlite-wal`
until a checkpoint copies it into the main file. Zotero truncates the `-wal` to 0 bytes when it closes, and when the
computer's user has been away for 300 s (the idle observer in `db.js`). An automatic checkpoint does not truncate it, so
it can hold bytes long after the last write (346,112 bytes 17 minutes after, 2027-01-02). A sync's commits move the
`-wal`'s mtime, and the main file's moves only at a checkpoint.

**A copy of the main file alone is silently stale.** On a fixture whose `-wal` held 3 of 8 rows, the main file alone
opened, read-write or `mode=ro`, passed `PRAGMA quick_check`, and read 5 rows. An `immutable=1` read of the live
file reads 5 too, which was cred's blind spot until cred 0.12.0 (cred#45). `quick_check` cannot tell, so it is no
test for a missed WAL.

**The main file and its `-wal`, copied together, read every committed row.** No `-shm` is needed: SQLite rebuilds the
wal-index from the pair, read-write or `mode=ro`, and from a writer in exclusive locking mode too.

**A plain read-only connection to the live file is refused as locked** (2027-01-02, from RSQLite and from `python3`,
three times each, the `-wal` unchanged for 60 s before and across them). Zotero holds the file in exclusive locking
mode, as it did under the rollback journal. On 2026-10-31, on Zotero 10.0.7, such a read was recorded as not blocked;
`xpcom/db.js` did not change between those versions, and the difference is unexplained. So a copy is how the `-wal` is
read while Zotero runs. The scripts here read a copy; cred takes one only when the `-wal` holds something (below).

## Where the guard lives

- **cred** (0.12.0 on): `crd_zot_snapshot()` copies the pair, keeps it only when both files' size and mtime (to the
  microsecond) held across the copy, unlinks a refused try's copies, and folds the `-wal` into the copy
  (`wal_checkpoint(TRUNCATE)`, then `journal_mode = DELETE`), so it returns one ordinary file. cred's own reads in
  `crd_store_build()`, `crd_store_update()` and `crd_store_check()` take that copy whenever the `-wal` holds anything
  (and stop when every try is refused), and read the live file `immutable=1` when it is empty or absent. The keys
  `crd_search()` names fall back instead: on a refused copy cred warns (`cred_zot_snapshot_fallback`) and reads the live
  file `immutable=1`, so during a sync a key added since the last checkpoint reads `NA`. An `immutable=1` read takes no
  lock: one that spans a commit and checkpoint can return a state that was never committed, with no error (on a fixture
  with an empty `-wal`, 114 old rows and 49,886 new; not observed against Zotero; cred#85). `0150` reads through the
  copy since #306: `collection_keys()` calls `crd_zot_snapshot(tries = 6)` up to 6 times, 15 s apart, while it is
  refused (`cred_zot_snapshot_unstable`), where its own copy tried 6 times, waiting 15 s after each refusal; cred's own
  reads in a build take cred's 3 tries 0.5 s apart.
  `0280` reads through it the same way since #337, and its three logs came out byte-identical to its own guard's on
  one Zotero state (2026-12-06).
- **`0270`'s `db()`**, which stays: `0270` is Python, and cred is an R package.

cred's guard has no `quick_check` and no check for an open rollback journal. Neither piece was found to matter in WAL
mode on 2026-10-31. In rollback mode, which Zotero 10 uses only where WAL cannot, the missing journal check does: on a
fixture with an open transaction, `crd_zot_snapshot()` accepted a copy holding rows that were then rolled back
(2027-01-02, cred#85).

**The guards, measured (2027-01-02, cred 0.17.0):** cred's reads every fixture's rows; it refuses a try during which
the main file or the `-wal` was written, and after a checkpoint between two tries reads the later state (its copy
seam hooked to copy the two files one at a time). In 90 s against a writer committing in bursts it accepted 773 of 773
copies, every one a committed state; cred's read path (the snapshot, or the live file immutable when the `-wal` is
empty or absent) and `0270`'s `db()` did the same. On the live database (7,997 items, `-wal` 346,112 bytes) every guard
read what a pair read taken in the same run read.

## What a guarded copy needs

The first three pieces below were each measured by removing it from the three scripts' guards as they stood on
2026-10-31 (`0270`'s `db()`, `0280`'s `snapshot()` and `0150`'s copy), of which only `0270`'s remains; cred's guard has
all three. The first was measured again by the fixtures on 2027-01-02; the other two, and the change counter reading,
were not.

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
from Zotero 10.0.11's installed code on 2027-01-02 (what it does to a row is read, not observed):

- `itemAttachments.storageHash` is **not** set by metadata sync (`fromJSON` skips `md5`). It is written when this client
  downloads or uploads the file, when a conflict is resolved for the local copy (from the server's `md5`), and when a
  file arrives through Zotero's local API. A download skipped because the file's mtime already matches writes none. So
  a row waiting for its first download has no hash.
- `syncState` is 0 to upload, 1 to download, 2 in sync, 3 to upload over the server's file, 4 to download over the local
  one (a file replaced elsewhere) and 5 in conflict (an upload found another file on the server). A download that finds
  no file on the server ends at 2 (`storage/zfs.js`).
- A row never uploaded arrives with no server `mtime`, so metadata sync leaves it at 0. Zotero's file check moves it: it
  looks at rows at 0 and 2 (on a full scan of a library whose files can be edited, and on folders its file watcher saw
  change) and marks one whose file is missing 1. With files downloaded at sync time (the default) the same sync tries
  the download, finds no file and sets 2; with files downloaded as needed, it stays at 1 until the attachment is opened,
  which tries the download.

On the database on 2027-01-02, all 18 hashless stored-file rows (`linkMode` 0 or 1, 16 of them trashed) read
`syncState` 2, with no `md5` or `mtime` in the server JSON Zotero had cached and no file on disk: stubs, as uploads that
never finished leave them. The 2,160 live PDFs of the group library all had a hash and a file.

So `0150` passes a row as one Zotero expects no file for where `storageHash IS NULL AND syncState IN (0, 2)` with no
file on disk (`R/zot_check_files.R`, #440), and `0280` reads such a row as an item with no PDF when it holds an
abstract-only row to its abstract (`.knw_zot_pdf_held()`, #471). A file replaced elsewhere is the other case: its row
goes to 4 while the old file is still on disk, so `0150` stops on a row at 1 or 4 whether or not a file is there.
Observed on 2026-12-19, during a run that uploaded 67 attachments: a row whose file had not arrived read hashless with
`syncState` 1, and those whose files had arrived read hashed with 2. A row synced between an upload's item creation and
its file's registration would read as a stub until the next sync.

Two readings go further than the code that acts on them (#582). `R/literature_verify.R` counts a row at 5 as owed;
`R/zot_check_files.R` and `0270`'s `file_state()` do not, so the local copy of a file in conflict passes them. And where
files are downloaded as needed, a stub the file check has moved to 1 stops `0150` with advice to let Zotero sync, which
does not clear it; opening the attachment does.

## What a guarded copy cannot see

- A rewrite that leaves both files' mtime and size unchanged (within the clock's resolution).
- An environmental failure (a failed copy) coinciding with a refusal the check expects. The check's interference
  cases cannot tell the two apart.
