# Code-check round 6 (#313), branch diff origin/main...HEAD at 715660db

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of the 14 H3s under `## Mechanisms`, table rows and evidence blocks skipped. No stand-alone
  rule names a tool or shape this diff uses beyond those mechanisms; none read.
- code-check-r.md: none read. No R changed. The rule the scripts copy is checked against R/zot_check_files.R itself.
- code-check-shell.md: none read (no shell changed).
- code-check-spatial.md: none read (nothing spatial).

## Mechanism

Round 5's fix holds for what it reads. In the personal library, a hashed stored file at syncState 1 or 4 now stops the
triage, and 0276 now refuses it in every library. Both were shown firing again (rows 34 and 35). Two things are left:

- The stop's remedy is an escape hatch built for linked files. `KNOWN_ABSENT` passes any key the message names, so
  since rounds 4 and 5 it also passes a stored file still to download. A listed key leaves its item read as holding no
  file, and so as held. This is "absent reads as held", reached by following the message (Finding 1).
- Round 5 keyed "the hash is the superseded file's" to syncState 1 or 4, but that is a proxy. `storageHash` is the
  last file synced. At syncState 0, 3 and 5, and at 2 before Zotero has noticed a local edit, the bytes on disk are
  another file. Neither script reads those bytes before it decides, so a superseded hash still reads as held. It is
  round 5's case one state over (Finding 2).

## Findings

- **[medium]** data-raw/zotero_library_triage.py:420-424, :102 (`KNOWN_ABSENT`) and :164-168, :205-206 (the arms that
  feed `unfound`). The stop message offers two remedies for every key in `unfound`: "find them under the base
  attachment folder", or "list each in KNOWN_ABSENT". Since round 4 (the hashless `pending` arm) and round 5 (the
  hashed arm at syncState 1/4), `unfound` also holds stored files with a download owed. For those keys both remedies
  are wrong:
  - The first: a stored file is not under the base attachment folder, and a hashed file at syncState 4 is on disk, so
    "resolve nowhere" is false.
  - The second makes the stop pass. The item is then read without that file, and if it was the item's only file its
    `central_file` goes blank, which `held()` counts as held.
  Shown in a separate process, `z.db()` wrapped so only its temporary copy was edited, `--check`, OUT at a scratch
  copy. 24NEMYVW (hashed, the only file of personal `present` row DPEPGBV6) was set to syncState 1 and its key added
  to `KNOWN_ABSENT`, as the message offers. The run did not stop. DPEPGBV6 went from `central_file` `same`, pdfs 1 to
  `central_file` blank, pdfs 0. The summary read "personal library: kept, every row held". A run without `--check`
  would write that row. The baseline was current, DPEPGBV6 `same`.
  The summary line (:437) also counts these keys as "linked file(s) ... each listed in KNOWN_ABSENT".
  Hits earlier-round changes (6) and (7).
  Fix: keep the owed or pending keys in their own list, which `KNOWN_ABSENT` cannot pass, with the remedy "let Zotero
  download it, then re-run". Or refuse a `KNOWN_ABSENT` key that is not a linkMode 2 attachment.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ("run the remedy yourself, for every input
    the clause can receive"; "when you add a guarantee, grep the bypasses").

