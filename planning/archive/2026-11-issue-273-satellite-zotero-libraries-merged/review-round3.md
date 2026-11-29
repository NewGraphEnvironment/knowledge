# Code-check round 3 (#273)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (tables and evidence blocks skipped); no heading under
  "Rules that stand alone", Security or Spreadsheets names a tool or shape this diff uses, so none read (about 25 not read).
- `code-check-r.md`: "Read-back shape must match write-back shape" and "Copy a live SQLite database with its `-wal`"
  (the triage file is read and rewritten by two scripts; both read `zotero.sqlite` through 0270's `db()` copy); the
  other headings name R tools this diff does not use (about 150 not read).
- `code-check-shell.md`: no heading names a tool or shape this diff uses (no shell in the diff); none read.
- `code-check-spatial.md`: no heading applies; none read.

Probes, in a detached worktree of HEAD (removed afterwards), with no Zotero key set:
`data-raw/zotero_library_triage.py --check` on m4's database is current (2517476 "kept, every row held", four
retired, 168 items, 0 undecided); and the same run with `index()` patched to drop one retired same-document row's named
copy (2796581 MX2FFKM8 -> XT8HKKYW) from `with_file` exits with the retired-group refusal (finding 1). The research
file's counts were re-derived from `data/zotero_library_triage.csv`, `data/zotero_library_merges.csv` and the Phase 1
triage (`f2fc4175`): 168 = 164 present + 4 discard; merged 29/0/1/16/5 = 51; 43/27/40/0/58 by match kind; 27 present
rows lacking a file before the merges; 12 upload rows, each exactly a `central_file` `none` present; 15
`same document:` rows; collections 26/16/3/2/1/1/1/1; two merged items with no PDF. All hold.

## Mechanism

Every round so far found the same shape: a column or token read as standing for a property it only approximates.
`central_file` was read as "the named copy holds a file" (R1, R2); the reason prefix `same document:` was read as
"held" without the state it depends on (R1). The new instance in this round is the same assumption one axis over, in
time: R2 made the same-document clause of `held()` read the **live** central library (`library9_key in with_file`),
while every other column of a carried (retired) row, `central_file` included, is a **snapshot** taken when the group
went. `held()` is asked two different questions by its callers ("is this live row's file held now?" for readiness,
and "was this group ready when it was retired?" for the RETIRED gate), and the clause now answers only the first.
The R2 fix also left behind text written for the pre-R2 meaning (the summary line), and the KEPT docstring states
more than the readiness code does.

## Enumeration

Source of truth abbreviations: **TS** = what `data-raw/zotero_library_triage.py` writes; **0276W** = what 0276
writes (lines 321-325); **DB** = this machine's `zotero.sqlite` through `db()`; **API** = the Web API.

