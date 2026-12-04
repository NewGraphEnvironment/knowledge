# Code-check round 3, batch 32 (#306): 789ea6fd...HEAD

## Checklist read

- code-check-python.md: in full.
- code-check-r.md, by heading (4 read): "`tryCatch()` nests its handlers, so a `stop()` in one is caught by a later
  one"; "Copy a live SQLite database with its `-wal`"; "`dbConnect(SQLite(), path)` CREATES the file, so a read has a
  write side effect" (its `SQLITE_RO` on a WAL-mode file bullet included); "`on.exit()` at a script's top level never
  fires". The other headings were not read (none names a tool or shape this diff uses).
- code-check-shell.md: no heading read (the diff changes no shell); all not read.
- code-check-spatial.md: no heading read (no spatial code); all not read.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows and evidence blocks skipped): "A guard that
  fails toward pass", "A fixture that cannot reach the failure mode" and "A proxy is not the property" in full, the
  other eleven by their opening paragraphs.

Probes run:

- cred 0.17.0 (installed) printed and read: `crd_zot_snapshot`, `.crd_zot_connect`, `.crd_zot_has_wal`,
  `.crd_zot_key_from_path`, `.crd_zot_copy_files`, `crd_store_check`, and the output lines of `crd_store_push`; every
  function in cred's namespace that reads Zotero listed (`crd_store_check`, `.crd_zot_key_pdfs`,
  `.crd_zot_collection_pdfs`, `crd_zot_src_lookup`, `crd_zot_abstract_lookup` go through `.crd_zot_connect()`; only
  `.crd_zot_key_from_path` falls back to the live file). cred NEWS 0.6.0 to 0.17.0 read.
- `STRESS_SECS=0 LIVE=FALSE Rscript data-raw/zotero_copy_check.R`: PASS (every guard reads every fixture; every
  interference case right).
- Logs: `scripts/logs/rag/20261203_zotero_copy_check.txt` (stress 653 calls; cred's snapshot 650 accepted, 3 gave up;
  read path, `0280`, `0270` 653; none uncommitted; live 7,552 for every guard) agrees with the research file;
  `20261204_push_coho.log` (a `CONFIRM` run) holds the dry run's `"repo":` entry, then "Manifest updated -- now holds";
  every `20261204_push*` log holds one `"repo":` line.
- No home path in `planning/active/` (grep for `/Users/`, `~/`); none added by any commit in the range.

## Enumeration (file:line, verdict)

(a) Sentences the range wrote or changed, against cred 0.17.0's source and NEWS, the code and the logs.

