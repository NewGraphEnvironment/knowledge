# Code-check round 3 (#313), branch diff origin/main...HEAD

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped). Of the
  stand-alone rules, none names a tool or shape this diff uses beyond those mechanisms; none read.
- code-check-r.md: "Copy a live SQLite database with its `-wal`" (the scripts read `zotero.sqlite` through 0270's
  `db()`, which this diff does not change). No other heading names a tool this diff uses (no R changed); the rest
  not read.
- code-check-shell.md: no heading names a tool or shape this diff uses (no shell changed); none read.
- code-check-spatial.md: no heading names a tool or shape this diff uses; none read.

## Mechanism

Rounds 1 and 2 found one shape twice: a decision reads "has a file" (or "is the same library") from a proxy, and
whatever the proxy cannot see falls into the definite value "no file", which every later decision reads as
"nothing to carry", so held (triage) or done (0276). Round 1 fixed the linked-file arm (a linked file found
nowhere read as no file); round 2 fixed the account check, whose two sides were built from different populations.
The proxy for a stored file is still `storageHash IS NOT NULL`, in the triage's `items()` and in 0276's
`sat_files()`, and the branch's new "found nowhere" guard covers only `linkMode = 2`. So the arm the round-1 fix
did not reach is a stored (imported) attachment with no `storageHash`. Finding 1 is that arm.

## Findings

- **[severity: fragile]** data-raw/zotero_library_triage.py:156-164 (with 395-399) and
  scripts/0276-zotero-libraries-merge.py:125-137 (with 140-148). A stored attachment (`linkMode` 0 or 1) with no
  `storageHash` counts as no file in both scripts. Both `unfound`/`missing` guards read only `linkMode = 2`, so
  the population the guard reads (linked attachments) is narrower than the population the held/done decision
  acts on (every attachment of the item). Zotero writes the hash only once a file is uploaded or downloaded
  (CLAUDE.md, "Read `zotero.sqlite`…": syncState 1 or 4 is a file still to come, and a stub has no hash). So a
  personal PDF added on another machine and not yet downloaded here reads as no file. Its `present` row then gets
  `central_file` blank, `held()` reads it as held, and the summary prints "personal library: kept, every row
  held" with nothing named. 0276 would also mark an upload or copy row for such an item done, since `chosen()`
  returns `[]` and `carry([])` is True. Shown: with a scratch copy of the triage CSV as OUT, I wrapped `z.db()` to
  set `storageHash = NULL, syncState = 1` on one imported PDF of a personal `present` row (its only attachment,
  `central_file` `same`). A normal run then wrote that row as `pdfs 0, central_file '', present`, and the summary
  still read "0 `present` items are not held … personal library: kept, every row held". In the live copy today
  the arm holds one real case: 8C7YY8Y8 (imported, no hash, syncState 2, no file on disk) is the only file of
  personal `present` row Y9RP76TI, which reads as held. 0276's `sat_files` + `chosen` on Y9RP76TI return
  `files [] missing []`, passing silently. That case is benign (the bytes exist nowhere and Y9RP76TI has no
  merges row). But it is an absence the run does not name, and the summary line "N linked file(s) resolve
  nowhere, each listed in KNOWN_ABSENT" reads as if every absence were listed. For the groups the arm is not new,
  but the branch is where it meets a library that is not group-synced storage. One fix in the shape of round 1's:
  have both scripts also collect stored attachments with no hash (or with syncState 1/4) into `unfound`/`missing`,
  so they stop or are listed like a linked file.
  - **Rule:** code-check.md "A proxy is not the property"; also code-check.md "A guard's scope, escape hatches,
    and remedies" (the guard reads a narrower population than the decision it protects).

