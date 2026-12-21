# Code-check round 7 (#313), branch diff origin/main...HEAD at af8a210a

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of the 14 H3s under `## Mechanisms`, with table rows and evidence blocks skipped.
- code-check-r.md, by heading: "Copy a live SQLite database with its `-wal`" (0270's `db()`, which every probe went
  through), "Read-back shape must match write-back shape" (the triage and 0276 both rewrite
  `data/zotero_library_triage.csv`), and "`dbConnect(SQLite(), path)` CREATES the file" (its SQLite read notes).
- code-check-shell.md and code-check-spatial.md: no heading names a tool or shape this diff uses (no shell, nothing
  spatial). None read.

## Mechanism

Round 6's rebuild holds for the personal library. The triage's personal arm and 0276 now call one query (`ROW_FILES`)
and one reader (`file_state()`), and both read the bytes on disk. A harness ran all 840 states listed below through
both readers, and they never disagree except on the accepted stub split. No absent or superseded personal file reads
as held. An edited personal file reads as its current bytes in both scripts, and counts as held only when the central
library holds those bytes. Every stop the branch adds fired against a patched snapshot copy. The 168 group rows are
unchanged.

One thing is left, one library over. Round 6 moved 0276's `sat_files()` onto the bytes for *every* library, so a
group row is no longer read the way the triage's group arm reads it (by `storageHash`, accepted as out of scope). Main's
guard that refused a group file changed on disk went with it. This is "two readers reading one attachment state
differently", in the group libraries now rather than the personal one. No group is waiting to be retired, so it has
no effect today (Finding 1).

## Findings

- **[low]** scripts/0276-zotero-libraries-merge.py:104-121 (`sat_files()`), :176-177 (`carry()`), and the docstring at
  :32-36.
  - **Group rows, split from the triage.** Round 6 has `sat_files()` read a group row's stored files by their bytes
    (`file_state()`). The triage still reads the same group attachments by `storageHash` (data-raw/zotero_library_triage.py:163-170).
    So when a group file's bytes on disk differ from its recorded hash, the two scripts read it differently:
    - a local edit at syncState 0, 3 or 5;
    - a corrupt or truncated file at syncState 2.
    Main's `sat_files()` refused such a file before uploading. Its md5 was `storageHash`, and `carry()` stopped with
    "the file on disk is not the md5 Zotero recorded". Now `carry()` compares the bytes with `sat_files()`'s own read
    from a moment earlier. That comparison catches only a change between the two reads, so 0276 uploads the bytes on
    disk with no refusal.
  - **Where it would matter.** On an `upload` row with `why`, 0276 then rewrites the triage row to a hand `present`
    whose reason starts `same document:`. `held()` counts that as held whatever bytes were carried. A copy row, or an
    upload row without `why`, stays unheld, because the triage recomputes `central_file` from the hash, so those fail
    toward holding the group back.
  - **No effect today.** The only live group, 2517476, is in `KEPT` and is never retired. Its three upload rows carry no
    `why`. The other four groups are retired.
  - **The messages are now wrong.** :177 still says "the md5 Zotero recorded". The docstring at :32-36 says a linked
    file is "checked against nothing Zotero recorded", which implies a stored file is checked; no file is, in any
    library. The triage docstring's `pdf_md5` line ("storageHash, or for a linked file the md5 of the file it links
    to") is now true of the group arm only.
  - **Shown firing.** In a separate process I took the guarded snapshot copy and picked group attachment 264X49AD
    (syncState 2, on disk). Its bytes' md5 equals its `storageHash`. I then set that `storageHash` to `0`×32 in the
    copy only:
    - the triage's group arm (`items(con, glib)`) read the item's file as `000…`;
    - `sat_files()` read `792cdfdd…`;
    - `chosen()` would carry it, and `carry()`'s recheck compares it with that same value.
    On origin/main's `sat_files()`, the md5 would be `000…` and the recheck would refuse the upload.
  - **Fix.** For a group row, keep main's guard: stop when a hashed stored file's bytes differ from `storageHash`.
    Alternatively, accept the split, say so beside `sat_files()`, and correct the :177 message and both docstrings.
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness" ("diff the two callers' contracts
    ... instead of searching the sibling"). For the message: "A guard's scope, escape hatches, and remedies" ("ask what
    someone would *do* on reading the message").

