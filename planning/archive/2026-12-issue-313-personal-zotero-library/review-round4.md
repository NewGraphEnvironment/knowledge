# Code-check round 4 (#313), branch diff origin/main...HEAD at ed0b5082

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of the 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped). No stand-alone
  rule names a tool or shape this diff uses beyond those mechanisms; none read.
- code-check-r.md: none read. No R changed; the triage's stub rule is compared against R/zot_check_files.R by reading
  that file, not a checklist heading.
- code-check-shell.md: none read (no shell changed).
- code-check-spatial.md: none read (nothing spatial).

## Mechanism

Round 3's fix brought one more population into the "has a file" decision: stored personal attachments with no hash.
It sorts them by syncState, and says it reads them "as the store builds read it (R/zot_check_files.R, #440)". The
triage's split is not #440's. #440 counts an absent hashless file as a stub only at syncState 0 or 2. It stops on 1
or 4 even when a file is on disk, because then the file on disk is the older one. The triage checks "on disk" first
and puts every other syncState into `stubs`. So two cases fall through as "no file" or "old file", and both read as
held: the round-3 mechanism ("absent reads as no file, and so as held"), one arm further on. 0276 went the other way:
it treats every hashless stored attachment as `missing`, which is wider than the triage. So the two scripts disagree
on a file that is on disk but unhashed.

## Findings

