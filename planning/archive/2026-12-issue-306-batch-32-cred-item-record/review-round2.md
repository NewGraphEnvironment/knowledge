# Code-check round 2, batch 32 (#306): 789ea6fd...HEAD

## Checklist read

- code-check-python.md: in full.
- code-check-r.md, by heading (4 read): "`tryCatch()` nests its handlers, so a `stop()` in one is caught by a later
  one"; "Copy a live SQLite database with its `-wal`"; "`dbConnect(SQLite(), path)` CREATES the file, so a read has a
  write side effect" (its `SQLITE_RO` on a WAL-mode file bullet included); "`on.exit()` at a script's top level never
  fires". The other headings were not read (none names a tool or shape this diff uses).
- code-check-shell.md: no heading read (the diff changes no shell); all not read.
- code-check-spatial.md: no heading read (no spatial code); all not read.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped), "A guard that fails toward pass" and
  "A fixture that cannot reach the failure mode" in full, the rest by their opening paragraphs.

Probes run:

- cred 0.17.0's `crd_zot_snapshot`, `.crd_zot_connect`, `.crd_zot_key_from_path`, `.crd_zot_copy_files`,
  `.crd_zot_has_wal`, `.crd_zot_disconnect`, `crd_store_check` and the page and item handling of `crd_store_update`
  printed and read; every function in cred's namespace that opens Zotero listed (only `.crd_zot_key_from_path`, the
  key lookup `crd_search()` uses, falls back to the live file on a refused copy); cred NEWS 0.9.0, 0.12.0 to 0.17.0
  read. The NEWS, CLAUDE.md, scripts/README.md, research and header claims about 0.9.0, 0.12.0 and 0.13.0, about an
  update recording kept documents' items and reading no page range, and about `crd_store_check()`'s columns and
  statuses hold against that source.
- `STRESS_SECS=0 LIVE=FALSE Rscript data-raw/zotero_copy_check.R` passes (every guard reads every fixture; every
  interference case right).
- Mutation in a detached worktree (removed after): `crd_zot_snapshot`'s stability test forced to `changed <- FALSE`
  in the loaded namespace; cred's three interference cases then read 8, 8 and 8 where NA, NA and 10 are expected and
  the check stops, so the hook reaches cred's stability check.
- Logs: `20261203_zotero_copy_check.txt`'s stress (653 calls, cred's snapshot 650 accepted, 3 gave up, read path
  653, none uncommitted) and live (7,552) figures agree with the research file; every `20261204_check_*` log is all
  `ok` at the counts findings.md gives; every `20261204_push*` log holds one `"repo":` line; no host or home path in
  the new logs.
- Round 1's three fixes are in place (scripts/README.md's status list and pass rule, CLAUDE.md's and the research
  file's scoping of the snapshot read, the 0150 header's "rebuilt or updated"). Every tracked copy of each fact was
  grepped (cred version claims, `immutable`, `snapshot()`, `-wal` warning, merged manifest); one sibling copy remains
  (finding 1).

## Findings

- **[severity: fragile]** scripts/0150-store.R:37-39 — the header's "What changed from 0151" bullet still says,
  unqualified, that cred reads a consistent copy of the file and its `-wal` whenever the `-wal` holds commits. This is
  the sibling copy of round 1's second finding, fixed in CLAUDE.md and research/zotero_database.md but not here: cred
  0.17.0's `.crd_zot_key_from_path()` (the key lookup `crd_search()`, and so this script's own `ACTION=query`, uses)
  catches `cred_zot_snapshot_unstable`, warns `cred_zot_snapshot_fallback` and reads the live file `immutable=1`, so
  during a sync the keys a query names come from the last checkpoint. The sentence holds for build, update and check
  (no fallback; they abort), which is what its "so a build sees" clause is about; scope the first clause the same way.
  - **Rule:** none

- **[severity: security]** planning/active/findings.md:27 — names a home-relative local path (the rebuild worktree's
  location on the store build host). The repo's CLAUDE.md says `planning/` carries no home paths from 2026-10-16, and
  the public sweep checks `planning/active/` for local paths; the host label beside it is allowed, the path is not.
  Describe it as "a worktree of this branch with its own `data/rag/`".
  - **Rule:** none

No bug found in the code: the cred floor runs before every action; `collection_keys()` retries only the unstable
class, registers the snapshot directory's removal only once a copy is held (cred removes its own directory on a
refusal), disconnects before the unlink, and opens the folded, DELETE-mode copy read-only, so no `-wal` or `-shm` is
written; `ACTION=check` reads columns `crd_store_check()` returns; in the copy check, `refused()` is defined before
any guard runs, `py_guard()`'s local was renamed so it does not shadow it, the `guard_refused` handler returns a value
and raises nothing, and a hook cred no longer calls leaves `fired` FALSE, which stops the check.

index, diff and changed files read from file