Nothing else found in the rebuild:
- (c) holds. `head -169 data/zotero_library_triage.csv` has md5 `5a54e622…` at origin/main, HEAD~1, HEAD and in the
  working tree. `--check` against the real database exited 0 with "is current", naming stubs 8C7YY8Y8 and MS9LA2IY
  and the one `KNOWN_ABSENT` file.
- `ROW_FILES`' parent-is-note test is correct for each case:
  - a standalone attachment (`parentItemID IS NULL`) passes the first disjunct;
  - a child of a note is excluded;
  - an orphan whose parent row is missing gives `NULL <> x`, which is excluded, and the triage makes no row for it
    either (`self.parentItemID IS NULL` is required of an attachment row);
  - a child of a trashed parent is excluded by `dp`.
- On the guarded copy, the personal `ROW_FILES` rows (281 linkMode 0, 261 linkMode 1, 177 linkMode 2) equal every live
  linkMode 0-2 personal attachment counted without the filter. The 20 linkMode 3 attachments are the only ones left
  out. The personal library has no trashed attachment and no attachment of a trashed parent. `itemTypes` holds `note`
  (id 26).

## Enumeration

Every `sys.exit(`, `raise RuntimeError(` and deciding branch that the branch adds or changes in the three scripts,
re-walked over af8a210a. Round 6's rows on code that round 6 deleted (`hashless_file()`, the hashed arms, 0276's
hashed raises) are closed as removed. The rows for the rebuild are new (R1-R14).

