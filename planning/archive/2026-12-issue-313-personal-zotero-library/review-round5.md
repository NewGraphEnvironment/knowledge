# Code-check round 5 (#313), branch diff origin/main...HEAD at 7d11930f

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of the 14 H3s under `## Mechanisms`, table rows and evidence blocks skipped. No stand-alone
  rule names a tool or shape this diff uses beyond those mechanisms; none read.
- code-check-r.md: none read. No R changed. The rule the scripts copy is checked by reading R/zot_check_files.R itself,
  not a checklist heading.
- code-check-shell.md: none read (no shell changed).
- code-check-spatial.md: none read (nothing spatial).

## Mechanism

Round 4 moved the hashless reading into one function, 0270's `hashless_file()`, in #440's order. Its four arms are
right, and both callers read it the same way (rows 24 to 31 below). But #440's first arm is wider than this function's
population. R/zot_check_files.R:58-61 stops on any row at syncState 1 or 4 (`owed`), with a hash or without one.
At 4 the older file is still on disk; at 1 the new file has not downloaded. The branch applies that arm only to
stored files with no hash. The personal library's hashed stored files still go through the old hashed arm, which reads
`storageHash` and never reads `syncState`. Zotero writes that hash only when it downloads or uploads the file
(R/zot_check_files.R:16-17). So for a file whose download is owed, the hash is the superseded file's.

This is round 4's case (b), one population over: the guard is narrower than the population whose files decide
`central_file`, and so `held()`. It also makes two claims wider than the code. CLAUDE.md says the triage refuses "a
stored file still to download". The triage's `items()` docstring and `hashless_file()` say they use
"R/zot_check_files.R's order (#440)".

## Findings