- **[severity: fragile]** scripts/0276-zotero-libraries-merge.py:340-346 against 229-243. `check()` is the guard
  that "refuses an input that does not describe the triage: before any read of Zotero". For `fields` it checks
  only for a dict with `itemType` and `title`, while `record()` also needs `creators` to be a string (it calls
  `.split(";")`). A `fields` cell with `"creators": ["…"]` (a natural JSON spelling) passes `check()`. It then
  raises AttributeError in `record()`, which `main()`'s `except RuntimeError` does not catch, so the run aborts
  mid-way after earlier rows' Zotero writes. The triage file is written row by row, so nothing is lost, but the
  per-row FAIL-and-continue contract breaks. Shown: `check()` passed a copy of merges with that cell, and
  `record({"itemType":"report","title":"t","creators":["a"]}, "C")` raised AttributeError. The three committed
  `fields` cells all hold string creators, so this does not fire today.
  - **Rule:** code-check.md "A guard that fails toward pass" ("Where the guard sits": the pre-write check does not
    cover every way the write step can fail).

Nothing found in the five earlier changes: (1) the item-key overlap check compares live keys from the population
the rows come from (row 2); (2) and (3) fire as intended on their own population (rows 4, 19); (4) is (1)'s
population; (5) is a comment.

## Enumeration

Every `sys.exit(`, `raise RuntimeError(` and held/ready/refuse `if` the branch adds or changes in the three
scripts, by walking the diff.