| # | Where | Reads | Taken to mean | Source of truth | Matches? |
|---|---|---|---|---|---|
| 1 | triage 81, 292 | `reason` (AUTO fullmatch) | a script row as the script wrote it | TS line 295 | yes |
| 2 | triage 191 | `verdict == present` | the work is held | TS/hand verdict | yes |
| 3 | triage 191 | `central_file in (same, "")` | every file is held | TS `central_file()`: `same` = every stored file's bytes in some live central item; blank = no stored file | yes, for a live row; for a carried row a snapshot, which the gate intends |
| 4 | triage 192 | `decided_by == hand` | the reason was written deliberately | TS 272-275 (script rows' reasons are checked against AUTO) | yes |
| 5 | triage 192 | `reason.startswith(SAME)` | judged the same document | 0276W 323/325, hands; check() and TS refuse a script row so edited | yes |
| 6 | triage 193 | `library9_key in with_file` | the named copy holds a stored file now | DB `index()` | yes for a live row; **for a carried row, a live test mixed into a snapshot: finding 1** |
| 7 | triage 201 | `verdict == merge` | still to merge | 0276W turns a carried merge into a hand present | yes |
| 8 | triage 202 | `present and not held()` | a file to carry or decide | held() | yes |
| 9 | triage 203 | `not verdict` | undecided | TS 295 | yes |
| 10 | triage 204-205 | RETIRED | group gone; print "retired" | RETIRED dict + 244 gate | yes |
| 11 | triage 207 | KEPT | print "kept" | KEPT set | only when nothing is held back; **docstring 47-48 and comment 88 say the line always says so: finding 3** |
| 12 | triage 244-247 | RETIRED vs `lib_of` | a listed group still in the DB is refused | DB groups | yes (this machine's DB, accepted) |
| 13 | triage 248 | RETIRED | rows to carry | prior CSV | yes |
| 14 | triage 251 | RETIRED, `lib_of` | any other missing group refused | DB groups | yes |
| 15 | triage 256 | held(), `verdict == discard` | the retired group was ready | held() (rows 3-6) | **no for same-document rows: re-tested against today's central library, so a later central edit refuses every run: finding 1** |
| 16 | triage 261 | `verdict == present`, `library9_key not in keys` | a carried copy is no longer live: warn | DB | only reached for non-same-document rows; a same-document row in that state is refused at 256, against docstring 46-47: finding 1 |
| 17 | triage 272-274 | `decided_by` | script or hand | TS | yes |
| 18 | triage 276-287 | hand `verdict`, `library9_key` | a hand present names a live copy | DB keys | yes |
| 19 | triage 291-295 | script `verdict`, `reason` | unedited script row | TS | yes |
| 20 | triage 296, 318 | `match_kind == none` | unmatched | TS `match()` | yes |
| 21 | triage 298 | `verdict in VERDICTS` | valid verdict | VERDICTS | yes (carried rows unchecked, but an unknown verdict fails 256 closed) |
| 22 | triage 300 | `pdfs` (written) | count of distinct live PDF hashes | DB | yes; nothing reads it; research "two had no PDF" matches (PILP78XS, Z8I734GQ) |
| 23 | triage 313-314 | `present and not held()` | message: "(central_file part, other or none) and none is decided the same document" | held() | **no since R2: a same-document row whose named copy holds no file is counted: finding 2** |
| 24 | triage 317 | RETIRED (via `carried`) | retired library count | carried | yes |
| 25 | 0276 141-147, 161 | API `contentType`, `md5` | the central item holds a stored PDF / file bytes | API children | yes (fails closed on a PDF stored under another type's label) |
| 26 | 0276 211-212 | `verdict == present`, `library9_key` | the copy already exists and is that key | check() 263 allows a present copy row only with MERGED in reason, so the key is 0276's copy | yes |
| 27 | 0276 239 | `library9_key` | the central copy of an upload row | TS (a script row's key is the current match, re-derived each run) | yes; a re-run is idempotent by md5 |
| 28 | 0276 263 | `verdict`, `MERGED in reason` | copy row describes the triage | 0276W 323 | yes (substring, accepted) |
| 29 | 0276 268 | `verdict`, `library9_key` | upload row describes a present naming its copy | TS | yes |
| 30 | 0276 274 | `files`, `why` | go together | merges CSV | yes |
| 31 | 0276 277 | `verdict == merge` | every merge has a row | triage | yes |
| 32 | 0276 321 | `verdict == merge` | first landing of a copy | triage | yes |
| 33 | 0276 324 | `reason.startswith(SAME)` | already recorded same-document | 0276W/hand | yes |
| 34 | 0276 101-107 | DB `linkMode`, `path`, `storageHash` | a stored file on disk | DB; bytes re-hashed at 156 | yes (fails closed) |
| 35 | 0276 170-171 | note text contains the id mark | the note exists | 0276's own note text; keys are 8 characters, the gid is preceded by "library " | yes |

Prose claims about these columns:

| Where | Claim | Verdict |
|---|---|---|
| CLAUDE.md 152-158 | hand present starting `same document:` counts as held while its central copy holds a file | matches held() 192-193 |
| CLAUDE.md 156-158 | an `upload` row per present whose central copy held no file (`central_file` `none`) | matches: the 12 upload rows are exactly Phase 1's `none` presents |
| CLAUDE.md 309-312 | four retired 2026-11-29; the kept group still read; an unmatched item added there comes back undecided | matches (TS 295, RETIRED) |
| research 11-17 | 168 items, 164 present, 4 discard, 51 copied, 12 took a file, 3 better copies, 15 same-document | all re-derived, hold |
| research 19-26 | per-group table | holds |
| research 35-36 | 43/27/40/0/58 on 2026-11-21 | holds against `f2fc4175` |
| research 44, 48-58 | 27 present lacking a file; 12 + 3 in part; 3 better; 12 uploaded | holds |
| research 50 | counts as held while the central copy holds a file | matches |
| research 60-70 | 55 unmatched: 51 merge, 4 discard; collection counts; two with no PDF | holds |
| research 81-84 | refuses a listed group still in the DB or whose rows are not all ready; kept group stays live | matches, but see finding 1 for what "not all ready" now means after retirement |
| scripts/README 578-588 | 0276 behaviour (by library and key, no tags, never a second PDF, refuses a merge with no row, triage written once files held) | matches the code |
| triage docstring 31-42 | `same`/`part`/`other`/`none`/blank definitions; held definition; ready definition | match |
| triage docstring 44-47 | "a carried `present` whose central copy is no longer live is warned of" | **false for a same-document carried row: it is refused (finding 1)** |
| triage docstring 47-48, comment 88 | the KEPT group's "summary line says it is kept" | **false when it holds anything back (finding 3)** |
| 0276 docstring 18-39 | actions, files/why, PDF rule, copy found already made, triage write rules | match (group_copy also matches by DOI; an omission, not a contradiction) |

## Findings

1. **[fragile]** `data-raw/zotero_library_triage.py:256` with `held()` at 191-193. A retired group's rows are carried as
   a snapshot (`central_file` frozen at retirement), but R2's same-document clause tests `library9_key in with_file`
   against today's central library. So once a group is retired, any later central-library edit that leaves a
   same-document row's named copy without a stored file, or trashes it (merging two central duplicates and trashing
   the one named, as CLAUDE.md's merge recipe does), makes `unready` non-empty, and the script exits on every run from
   then on, which also blocks the kept group's triage. Probe: dropping XT8HKKYW from `with_file` gives "retired group(s)
   2796581 hold rows that are neither a held `present` nor a `discard`: what they held is lost unless it was carried;
   decide those rows by hand". The message misdescribes the state (the satellite was judged and retired; its document
   may well still sit on a surviving duplicate), and docstring 46-47 says a carried present whose copy is no longer
   live "is warned of", which line 261 does only for rows that are not same-document. Before R2 this clause read the
   frozen `central_file`, so the regression is inside R2's fix. Either test carried rows on the snapshot
   (readiness at retirement) and warn on the live state, as 261 does for other rows, or make the docstring and message
   say a later central edit re-opens a retired group.
   - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a remedy in the error message, and a guard
     whose population moved with a fix); code-check.md "A proxy is not the property".

2. **[fragile]** `data-raw/zotero_library_triage.py:313-314`. The summary line counts `present and not held()` and
   says those rows hold a file the central library lacks "(central_file part, other or none) and none is decided the
   same document". Since R2, a hand `same document:` row whose named copy holds no file is also counted, so the line
   tells the operator such a row was never judged, pointing them at re-judging instead of at the copy that lost its
   file. Stale text from before R2.
   - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a restatement left behind by the fix).

3. **[fragile]** `data-raw/zotero_library_triage.py:47-48` (and the comment at 88). The docstring says a KEPT group's
   "summary line says it is kept", but `readiness()` 207-209 says so only when nothing is held back; once the kept
   group's owner adds an item the central library lacks, the line reads "group 2517476: holds back 1 undecided" with
   no mention of being kept. A claim the code contradicts.
   - **Rule:** none.

No finding in `scripts/0276-zotero-libraries-merge.py`, `scripts/0153`'s `upload()` change, `scripts/0275`'s
`mimetypes` change (`guess_type` lowercases the extension; `None` falls back to the old rule), CLAUDE.md,
`scripts/README.md` or `research/zotero_libraries.md`.

index, diff and changed files read from file