| # | Site | Decides | Population read | Population acted on | Same? | Shown firing (how) |
|---|---|---|---|---|---|---|
| 1 | 0270:227-228 `personal_library()` exit | exactly one user library | `libraries` type `user` | the library whose items become `user` rows and are carried | y | round 4; unchanged |
| 2 | triage:322-326 account check | stop when under half the recorded personal keys are live | CSV `user` keys against `items()` keys of the personal library | the rows built by `items()` of that library | y | trashed 436 of 868 personal rows in the copy: "holds 432 of the 868" |
| 3 | triage:390-392 verdict set per library | `discard` refused on personal rows, `keep` on group rows | verdict and gid | that row | y | round 4; unchanged |
| 4 | triage:405-409 `lost` exit | stop on any `unfound` key not in `KNOWN_ABSENT` | `unfound`: now only linked files found nowhere among the personal library's `ROW_FILES` | each item's file set, so `central_file`, so `held()` | y | linked 278JASY3 pointed at `attachments:nope/nope.pdf`: "1 linked file(s) resolve nowhere (278JASY3)" |
| 5 | triage:102 `KNOWN_ABSENT` (escape hatch) | let a listed linked file found nowhere pass | `unfound`, which holds linkMode 2 keys only (`file_state()` returns `absent` for no other mode) | that attachment's item, read without the file | y (round 6 closed round 6's Finding 1) | baseline passes DBFD76TB alone; with a stored key owed, `pending` stops (row R5) and `KNOWN_ABSENT` cannot reach it |
| 6 | triage:399-401 stray `KNOWN_ABSENT` exit | a listed key must be in `unfound` | `KNOWN_ABSENT` keys against `unfound` | the stop | y | `ZZZZZZZZ` added: exit "KNOWN_ABSENT lists ZZZZZZZZ"; DBFD76TB trashed in the copy: exit "lists DBFD76TB" |
| 7 | triage:247-258 `held()`, personal rows | held when `central_file` is same or blank | the item's files, every one read by its bytes (`file_state()`) | readiness, the not-held count | y | baseline "personal library: kept, every row held"; a stub makes the row's file set shrink (row R4, ACCEPTED) |
| 8 | triage:276-292 readiness, personal | label as kept; `keep` is settled | personal rows | the summary only | y | baseline |
| 9 | triage:111-118 `gnum`/`gsort` | the personal library is never retired or gone | prior group ids | carried rows, `gone`, sort order | y | baseline current, 1036 rows |
| 10 | 0276:365-366 header check | the merges file has `fields` | merges header | every row | y | round 3; unchanged |
| 11 | 0276:323-324 copy row: `fields` iff standalone | refuse a mismatch | triage `item_type`, row `fields` | `do_copy` | y | round 4; unchanged |
| 12 | 0276:325-331 `fields` shape | a JSON object of strings with itemType and title | `fields` | the `record()` body | y | round 5; unchanged |
| 13 | 0276:333-339 file row checks | present naming a copy; collection_key; no files | triage row, merges row | `do_file` | y | round 4; unchanged |
| 14 | 0276:347-350 `fields` off copy rows; `files` with `why` | refuse | merges row | dispatch | y | round 4; unchanged |
| 15 | 0276:374-375 load the personal library only when in scope | load | rows under `--only` | the same rows | y | by reading: one filter |
| 16 | 0276:99-100 `sat_item()` raise | key not live in its library | the row's key | that item | y | round 4 |
| 17 | 0276:129-133 `chosen()` raise on `missing` | refuse a row that would carry an unreadable file | `missing`: every non-`file` state from `file_state()`, in any library | `carry()`, `done`, the triage write | y | 24NEMYVW at syncState 1, at 4, hashed but gone, and a stub: each "REFUSED file(s) 24NEMYVW are not on disk" |
| 18 | 0276:137-139 `chosen()` names an unknown key | refuse | `files` cell against the item's readable files | carry | y | `chosen(found, "ZZZZ")`: "files names ZZZZ, not a stored file of the item" |
| 19 | 0276:164-166 `carry()` held shortcut | skip a file whose md5 the central item holds | the md5 of the bytes (`sat_files()`) | upload | y for the personal library; for group rows it is not the triage's md5 (Finding 1) | by reading; the 264X49AD probe |
| 20 | 0276:176-177 `carry()` md5 recheck | refuse bytes changed before upload | `sat_files()`'s own read | upload | catches only a change between two reads; the message names Zotero's record (Finding 1) | 264X49AD with its hash moved: no refusal possible |
| 21 | 0276:167-169 second-PDF refusal | refuse a second PDF with other bytes | `ctype`, central PDFs | upload | y | unchanged; not refired |
| 22 | 0276:398-405 triage write after a row | write the row only when its files are held | merges row, `done` | the triage file | y | `else: continue` for `file` rows |
| 23 | 0276:192-194 `note()` mark | skip when a note naming the source exists | central children | note POST | y | unchanged |
| R1 | 0270:190-199 `ROW_FILES` | which attachments are a row's files | `itemAttachments` live, linkMode 0-2, live non-note parent or none | triage personal files; 0276 every library | y (the triage's row population: live, non-note, top-level or standalone) | 840-state harness: "no row" exactly where the parent is a note or trashed; "row, no file" where the attachment is trashed or linkMode is 3, 4 or NULL |
| R2 | 0270:211-213 `file_state()` linkMode 2 | found → file, else absent | `attachment_file()` | callers | y | harness: lm 2 on disk → disk md5 in both; not on disk → `unfound` and `missing` |
| R3 | 0270:214-215 syncState 1/4 → pending | a download owed | stored attachments | triage `pending`, 0276 `missing` | y | harness: 64 cases `pending` and `missing`; real copy 24NEMYVW at 1 and 2D4YVIPL at 4 stopped the triage |
| R4 | 0270:216-219 found → file; absent at 0/2 → stub; else pending | read by bytes | stored attachments | triage (`stubs` when there is no hash, otherwise `pending`); 0276 `missing` | y (stub split ACCEPTED) | harness: 8 stub cases (no hash, 0/2, absent); real copy 24NEMYVW made a stub: named and passed, the row's file set changed ("out of date") |
| R5 | triage:402-404 `pending` exit | stop on a stored file not readable here | `pending`: syncState 1/4, hashed absent at 0/2, absent at 3/5/NULL | the run | y | 24NEMYVW at 1 / hashed absent at 2 / absent at 3: "1 stored file(s) ... not readable here (24NEMYVW)" |
| R6 | triage:178-179 `file` → md5 of bytes | count the file | personal `ROW_FILES` | `files`, `pdf` | y | harness: equal to 0276's md5 in all 68 file cases |
| R7 | triage:180-181 stub without a hash → `stubs` | name and pass | stub state, `h` empty | the summary | y (ACCEPTED) | baseline names 8C7YY8Y8, MS9LA2IY |
| R8 | triage:182-183 absent → `unfound` | a linked file found nowhere | lm 2 only | rows 4-6 | y | row 4 |
| R9 | triage:184-185 else → `pending` | everything else that is not a file | pending, and a stub with a hash | row R5 | y | row R5 |
| R10 | triage:163-170 group arm | read a group's files by `storageHash` | group libraries | group rows | out of scope (ACCEPTED); 0276 now differs on group rows (Finding 1) | the 264X49AD probe |
| R11 | triage:323 key check calls `items()` with throwaway lists | population for row 2 | personal rows | row 2 only (its `unfound` and `pending` are discarded) | y | row 2 |
| R12 | 0276:104-121 `sat_files()` | readable files, or `missing` | `ROW_FILES` filtered by `COALESCE(parent, self) = item` | `chosen()` | y with the triage for the personal library; n for group rows (Finding 1) | rows 17-18, 264X49AD |
| R13 | 0270:156-185 `attachment_file()` | where the file is | `path`: `storage:`, `attachments:`, Windows or slashless `storage`, absolute | `file_state()`, `local_pdf()` | y | `storage:nope.pdf`, `attachments:nope/nope.pdf`: None |
| R14 | triage:399-409 stop order | stray first, then pending, then lost | the three lists | the run | y | each fired alone (rows 6, R5, 4) |

