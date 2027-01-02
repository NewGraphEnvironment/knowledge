## Checklist read

- `code-check-python.md`: in full.
- The checklist folder held no `code-check.md`, `code-check-r.md`, `code-check-shell.md` or `code-check-spatial.md`,
  and its `index` is 0 bytes. Read instead from soul's `conventions/`: `code-check.md`, the prose of the H3 under
  `## Mechanisms` and "Documentation Staleness"; `code-check-r.md`, "Copy a live SQLite database with its `-wal`".
  The other two not read.
- Changed files: `research/zotero_database.md`, its `research/README.md` row, the `CLAUDE.md` section, both
  2027-01-02 logs, `planning/active/` (rounds 1 to 3, the plan review, task plan, progress, findings).

index, diff and changed files read from file

## Enumeration

94 sentences: 93 hold, 1 does not (88). R is `research/zotero_database.md` (line numbers in brackets where the latest
fix changed the sentence), C the `CLAUDE.md` section, W the `research/README.md` row, A knowledge#582, B cred#85.
"code" is Zotero 10.0.11's installed code; "cred" is installed cred 0.17.0's function bodies; "log" and "hand" are the
copy check and hand logs.

| # | sentence (short) | verdict | checked against |
|---|---|---|---|
| 1 | R [54] neither piece found to matter in WAL, 10-31 | holds | dated history |
| 2 | R [55-57] rollback: the journal check matters; snapshot accepted rows then rolled back | holds | fixture rerun: 19,893, then rolled back |
| 3 | R [97-98] at sync sets 2; as needed stays 1 until opened, which tries | holds | `storageEngine.js`, `zoteroPane.js`, `zfs.js` |
| 4 | R [106-108] `0150` passes the row where...; `0280` reads it as no PDF for an abstract row | holds | `R/zot_check_files.R`, `R/literature_verify.R`, `0280` |
| 5 | R [108-110] replaced file goes to 4; `0150` stops at 1 or 4 | holds | `syncLocal.js`; `R/zot_check_files.R` |
| 6 | R [110-112] 12-19 observation | holds | dated history |
| 7 | R [112-113] a row synced mid-upload reads as a stub until the next sync | holds | the rule; `syncLocal.js` |
| 8 | R [115-116] a stub at 1 stops `0150`; syncing does not clear, opening does | holds | same code as 3 |
| 9 | R header: #582, sync states the readers miss | holds | A |
| 10 | R WAL mode, header 02 02, rollback before | holds | hand |
| 11 | R goes back to rollback where WAL cannot be used | holds | `db.js` |
| 12 | R plain read-only open refused; exclusive locking | holds | hand; `db.js` |
| 13 | R a copy reads the `-wal`; cred takes one only when it holds something (below) | holds for cred's own reads, as "(below)" says | cred |
| 14 | R cred's own reads: copy, or `immutable` when empty or absent | holds | cred |
| 15 | R `crd_search()` fallback | holds | cred |
| 16 | R an `immutable` read can return a never-committed state | holds | cred#85 reprex rerun: 114 and 49,886 |
| 17 | R `0150` reads through the copy since #306 | holds | `0150` |
| 18 | R its tries and waits | holds | `0150`; cred |
| 19 | R `0280` the same way | holds | `0280` |
| 20 | R `0270`'s `db()` stays | holds | `0270` |
| 21 | R cred's guard has no `quick_check`, no journal check | holds | cred |
| 22 | R the guard reads every fixture's rows | holds | log |
| 23 | R refuses written tries, reads the later state | holds | log |
| 24 | R stress, 773 of 773 | holds | log |
| 25 | R cred has the first three pieces | holds | cred |
| 26 | R metadata sync sets no hash; when it is written | holds | `data/item.js`, `zfs.js`, `storageLocal.js` |
| 27 | R an mtime-matched skip writes none | holds | `zfs.js` |
| 28 | R the six sync states | holds | `storageLocal.js`, `zfs.js` |
| 29 | R a 404 on download ends at 2 | holds | `zfs.js` |
| 30 | R never-uploaded row at 0; the file check moves it | holds | `syncLocal.js`, `storageLocal.js`, `storageEngine.js` |
| 31 | R 18 hashless rows | holds | hand |
| 32 | R 2,160 live PDFs | holds | hand |
| 33 | R two readings go further than the code | holds | 34, 8 |
| 34 | R state 5 in the three readers | holds | the three readers |
| 35 | R a rollback journal only where WAL cannot (restated in 2) | holds | `db.js` |
| 36 | W the row | holds | R; B; A |
| 37 | C live open refused, scripts read a copy | holds | hand; scripts |
| 38 | C a main-file or `immutable` read misses the `-wal` | holds | log |
| 39 | C cred takes the copy when the `-wal` holds anything; fallback | holds | cred |
| 40 | C `immutable` when empty or absent, which can tear | holds | cred; reprex |
| 41 | C `collection_keys()` and `0280` read through it | holds | `0150`, `0280` |
| 42 | C `0270`'s guard, no open rollback journal | holds | `0270` |
| 43 | C a row at 1 or 4 stops build and update | holds | `R/zot_check_files.R` |
| 44 | C a stub is named and passed; `ALLOW_MISSING_FILES` | holds | same |
| 45 | C metadata sync writes no hash | holds | `data/item.js` |
| 46 | C check misses 5; a stub can be left at 1 | holds | same; `storageEngine.js` |
| 47 | A title | holds | 3, 34 |
| 48 | A if we do it (a file two people changed: the usual case of 52) | holds | 52 |
| 49 | A if we never do | holds | `R/zot_check_files.R` |
| 50 | A found by move 86 | holds | task plan |
| 51 | A read from code; every stored row at 2 | holds | hand state table |
| 52 | A when 5 is set | holds | `zfs.js` |
| 53 | A `zot_check_files` and `0150` at 5 | holds | code |
| 54 | A `file_state()` at 5 | holds | `0270` |
| 55 | A personal library: triage counts it, `0276` would carry it | holds | triage; `0276` |
| 56 | A group library guarded (rows carrying a hash) | holds | triage; `0276` |
| 57 | A `literature_verify` counts 5 | holds | code |
| 58 | A make them agree; syncing does not end a conflict | holds | `resolveConflicts` |
| 59 | A the file check reads rows at 0 or 2 | holds | `storageLocal.js` |
| 60 | A marks a missing one 1 | holds | same |
| 61 | A when it runs | holds | `storageEngine.js`, `fileChangeWatcher.js` |
| 62 | A at sync: tried, 404, back to 2 | holds | `storageEngine.js`, `zfs.js` |
| 63 | A a reader can see 1 | holds | same |
| 64 | A as needed: stays at 1 until opened | holds | `zoteroPane.js`, `zfs.js` |
| 65 | A `0150` stops; opening or `ALLOW_MISSING_FILES` | holds | `R/zot_check_files.R` |
| 66 | A the rule is held in three places | holds | `git grep` for `syncState` |
| 67 | A comments on when the hash is written | holds | both comments |
| 68 | A also conflict resolution and the local API | holds | `storageLocal.js`, `server_localAPI.js` |
| 69 | A `db()` docstring says did not block | holds | `0270` |
| 70 | A refused on 2027-01-02 | holds | hand |
| 71 | A check header describes `immutable` as pre-0.12.0 | holds | check header |
| 72 | A cred still reads that way | holds | cred |
| 73 | A `wal_empty` is what only a truncating checkpoint leaves | holds | `db.js` |
| 74 | A rollback is not only before version 10 | holds | `db.js` |
| 75 | B title | holds | reprex |
| 76 | B when cred reads `immutable` | holds | cred |
| 77 | B `crd_search()` the same after a refused copy | holds | cred |
| 78 | B decided once, before the read | holds | cred |
| 79 | B no lock, the checkpoint rewrites under the reader | holds | reprex |
| 80 | B the WAL-mode window is narrow | holds | `db.js` |
| 81 | B never-committed state, no error | holds | reprex |
| 82 | B first reprex and its output | holds | run: 114 and 49,886 |
| 83 | B versions and date | holds | log |
| 84 | B what that reprex covers | holds | its text |
| 85 | B rollback mode: the `-wal` is absent | holds | `db.js` |
| 86 | B no write during the read is needed | holds | fixture rerun |
| 87 | B neither looks at the journal, both return the rows | holds | fixture rerun, both routes, `quick_check` ok |
| 88 | B second reprex, as written | does not run alone | finding 1 |
| 89 | B a fix has to look for a journal or refuse the mode | holds | fixture rerun |
| 90 | B option: always take the snapshot | holds | cred |
| 91 | B it costs a copy | holds | cred |
| 92 | B option: `immutable`, then check for change | holds (WAL mode; 93 bounds it) | cred |
| 93 | B neither option covers rollback mode | holds | fixture rerun: main file unchanged across the `immutable` read |
| 94 | B related #45 | holds | cred#45 |

## Findings

- **[severity: fragile]** NewGraphEnvironment/cred#85, "Rollback-journal mode needs more", second code block -- the
  reprex does not run as written. It calls `dbConnect()`, `dbExecute()`, `dbGetQuery()`, `dbBegin()` and
  `dbRollback()` unqualified with no `library(DBI)`, which only the first block loads. Run alone with
  `Rscript --vanilla` it stops at `could not find function "dbConnect"`. With `library(DBI)` added (or run after the
  first block in one session) it prints 19893, as the issue says. A maintainer checking the rollback claim from that
  block alone gets an error. Add `library(DBI)` as its first line.
  - **Rule:** none

The latest fix's changed sentences in `research/zotero_database.md` (1 to 8) all hold.
