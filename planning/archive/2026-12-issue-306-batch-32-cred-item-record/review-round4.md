# Code-check round 4, batch 32 (#306): 789ea6fd...HEAD (HEAD ef29df91)

## Checklist read

- code-check-python.md: in full (the range changes no Python; read as instructed).
- code-check-r.md, by heading (4 read): "`tryCatch()` nests its handlers, so a `stop()` in one is caught by a later
  one"; "Copy a live SQLite database with its `-wal`"; "`dbConnect(SQLite(), path)` CREATES the file, so a read has a
  write side effect"; "`on.exit()` at a script's top level never fires". The rest not read (no tool or shape the fix
  commit touches; the fix changes one R comment only).
- code-check-shell.md: no heading read (no shell in the range); all not read.
- code-check-spatial.md: no heading read (no spatial code); all not read.
- code-check.md: the prose of every H3 under `## Mechanisms` (evidence blocks and table rows skipped); "A guard that
  fails toward pass", "A fixture that cannot reach the failure mode", "A proxy is not the property" and "Verification
  that reads its own output" read in full, the others by their opening paragraphs.

Probes run:

- cred 0.17.0 (installed): printed `crd_zot_snapshot`, `.crd_zot_connect`, `.crd_zot_key_from_path`, the message and
  `cat` lines of `crd_store_push`, the status ladder of `crd_store_check`; `utils::news(package = "cred")` for 0.9.0,
  0.12.0 and 0.13.0.
- Base `scripts/0150-store.R` at 789ea6fd: the deleted `snapshot()` (tries = 6, wait = 15, `Sys.sleep(wait)` after
  every refused try, the last included).
- Logs: every `scripts/logs/rag/20261204_push_*.log` (20 files: 10 dry runs, 10 `CONFIRM`), `20261203_zotero_copy_check.txt`.
- Private facts: grep of every non-planning file the range touches for home paths, host names, credentials: none
  added (the hits are pre-existing generic `PGPASSWORD`/`~/.pgpass`/`/Users/<name>` text). The push logs carry a
  `/tmp/Rtmp…` R tempdir path, which is no home path or host. No home path added under `planning/`.

## (a) The three fixed sentences, against their sources

1. **`collection_keys()`'s retry** — scripts/0150-store.R:84-93, research/zotero_database.md:35-38,
   planning/active/task_plan.md:79-81. The loop `for (i in 1:6)` calls `crd_zot_snapshot(zotero_dir, tries = 6)`,
   catches only `cred_zot_snapshot_unstable`, stops at `i == 6` before sleeping, and sleeps 15 s between calls: "called
   up to 6 times, 15 s apart" is **true**. "0150's own copy tried 6 times, 15 s after each refusal" / "waiting 15 s
   after each refusal" is **true** against the base `snapshot()` (6 tries, `Sys.sleep(15)` on each refused try).
   "cred's own reads in a build take cred's 3 tries 0.5 s apart" is **true** (`.crd_zot_connect()` calls
   `crd_zot_snapshot(zotero_dir)` with the default `tries = 3L`; `Sys.sleep(0.5)` when `i < tries`). (The 15 s is the
   pause between calls; each call can itself spend up to 2.5 s on its own six tries, so call starts are 15 to 17.5 s
   apart. "15 s apart" as the wait between them is not false.)
2. **CLAUDE.md:283-286** — "what each piece of the guard is for, measured by removing it from the scripts' guards, and
   cred's guard measured on the same fixtures, interference and stress, are `research/zotero_database.md`". **True**:
   research/zotero_database.md:55 says the pieces were measured by removing them from the scripts' guards, and 46-51
   report cred's guard on the fixtures, the interference cases (mid-copy writes refused, a checkpoint between tries
   read in its later state) and the 90 s stress (650 of 653 accepted, 3 gave up), all matching the copy-check log's
   `guards`, `interference` and `stress` tables. "Same fixtures" holds: the log runs every guard on the one fixture set.
3. **CLAUDE.md:288-290 and scripts/README.md:335-337** — "a push's dry run prints only the pushed store's manifest
   entry and the names of the others, and the push itself only the names; `0150 ACTION=push CONFIRM=TRUE` prints its
   dry run first, so each push log holds its own store's entry and names no other repository". **True**:
   `crd_store_push(dry_run = TRUE)` messages the upload target and the merged manifest's store names and `cat`s the
   one-store preview (cred NEWS 0.9.0: "prints only the selected store's manifest entry by default"); the real push
   messages only "Uploading <name>.duckdb (N MB)" and "Manifest updated -- now holds: <names>" (or a re-merge
   notice). 0150:254-258 runs the dry run unconditionally, then the push under `CONFIRM=TRUE`. Every one of the 20
   push logs holds exactly one `"repo":` line; in each `CONFIRM` log the single `"stores"` key is its own store
   (checked on coho in full: `"coho"`, `"repo": "NewGraphEnvironment/knowledge"`), followed by "Uploading" and
   "Manifest updated". The only other names in the logs are store names, not repositories.

## Enumeration re-walked (file:line, verdict)

Round 3's items, on the current tree (line numbers after ef29df91; CLAUDE.md shifted +1 from 286 on).