Closed as removed by round 6: round 6's rows 19, 24-29, 31, 34 and 35 (the hashed arms, `hashless_file()` and its
callers, 0276's "not storage:" and "not on disk" raises), and 36, which row 5 now covers.

All probes were read-only. Python processes importlib-loaded the modules with `z.db()` (also `z70.db()`) wrapped, so
only its temporary snapshot was edited. The triage ran `main()` with `--check` and OUT at a scratch copy. 0276 ran only
`sat_files()` and `chosen()`. No Web API call was made, nothing was written to Zotero or `data/`, and `git status
--short data/` was empty after every run.

## State table

Rebuilt by construction. A synthetic SQLite (the `items`, `itemAttachments`, `deletedItems`, `itemTypes` and
`itemData` tables) and a temporary storage tree held every combination of:
- linkMode {0, 1, 2, 3, 4, NULL};
- hash {present, absent}, with a present hash always different from the bytes on disk, which models an edited or
  superseded file;
- syncState {0-5, NULL};
- on disk {yes, no};
- parent {live, trashed, note, none (standalone), attachment itself trashed}.

That is 840 cases. Each went through the triage's personal `items()` and 0276's `sat_files()`. The six outcome pairs
are below, collapsed. The populations measured on the guarded copy (2026-12-21): the personal library has 540 stored
files hashed, at syncState 2 and on disk, 2 stored files with no hash, at syncState 2 and absent (the stubs), 176 linked
files found, 1 linked file not found (DBFD76TB) and 20 linkMode 3. It has no trashed attachments.

| # | linkMode | hash | syncState | disk | parent | triage (personal) | 0276 | Verdict |
|---|---|---|---|---|---|---|---|---|
| T1 | 0, 1 | any (hash ≠ bytes when present) | 0, 2, 3, 5, NULL | yes | live, standalone | file: the bytes' md5 | file: the bytes' md5 | agree. An edited file reads as its current bytes in both, and is held only if the central library holds those bytes |
| T2 | 0, 1 | any | 1, 4 | either | live, standalone | `pending`: stop | `missing`: refuse | agree. A superseded file never reads as held |
| T3 | 0, 1 | yes | 0, 2 | no | live, standalone | `pending`: stop | `missing`: refuse | agree |
| T4 | 0, 1 | no | 0, 2 | no | live, standalone | `stub`: named, passed, the item read without it | `missing`: refuse | ACCEPTED (stubs passed by the triage, refused by 0276) |
| T5 | 0, 1 | any | 3, 5, NULL | no | live, standalone | `pending`: stop | `missing`: refuse | agree |
| T6 | 2 | any | any | yes | live, standalone | file: the bytes' md5 | file: the bytes' md5 | agree (a hash on a linked file is ignored by both) |
| T7 | 2 | any | any | no | live, standalone | `unfound`: stop unless `KNOWN_ABSENT` lists it | `missing`: refuse | agree; the hatch is limited to this state (row 5) |
| T8 | 3, 4, NULL | any | any | either | live, standalone | the row exists, with no file | not read | agree (linkMode 3 ACCEPTED; 4 has no parent row of its own; NULL does not occur) |
| T9 | any | any | any | either | trashed, note | no row | not read (`sat_item()` refuses a trashed key; a note is no row) | agree |
| T10 | any | any | any | either | attachment trashed | the parent's row, without that file | not read | agree |
| T11 | 0, 1 | yes, ≠ bytes | 0, 2, 3, 5 | yes | **group library** | (group arm) file by `storageHash` | file by the bytes' md5, no refusal | **differ** (Finding 1); main's 0276 refused this. Group arm ACCEPTED as out of scope; 0 consequence today (no group to retire) |

Harness counts: T1 + T6 = 68 cases, T2 + T3 + T5 = 64, T4 = 8, T7 = 28, T8 + T10 = 336, T9 = 336.

index, diff and changed files read from file