- **[fragile]** data-raw/zotero_library_triage.py:184-202 (the stub arm round 3 added). It does not apply #440's
  rule, though its docstring (lines 141-142) and CLAUDE.md's new sentence say it does:
  (a) A hashless stored attachment that is absent, at syncState 3 (force upload), 5 (in conflict) or any value
  but 1 or 4, goes to `stubs` and is passed. #440 (R/zot_check_files.R, `att$stub <- !here & is.na(storageHash) &
  syncState %in% c(0, 2)`) passes only 0 and 2 and stops on the rest. Here the file reads as none, the row's
  `central_file` drops to blank, and `held()` reads the row as held.
  (b) A hashless stored attachment on disk at syncState 1 or 4 is hashed from the old bytes on disk. #440 stops on
  it ("an older file is on disk: the new one has not downloaded"). Here it can read `same` against the central
  copy while the current file differs.
  Shown, from a separate process: `z.db()` wrapped so that only its temporary copy was edited, OUT pointed at a
  scratch copy, `--check`. The target was imported PDF 24NEMYVW, the only file of personal `present` row DPEPGBV6,
  whose `central_file` is `same`. Case (a): storageHash NULL, path pointed at a missing name, syncState 3, then
  again at 5. The run did not stop. The summary read "0 `present` items are not held … personal library: kept,
  every row held" and listed 24NEMYVW among the "stubs with no file"; the file came out differing (the row
  rewritten). Case (b): storageHash NULL, file left on disk, syncState 4. The run read the file "current": no stop,
  nothing named. Control: the same absent case at syncState 1 stops with the "still-to-download" exit. The live copy
  today has none of these: its only hashless stored personal attachments are 8C7YY8Y8 and MS9LA2IY, both absent
  and at syncState 2. Fix: mirror #440's order. syncState 1 or 4 goes to `unfound` (on disk or not); else on disk is
  hashed; else syncState 0 or 2 is a stub; anything else goes to `unfound`.
  - **Rule:** code-check.md "A proxy is not the property", and "A guard that fails toward pass" ("Which direction it
    fails": enumerate the complement, so a state nobody has thought of stops the run, rather than listing the
    states known to be bad). The `else` here is the complement, and it passes.

- **[low, fails toward refusal]** scripts/0276-zotero-libraries-merge.py:125-131 against
  data-raw/zotero_library_triage.py:191-197. 0276 puts every hashless stored attachment into `missing`, including
  one whose file is on disk. Example: a file imported on this machine and never uploaded (syncState 0). `chosen()`
  then refuses the row with "not on disk … let Zotero download it". The triage counts the same file as a file on
  disk: it hashes it, and if the central library lacks it, `central_file` is `none` or `part` and the row needs an
  `upload`. 0276 can never carry that row, and its message gives the wrong cause and remedy. Nothing is lost: the row
  FAILs, and the triage still shows it as not held. Shown: on a `z70.db()` copy, 24NEMYVW (file on disk, md5
  f39f1c9c) was set to storageHash NULL, syncState 0. `sat_files` then returned `files []`, `missing ['24NEMYVW']`;
  `os.path.isfile` on its storage path was True; `chosen(found, "")` refused with "are not on disk". None today: all
  83 committed merges rows that can be read here pass `chosen(sat_files(...))` (36 skipped: `file` rows or groups
  not in this database).
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness" (the two scripts read one
    attachment population through two different predicates), and "A guard's scope, escape hatches, and remedies"
    (the remedy in the message is wrong for part of the population it fires on).

Nothing else found in the round-3 fix. check()'s new all-strings test is correct: a list `creators`, a number value,
an array and bad JSON are each refused, and the committed merges pass. All three changed scripts parse under the
system Python 3.9.6.

## Enumeration

Every `sys.exit(`, `raise RuntimeError(` and held/ready/refuse `if` the branch adds or changes in the three scripts,
walked again over the current code (ed0b5082). Rows 24-28 are new in round 3.

| # | Site | Decides | Population read | Population the guarded action acts on | Same? | Shown firing (how) |
|---|---|---|---|---|---|---|
| 1 | 0270:188 `personal_library()` sys.exit | refuse unless there is one user library | `libraries` where type = 'user' | the library whose items become `user` rows / are carried | yes | in-memory sqlite with two user libraries: "holds 2 user libraries, not 1" |
| 2 | triage:338-343 account check | refuse when fewer than half the recorded personal keys are live | `mine` (CSV `user` keys) against `items()` of the personal library | rows built by `items()` of the same library | yes | `--check`, personal library patched to group 2517476's: "0 of the 868"; `items()` patched to keep a third: "290 of the 868"; unpatched: "is current" |
| 3 | triage:407-409 verdict set per library | refuse `discard` on a personal row and `keep` on a group row | row verdict + gid | that row | yes | scratch CSV: user 26VC4JEJ `discard` refused; 2517476 25MGXX9T `keep` refused |
| 4 | triage:416-420 `lost` exit | stop on any `unfound` not in KNOWN_ABSENT | linked files found nowhere, plus hashless stored files absent at syncState 1/4 | each item's file set, so `central_file`, so `held()` | **no**: hashless stored files absent at syncState 3/5, and those on disk at 1/4, never reach `unfound` (Finding 1) | `KNOWN_ABSENT = {}`: exit naming DBFD76TB; syncState 1 patch: exit naming 24NEMYVW |
| 5 | triage `KNOWN_ABSENT` (escape hatch) | let a listed absent file pass | attachment key | its parent, read as held | yes (by key, with a reason) | covered by row 4 |
| 6 | triage:264 `held()` for personal rows (unchanged code) | held = `central_file` in (same, blank) | the item's files: hashed stored, linked found, hashless stored on disk | readiness, `present` not-held count | **no**: the same gap as row 4 (Finding 1) | case (a): DPEPGBV6 went `same` to blank, still held |
| 7 | triage:303 readiness, personal library | label kept; `keep` is settled | personal rows | summary only | yes | baseline prints "personal library: kept, every row held" |
| 8 | triage `gnum`/`gsort` (carried, gone, sort) | the personal library is never retired or "gone" | prior group ids | carried rows, `gone`, row order | yes | baseline `--check` current, 1036 rows |
| 9 | 0270:156 `attachment_file()` returns None | found or not | `itemAttachments.path` | triage `unfound`/stub arm, 0276 `missing`, 0270 `local_pdf` | yes | round 3's resolver comparison holds (unchanged since); 24NEMYVW resolved under storage (isfile True) |
| 10 | 0276:388 header check | refuse a merges file without `fields` | merges header | every row | yes | unchanged since round 3 (round 3 fired it) |
| 11 | 0276:346 copy row: `fields` iff standalone | refuse a mismatch | triage `item_type`, row `fields` | `do_copy`'s `record()` / `item_json()` choice | yes | FKZDQ79G with `fields` blank refused; 25MGXX9T given `fields` refused |
| 12 | 0276:348-355 `fields` shape | refuse anything but a JSON object of strings with itemType and title | `fields` | `record()` body | yes (round-3 fix holds) | list `creators`, number `date`, `[1]`, bad JSON each refused; committed file passes |
| 13 | 0276:357 file row: triage `present` naming a copy | refuse otherwise | triage row | `do_file`'s `library9_key` | yes | file row on `keep` 26VC4JEJ refused |
| 14 | 0276:359-362 file row: collection_key; no files/why | refuse | merges row | `in_collection` | yes | 9DNWY4LA with blank collection_key refused; with files+why refused |
| 15 | 0276:369-371 unknown action; `fields` on a non-copy row | refuse | merges row | dispatch at 0276:410 | yes | action `move` refused; `fields` on upload BVRYYCHN refused |
| 16 | 0276:397/408 load `lib_of[USER]` only when personal rows are in scope; refuse a row whose library is absent | load the personal library | merges rows under `--only` | the same filtered rows | yes | by reading: one filter expression in both places |
| 17 | 0276:100 `sat_item()` raise | refuse a key not live in its library | the row's key in the chosen library | that item | yes | AWQ4PUVF looked up in 2517476's library: "not a live item" |
| 18 | 0276:153-156 `chosen()` raise on `missing` | refuse a row that would carry a file it cannot read | `missing`: linked files found nowhere plus every hashless stored attachment | `carry()`, `done`, the triage write | yes for refusing; **wider** than the triage's reading (Finding 2) | unit cases: `''` and `M9` refused, `A1` passes, `B2` refused as not a file; AWQ4PUVF refused (DBFD76TB); Y9RP76TI now refused (8C7YY8Y8), closing round 3's gap |
| 19 | 0276:137-142 hashed stored raises (not `storage:`, not on disk) | refuse | `linkMode` 0/1 with a hash | carry | yes | unchanged code; not refired |
| 20 | 0276:199 `carry()` md5 recheck | refuse changed bytes | md5 read earlier by the same process (linked) | upload | self-referential; ACCEPTED residual | n/a |
| 21 | 0276:190 second-PDF refusal | refuse a PDF where the central copy holds one with other bytes | `ctype` | upload | yes | unchanged code; not refired |
| 22 | 0276 `do_file` done, no triage write | finish a file row | merges row | `in_collection` only | yes | the main loop's `else: continue` (0276:427) writes nothing for `file` |
| 23 | 0276:215 `note()` mark | skip when a note naming the source is present | central item's children | note POST | yes | unchanged since round 3 |
| 24 | triage:191-197 stub arm, on disk | count a hashless stored file as a file, by the bytes on disk | hashless stored personal attachments that `attachment_file()` finds | `files`/`pdf`, so `central_file`, so `held()` | **no**: it includes syncState 1/4, where the bytes on disk are the old file (#440 stops on these) | case (b): syncState 4 on disk, run "current", nothing named (Finding 1) |
| 25 | triage:198-200 stub arm, `sync in (1, 4)` | stop (via `unfound`) on a file still to download | hashless stored personal attachments absent at 1/4 | row 4's exit | yes | syncState 1 patch: exit naming 24NEMYVW |
| 26 | triage:201-202 stub arm, `else` | pass as a stub, named in the summary | absent at any syncState but 1/4 (0, 2, 3, 5, NULL) | `held()` reads the row as held | **no**: #440 passes only 0/2 (Finding 1) | syncState 3 and 5 patches: passed, listed as stubs, row held |
| 27 | 0276:127-131 hashless stored → `missing` | treat as a file this run cannot carry | every hashless stored attachment of the item, on disk or not | row 18's refusal | yes within 0276; wider than rows 24-26 (Finding 2) | syncState 0 on disk: `missing ['24NEMYVW']`, refused "not on disk" |
| 28 | triage:416-420 exit text and :431 summary | name `unfound` and stubs | `unfound`, `stubs` | summary only | yes | baseline: "1 … each listed in KNOWN_ABSENT; 2 … stubs (8C7YY8Y8, MS9LA2IY)" |

All probes were read-only. They ran as Python processes importing the modules; only `z.db()`'s guarded temporary
copy was patched. The triage ran with `--check` and OUT at a scratch copy (byte-identical after). No 0276 run went
past `check()`: `sat_files`, `chosen`, `sat_item` and `check` were called directly, with no Web API call.
`git status` was clean after.

index, diff and changed files read from file
