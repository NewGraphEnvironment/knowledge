## Outcome

`research/zotero_database.md` was last verified against Zotero 10.0.5 and an older cred. It was re-verified on Zotero
10.0.11 and cred 0.17.0: the copy check rerun, the live file probed by hand, and the attachment-file reading re-read in
Zotero's installed code. One statement no longer held: a plain read-only open of the live file is now refused as locked.
Two things the file did not say came out of the reading: cred reads the live file `immutable=1` when the `-wal` is empty
or absent, which can return a state that was never committed, and a file in conflict passes two of the repo's three
attachment readers, with a stub not always left at the two states they expect. No package or script code changed: the
cred side and the reader side are each filed as their own issue, the latter as #582.

Most of the review's work was on claims, not on readings: a reading of one function, path or trigger kept being
written as true of the wider name that covers it. Four rounds, ended by enumeration.

## Measurement

- Guards against a writer committing in bursts for 90 s, per guard: 773 tries, 773 accepted, 0 gave up, every copy a
  committed state. Unchanged conclusion, measured on the versions now in use.
- Live database: 7,997 items, `-wal` 346,112 bytes, unchanged 17 minutes after its last write; every guard read what
  the pair read.
- Attachment rows: 18 hashless stored-file rows, all at `syncState` 2; 2,160 live PDFs in the group library, all with
  a hash and a file.
- `immutable=1` read spanning a commit and checkpoint, on a fixture: 114 old rows and 49,886 new, no error.
- Rollback mode, on a fixture with an open transaction: `crd_zot_snapshot()` accepted a copy holding 19,893 rows that
  were then rolled back. This turned an assumption (the journal check would matter there) into a measurement.
- Wrong turns kept: the review corrected the trigger for truncating the `-wal` (the computer user's idle time, not
  Zotero's), a sentence saying cred takes no copy in rollback mode (true of its internal reader only), and "stays at
  1" for a stub that is tried when the attachment is opened.

## Evidence

`scripts/logs/rag/20270102_zotero_*`

Closed by: the pull request for branch 575-research-zotero-database-md-re-verify-ag
