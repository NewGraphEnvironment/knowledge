## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose (not the table rows) of all 14 H3 under `## Mechanisms`, and "Documentation Staleness";
  the other headings under "Rules that stand alone", "Security" and "Spreadsheets and PDFs" not read.
- `code-check-r.md`: "Copy a live SQLite database with its `-wal`"; 143 headings not read.
- `code-check-shell.md`: "On this Mac `stat` and `date` are GNU, so the same flag letter means something else",
  "A verification command can be shadowed by a shell function or alias" and "`grep -c` prints the count AND exits 1
  when it is zero"; 78 headings not read.
- `code-check-spatial.md`: "A GeoPackage is a SQLite database, and that leaks in three ways" and "Restoring a
  GeoPackage from a copy"; 101 headings not read.

index, diff and changed files read from file

## Mechanism

A reading of one function, one path or one trigger is written as true of the wider name that covers it ("cred" for
one of cred's read paths, "a stub" for every stub, "stays" for "stays until something else tries it"), and the
condition that bounded the reading is dropped. So each sentence below was checked by asking what its subject covers
(every caller, mode and trigger) and whether the reading covers all of it.

## Enumeration

125 sentences: 118 hold, 5 wrong, 2 say more than was read. R is `research/zotero_database.md` in file order
(changed and kept sentences alike), A is knowledge#582, B is cred#85, C is the changed `CLAUDE.md` sentences, W the
`research/README.md` row. L is the copy-check log, HL the hand log.

| # | id | sentence (short) | verdict | checked against |
|---|---|---|---|---|
| 1 | R1 | Verified 2027-01-02; earlier-dated readings not taken again; issue list | holds | both logs' dates; dated readings in the file (10-31, 12-06, 12-19) |
| 2 | R2 | Produced by: check, hand log, installed code; SQLite versions | holds | both logs |
| 3 | R3 | WAL mode, header 02 02; earlier versions rollback | holds | HL header bytes; history |
| 4 | R4 | goes back to rollback where WAL cannot be used | holds | db.js _canUseWAL, _downgradeDatabaseFromWAL |
| 5 | R5 | commit sits in -wal until checkpoint | holds | L fixtures |
| 6 | R6 | truncates at close and after 300 s user idle | holds | db.js observe(), closeDatabase(), addIdleObserver |
| 7 | R7 | automatic checkpoint does not truncate; bytes 17 min after | holds | db.js has no journal_size_limit; HL -wal mtime and size |
| 8 | R8 | commits move -wal mtime; main file's at a checkpoint | holds | HL file mtimes; db.js |
| 9 | R9 | main file alone is silently stale | holds | L wal_pending |
| 10 | R10 | fixture: main alone reads 5 of 8 | holds | L fixtures |
| 11 | R11 | immutable reads 5; cred's blind spot until 0.12.0 | holds | L fixtures; cred#45; the remaining fallback is stated below it |
| 12 | R12 | quick_check cannot tell | holds | L fixtures |
| 13 | R13 | pair reads every committed row | holds | L pair_rw, pair_ro |
| 14 | R14 | no -shm needed | holds | L (pair copied without -shm) |
| 15 | R15 | wal-index rebuilt, ro or rw, exclusive writer too | holds | L wal_exclusive |
| 16 | R16 | plain read-only open refused as locked | holds | HL, three opens |
| 17 | R17 | exclusive locking mode, as under rollback | holds | db.js DB_LOCK_EXCLUSIVE |
| 18 | R18 | 10-31 recorded not blocked; db.js unchanged | holds | gh compare zotero 10.0.7...10.0.11 (db.js not listed); file at 36cf4240 |
| 19 | R19 | a copy is how the -wal is read | holds | R16 |
| 20 | R20 | scripts read a copy; cred's only with a -wal | holds | script greps; .crd_zot_connect (holds for cred's own reads, as '(below)' says) |
| 21 | R21 | cred 0.12.0 on | holds | cred#45 |
| 22 | R22 | what crd_zot_snapshot() does | holds | installed 0.17.0 body |
| 23 | R23 | build, update, check read copy or immutable | holds | .crd_store_sources, .crd_zot_key_pdfs, .crd_zot_connect |
| 24 | R24 | crd_search() fallback | holds | .crd_zot_key_from_path |
| 25 | R25 | immutable read can return never-committed state | holds | cred#85 reprex rerun: 114 / 49886 |
| 26 | R26 | 0150 reads through the copy since #306 | holds | 0150 collection_keys() |
| 27 | R27 | tries, waits | holds | 0150:108-114; crd_zot_snapshot body |
| 28 | R28 | 0280 same way; logs byte-identical 12-06 | holds | 0280 loop; dated history |
| 29 | R29 | 0270 db() stays | holds | 0270 |
| 30 | R30 | 0270 is Python | holds | file type |
| 31 | R31 | cred's guard: no quick_check, no journal check | holds | installed body |
| 32 | R32 | neither found to matter in WAL, 10-31 | holds | dated history |
| 33 | R33 | rollback: no -wal, so cred takes no copy | wrong | finding 1: fixture run of crd_zot_snapshot() |
| 34 | R34 | guards measured, date and version | holds | L |
| 35 | R35 | reads fixtures, refuses written tries, later state | holds | L guards, interference |
| 36 | R36 | stress 773 of 773, all three | holds | L stress |
| 37 | R37 | live: every guard as the pair | holds | L live guards (row counts) |
| 38 | R38 | first three pieces measured by removal; cred has all | holds | cred body; file at 36cf4240 |
| 39 | R39 | only the first measured again | holds | L; check header |
| 40 | R40 | copy the -wal | holds | L |
| 41 | R41 | without it 5 of 8 | holds | L main_rw on wal_pending |
| 42 | R42 | check stability | holds | cred body, 0270 db() |
| 43 | R43 | compare mtime and size | holds | same |
| 44 | R44 | removal: 6 of 2,862 | holds | dated 10-31 by R38/R39 |
| 45 | R45 | all passed quick_check | holds | same |
| 46 | R46 | with check 0 of 2,493 | holds | same |
| 47 | R47 | write during copy refused | holds | L interference |
| 48 | R48 | clear previous -wal | holds | cred unlink; 0270 remove |
| 49 | R49 | checkpoint between tries | holds | L checkpoint case |
| 50 | R50 | stale -wal reads 8 for 10 | holds | dated 10-31 by R39 |
| 51 | R51 | change counter no guard | holds | dated |
| 52 | R52 | not bumped in exclusive mode | holds | dated by R39 |
| 53 | R53 | row syncs before file; once over an hour | holds | history, #374 |
| 54 | R54 | read from installed code | holds | omni.ja |
| 55 | R55 | metadata sync sets no hash | holds | data/item.js fromJSON |
| 56 | R56 | when the hash is written | holds | every attachmentSyncedHash writer in omni.ja |
| 57 | R57 | mtime-matched skip writes none | holds | zfs.js downloadFile |
| 58 | R58 | waiting row has no hash | holds | R55 |
| 59 | R59 | six sync states | holds | storageLocal.js constants, zfs.js, syncLocal.js |
| 60 | R60 | 404 ends at 2 | holds | zfs.js |
| 61 | R61 | never-uploaded row left at 0 | holds | _checkAttachmentForDownload |
| 62 | R62 | file check looks at 0 and 2, marks 1 | holds | checkForUpdatedFiles, storageEngine.js |
| 63 | R63 | at sync returns to 2; as needed stays at 1 | says more than read | finding 3: zoteroPane.js, Sync.Runner.downloadFile |
| 64 | R64 | 18 hashless rows | holds | HL counts (database not re-read) |
| 65 | R65 | 2,160 live PDFs | holds | HL |
| 66 | R66 | 'Zotero expects no file here' is state 0 or 2 | wrong | finding 2 |
| 67 | R67 | replaced file goes to 4; 0150 stops at 1 or 4 | holds | R/zot_check_files.R; syncLocal.js |
| 68 | R68 | 12-19 observation | holds | dated history |
| 69 | R69 | row mid-upload reads as stub | holds | rule in zot_check_files.R; no server mtime |
| 70 | R70 | two readings go further than the code | holds | R71, R72 |
| 71 | R71 | state 5 in the three readers | holds | the two R files; 0270 file_state() |
| 72 | R72 | stub at 1 stops 0150; sync does not clear | holds | R/zot_check_files.R; storageEngine.js |
| 73 | R73 | unchanged mtime and size not seen | holds | cred body, 0270 |
| 74 | R74 | failed copy with expected refusal | holds | check, guards |
| 75 | R75 | cases cannot tell them apart | holds | check's interference block |
| 76 | A-title | #582 title | holds | R63, R71 |
| 77 | A1 | if we do it | holds | A5-A19 |
| 78 | A2 | if we never do | holds | 0150, zot_check_files.R |
| 79 | A3 | found by move 86 | holds | issue #575 |
| 80 | A4 | read from code; every row at 2 | holds | HL states table |
| 81 | A5 | when 5 is set | holds | zfs.js |
| 82 | A6 | zot_check_files and 0150 at 5 | holds | code |
| 83 | A7 | file_state() at 5 | holds | 0270:217-234 |
| 84 | A8 | triage and 0276, personal library | holds | triage 173-184, 0276 sat_files |
| 85 | A9 | group library guarded | holds | triage 163-171; 0276:122 (rows with a recorded hash) |
| 86 | A10 | literature_verify counts 5 | holds | code |
| 87 | A11 | make the three agree | holds | request |
| 88 | A12 | syncing does not end it | holds | resolveConflicts needs a choice |
| 89 | A13 | checkForUpdatedFiles | holds | storageLocal.js |
| 90 | A14 | when it runs | holds | storageEngine.js, fileChangeWatcher.js |
| 91 | A15 | at sync: 404, back to 2 | holds | storageEngine.js, zfs.js |
| 92 | A16 | reader can see 1 | holds | same |
| 93 | A17 | as needed: nothing tries it | wrong | finding 3 |
| 94 | A18 | 0150 stops; sync never clears | holds | zot_check_files.R |
| 95 | A19 | not the whole stub rule | holds | code; other holders of the rule: finding 3 |
| 96 | A20 | comments named | holds | both comments read |
| 97 | A21 | what the comments say | holds | same |
| 98 | A22 | also conflict and local API | holds | storageLocal.js, server_localAPI.js |
| 99 | A23 | db() says did not block | holds | 0270:76 |
| 100 | A24 | refused 2027-01-02 | holds | HL |
| 101 | A25 | check header | holds | file |
| 102 | A26 | immutable described as pre-0.12.0 | holds | check header line 24 |
| 103 | A27 | cred still does | holds | .crd_zot_connect |
| 104 | A28 | only a truncating checkpoint empties | holds | db.js |
| 105 | A29 | rollback not only pre-10 | holds | db.js |
| 106 | A30 | goes back where no WAL | holds | db.js |
| 107 | B-title | cred#85 title | holds | reprex rerun |
| 108 | B1 | when cred reads immutable | holds | installed bodies |
| 109 | B2 | decided once | holds | .crd_zot_connect |
| 110 | B3 | no lock; checkpoint rewrites under reader | holds | reprex rerun |
| 111 | B4 | WAL window narrow | holds | db.js; SQLite autocheckpoint |
| 112 | B5 | same holds in rollback mode | says more than read | finding 4 (needs no write during the read) |
| 113 | B6 | never-committed state, no error | holds | reprex; fixture |
| 114 | B7 | versions and date | holds | logs |
| 115 | B8 | what the reprex covers | holds | reprex text |
| 116 | B9 | option: always take the snapshot | wrong | finding 4 |
| 117 | B10 | costs a copy | holds | snapshot body |
| 118 | B11 | option: immutable then check for change | wrong | finding 4 |
| 119 | B12 | related #45 | holds | cred#45 |
| 120 | C1 | CLAUDE.md: live open refused, scripts read a copy | holds | HL; script greps |
| 121 | C2 | CLAUDE.md: cred's fallbacks and immutable read | holds | installed bodies |
| 122 | C3 | CLAUDE.md: metadata sync writes no hash | holds | data/item.js |
| 123 | C4 | CLAUDE.md: check misses 5; stub can be left at 1 | holds | zot_check_files.R; storageEngine.js |
| 124 | W1 | README row, kept clauses | holds | research file |
| 125 | W2 | README row, added clause | holds | HL; cred#85; code |