| # | Site | Decides | Population read | Population the guarded action acts on | Same? | Shown firing (how) |
|---|---|---|---|---|---|---|
| 1 | 0270 `personal_library()` sys.exit (used by triage:315, 0276:389) | refuse unless one user library | `libraries` where type = 'user' | the library whose items become `user` rows / are carried | yes | in-memory sqlite with two user libraries: exit "holds 2 user libraries, not 1" |
| 2 | triage:318-322 account check | refuse when fewer than half the recorded personal keys are live | `mine`: CSV `user` keys; `live`: `items()` of the personal library (live, top-level, no notes) | rows built by `items()` of the same library | yes (round 2 fix holds) | `--check`, personal library patched to group 2517476's: "0 of the 868"; `items()` patched to drop two thirds: "289 of the 868"; unpatched baseline: "is current" |
| 3 | triage:386-388 verdict set per library | refuse `keep` on a group row and `discard` on a personal row | row verdict + gid | that row | yes | scratch CSV: user 26VC4JEJ set to `discard` refused; group 5JF2CEY3 set to `keep` refused |
| 4 | triage:395-399 `lost` (with items():166-181) | stop on a linked file found nowhere | `linkMode = 2` attachments of non-central libraries | each item's file set, so `central_file`, so `held()` | **no**: stored attachments with no `storageHash` are outside both | `KNOWN_ABSENT = {}`: exit naming DBFD76TB. Gap shown by the syncState-1 patch (Finding 1) |
| 5 | triage `KNOWN_ABSENT` (escape hatch) | let a listed absent linked file pass | attachment key DBFD76TB | parent AWQ4PUVF, `present` by title, `central_file` blank, read as held | yes (by key); the hatch makes AWQ4PUVF read as held by design, with a reason naming where it was looked for | covered by row 4's mutation |
| 6 | triage `held()` for personal rows (unchanged code, new population) | held = `central_file` in (same, blank) | the item's files: stored-with-hash plus linked-found | readiness "every row held", `present` not-held count | **no**: same gap as row 4 | Finding 1 patch: row flipped `same` to blank, still held |
| 7 | triage:282 readiness, personal library | label kept; `keep` not counted as holding back | personal rows | summary only (refuses nothing) | yes | baseline prints "personal library: kept, every row held" |
| 8 | triage `gnum`/`gsort` in `carried`, `gone`, sorting | the personal library is never retired, never "gone" | prior group ids | carried rows, `gone` refusal, row order | yes | baseline `--check` reports the file current (1036 rows, the 868 personal rows kept, in order) |
| 9 | 0270 `attachment_file()` returns None when not a file | found or not | `itemAttachments.path` | triage `unfound`, 0276 `missing`, 0270 `local_pdf` skip | yes | old and new resolvers over all 177 linked paths: 170 both (same path), 0 lost, 6 gained, 1 neither (DBFD76TB). No entry under the base attachment folder ends in a dot or space, so `rstrip(" .")` cannot lose a path that resolved before |
| 10 | 0276:379 header check | refuse a merges file without `fields` | merges header | every row read | yes | `MERGES_COLS` patched, `main(--dry-run)` exits before `db()` (db stubbed to fail) |
| 11 | 0276 `check()` copy row: `fields` iff standalone | refuse a mismatch | triage `item_type`, row `fields` | `do_copy`'s choice of `record()` or `item_json()` | yes | FKZDQ79G with `fields` blank: refused |
| 12 | 0276 `check()` copy row: `fields` JSON shape | refuse a non-object or missing itemType/title | `fields` | `record()` body | **no**: `record()` also needs `creators` to be a string | bad JSON and `[1]` refused; `creators` as a list passes, then AttributeError (Finding 2) |
| 13 | 0276 `check()` file row: triage `present` naming a copy | refuse otherwise | triage row | `do_file`'s `library9_key` | yes | a file row on `keep` row 26VC4JEJ: refused |
| 14 | 0276 `check()` file row: collection_key; no files/why | refuse | merges row | `in_collection` | yes | blank collection_key refused; files+why on 9DNWY4LA refused |
| 15 | 0276 `check()` `fields` on a non-copy row; unknown action | refuse | merges row | dispatch at 0276:401 | yes | `fields` on upload 54K4NTCH refused; action `move` refused |
| 16 | 0276:388/399 `lib_of[USER]` only when personal rows are in scope; refuse a row whose library is absent | load the personal library | merges rows under the `--only` filter | the same filtered rows in the loop | yes | by reading: one filter expression both times; the live log ran 56 user rows, 0 failed |
| 17 | 0276 `sat_item()` raise | refuse a key not live in its library (stands in for the account check in 0276) | the row's item key in the chosen library | that item | yes | AWQ4PUVF looked up in group 2517476's library: "not a live item" |
| 18 | 0276 `chosen()` raise on `missing` | refuse a row that would carry a linked file found nowhere | `linkMode = 2` attachments of the item | `carry()`, then `done`, then the triage write | **no**: stored attachments with no hash are in neither `files` nor `missing` | AWQ4PUVF (live copy): refused naming DBFD76TB; unit cases `''`/`M9` refused, `A1` passes. Gap: Y9RP76TI returns `files [] missing []`, passes (Finding 1) |
| 19 | 0276 `sat_files()` stored-file raises (not `storage:`, not on disk) | refuse | `linkMode` 0/1 with a hash | carry | yes (pre-existing) | not re-fired; unchanged code |
| 20 | 0276 `carry()` md5 recheck for a linked file | refuse changed bytes | md5 read moments earlier by the same process | upload | self-referential, ACCEPTED residual | n/a |
| 21 | 0276 `carry()` second-PDF refusal | refuse a PDF where the central copy holds one with other bytes | file `ctype` | upload | yes: every personal `.pdf` linked file has contentType `application/pdf` (0 mismatches) | not re-fired; unchanged code |
| 22 | 0276 `do_file` returns done, no triage write | finish a file row | merges row | in_collection only | yes | live log: 5 file rows "added to"; reruns read "member" by the code path |
| 23 | 0276 `note()` mark | skip when a note naming the personal library and item is present | central item's children | note POST | yes | live log line "PJL2ZTAW held, note present" on the re-carried row |

Probes were read-only: Python processes importing the modules, `z.db()`'s guarded temp copy (patched only in its
copy), triage `--check` or OUT pointed at a scratch CSV, no 0276 run past `check()`; `git status` was clean after.

index, diff and changed files read from file
