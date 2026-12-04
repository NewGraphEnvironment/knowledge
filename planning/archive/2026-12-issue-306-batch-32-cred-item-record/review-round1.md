# Code-check round 1, batch 32 (#306): 789ea6fd...HEAD

## Checklist read

- code-check-python.md: in full.
- code-check-r.md, by heading (7 read): "`tryCatch()` nests its handlers, so a `stop()` in one is caught by a later
  one"; "Copy a live SQLite database with its `-wal`"; "`dbConnect(SQLite(), path)` CREATES the file, so a read has a
  write side effect"; "`on.exit()` at a script's top level never fires"; "`tempfile()` lives in the session tempdir,
  so a path printed in an error names a file R is about to delete"; "`system2(stdout = TRUE)` warns on a non-zero exit
  instead of raising, so a `tryCatch(error =)` around it never fires"; "A `data-raw/` script must load the source
  tree, not the installed package". The other headings were not read (none names a tool or shape this diff uses).
- code-check-shell.md: no heading read (the diff changes no shell); all not read.
- code-check-spatial.md: no heading read (no spatial code); all not read.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped), read through "A guard's scope,
  escape hatches, and remedies" in full and the rest by its opening paragraphs; "Documentation Staleness".

Probes run: cred 0.17.0's `crd_zot_snapshot`, `.crd_zot_copy_files`, `.crd_zot_connect`, `.crd_zot_disconnect`,
`.crd_zot_has_wal`, `.crd_zot_key_from_path`, `crd_store_check`, `crd_store_push`, `crd_store_build` and
`crd_store_update` printed and read; cred NEWS 0.8.1 to 0.17.0 read; a scan of cred's namespace for every function
that opens Zotero. `STRESS_SECS=0 LIVE=FALSE Rscript data-raw/zotero_copy_check.R` passes (every guard reads every
fixture, every interference case right). A mutation probe outside the repo removed cred's
`unlink(file.path(dest, basename(pair)))` from a copy of `crd_zot_snapshot`, and the `checkpoint` interference case
then read 8 rows where 10 are expected, so that case pins cred's clearing of a refused try's `-wal`. The committed
logs (`scripts/logs/rag/20261203_zotero_copy_check.txt`, `20261204_check_*`, `20261204_push*`) agree with the
counts the prose quotes; every push log holds one `"repo":` line; no host or home path found in the new logs.
Issues #337, #338, #14, #130, #290 and #306 resolve to titles about this work.

## Findings

- **[severity: fragile]** scripts/README.md:330-333 (and planning/active/task_plan.md:104) — the `ACTION=check`
  bullet lists the statuses `changed`, `attachment_gone`, `trashed`, `missing`, `not_recorded`, and its pass
  criterion after a rebuild is "no `missing`, `trashed`, `attachment_gone` or `not_recorded` row". cred 0.17.0's
  `crd_store_check()` has a sixth status, `no_library` (`ifelse(!here, "no_library", ...)`: the document's recorded
  library is not in the local Zotero, e.g. a check run on a machine that does not sync the group). A store whose
  rows all read `no_library` passes the documented criterion, though nothing was compared with Zotero. `0150`
  prints the rows, so a reader may catch it, but the stated pass rule fails toward pass. Name `no_library` in the
  list and the criterion (or state the pass as "every row `ok`, any `changed` explained").
  - **Rule:** code-check.md "A guard that fails toward pass"

- **[severity: fragile]** research/zotero_database.md:31-33 and CLAUDE.md:277 — "cred's own reads (...) the keys
  `crd_search()` names) take that copy whenever the `-wal` holds anything" / "every cred Zotero read takes it
  whenever the `-wal` holds anything". Not every read: `crd_search()` names keys through `.crd_zot_key_from_path()`,
  which catches `cred_zot_snapshot_unstable` and reads the live file `immutable=1` instead, with a
  `cred_zot_snapshot_fallback` warning, so during a sync the keys a query names come from the last checkpoint (a key
  added since reads NA). The build, update and check reads have no fallback and abort. The quantifier holds for
  those three, not for the query's key lookup.
  - **Rule:** none

- **[severity: fragile]** scripts/0150-store.R:24 — the header says a store built before cred 0.13.0 "reads
  not_recorded until it is rebuilt". `crd_store_update()` also records the items of the documents it keeps (it
  messages "Recording the Zotero item of ..." and writes `.crd_items_write(store@con, final_items)`; cred NEWS
  0.13.0), which the same header says at line 15 ("An update records the item of each kept document"). So an update
  clears `not_recorded` too; the two header sentences contradict each other.
  - **Rule:** none

No bug or security finding: the cred floor runs before every action; `collection_keys()`'s retry loop catches only
the unstable class, removes the snapshot directory on exit after the disconnect, and opens the folded copy
read-only; `ACTION=check` reads columns `crd_store_check()` returns; the copy check's `guard_refused` handler cannot
be reached by a broken hook or a renamed cred seam (a seam cred no longer calls leaves the hook unfired, which
stops the check).

index, diff and changed files read from file