- **[fragile]** data-raw/zotero_library_triage.py:157-166 (the hashed arm, now also applied to the personal library)
  and scripts/0276-zotero-libraries-merge.py:142-152 (0276's hashed arm). Neither reads `syncState`. Take a hashed
  stored personal attachment at syncState 1 (a new file to download) or 4 (replaced elsewhere, older file on disk):
  - The triage reads it by its old `storageHash`. If the central copy holds that old file, the row reads `same` and
    is held, while the current file may be one the central library lacks.
  - 0276 carries the bytes on disk. `carry()`'s md5 recheck compares them with the same old hash, so it passes, and
    the superseded file would be uploaded.
  #440 stops on both cases.
  Shown in a separate process, with `z.db()` wrapped so that only its temporary copy (under the per-user temp dir)
  was edited, `--check`, and OUT pointed at a scratch copy. The target was imported PDF 24NEMYVW (hash f39f1c9c, on
  disk), the only file of personal `present` row DPEPGBV6, whose `central_file` is `same`:
  - Triage at syncState 4, then 1: exit 0, "personal library: kept, every row held", "is current". Nothing named
    it.
  - 0276 on a `z70.db()` copy, the same two states: `sat_files`/`chosen(found, "")` returned
    `[('24NEMYVW', 'f39f1c9c')]` to carry.
  - Control: the same attachment with its hash removed, at syncState 1, stops the triage ("1 linked or
    still-to-download file(s) resolve nowhere (24NEMYVW)") and is refused by `chosen()`.
  None today: all 540 hashed stored personal attachments are at syncState 2 and on disk (measured on the guarded copy
  just now).
  Fix: put every personal stored attachment through the owed arm first. For example, select `syncState` in both
  hashed queries and route 1 or 4 to `unfound` (triage) or `missing` (0276), at least for the personal library.
  Better, read hashed and hashless rows through one helper, so the two scripts cannot read them differently.
  - **Rule:** code-check.md "A proxy is not the property" ("A guard proving that some check has complete COVERAGE
    must ask a wider question than the check does": `storageHash IS NULL` stands in for "a download may be owed").
    Also "A guard's scope, escape hatches, and remedies" (a comment and a CLAUDE.md sentence worded wider than the
    code reaches).

Nothing else found in the round-4 fix:
- `hashless_file()`'s four arms each fire as their docstring says. A `syncState` of NULL or any other non-integer
  falls to `pending`, which is a stop.
- Round 4's finding 2 is closed: a hashless file on disk at syncState 0 is hashed by the triage and carried by its
  bytes in 0276.
- 0276 reads hashless files in group rows too, which is wider than the triage. It fails toward refusal, and the kept
  group 2517476 holds no hashless stored attachment today (0 counted), so there is no effect.

## Enumeration

Every `sys.exit(`, `raise RuntimeError(` and held/ready/refuse `if` that the branch adds or changes in the three
scripts, walked again over the current code (7d11930f). Rows 1-23 are code unchanged since ed0b5082 (the round-4 fix
touched only the stub arm, `sat_files`' hashless arm and the new `hashless_file()`). Their populations were re-read,
and rows 2, 12 and 18 were fired again. Rows 24-33 are new or changed.

| # | Site | Decides | Population read | Population the guarded action acts on | Same? | Shown firing (how) |
|---|---|---|---|---|---|---|
| 1 | 0270:201-208 `personal_library()` sys.exit | refuse unless there is exactly one user library | `libraries` with type 'user' | the library whose items become `user` rows / are carried | yes | round 4 (in-memory sqlite, two user libraries); code unchanged |
| 2 | triage:337-342 account check | refuse when fewer than half the recorded personal keys are live | `mine` (CSV `user` keys) against `items()` of the personal library | rows built by `items()` of the same library | yes | fired again: `items()` patched to keep a third of the personal rows gives "holds 290 of the 868"; unpatched baseline "is current" |
| 3 | triage:406-408 verdict set per library | refuse `discard` on a personal row and `keep` on a group row | row verdict + gid | that row | yes | round 4 (scratch CSV); code unchanged |
| 4 | triage:415-419 `lost` exit | stop on any `unfound` not in KNOWN_ABSENT | linked files found nowhere, plus hashless stored personal files at `pending` | each item's file set, so `central_file`, so `held()` | **no**: hashed stored personal files at syncState 1/4 never reach `unfound` (Finding) | `KNOWN_ABSENT` emptied: exit naming DBFD76TB (round 4); hashless 24NEMYVW at syncState 1, 3, 4, 5: exit naming 24NEMYVW (this round) |
| 5 | triage:102 `KNOWN_ABSENT` (escape hatch) | let a listed absent file pass | attachment key | its parent, read as held | yes (by key, with a reason) | covered by row 4 |
| 6 | triage:263-273 `held()` for personal rows | held = `central_file` in (same, blank) | the item's files: hashed stored (by `storageHash`), linked found, hashless at `file` | readiness, the not-held `present` count | **no**: a hashed file at 1/4 counts by a superseded hash (Finding) | hashed 24NEMYVW at syncState 4 and 1: DPEPGBV6 stays `same`, "every row held" |
| 7 | triage:290-305 readiness, personal library | label kept; `keep` is settled | personal rows | summary only | yes | baseline: "personal library: kept, every row held" |
| 8 | triage:110-117 `gnum`/`gsort` (carried, gone, sort) | the personal library is never retired or "gone" | prior group ids | carried rows, `gone`, row order | yes | baseline `--check` current, 1036 rows |
| 9 | 0270:156-185 `attachment_file()` returns None | found or not | `itemAttachments.path` | linked arms (triage, 0276), `hashless_file()`, 0270 `local_pdf` | yes | 24NEMYVW resolves (`file`); with path `storage:nope.pdf`, None (rows 27-28) |
| 10 | 0276:397-398 header check | refuse a merges file without `fields` | merges header | every row | yes | round 3; code unchanged |
| 11 | 0276:355-356 copy row: `fields` iff standalone | refuse a mismatch | triage `item_type`, row `fields` | `do_copy`'s choice between `record()` and `item_json()` | yes | round 4; code unchanged |
| 12 | 0276:357-364 `fields` shape | refuse anything but a JSON object of strings with itemType and title | `fields` | `record()` body | yes | fired again: `check()` passes the committed merges and triage |
| 13 | 0276:365-367 file row: triage `present` naming a copy | refuse otherwise | triage row | `do_file`'s `library9_key` | yes | round 4; code unchanged |
| 14 | 0276:368-371 file row: collection_key; no files/why | refuse | merges row | `in_collection` | yes | round 4; code unchanged |
| 15 | 0276:377-380 unknown action; `fields` on a non-copy row | refuse | merges row | dispatch at 0276:419 | yes | round 4; code unchanged |
| 16 | 0276:406-407/418 load `lib_of[USER]` only when personal rows are in scope; refuse a row whose library is absent | load the personal library | merges rows under `--only` | the same filtered rows | yes | by reading: one filter expression in both places |
| 17 | 0276:100 `sat_item()` raise | refuse a key not live in its library | the row's key in the chosen library | that item | yes | round 4; code unchanged |
| 18 | 0276:163 `chosen()` raise on `missing` | refuse a row that would carry a file it cannot read | `missing`: linked files found nowhere, plus hashless stored files at `stub`/`pending` | `carry()`, `done`, the triage write | yes for what it reads; **narrower** than #440 for hashed files at 1/4 (Finding) | fired again: hashless 24NEMYVW at syncState 1, 4 (on disk), and 2, 3 (absent) refused; at 0 and 5 on disk it passes (carried by its bytes) |
| 19 | 0276:146-151 hashed stored raises (not `storage:`, not on disk) | refuse | `linkMode` 0/1 with a hash | carry | yes for what it reads; reads no `syncState` (Finding) | hashed 24NEMYVW at syncState 4 and 1, on disk: no raise, carried with the old md5 |
| 20 | 0276:208-209 `carry()` md5 recheck | refuse changed bytes | the md5 recorded (hashed) or read earlier by the same process (linked, hashless) | upload | self-referential for linked/hashless (ACCEPTED residual); for hashed at 1/4 it compares the old bytes with the old hash and passes (Finding) | n/a |
| 21 | 0276:199-201 second-PDF refusal | refuse a PDF where the central copy holds one with other bytes | `ctype` | upload | yes | code unchanged; not refired |
| 22 | 0276:436-437 `do_file` done, no triage write | finish a file row | merges row | `in_collection` only | yes | the main loop's `else: continue` writes nothing for `file` |
| 23 | 0276:220-238 `note()` mark | skip when a note naming the source is present | central item's children | note POST | yes | code unchanged |
| 24 | 0270:193-194 `hashless_file()` arm 1: syncState 1/4 → pending | a download is owed | hashless stored attachments | callers' `unfound`/`missing` | yes (for hashless) | 24NEMYVW hashless at 1 (on disk) and 4 (absent): triage exits; 0276 refuses at 1 and 4 on disk |
| 25 | 0270:195-197 arm 2: on disk → file | read the file by its bytes | hashless at any other syncState that `attachment_file()` finds | callers hash it / carry it | yes | hashless at 0 and 3 on disk: triage current, row still `same`; 0276 carries md5 f39f1c9c (at 0 and 5) |
| 26 | 0270:198 arm 3: absent at 0/2 → stub | Zotero holds no file: pass, named | hashless absent at 0 or 2 | triage `stubs` (row read with no file); 0276 `missing` | yes (as #440: `!here & is.na(hash) & syncState %in% c(0,2)`) | absent at 2 and at 0: triage lists 24NEMYVW among the stubs (file then differs; `--check` exit 1 only because the row changed); 0276 refuses at 2 |
| 27 | 0270:198 arm 4: any other → pending | stop on an unknown state | hashless absent at 3, 5, NULL or a non-integer | callers' `unfound`/`missing` | yes | absent at 3 and 5: triage exits naming 24NEMYVW; 0276 refuses at 3; direct call with sync None and "2" gives `pending` |
| 28 | triage:192-201 caller of `hashless_file()` | `file` → hash; `stub` → `stubs`; else → `unfound` | personal hashless stored attachments (`stubs` given only for `user`) | `files`/`pdf`, `stubs`, `unfound` | yes | rows 24-27 |
| 29 | 0276:133-140 caller of `hashless_file()` | `file` → carried by its bytes' md5; else → `missing` | hashless stored attachments of the item, in any library | `chosen()` (row 18) | yes within 0276; wider than the triage for group rows, toward refusal, 0 such attachments in kept group 2517476 | rows 24-27 |
| 30 | triage vs 0276 on one hashless file | both read the same state | `hashless_file()` | triage `held()` / 0276 carry | yes: `file` is hashed by both, `stub` is passed by the triage and refused by 0276 (ACCEPTED), `pending` stops both | the same cases in the triage and 0276 probes agree |
| 31 | triage:157-166 hashed arm, personal library | count a hashed stored file by its `storageHash` | every live hashed stored attachment, `syncState` unread | `files`/`pdf`, so `central_file`, so `held()` | **no**: includes syncState 1/4, where #440 stops (Finding) | hashed at 4 and 1: run current, nothing named |
| 32 | triage:415-419 exit text and :432-433 summary | name `unfound` and stubs | `unfound`, `stubs` | summary only | yes | baseline: "1 … each listed in KNOWN_ABSENT; 2 … stubs (8C7YY8Y8, MS9LA2IY)" |
| 33 | CLAUDE.md (the "One Zotero library" paragraph) and triage:140-142 / 0270:189-192 docstrings | claim the triage refuses a stored file still to download, in #440's order | n/a | n/a | **no**: true for hashless files only (Finding) | by reading against R/zot_check_files.R:10-12, 58-61 |

All probes were read-only. They ran as Python processes that imported the modules. Only the temporary copy that
`z.db()` makes was patched (its path was asserted not to be the live file). The triage ran with `--check` and OUT at a
scratch copy. No 0276 code ran past `check()`, `sat_files()` and `chosen()`, and no Web API call was made.
`git status` was clean after.

index, diff and changed files read from file
