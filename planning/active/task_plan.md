# Task: research/zotero_database.md: re-verify against the Zotero and cred in use (#575)

**If we do it:** store builds rest on a check of how Zotero keeps its database now. **If we never do:** the file
describes Zotero as read on 2026-10-31, and a change in how it writes would show first as a store missing papers.

Move 86 of `planning/backlog.md`, batch 105, which holds the detail. The research-file check flags the file for age. The
cred installed is the version already measured (0.17.0), so Zotero is the likelier change: 10.0.7 at the first
measurement, 10.0.11 installed now.

## Decided at the gate

Mechanism, decided by the planning session (2027-01-02):

- One pull request. The file, its logs, `research/README.md`'s row and any `CLAUDE.md` line a reading changes.
- **No code change in this pull request.** `data-raw/zotero_copy_check.R` runs as committed. Anything a reading shows
  the code should do differently is filed as an issue in this repo (a defect in cred is filed in cred's repo).
- The Zotero version and the readings the check does not make go in a second log, so the check script is not edited to
  print them.
- A check that fails (a guard reading the wrong rows) is a finding, not something to repair here: keep its log, file the
  issue, and write the file to what was read.
- The removal measurements under "What a guarded copy needs" were made on guards that mostly no longer exist. The first
  (the `-wal` left out reads 5 rows of 8) is measured again by the check's fixtures; the stability-check, stale-`-wal`
  and change-counter ones are not. Those three stay, dated 2026-10-31, and the header says they were not re-measured.

## What the planning session already read (probes, not the measurement)

Each is to be read again and recorded by the phase that uses it.

- Installed: Zotero 10.0.11 (`application.ini`), running since after that install; cred 0.17.0, the latest tag; RSQLite
  bundles SQLite 3.53.3; the `python3` on PATH bundles 3.51.0, so the file's "SQLite 3.53.3 through RSQLite and
  Python's `sqlite3`" does not hold on every machine. Live header bytes 18-19 read `02 02`.
- Installed `xpcom/db.js` sets `main.locking_mode=EXCLUSIVE` and then `journal_mode=WAL`. Whether a plain read-only
  open still goes through is therefore open: read it, do not assume the 2026-10-31 reading.
- The same file calls `_canUseWAL()` and converts the database out of WAL where the filesystem cannot use it, so "a
  rollback journal, which Zotero 10 does not use" looks too strong.
- `wal_checkpoint(TRUNCATE)` runs in an idle observer and at close, so "Zotero truncates the `-wal` to 0 bytes after a
  checkpoint" may be too strong; the live `-wal` held about 346 kB.
- `storageLocal.js` has `syncState` 5 (in conflict). `R/literature_verify.R` counts 5 as owed;
  `R/zot_check_files.R` and `scripts/0270-habitat-collection-build.py` count only 1 and 4. The file names 1 and 4.
- Upstream tags 10.0.7 to 10.0.11: no file under `xpcom/storage/` or `xpcom/sync/` that reads or writes these columns
  changed (`data/item.js` changed a tab title; `schema.js` and `userdata.sql` changed and are to be checked).
- Found by the plan review and confirmed in the installed code: `storageLocal.js`'s `checkForUpdatedFiles()` selects
  stored rows at `syncState` 0 or 2, and `_checkForUpdatedFile()` returns 1 (to download) for one whose file is missing.
  So "a row never uploaded stays at 0", and the stub rule the three scripts act on, may not hold after a file check.
- Confirmed in installed cred 0.17.0: `.crd_zot_connect()` opens the live file `mode=ro&immutable=1` when the `-wal`
  is empty, and `.crd_zot_key_from_path()` does when a copy is refused. "The readers here copy, which keeps them off the
  live files in either mode" is not true of cred.

## Phase 1: the check, rerun

- [x] Confirm Zotero is running and open (`pgrep -x zotero`; if not, `open -g -a Zotero` and wait for its sync). Never
      quit or restart it.
- [x] Record, before the run: Zotero's version (`application.ini`), the running process's start time
      (`ps -o lstart= -p "$(pgrep -x zotero)"`), the app's `omni.ja` mtime, and the `python3` R's `system2()` resolves
      (`Rscript -e 'cat(Sys.which("python3"))'`, and its `sqlite3.sqlite_version`), which is the one the check uses. A
      process older than `omni.ja` is not the installed version: say so and stop for the owner. Put these at the top of the hand-read log.
- [x] `STRESS_SECS=90 Rscript data-raw/zotero_copy_check.R` from the repo root (90 s as in 2026-12-03, so the guard
      figures compare), `> scripts/logs/rag/<yyyymmdd>_zotero_copy_check.txt 2>&1`; keep R's exit status (no pipe that
      loses it) and read that it ends on `PASS`.