CLAUDE.md
- 250-253 (cred 0.8.1 compacting update; README's update bullet): true.
- 255-260 (0.13.0 records parent item, library, attachment, version; `ACTION=check`; `not_recorded` until rebuilt or
  updated; an update records kept items, no page range; path stays the identity): true (cred NEWS 0.13.0; the
  `crd_store_check()` status ladder: `not_recorded`, `no_library`, `missing`, `trashed`, `attachment_gone`,
  `changed`, `ok`).
- 275-279 (`crd_zot_snapshot()` copies the pair, size and mtime, folds the log; build, update, check take it whenever
  the `-wal` holds anything; `crd_search()`'s keys fall back with a warning; `collection_keys()` reads through it):
  true (`.crd_zot_connect()`, `.crd_zot_key_from_path()`'s `cred_zot_snapshot_fallback`).
- 279-283 (`0270`'s `db()`, `0280`'s `snapshot()` keep their own guard; the header counter is no guard): true.
- 283-286 (copy check runs cred's snapshot and read path and the two scripts' guards; pieces measured by removal from
  the scripts' guards; cred's guard on fixtures, interference, stress): true (fix 2).
- 286-288 (after a Web API write, build once Zotero has synced; a build before gives no sign): true.
- 288-290 (push dry run, push, `CONFIRM` log; no other repository): true (fix 3).
- 296-299 (one floor 0.13.0 checked first; 0.12.0, 0.9.0, 0.8.1, 0.5.0 attributions; group as `library`): true.
- 335-336 (one sitting once Zotero has synced; cred reads uncheckpointed commits from 0.12.0): true.

NEWS.md
- 3: true (the push-log clause agrees with the 20 logs).

research/README.md
- 12: true (consistent with zotero_database.md:46-55).

research/zotero_database.md
- 3-6 (header): true.
- 17 (immutable read cred's blind spot until 0.12.0): true (NEWS 0.12.0).
- 29-31 (snapshot: pair, size and mtime to the microsecond, unlinks a refused try's copies, folds the log): true
  (`format(info$mtime, "%Y-%m-%d %H:%M:%OS6")`; `unlink(file.path(dest, basename(pair)))`; TRUNCATE then DELETE).
- 31-33 (build, update, check take the copy when the `-wal` holds anything, stop when every try is refused, read live
  immutable when 0 bytes): true.
- 33-35 (`crd_search()`'s keys fall back, warn `cred_zot_snapshot_fallback`, NA for a key added since): true.
- 35-38 (`collection_keys()` up to 6 calls 15 s apart; old copy 6 tries, 15 s after each refusal; cred's 3 tries
  0.5 s apart): true (fix 1).
- 39-40 (`0280` until #337; `0270` stays): true.
- 42-44 (cred has no `quick_check`, no open-journal check): true (none in `crd_zot_snapshot`).
- 46-51 (cred's guard measured): true against the log.
- 55 (pieces measured by removal from the scripts' guards; cred's guard has all three): true (copies the `-wal`,
  compares size and mtime, clears the try's copies).

scripts/README.md
- 24-25 (run table: update, check): true.
- 305-306 (update records kept items, no page range; a rebuild does): true.
- 318-321 (build records parent item, library, attachment, version; cred and `collection_keys()` read a consistent
  copy with its `-wal`): true as written for the case the sentence is about (a `-wal` holding commits; with a 0-byte
  `-wal` there is nothing uncheckpointed to miss).
- 330-334 (`ACTION=check` statuses and pass rule): true.
- 335-337 (push lines): true (fix 3).
- 338-340 (every action needs 0.13.0; attributions): true.

scripts/0150-store.R
- 9, 15-16, 21-24, 26 (usage notes): true (26: "push prints a dry run, then uploads and merges the manifest with
  CONFIRM=TRUE" matches 254-258).
- 28-32 (floor and what each version brought): true.
- 37-40, 44-47: true.
- 60-65 (floor comment and message): true.
- 84-86 (retry comment): true (fix 1).

data-raw/zotero_copy_check.R
- 24, 28-31, 34-36, 41-42: true (cred's guards 3 tries, 0.5 s sleep; the scripts' guards as configured).
- 140-141, 227-230, 272-273: unchanged by the fix; round 3's verdict (true) stands.

Copies elsewhere (round 3's (b)), re-grepped (`real push`, `6 times`, `15 s`, `same way`, `merged manifest`,
`0-byte`, `quit Zotero`, `-wal` warning, `cred 0.4.0`, `0.5.0`, `immutable`, `push itself`, `own store's entry`,
`names no other`, outside planning/archive/ and scripts/logs/):
- planning/backlog.md:35-40, 521-529: stale against the code but dated records, updated after the merge: not a finding
  (as round 3).
- scripts/0280-literature-verify.R:16, 134-147; scripts/0270-habitat-collection-build.py:69-86;
  data-raw/zotero_library_triage.py:57-58; scripts/README.md:599-603: true.
- planning/active/task_plan.md:48-50 ("a real push prints only the store names (cred 0.17.0's `crd_store_push()`)"):
  true of `crd_store_push()` itself, which it names; 79-81: true (fix 1); 107-110: records the measured `CONFIRM` log
  correctly.
- planning/active/findings.md:7-9, 19, 25, 52: true (52: every push log holds one `"repo":` line, its own store's).
- No other tracked text outside planning/archive/ and scripts/logs/ still says a real push prints only names without
  the `CONFIRM` qualification, "measured the same way", or "retried 6 times".

## Clean

The three sentences fixed in ef29df91 each read true against their sources, every item of round 3's enumeration reads
true on the current tree, and the fix commit introduced no defect (it changes prose and one R comment; no code path
moved).

index, diff and changed files read from file