## Findings

- **[severity: bug]** research/zotero_database.md:54-55 (R33) -- "there is then no `-wal`, so cred takes no copy and
  reads the live file `immutable=1`" is true only of cred's internal reader, `.crd_zot_connect()`. The paragraph is
  about cred's guard, `crd_zot_snapshot()`, and that copies in every mode: `0150`'s `collection_keys()`, `0280`,
  `data-raw/store_key_map.R` and `data-raw/store_rebuild_compare.R` call it directly. In rollback mode it copies the
  main file with no journal check. Run on a fixture (rollback journal, exclusive locking, an open transaction whose
  pages had spilled): the snapshot was accepted, passed `quick_check` and held 19,893 of 20,000 rows at a value that
  was then rolled back. So the missing journal check matters exactly where the sentence says no copy is taken;
  `0270`'s `db()` checks the journal header. "What a guarded copy cannot see" omits it too. This hits the
  journal-check sentence an earlier round changed; that round's wording ("cred does not take the copy") is the error.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/zotero_database.md:103 (R66) -- "So "Zotero expects no file here" is
  `storageHash IS NULL AND syncState IN (0, 2)` with no file on disk" states the code's rule as what Zotero does.
  Six lines up (97) and again at 112-114 the file says a never-uploaded row can sit at 1 where files download as
  needed: Zotero expects no file there either. Say it is the rule `0150` and `0280` apply, not what Zotero expects.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** knowledge#582 body, section 2 (A17), and research/zotero_database.md:97 (R63) -- "With
  files downloaded as needed, nothing tries it, so it stays at 1" is not what the installed code does. Opening the
  attachment tries it: `zoteroPane.js` calls `Zotero.Sync.Runner.downloadFile()` for a missing file, and the 404
  path in `storage/zfs.js` sets the row back to `in_sync` (2). It stays at 1 until someone opens it. That is also the
  remedy the `0150` stop could name, and `planning/active/findings.md` has the condition ("until the file is
  opened"), dropped in both places. Section 2 also names only `R/zot_check_files.R` as holding the stub rule;
  `0270`'s `file_state()` (the triage then exits and `0276` refuses) and `.knw_zot_pdf_held()` with
  `.knw_zot_pdf_state()` (`0280` reads the row as a PDF still to download) hold the same "0 or 2", so a fix made from
  the issue would change one of three.
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness"

- **[severity: fragile]** NewGraphEnvironment/cred#85, "Options" and the rollback sentence of "Problem" (B5, B9, B11)
  -- the body brings rollback-journal mode into scope, and neither option fixes it. "Always take
  `crd_zot_snapshot()`": the snapshot copies the main file without looking at the journal and accepted uncommitted
  rows (finding 1's fixture). "Keep the immutable read, and afterwards check that neither ... changed": on the same
  fixture the immutable read returned 19,893 uncommitted rows while the main file's size and mtime did not change,
  so the check passes. "The same holds" is also too narrow: there no commit or checkpoint during the read is needed.
  The fix has to look at the journal (or refuse rollback mode). Whoever takes the issue would ship either option as
  closing it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Checked and held

Figures against the two 2027-01-02 logs (the database itself was not re-read). Installed Zotero 10.0.11 code for
every hash writer, the sync states, the file check and its callers, the download paths, the journal mode choice and
both truncating checkpoints. The upstream compare of the two Zotero tags. Installed cred 0.17.0's bodies, and
cred#85's reprex rerun. The repository's attachment readers. The added lines of `CLAUDE.md`, `research/` and
`scripts/logs/` searched for home paths, temp paths, email addresses, host names and tailnet references: none.
Scratch and fixtures are under the round-3 scratch folder; Zotero's data directory was not opened.
