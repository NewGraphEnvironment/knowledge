# Code-check round 4 (#273)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped). No heading
  under "Rules that stand alone", Security or Spreadsheets names a tool or shape this diff uses; none read (about 25).
- `code-check-r.md`: "Read-back shape must match write-back shape" and "Copy a live SQLite database with its `-wal`"
  (the triage file is read and rewritten by two scripts; both read `zotero.sqlite` through 0270's `db()` copy); the
  other headings name R tools this diff does not use (about 150 not read).
- `code-check-shell.md`: no heading names a tool or shape this diff uses; none read.
- `code-check-spatial.md`: no heading applies; none read.

Probes, in a detached worktree of HEAD (`297f49d8`, removed afterwards), no Zotero key set, `--check` only (writes
nothing):

- `data-raw/zotero_library_triage.py --check` on this machine's database: current, no WARNING on stderr; "0 `present`
  items are not held"; "group 2517476: kept, every row held"; four retired; "168 items in 1 live and 4 retired
  libraries; 5 unmatched, 0 undecided".
- The same run with `index()` wrapped to drop one central key from `with_file`:
  - drop `XT8HKKYW` (named copy of carried same-document row 2796581 MX2FFKM8, frozen `central_file` `other`):
    `WARNING: retired 2796581 MX2FFKM8: its central copy XT8HKKYW no longer holds a stored file`, summary "1 ... not
    held", exit 0. The R3 fix works for this row.
  - drop `YR9NQH5J` (named copy of carried same-document row 2796596 6NXW4DAQ, frozen `central_file` `same`): **no
    warning**, summary "0 ... not held" (finding 1).

Data re-checked: 15 `same document:` rows, none at frozen `central_file` `none`; two (2796596 6NXW4DAQ, JR4N7733) at
`same`; 12 upload rows (3 + 7 + 2) and 51 copy rows (29/0/1/16/5) in the merges file; 164 present + 4 discard = 168.

## Re-walked enumeration (HEAD)

TS = what `data-raw/zotero_library_triage.py` writes; 0276W = what 0276 writes (322-325); DB = this machine's
`zotero.sqlite` through `db()`; API = the Web API. "Frozen" = a carried (retired) row's field, a snapshot from the last
run that read its group.

| # | Where (HEAD) | Reads | Taken to mean | Source of truth | Live/frozen | Matches? |
|---|---|---|---|---|---|---|
| 1 | triage 83, 307 | `reason` (AUTO fullmatch) | a script row as the script wrote it | TS 310 | live rows | yes |
| 2 | triage 193 | `verdict == present` | the work is held | TS/hand | either | yes |
| 3 | triage 193 | `central_file in (same, "")` | every file is held | TS `central_file()` | live: current; carried: frozen | yes for live rows; for carried rows a snapshot, and it short-circuits the live clause in 195 (finding 1) |
| 4 | triage 194 | `decided_by == hand` | reason written deliberately | TS 287-309 | either | yes |
| 5 | triage 194 | `reason.startswith(SAME)` | judged the same document | 0276W 323/325, hand | either | yes |
| 6 | triage 195 | `library9_key in with_file` | named copy holds a stored file now | DB `index()` | live | yes for live rows; for carried rows reached only when 3 is false (finding 1) |
| 7 | triage 211 | `verdict == merge` | still to merge | 0276W turns a merge into hand present | live | yes |
| 8 | triage 212 | `present and not held()` | a file to carry or decide | held() | live (computed for retired groups too, then unused) | yes |
| 9 | triage 213 | `not verdict` | undecided | TS 310 | live | yes |
| 10 | triage 214-216 | RETIRED | print "retired <date>" | RETIRED dict + 254 gate | - | yes |
| 11 | triage 217-219 | KEPT | "kept, " prefix on either branch | KEPT set | - | yes; now matches docstring 49-50 and comment 90 (R3 finding 3 fixed) |
| 12 | triage 254 | RETIRED vs `lib_of` | a listed group still in the DB is refused | DB groups | live | yes (this machine's DB, accepted) |
| 13 | triage 258 | RETIRED | rows to carry | prior CSV | frozen | yes |
| 14 | triage 261 | RETIRED, `lib_of` | any other missing group refused | DB groups | live | yes |
| 15 | triage 266 | `ready_at_retirement()` | the group was ready when last read | frozen fields (rows 36-38) | frozen | yes for `none`; for a same-document row at `other`/`part` an approximation (finding 2) |
| 16 | triage 268-269 | message | "were neither a held `present` nor a `discard` when last read" | ready_at_retirement | frozen | yes, modulo finding 2 |
| 17 | triage 287-289 | `decided_by` | script or hand | TS | live | yes |
| 18 | triage 290-302 | hand `verdict`, `library9_key` | a hand present names a live copy | DB keys | live | yes |
| 19 | triage 306-310 | script `verdict`, `reason` | unedited script row | TS | live | yes |
| 20 | triage 311 | `match_kind == none` | unmatched | TS `match()` | live | yes |
| 21 | triage 313 | `verdict in VERDICTS` | valid verdict | VERDICTS | live (carried unchecked; an unknown verdict fails 266 closed) | yes |
| 22 | triage 315 | `pdfs` (written) | count of live PDF hashes | DB | live | yes; nothing reads it |
| 23 | triage 318 | carried rows re-added | as the live rows hold them | prior CSV | frozen | yes |
| 24 | triage 328-330 | `present and not held()` + new text | "a file the central library has no copy of and no same-document verdict, or a same-document verdict whose central copy holds no stored file" | held() | live + frozen | yes: text now states both clauses of held() (R3 finding 2 fixed); inherits finding 1 for carried same-document rows at `same` |
| 25 | triage 333 | `len(libs)-1`, carried groups | "N live and K retired libraries" | DB groups, carried | live/frozen | yes (prints "1 live and 4 retired") |
| 26 | 0276 141-147, 161 | API `contentType`, `md5` | central item holds a stored PDF / file bytes | API children | live | yes (fails closed) |
| 27 | 0276 211-212 | `verdict == present`, `library9_key` | copy exists and is that key | check() 263 | - | yes |
| 28 | 0276 239 | `library9_key` | central copy of an upload row | TS | - | yes; idempotent by md5 |
| 29 | 0276 263 | `verdict`, `MERGED in reason` | copy row describes the triage | 0276W 323 | - | yes (substring, accepted) |
| 30 | 0276 268 | `verdict`, `library9_key` | upload row describes a present naming its copy | TS | - | yes |
| 31 | 0276 274 | `files`, `why` | go together | merges CSV | - | yes |
| 32 | 0276 277 | `verdict == merge` | every merge has a row | triage | - | yes |
| 33 | 0276 321 | `verdict == merge` | first landing of a copy | triage | - | yes |
| 34 | 0276 324 | `reason.startswith(SAME)` | already recorded same-document | 0276W/hand | - | yes |
| 35 | 0276 96-107 | DB `linkMode`, `path`, `storageHash` | a stored file on disk | DB; re-hashed at 156 | live | yes (fails closed); a re-run on a retired group fails per row "its group is not in this Zotero database" (308), exit 1, nothing written |
| 36 | triage 201 (new) | `verdict == discard` | let go | frozen | frozen | yes |
| 37 | triage 202 (new) | `central_file in (same, "")` | files held then | frozen `central_file` | frozen | yes |
| 38 | triage 203 (new) | hand + SAME + `central_file != none` | same-document row held then | frozen; `other`/`part` do not say the *named* copy held a file | frozen | approximation, stated in its own docstring 200; module docstring 45-47 claims more (finding 2) |
| 39 | triage 271 (new) | `verdict != present` | skip carried discards | frozen | frozen | yes |
| 40 | triage 273 (new) | `library9_key not in idx["keys"]` | central copy no longer live | DB | live | yes |
| 41 | triage 276 (new) | `not held()` | same-document copy no longer holds a stored file | held() rows 3-6 | live + frozen | **no for same-document rows at frozen `same` or blank: 3 short-circuits, 6 never read (finding 1)** |
| 42 | triage 217-219 (new) | KEPT label | kept on both branches | KEPT | - | yes |
| 43 | triage 328-330 (new text) | summary | see 24 | held() | - | yes |

Prose claims re-checked:

| Where | Claim | Verdict |
|---|---|---|
| triage docstring 44-47 | carried rows "judged as they stood when it was last read"; a group "one of whose rows was not ready then, is refused" | **overstates for same-document rows at `other`/`part` (finding 2)** |
| triage docstring 47-48 | a later central change is warned of: copy not live, or "a `same document:` one whose central copy no longer holds a stored file" | **false for the two carried same-document rows at frozen `same` (finding 1, probed)** |
| triage docstring 49-50, comment 90 | KEPT group's summary line says it is kept | matches now |
| triage 268-269 | refusal message | matches ready_at_retirement |
| triage 328-330 | summary text | matches held() |
| CLAUDE.md 155-156 | hand `same document:` present held while its central copy holds a file | matches held() for live rows |
| CLAUDE.md 157-158 | an `upload` row per present whose central copy held no file | matches (12 rows) |
| CLAUDE.md 309-312 | four retired, the kept group still read, an unmatched item added there comes back undecided | matches |
| research 11-26, 35-36, 44-70 | counts | re-checked from the CSVs; hold |
| research 50 | counted as held while the central copy holds a file | matches for live rows |
| research 81-84 | refuses a listed group whose rows are not all ready | matches in substance; finding 2's nuance applies |
| scripts/README 175-179, 578-588 | 0276 behaviour; triage summary prints per group whether ready | matches |

## Findings

1. **[fragile]** `data-raw/zotero_library_triage.py:276` (with `held()` at 193-195), against docstring 47-48. The R3
   warning for carried rows goes through `held()`, whose first clause tests the **frozen** `central_file in ("same",
   "")` and returns True before the live `library9_key in with_file` clause is read. So a carried `same document:` row
   whose frozen `central_file` is `same` or blank is never warned when its named central copy later loses its stored
   file. Two carried rows are in that state now (2796596 6NXW4DAQ -> YR9NQH5J and JR4N7733 -> 7H9W4PKB are both
   `same`). Probe: dropping YR9NQH5J from `with_file` prints no warning and "0 `present` items are not held", while
   dropping XT8HKKYW (MX2FFKM8, frozen `other`) warns. The docstring says a `same document:` carried row whose central
   copy no longer holds a stored file "is warned of"; for these rows it is not, and the summary line (328) misses them
   the same way. The live/frozen mix the rounds keep finding, one clause over: `held()` was written for live rows, where
   `central_file` is current. Test carried same-document rows on `library9_key in idx["with_file"]` directly in the
   warning loop, or narrow the docstring to rows judged `part`/`other`.
   - **Rule:** code-check.md "A proxy is not the property"; code-check.md "A guard's scope, escape hatches, and
     remedies" (a guard whose population is narrower than its sentence).

2. **[fragile]** `data-raw/zotero_library_triage.py:45-47` against `ready_at_retirement()` 198-203. The module docstring
   says carried rows are "judged as they stood when it was last read" and a retired group "one of whose rows was not
   ready then, is refused", with "ready" defined at 38-42 through a same-document row's *named* copy holding a stored
   file. `ready_at_retirement()` can only rule out `none`: a same-document row frozen at `other` (some matched central
   item held a file, not necessarily `library9_key`) or `part` passes even if its named copy held no file at the last
   read. Such a row is then warned of by 276 (if the copy still lacks a file), not refused. The function's own docstring
   (200) says so; the module docstring, and research 82-83 ("whose rows are not all ready"), claim the refusal. No row
   in today's data is affected (no warning fires on this machine), so this is a claim the code does not meet, not a
   live failure. Say in the module docstring that a same-document row is judged ready unless it stood at `none`.
   - **Rule:** code-check.md "A proxy is not the property".

No finding in `scripts/0276-zotero-libraries-merge.py` (unchanged since R3), `scripts/0153`'s `upload()` `ctype`,
`scripts/0275`'s `mimetypes` change, the KEPT label or the new summary text.

index, diff and changed files read from file
