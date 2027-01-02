## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3 under `## Mechanisms`, and "Documentation Staleness"; the other 24 headings
  not read.
- `code-check-r.md`: "Copy a live SQLite database with its `-wal`"; 143 headings not read.
- `code-check-shell.md`: "On this Mac `stat` and `date` are GNU, so the same flag letter means something else" and
  "`grep -c` prints the count AND exits 1 when it is zero"; 79 headings not read.
- `code-check-spatial.md`: none of its 103 headings (no spatial tool or shape in the diff).

index, diff and changed files read from file

## Findings

- **[severity: bug]** research/zotero_database.md:16 — "Zotero truncates the `-wal` to 0 bytes after 300 s idle" is not
  what the code does as a reader would take it. `xpcom/db.js` registers the truncation on `nsIUserIdleService`
  (`addIdleObserver`, 300 s), so "idle" is the computer's user being away from input, not Zotero or its database being
  quiet. This branch's own hand log shows the difference: the `-wal` has an mtime of 07:06:30 UTC and is still 346,112
  bytes at 07:24:06 UTC, 17 minutes with no write. A reader would expect an empty `-wal` (and so cred's `immutable`
  read) five minutes after a sync. Say it is 300 s of user idle time (and `planning/active/findings.md`, which says
  only "the idle observer (300 s)", needs nothing more unless it is quoted).
  - **Rule:** none

- **[severity: fragile]** research/zotero_database.md:43 — "one that spans a commit and checkpoint returns a state that
  was never committed" states as certain what was shown once. The probe updated all 50,000 rows after 100 had been
  fetched. A commit that touches only pages already read, only pages not yet read, or another table leaves a state
  that was committed. cred#85 ("can return") and this branch's `CLAUDE.md` line ("can tear") both say it correctly.
  Write "can return".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/zotero_database.md:3 — the header says everything was verified on 2027-01-02 "bar
  three removal measurements of 2026-10-31 (under "What a guarded copy needs")". At least one more was not
  re-measured and sits outside that section, with no date: line 52, "Neither piece was found to matter in WAL mode
  (below)", the removal of `quick_check` and of the journal check. `findings.md`'s own claim 22 says that finding is
  2026-10-31's, and nothing "below" measures either piece. Also, only two of the three bullets meant are removal
  measurements; the change-counter bullet (line 77) is a count over commits, not a removal. Date line 52 and have the
  header name it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** knowledge#582 body, section 1 (the issue the research file cites) — "`scripts/0276-zotero-
  libraries-merge.py` would carry that copy to the central library" is false for a group library. `sat_files()` raises
  where a group item's bytes differ from the recorded hash (`0276`, line 122, "the file on disk is not the md5 Zotero
  recorded"), and a file in conflict has changed locally since that hash. It would carry the copy only from the
  personal library (or a row with no hash). Likewise `data-raw/zotero_library_triage.py` reads `file_state()` for the
  personal library only; a group library is read by `storageHash` (line 163). Whoever takes the issue would fix or
  test a path that already refuses. The research file's own sentence (the two readers "do not" count 5) is correct.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Checked and held

Both logs against every figure quoted from them; installed Zotero 10.0.11 code for the hash writes, the sync states,
the file check, the at-sync and as-needed download paths and the WAL choice; the upstream file list between the two
Zotero tags; installed cred 0.17.0's snapshot, connect, key-lookup and build read paths; the 18 hashless rows' storage
names and editable libraries, on a snapshot since deleted; cred#85's text. The added lines were searched for home
paths, temp paths, this host's name and private repository references: none found as real values.
`data-raw/public_sweep.py commits` reports no hits. `tree` mode reports one `local_path` hit at
`planning/active/task_plan.md:65`, which is not a real path, and that file leaves the scan when the planning folder is
archived.