CLAUDE.md
- 250-253 (cred 0.8.1 compacting update; README's update bullet says what a rebuild reads that an update does not): true.
- 255-260 (0.13.0 records parent item, library, attachment, version; `ACTION=check`; `not_recorded` until rebuilt or
  updated; update records kept items, no page range; the path stays the identity): true (NEWS 0.13.0, `crd_store_check`).
- 275-279 (`crd_zot_snapshot()` copies the pair, size and mtime, folds the log; build, update, check take it whenever
  the `-wal` holds anything; `crd_search()`'s keys fall back with a warning; `collection_keys()` reads through it): true.
- 279-283 (`0270`'s `db()` and `0280`'s `snapshot()` keep their own guard; the header counter is no guard): true.
- 283-285 (the copy check runs cred's snapshot, read path and the two scripts' guards on the fixtures): true;
  "and cred's guard measured the same way": **false as read** (finding 2).
- 285-287 (after a Web API write, build only once Zotero has synced; a build before the sync gives no sign): true.
- 287-289 (from cred 0.9.0 a dry run prints only its own entry and the others' names, "and a real push only the
  names"): **false for `0150 ACTION=push CONFIRM=TRUE`** (finding 3); the conclusion (no other repository) is true.
- 295-298 (one floor, 0.13.0, checked first; 0.12.0, 0.9.0, 0.8.1, 0.5.0 attributions; group passed as `library`): true.
- 334-335 (one sitting once Zotero has synced; cred reads uncheckpointed commits from 0.12.0): true.

NEWS.md
- 3 (reads through `crd_zot_snapshot()`; own guard and `-wal` warning gone; 0.13.0 floor; `ACTION=check`; ten stores
  rebuilt; push log names no other repository; copy check tests cred's guard): true (ten cred-built build lines in
  `scripts/README.md`, ten rebuild and check logs).

research/README.md
- 12 (where the guard lives; cred's guard measured on the same fixtures, interference and stress): true.

research/zotero_database.md
- 3-6 (header: verified dates, issues, producer, log): true.
- 17 (immutable read was cred's blind spot until 0.12.0): true.
- 29-31 (snapshot: pair, size and mtime to the microsecond, unlinks a refused try's copies, folds the log): true.
- 31-33 (build, update, check take the copy when the `-wal` holds anything, stop when every try is refused, read the
  live file immutable when it is 0 bytes): true.
- 33-35 (`crd_search()`'s keys fall back, warn `cred_zot_snapshot_fallback`, NA for a key added since): true.
- 35-37 (`collection_keys()` "retries a refusal ... 6 times 15 s apart"): **false by one** (finding 1); "its own copy
  tried 6 times 15 s apart": true.
- 37-38 (cred's own reads take 3 tries 0.5 s apart): true (`.crd_zot_connect()` calls the default `tries = 3L`).
- 39-40 (`0280` until #337; `0270` stays): true.
- 42-44 (cred has no `quick_check` and no open-journal check; an open journal exists only in rollback mode): true.
- 46-51 (cred's guard measured): true against the log.
- 55 (pieces measured by removing them from the scripts' guards; cred's guard has all three): true.

scripts/README.md
- 24-25 (run table: update; check): true.
- 305-306 (update records kept items, no page range; a rebuild does): true.
- 318-321 (build records parent item, library, attachment, version; cred and `collection_keys()` read the copy): true.
- 330-334 (`ACTION=check`: six statuses, each defined as `crd_store_check()` sets it; pass rule): true.
- 335-336 ("a real push only the names"): **false for `0150`'s `CONFIRM` run** (finding 3).
- 337-339 (every action needs 0.13.0, refuses older; attributions): true.

scripts/0150-store.R
- 9, 15-16, 21-24, 26 (usage notes; update records kept items; check; `not_recorded` until rebuilt or updated; push):
  true.
- 28-32 (floor and what each version brought): true.
- 37-40 (build, update, check read the copy when the `-wal` holds commits; `collection_keys()` the same copy; query
  keys fall back): true.
- 44-47 (path identity; parent item, library, version recorded): true.
- 60-61, 63-65 (floor comment and message): true.
- 84-86 ("a refusal is retried 6 times 15 s apart, the tolerance 0150's own copy had"): **false by one** (finding 1).

data-raw/zotero_copy_check.R
- 24 (immutable: 0150 and cred before cred 0.12.0): true (0150's builds read through cred until 0.12.0).
- 28-31 (the four guards; `.crd_zot_connect()`'s two paths; what build, update, check read): true.
- 34-36 (cred copies both files in one call; the hook copies them one at a time; read path left out of interference):
  true.
- 41-42 (cred's guards 3 tries, cred sleeps 0.5 s, no wait; scripts 500 tries 5 ms apart): true.
- 140-141, 227-230, 272-273 (refusal by class; the hook in a child of cred's namespace): true.

(b) Copies elsewhere in tracked text of a fact the range changed.

- planning/backlog.md:35-40 and 521-529 (`0150` checks 0.5.0 before a build or update, none before a push;
  `research/zotero_database.md` names `0150`'s copy of the guard): stale against the code, but each sits in a dated
  record ("Verified: 2026-11-30 ... against origin/main a7a0320c", move 32's plan) that was true when written, and
  move 22's row is updated after the merge (task_plan, "Owed at the end"). Not a finding.
- scripts/0280-literature-verify.R:16 (before cred 0.5.0 `crd_zot_src_lookup()` took the newest attachment): true.
- scripts/0280-literature-verify.R:134-147 (its own guard; "same rule as 0270's db()", no longer naming `0150`): true.
- scripts/0270-habitat-collection-build.py:69-86 (`db()` docstring): true.
- data-raw/zotero_library_triage.py:57-58 (reads through `0270`'s `db()`): true.
- scripts/README.md:599-603 (`0270` reads a checked copy; wait for Zotero to sync before building): true.
- planning/active/task_plan.md:48 (cred's dry run prints one entry, a real push the names): true of `crd_store_push`;
  109-111 record the measured `CONFIRM` log correctly.
- planning/active/task_plan.md:79-81 ("retrying ... up to 6 times 15 s apart"): false by one, the same as finding 1.
- planning/active/findings.md:7-9, 19, 25, 52: true.
- No other tracked text (outside planning/archive/ and scripts/logs/) names 0150's `snapshot()`, its `-wal` warning,
  quitting Zotero, a 0-byte `-wal`, the whole merged manifest in a push log, cred 0.4.0, or an immutable cred read as
  current.

## Findings

- **[severity: fragile]** research/zotero_database.md:36-37, scripts/0150-store.R:86 (and planning/active/task_plan.md:79-80)
  — "retries a refusal (`cred_zot_snapshot_unstable`) 6 times 15 s apart" / "a refusal is retried 6 times 15 s apart".
  `collection_keys()` (0150:88-93) calls `crd_zot_snapshot(tries = 6)` at most 6 times and sleeps 15 s only between
  calls (`if (i == 6) stop(...)` comes before `Sys.sleep(15)`), so a refusal is retried at most 5 times, after 5 waits
  (75 s), where the old `snapshot()` tried 6 times and waited 15 s after each refused try. Say "calls it up to 6 times,
  15 s apart" in each copy.
  - **Rule:** none

- **[severity: fragile]** CLAUDE.md:284-285 — "what each piece of the guard is for, measured by removing it, and cred's
  guard measured the same way, are `research/zotero_database.md`". The research file measured the pieces by removing
  them from the scripts' guards only (line 55: "Each piece below was measured by removing it from the scripts'
  guards; cred's guard has all three"), and reports cred's guard on the fixtures, interference and stress (lines
  46-51), not by removing any piece from it. "The same way" reads as by removal, which the cited file does not hold.
  research/README.md:12's "cred's guard measured on the same fixtures, interference and stress" is the true form.
  - **Rule:** none

- **[severity: fragile]** CLAUDE.md:287-289 and scripts/README.md:335-336 — "an `0150 ACTION=push` dry run prints only
  the pushed store's manifest entry and the names of the others, and a real push only the names". That holds for
  `crd_store_push()` itself, but `0150`'s real push (`CONFIRM=TRUE`, 0150:254-258) runs the dry run first, so its log
  holds the store's own entry and then the names: `scripts/logs/rag/20261204_push_coho.log` carries one `"repo":` line
  and the "[dry run]" lines before "Uploading". task_plan.md:109-111 records this measured fact; the two prose copies
  drop it. The conclusion (a committed push log names no other repository) is true; the clause about what a real push
  prints is not, for the command these sentences name.
  - **Rule:** none

No bug or security finding in the code: the floor runs before every action; `collection_keys()` catches only the
unstable class, registers the directory's removal once a copy is held and disconnects before it, and opens the folded
DELETE-mode copy read-only; `ACTION=check` reads columns `crd_store_check()` returns; in the copy check the
`guard_refused` handler is innermost, so a refusal never reaches the `error =` handler, and a hook cred no longer calls
leaves `fired` FALSE, which stops the check.

index, diff and changed files read from file