- **[fragile]** data-raw/zotero_library_triage.py:158-171 (the hashed arm, personal library), and
  scripts/0276-zotero-libraries-merge.py:141-156 with :197-200 (`carry()`'s `held` shortcut). Zotero writes
  `storageHash` only when it downloads or uploads a file (R/zot_check_files.R:16-17), so it names the last file
  synced. In these states the bytes on disk are a different file:
  - syncState 0 (a local change to upload);
  - syncState 3 (a forced upload);
  - syncState 5 (a conflict);
  - syncState 2 after a local edit that Zotero's file check has not yet seen (indefinitely, if file sync is off for the
    library).
  The two scripts read this the same way, from the hash and never the bytes:
  - The triage counts the file by `storageHash`. If the central library holds that older file, the row reads `same`
    and is held, and so no upload row is ever made.
  - 0276's `sat_files()` returns `md5 = storageHash`, and `carry()` answers "held" from it without opening the file.
    Only an upload that is actually sent rechecks the bytes, at :211-212.
  So the current local file is never carried. #440 passes these states, because a store build reads the bytes. The
  triage's question is about the bytes, though, and the code comment at :165 ("the hash is the superseded file's")
  holds only at 1 or 4.
  Shown, with the same harness:
  - Triage, 24NEMYVW at syncState 0 with path `storage:nope.pdf`: exit 0, "is current", DPEPGBV6 still `same`. The
    triage's reading of a hashed file does not change when the bytes are gone, so it cannot change when they differ.
  - 0276, the same attachment at syncState 0 with `storageHash` set to a value other than its bytes' md5:
    `sat_files`/`chosen(found, "")` returned `[('24NEMYVW', '01234567')]` to carry, the hash and not the bytes.
  None today: all 540 hashed stored personal attachments are at syncState 2 and on disk, and every one's bytes hash to
  its `storageHash` (measured on the guarded copy, 2026-12-21).
  Fix: for the personal library, md5 the bytes of each hashed stored file on disk (the triage already does this for
  the 176 linked files, and 540 more took seconds) and stop when they differ from `storageHash`. In 0276, compare
  before the `held` shortcut.
  - **Rule:** code-check.md "A proxy is not the property" (syncState 1/4 stands in for "the hash is not this file's
    bytes").

- **[low]** data-raw/zotero_library_triage.py:158-168 (round 5's skip). It reads every live hashed attachment of the
  library, including two kinds no row carries:
  - one whose parent is a note (Zotero 7's embedded images, linkMode 4);
  - one whose parent item is trashed (the query drops only a trashed attachment).
  At syncState 1/4 either one stops the run, and the only remedy the message offers is `KNOWN_ABSENT`. The linked arm
  (:172-187) and the hashless arm (:189-206) have the same population. None today: the personal library holds no
  linkMode 4 attachment and no live attachment of a trashed parent (measured). The central library holds 121 hashed
  attachments of trashed parents, but this arm does not read the central library. It fails toward refusal.
  - **Rule:** code-check.md "A guard that fails toward pass" ("The mirror mistake is a guard that fails toward
    abort").

Nothing else found in the round-5 fix. Both new arms read `syncState` as #440 does (`%in% c(1, 4)`), and a NULL
falls through to the existing arms. 0276's arm adds to `missing` before the path and disk raises, so `chosen()`
refuses it only when the row would carry it (rows 18 and 35). There is no caller of `items()` that passes `stubs`
without `unfound`.

## Enumeration

These are every `sys.exit(`, `raise RuntimeError(` and held/ready/refuse `if` that the branch adds or changes in the
three scripts, re-walked over the current code (715660db). Rows 1-33 are round 5's, with their line numbers re-read and
their verdicts revised where the round-5 fix moved them. Rows 34-36 are new.

| # | Site | Decides | Population read | Population acted on | Same? | Shown firing (how) |
|---|---|---|---|---|---|---|
| 1 | 0270:201-208 `personal_library()` sys.exit | exactly one user library | `libraries` type 'user' | the library whose items become `user` rows / are carried | yes | round 4; unchanged |
| 2 | triage:341-347 account check | refuse when under half the recorded personal keys are live | CSV `user` keys against `items()` of the personal library | rows built by `items()` of that library | yes | round 5; unchanged |
| 3 | triage:410-413 verdict set per library | `discard` refused on personal, `keep` on groups | verdict + gid | that row | yes | round 4; unchanged |
| 4 | triage:420-424 `lost` exit | stop on any `unfound` not in KNOWN_ABSENT | linked files found nowhere; hashless personal `pending`; hashed personal at syncState 1/4 | each item's file set, so `central_file`, so `held()` | yes for syncState 1/4 now; no for a hashed file whose bytes are not its hash (Finding 2) | baseline exit 0; owed hashed 24NEMYVW plus KNOWN_ABSENT: no stop (Finding 1) |
| 5 | triage:102 `KNOWN_ABSENT` (escape hatch) | let a listed absent file pass | any key in `unfound`, of any kind | its item, read without the file, so possibly held | **no**: written for linked files and now passes stored files with a download owed (Finding 1) | DPEPGBV6 became `central_file` blank, held |
| 6 | triage:268-282 `held()`, personal rows | held = `central_file` in (same, blank) | the item's files: hashed by `storageHash`, linked found, hashless at `file` | readiness, the not-held count | **no**: a superseded hash at 0/3/5 (or an unnoticed edit at 2) counts as the file (Finding 2) | hashed 24NEMYVW at 0 and absent: `same`, every row held |
| 7 | triage:295-310 readiness, personal | label kept; `keep` settled | personal rows | summary only | yes | baseline "personal library: kept, every row held" |
| 8 | triage:110-117 `gnum`/`gsort` | the personal library is never retired or gone | prior group ids | carried rows, `gone`, order | yes | baseline current, 1036 rows |
| 9 | 0270:156-185 `attachment_file()` None | found or not | `itemAttachments.path` | linked arms, `hashless_file()`, 0270 `local_pdf` | yes | path `storage:nope.pdf`: None (triage, 0276 raise) |
| 10 | 0276:400-401 header check | merges file has `fields` | merges header | every row | yes | round 3; unchanged |
| 11 | 0276:358-359 copy: `fields` iff standalone | refuse mismatch | triage `item_type`, row `fields` | `do_copy` | yes | round 4; unchanged |
| 12 | 0276:360-367 `fields` shape | JSON object of strings with itemType, title | `fields` | `record()` body | yes | round 5; unchanged |
| 13 | 0276:369-370 file row: present naming a copy | refuse otherwise | triage row | `do_file` | yes | round 4; unchanged |
| 14 | 0276:371-374 file row: collection_key; files | refuse | merges row | `in_collection` | yes | round 4; unchanged |
| 15 | 0276:380-383 unknown action; `fields` off copy | refuse | merges row | dispatch :420 | yes | round 4; unchanged |
| 16 | 0276:408-409/420-421 personal library loaded only when in scope | load | rows under `--only` | the same rows | yes | by reading: one filter |
| 17 | 0276:100 `sat_item()` raise | key not live in its library | the row's key | that item | yes | DPEPGBV6 resolved in the probe; round 4 refused |
| 18 | 0276:164-166 `chosen()` raise on `missing` | refuse a row that would carry an unreadable file | `missing`: linked found nowhere; hashless `stub`/`pending`; hashed at syncState 1/4 | `carry()`, `done`, the triage write | yes (round-5 arm included) | hashed 24NEMYVW at 1 and 4 on disk: refused |
| 19 | 0276:149-154 hashed raises (not `storage:`; not on disk) | refuse | linkMode 0/1 hashed, syncState not 1/4 | carry | yes; reads no bytes (Finding 2) | hashed absent at 2: "its file is not on disk" |
| 20 | 0276:197-212 `carry()` held shortcut and md5 recheck | skip a held md5; refuse changed bytes before upload | the md5 from `sat_files` (hashed: `storageHash`) | upload | the shortcut trusts `storageHash` without reading the bytes (Finding 2); the recheck runs only on a real upload | by reading; the `sat_files` probe gave `storageHash`, not the bytes' md5 |
| 21 | 0276:202-203 second-PDF refusal | refuse a second PDF with other bytes | `ctype`, central PDFs | upload | yes | unchanged; not refired |
| 22 | 0276:438-440 `file` done, no triage write | finish a file row | merges row | `in_collection` only | yes | `else: continue` |
| 23 | 0276:226-229 `note()` mark | skip when a note naming the source exists | central children | note POST | yes | unchanged |
| 24 | 0270:193-194 `hashless_file()` arm 1 | syncState 1/4 → pending | hashless stored | callers' `unfound`/`missing` | yes | round 5; unchanged |
| 25 | 0270:195-197 arm 2 | on disk → file | hashless, other syncState, found | hashed by both | yes | round 5; unchanged |
| 26 | 0270:198 arm 3 | absent at 0/2 → stub | hashless absent | triage `stubs`; 0276 `missing` | yes (ACCEPTED split) | baseline names stubs 8C7YY8Y8, MS9LA2IY |
| 27 | 0270:198 arm 4 | other → pending | hashless absent at 3, 5, NULL, other | stop / refuse | yes | round 5; unchanged |
| 28 | triage:189-206 caller of `hashless_file()` | file → hash; stub → `stubs`; else `unfound` | personal hashless | `files`, `stubs`, `unfound` | yes; its `unfound` keys meet Finding 1 | rows 24-27 |
| 29 | 0276:127-140 caller of `hashless_file()` | file → carried; else `missing` | hashless stored of the item, any library | `chosen()` | yes | rows 24-27 |
| 30 | triage vs 0276 on one hashless file | same reading | `hashless_file()` | `held()` / carry | yes (stub split ACCEPTED) | as round 5 |
| 31 | triage:158-171 hashed arm, personal | count by `storageHash` unless syncState 1/4 | every live hashed attachment, any linkMode | `files`/`pdf`, `unfound` | 1/4 now yes; bytes never read (Finding 2); also note-child and trashed-parent attachments (Finding 3) | rows 34, 6 |
| 32 | triage:420-424 exit text, :437-438 summary | name `unfound` and stubs | `unfound`, `stubs` | summary only | **no**: both texts call an owed stored file linked / resolving nowhere, and the remedy fails on it (Finding 1) | owed probe: "2 linked file(s) resolve nowhere, each listed in KNOWN_ABSENT" |
| 33 | CLAUDE.md:431-433; triage:137-142, :165; 0270:188-192 | the triage refuses a stored file still to download; "the hash is the superseded file's" | n/a | n/a | the CLAUDE.md sentence now holds for hashed and hashless personal files, unless `KNOWN_ABSENT` passes one (Finding 1); the :165 comment holds at 1/4 only (Finding 2); the `items()` docstring is silent on the hashed 1/4 arm (narrower, true) | by reading |
| 34 | triage:164-168 round-5 skip | hashed personal at syncState 1/4 → `unfound`, no file | live hashed attachments of the personal library (parent unread) | `unfound`, so the stop; the item reads without it | yes for item children; wider for note children and trashed parents (Finding 3, 0 today) | 24NEMYVW at 1 (round 5's commit) and, with KNOWN_ABSENT, no stop (Finding 1) |
| 35 | 0276:146-148 round-5 arm | hashed at syncState 1/4 → `missing` | linkMode 0/1 hashed children of the item, any library | `chosen()` | yes (group rows toward refusal, ACCEPTED) | hashed 24NEMYVW at 1 and 4 on disk: `missing`, `chosen` refuses |
| 36 | triage:420 `set(unfound) - set(KNOWN_ABSENT)` | which unfound keys pass | KNOWN_ABSENT keys, of any attachment kind | the stop | **no**: no check that a listed key is a linked file (Finding 1) | owed probe |

All probes were read-only. They ran as Python processes that importlib-loaded the modules, with `z.db()` (0270's
`db()`, also as `z70.db()`) wrapped so only its temporary snapshot (asserted under `zotero_snap_`) was edited. The triage
ran `main()` with `--check` and OUT at a scratch copy. 0276 ran only `sat_item()`, `sat_files()` and `chosen()`.
Nothing was written to Zotero or `data/`, and no Web API call was made. `git status` was clean after.

## State table

Personal library in the triage (`stubs` and `unfound` given). 0276 reads the item's attachments in any library. "Disk"
is whether `attachment_file()` finds a file. #440 is R/zot_check_files.R:57-61. The populations measured on the guarded
copy (2026-12-21) are:

| library | lm 0, hashed, sync 2, on disk | lm 1, hashed, sync 2, on disk | lm 0, no hash, sync 2, absent (stub) | lm 2, sync 0, found | lm 2, sync 0, absent | lm 3, no hash |
|---|---|---|---|---|---|---|
| personal | 279 | 261 | 2 | 176 | 1 (DBFD76TB, KNOWN_ABSENT) | 20 |
| central | 2018 | 803 | 0 | 0 | 0 | 38 |

No other combination occurs in either library. The bytes of all 540 hashed personal files match their hash.

| # | linkMode | hash | syncState | disk | triage (personal) | 0276 | #440 | Verdict |
|---|---|---|---|---|---|---|---|---|
| S1 | 0, 1 | yes | 1, 4 | either | `unfound`: stop | `missing`: `chosen()` refuses | stops | agree; but `KNOWN_ABSENT` passes it and the item reads as holding no file, so held (Finding 1) |
| S2 | 0, 1 | yes | 2 | on disk, bytes = hash | file by `storageHash` | carry, md5 `storageHash` | passes | agree, correct (all 540 today) |
| S3 | 0, 1 | yes | 2 | on disk, bytes differ (an edit not yet seen) | file by `storageHash`: held if central holds the old file | "held" by `storageHash`; an upload refuses at the recheck | passes | agree; a superseded hash reads as held (Finding 2; 0 today) |
| S4 | 0, 1 | yes | 0, 3, 5 | on disk | file by `storageHash` (usually the last-synced file) | as S3 | passes | agree; a superseded hash reads as held (Finding 2; 0 today) |
| S5 | 0, 1 | yes | NULL | on disk | file by `storageHash` | carry by `storageHash` | passes | agree (NULL with a hash; 0 rows) |
| S6 | 0, 1 | yes | 0, 2, 3, 5, NULL | absent | file by `storageHash` (held if central holds that md5) | RuntimeError "not on disk" (pre-branch) | stops | they differ toward refusal. The hash names a file Zotero's server holds (it writes the hash only on upload or download), so central holding that md5 holds it. No finding (0 rows) |
| S7 | 0, 1 | no | 1, 4 | either | `pending` → `unfound`: stop | `missing`: refuses | stops | agree; `KNOWN_ABSENT` hatch as S1 (Finding 1) |
| S8 | 0, 1 | no | 0, 2, 3, 5, NULL | on disk | `file`: bytes' md5 | `file`: carried by the bytes' md5 | passes | agree |
| S9 | 0, 1 | no | 0, 2 | absent | `stub`: named, passed, the item read without it | `missing`: refuses | named, passed | ACCEPTED (stubs passed by the triage, refused by 0276) |
| S10 | 0, 1 | no | 3, 5, NULL | absent | `pending`: stop | `missing`: refuses | stops | agree |
| S11 | 2 | no | any | found | bytes' md5 | bytes' md5 | passes | agree (176 today) |
| S12 | 2 | no | any | not found | `unfound`: stop unless KNOWN_ABSENT (then no file) | `missing`: refuses | stops unless stub-like (no hash, sync 0/2: named, passed) | agree; KNOWN_ABSENT here is the hatch as designed, with a reason (DBFD76TB) |
| S13 | 2 | yes | any | either | hashed arm (by hash; 1/4 → `unfound`) and the linked arm (bytes) | the linked arm only | as S1/S2 | they differ (triage two hashes, or a stop where 0276 carries). Unreachable through Zotero: its file sync skips linked files, so it writes them no hash. 0 rows; no finding |
| S14 | 3 | no | any | n/a | no file | no file | excluded | ACCEPTED (linkMode 3 carries no file) |
| S15 | 3 | yes | any | n/a | file by `storageHash` (no linkMode filter on the hashed arm) | none, and not `missing` | excluded | they differ. Unreachable: a linked URL has no file to sync. 0 rows; no finding |
| S16 | 4 (embedded image), child of a note | yes | 1, 4 | either | `unfound`: stop (the file belongs to no row) | not read (not a child of the item) | n/a (not a PDF) | false stop (Finding 3; 0 today) |
| S17 | 4, child of a note | yes | other | either | counted under the note's id, which is no row: ignored | not read | n/a | agree |
| S18 | any | any | 1, 4 | either, parent trashed | `unfound`: stop (the parent is no row) | not read (`sat_item` refuses a trashed key) | n/a | false stop (Finding 3; 0 in personal) |
| S19 | NULL | any | any | either | hashed arm only if hashed (as S15); otherwise no arm | none | as S1/S2 | 0 rows; Zotero always sets linkMode; no finding |

index, diff and changed files read from file