- [x] `PASS` does not cover the live tables, which are only printed: read that all five live ways opened and what each
      counted, that every `pair_rows` equals its `guard_rows`, whether "a live file changed during the reads" printed,
      and the `-wal` size on the `== live:` line (at 0 bytes the live rows say nothing about WAL). If the `-wal` was 0
      bytes, a `pair_rows` differs from its `guard_rows`, or a live file changed, run it again later, keep both logs and
      say which one the file quotes.
- [x] The log holds no home path, temp path or host name: `grep -c` for `/Users/`, `/var/folders`, `/private/`, and
      `grep -ciw "$(hostname -s)"`, all 0. A failing run's traceback can carry paths: replace the home directory with
      `~` and a temp directory with `<tmp>` before committing.
- [x] Before any later reading, list in `findings.md`, numbered, every sentence-level claim of
      `research/zotero_database.md` with the evidence that will settle it (this run's fixture, interference, stress or
      live table; a file and function; a line of Zotero's code; or dated history).

## Phase 2: the readings the check does not make, Zotero open

Saved to `scripts/logs/rag/<yyyymmdd>_zotero_hand_read.txt`: each command (paths written `~/Zotero`) and its output.
Reads only. This repository is public: output counts, states, versions and dates, never a title, citation key, file
name, item path, `syncCache.data` value or library name (a satellite library's name can name a client; split by library
as "group 4733734", "personal", "other"). The same rule and greps hold for `findings.md`, the research file and any
issue body filed from this work. Replace the home directory with `~` in any error text. `unlink(dirname(snap),
recursive = TRUE)` after each snapshot: it is a full copy of the library. Never open the live file without read-only.

- [x] Versions: Zotero, cred, RSQLite's SQLite, the check's `python3` SQLite, and the SQLite version that last wrote the
      file (header bytes 96-99: a 4-byte number, X*1000000 + Y*1000 + Z for version X.Y.Z; `xxd -s 96 -l 4`).
- [x] The live file's header bytes 18-19 (`xxd -s 18 -l 2`).
- [x] This machine's `sync.storage.downloadMode.personal`, `.groups` and `sync.storage.groups.enabled`: grep the
      profile's `prefs.js` for those three keys only, and never print the file (it holds account details and paths). An
      unset key takes the default in `omni.ja`'s `defaults/preferences/zotero.js` (`on-sync`, enabled).
- [x] A plain read-only open of the live file, three times some seconds apart, while nothing syncs: the `-wal`'s size
      and mtime unchanged for 60 s before the first open and across all three (record both readings). One autocommit
      `SELECT count(*), max(clientDateModified) FROM items`, then close; no `quick_check` (it holds a read lock on the
      live file). Record the `-wal` size beside each. Both ways:
      - R: `DBI::dbConnect(RSQLite::SQLite(), path.expand("~/Zotero/zotero.sqlite"), flags = RSQLite::SQLITE_RO,
        synchronous = NULL)`, no busy timeout set.
      - Python: `sqlite3.connect("file:" + os.path.expanduser("~/Zotero/zotero.sqlite") + "?mode=ro", uri=True,
        timeout=0, isolation_level=None)`.
      Only "database is locked" counts as blocked; any other error is recorded and looked into. Take the same two
      values from a `cred::crd_zot_snapshot()` at the same moment. The file claims only "blocked or not": equal counts
      do not show a read is current.
- [x] Sizes and mtimes of `zotero.sqlite`, `-wal`, `-shm` (and whether a `-journal` exists).
- [x] From a `crd_zot_snapshot()`, as of the run:
      - stored-file rows (`linkMode` 0 or 1) with no `storageHash`, all libraries, live or trashed, split by library and
        `syncState`; for each, the latest `syncCache` version (joined on libraryID, key and the item object type):
        count "has `data.md5`", "no `md5`" and "no cache row" separately, and for each whether `data.mtime` is there
        (the download check returns early without it) and whether a file is on disk (a row with a file is no stub);
      - the group library's live PDFs (groupID 4733734, `contentType = 'application/pdf'`, `linkMode` 0 or 1, neither
        the attachment nor its parent in `deletedItems`): how many, how many with a hash, how many with a file on disk;
      - stored-file rows (`linkMode` 0, 1 and 4) at each `syncState`, split by library the same way.
- [x] Run the Phase 1 greps on this log before committing it.
- [x] Read Zotero's version and process start time again; they must match Phase 1's.

## Phase 3: Zotero's own code, installed version

Read from `/Applications/Zotero.app/Contents/Resources/app/omni.ja` (`unzip -p` into the scratch folder; no upstream code
is committed). The installed file is the source; the upstream tags only say what changed.

