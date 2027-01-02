## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3 under `## Mechanisms`, and "Documentation Staleness"; the other 24 headings
  not read.
- `code-check-r.md`: "Copy a live SQLite database with its `-wal`"; 143 headings not read.
- `code-check-shell.md`: "On this Mac `stat` and `date` are GNU, so the same flag letter means something else",
  "`grep -c` prints the count AND exits 1 when it is zero" and "A verification command can be shadowed by a shell
  function or alias"; 78 headings not read.
- `code-check-spatial.md`: "Restoring a GeoPackage from a copy: refuse sidecars before the first read, delete them
  before the copy-back" and "A GeoPackage is a SQLite database, and that leaks in three ways"; 101 headings not read.

index, diff and changed files read from file

## Findings

- **[severity: fragile]** research/zotero_database.md:41 (with :48, and the matching clause in CLAUDE.md, "Read
  `zotero.sqlite` from a guarded copy") — cred reads the live file `immutable=1` not only when the `-wal` "is 0 bytes"
  but also when there is no `-wal` (`.crd_zot_has_wal()` is `isTRUE(file.size(<wal>) > 0)`, FALSE for a missing file).
  That matters for line 48, "An open journal exists only in rollback mode ... there the journal check would be needed
  again": in rollback mode there is never a `-wal`, so cred takes no copy at all and reads the live file `immutable=1`.
  A journal check added to cred's guard would never run there. A reader would conclude the guard is what needs fixing,
  when the unguarded read is the live one. cred#85 says both ("empty or absent", "there the `-wal` is always absent").
  Write "empty or absent", and say at line 48 that in rollback mode cred does not take the copy.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/zotero_database.md:3 — the header reads "Verified: 2027-01-02 ... bar what is dated
  2026-10-31 below, which was not measured again". Other dated observations below were not measured again either and do
  not carry that date: `0280`'s byte-identical logs (2026-12-06, under "Where the guard lives") and the 67-upload
  observation of row states (2026-12-19, under "An attachment row can be there before its file"). The claim table in
  `planning/active/findings.md` marks both as history. An earlier round widened this exception once; say "bar what is
  given an earlier date below".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** knowledge#582 body, section 3 "Comments the readings contradict" (the issue the research file
  and CLAUDE.md cite) — it misses one. The header of `data-raw/zotero_copy_check.R` (line 13-14) describes the
  `wal_empty` fixture, a `-wal` truncated to 0 bytes, as "the state Zotero 10 leaves after a checkpoint". The research
  file now says the opposite: an automatic checkpoint does not truncate, and only Zotero's close and idle checkpoints
  do. The plan sends such comments to this issue because no code changes here, so whoever fixes it from the list would
  leave this one standing.
  - **Rule:** code-check.md "Documentation Staleness"

## Checked and held

Every figure quoted in the research file against the two 2027-01-02 logs (the 114 and 49,886 split by rerunning
cred#85's reprex on a scratch fixture). Installed Zotero 10.0.11 code: every `storageHash` writer, the two mtime-match
download skips, the six sync states, the file check and what calls it, the at-sync and as-needed download paths, the
404 path, the WAL choice and downgrade, and both truncating checkpoints. The upstream file list between the two Zotero
tags. Installed cred 0.17.0: the snapshot, connect and key-lookup bodies and which store functions reach them.
`R/zot_check_files.R`, the two attachment functions in `R/literature_verify.R`, `0150`'s `collection_keys()`, `0280`'s
snapshot loop, `0270`'s `db()` and `file_state()`, and the two callers of the latter. cred#85's text.

Private text: the added lines were searched for home paths, temp paths, this machine's host name and private repository
references; no real value found. `data-raw/public_sweep.py commits` reports no hits. Its `tree` mode reports one
local-path hit at `planning/active/task_plan.md:65`, which is a description of a check and no path (an earlier round
noted it).