- [x] "An attachment row can be there before its file", each sentence: `fromJSON` and `md5`; where `storageHash` is
      written; what `syncState` 0 to 5 mean and when each is set (`storageLocal.js`, `zfs.js`, `syncLocal.js`,
      `data/item.js`, `data/items.js`, and `_checkAttachmentForDownload()`, which marks a row from the server's `mtime`);
      where a download that finds no file on the server ends; where a row never uploaded
      stays.
- [x] The file check, which can move a row the scripts call a stub: `checkForUpdatedFiles()`, `_checkForUpdatedFile()`
      and what calls them (`storageEngine.js`, `fileChangeWatcher.js`, `syncLocal.js`). State what happens to a
      hashless row at 0 or at 2 whose file is missing, under each download mode (`sync.storage.downloadMode.*`: at sync,
      or as needed), and whether it can stay at 1, where `0150` would stop on a stub that waiting never clears. This
      is read from code, not observed: say so in the file. Revise the file and each script's verdict from it.
- [x] Where else `storageHash` is written: conflict resolution sets it from the server's `md5` (`storageLocal.js`, about
      line 1133), so "written when this client downloads or uploads" (the file, `CLAUDE.md`) is incomplete.
- [x] `schema.js` and `userdata.sql`, 10.0.7 to 10.0.11 (only 10.0.11 is installed:
      `gh api repos/zotero/zotero/compare/10.0.7...10.0.11`): no change to `items`, `itemAttachments`, `deletedItems` or the
      columns the readers here query.
- [x] `db.js`: the locking mode, when WAL is used and when a rollback journal is (`_canUseWAL`,
      `_downgradeDatabaseFromWAL`), and when the `-wal` is truncated.
- [x] State 5: what each reader does with a row in conflict, and whether that is right. The readers are
      `R/zot_check_files.R`, `R/literature_verify.R`, and `0270`'s `file_state()`, which `0270` itself never calls: its
      callers are `data-raw/zotero_library_triage.py` and `scripts/0276-zotero-libraries-merge.py` (which writes to
      Zotero), so give each of those two a verdict. If the stub or
      download reading changed, or a script is wrong, file one issue in this repo with the lines; change no code here.
      The same issue carries any comment in code the readings contradict (`0270`'s `db()` docstring, the check's
      header).
- [x] Whether cred's `immutable` read when the `-wal` is empty needs an issue in cred's repo: in rollback mode, which
      `db.js` may still use, that read would have no guard at all; in WAL mode, a commit and checkpoint during the read
      would rewrite pages under a reader that ignores locks and the log. The second follows from SQLite's rules and is
      not measured: say so wherever it is written.

## Phase 4: statement by statement, and the file

- [x] Every statement of `research/zotero_database.md` listed in `findings.md` with its evidence and verdict (holds,
      revised, dated and not re-measured). Code statements against `scripts/0150-store.R` (`collection_keys()`),
      `scripts/0280-literature-verify.R`, `scripts/0270-habitat-collection-build.py` (`db()`, and `file_state()` with its
      callers in `data-raw/zotero_library_triage.py` and `scripts/0276-zotero-libraries-merge.py`),
      `R/zot_check_files.R`, `R/literature_verify.R` and installed cred 0.17.0 (`crd_zot_snapshot()`,
      `.crd_zot_connect()`, the `crd_search()` fallback and its warning class, the reads in `crd_store_build()`,
      `crd_store_update()`, `crd_store_check()`).
- [x] Revise `research/zotero_database.md` to what was read: the measured guard figures from this run's log, dated
      counts, the Zotero version by number, and the header's `Produced by` and issues. The new date is the **first** ISO
      date after `**Verified:**` (the age check reads only that one), with the older dated parts after it.
- [x] Settle whatever the plain-open probe reads: "the readers here copy" against installed cred, in the file and in
      `CLAUDE.md`.
- [x] The file says what each reader does with `syncState` 5 (in conflict), that 3 is an upload state, and names the
      issue where one was filed.
- [x] `research/README.md`'s row agrees with the file.
- [x] `CLAUDE.md`, "Read `zotero.sqlite` from a guarded copy while Zotero runs", and `scripts/README.md` ("because Zotero
      locks the live file"), and any other line restating the file: change only where a reading did.
- [ ] `/code-check branch`, then `/planning-archive`.

## Validation

- [ ] Tests pass (no code changes: `git diff --name-only origin/main...HEAD` lists only `research/`,
      `scripts/logs/`, `planning/`, `CLAUDE.md` and `scripts/README.md`, and `git status --short` is clean)
- [ ] The first ISO date after `**Verified:**` in `research/zotero_database.md` is this run's
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Proof of each change: a revised statement points at a line of the run's two logs, a file and function read, or a
line of Zotero's installed code named in `findings.md`.
