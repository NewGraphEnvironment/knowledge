# Code-check round 5 (#273)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped). No heading
  under "Rules that stand alone", Security or Spreadsheets names a tool or shape this diff uses; none read.
- `code-check-r.md`: "Read-back shape must match write-back shape" (the triage file is read and rewritten in place) and
  "Copy a live SQLite database with its `-wal`" (both scripts read `zotero.sqlite` through 0270's `db()` copy); the
  other 132 headings name R tools this diff does not use, not read.
- `code-check-shell.md`: no heading names a tool or shape this diff uses; none read.
- `code-check-spatial.md`: no heading applies; none read.

Probes, in a detached worktree of HEAD (`5cadde36`, removed afterwards), no Zotero key set, `--check` only (writes
nothing), with `index()` wrapped to drop one central key from `with_file` (or from `keys` and `with_file`):

| dropped | row it is the copy of | frozen `central_file` | result |
|---|---|---|---|
| none | - | - | current, no WARNING; "0 `present` items are not held"; "group 2517476: kept, every row held"; four retired; "168 items in 1 live and 4 retired libraries" |
| `YR9NQH5J` (file) | carried same-document 2796596 6NXW4DAQ | `same` | WARNING "no longer holds a stored file"; "1 ... not held" (R4 finding 1 fixed) |
| `CBDKDPST` (file) | carried same-document 2796596 JR4N7733 | `same` | WARNING; "1 ... not held" (R4 finding 1 fixed) |
| `XT8HKKYW` (file) | carried same-document 2796581 MX2FFKM8 | `other` | WARNING; "1 ... not held" |
| `C6T4RPBK` (file) | live same-document 2517476 2F4NB3UZ | `other` | no WARNING (live row); "group 2517476: kept, holds back 1 with a file to carry or decide" |
| `YR9NQH5J` (key) | carried same-document 2796596 6NXW4DAQ | `same` | WARNING "is no longer a live item" |
| `8TTQDGMV` (file) | carried merged row 2796596 6RCA5H4G (hand `present`, `merged into the central library`, not same-document) | `same` | **no WARNING**, "0 ... not held" (finding 1) |

Data re-checked from the CSVs: 168 rows (164 present, 4 discard); 15 `same document:` rows (2796581: 6 `other`;
2517476: 4 `other`, 1 `part`; 2796596: 2 `same`, 1 `part`, 1 `other`), none at `none` or blank; 3 of them carry a
`files` list (the "3 carried in part"); 63 merges rows (51 copy, 12 upload); research table counts per group hold.

## Re-walked enumeration (HEAD 5cadde36)

TS = what `data-raw/zotero_library_triage.py` writes; 0276W = what 0276 writes (322-325); DB = this machine's
`zotero.sqlite` through `db()`; API = the Web API. "Frozen" = a carried (retired) row's field. Line numbers are
`data-raw/zotero_library_triage.py` unless prefixed `0276`; 0276 is unchanged since R3, so its lines are R4's.

| # | Where (HEAD) | Reads | Taken to mean | Source of truth | Live/frozen | Verdict |
|---|---|---|---|---|---|---|
| 1 | 84, 317 | `reason` (AUTO fullmatch) | a script row as the script wrote it | TS 320 | live | MATCH |
| 2 | 195-196 | `verdict != present` -> not held | only a present can be held | TS/hand | either | MATCH |
| 3 | 199 | `central_file in (same, "")` | every file held (non-same-document rows only now) | TS `central_file()` | live current; carried frozen | MATCH (a carried non-same-document row is guaranteed same/blank by 276) |
| 4 | 203 (`same_document`) | `decided_by == hand` | reason written deliberately | TS 297-312 | either | MATCH |
| 5 | 203 (`same_document`) | `reason.startswith(SAME)` | judged the same document | 0276W 323/325, hand | either | MATCH |
| 6 | 197-198 | `library9_key in with_file` | named copy holds a stored file now | DB `index()` 148-149 | live, for live and carried rows | MATCH (R4 finding 1 fixed, probed) |
| 7 | 221 | `verdict == merge` | still to merge | 0276W turns merges into hand present | live | MATCH |
| 8 | 222 | `present and not held()` | a file to carry or decide | held() | live (computed for retired groups, unused) | MATCH (probed via C6T4RPBK) |
| 9 | 223 | `not verdict` | undecided | TS 320 | live | MATCH |
| 10 | 224-226 | RETIRED | "retired <date>" | RETIRED + 264 gate | - | MATCH |
| 11 | 227-229 | KEPT | "kept, " prefix on either branch | KEPT | - | MATCH (docstring 50-51, comment 91) |
| 12 | 264 | RETIRED vs `lib_of` | a listed group still in the DB is refused | DB groups | live | MATCH (this machine's DB, accepted) |
| 13 | 268 | RETIRED | rows to carry | prior CSV | frozen | MATCH |
| 14 | 271 | RETIRED, `lib_of` | any other missing group refused | DB groups | live | MATCH |
| 15 | 276 | `ready_at_retirement()` | group ready when last read, on the fields carried | frozen fields (rows 36-38, 46) | frozen | MATCH (docstring 45-48 now states exactly this) |
| 16 | 278-279 | message | "neither a held `present` nor a `discard` when last read" | ready_at_retirement | frozen | MATCH: every state it refuses (merge, undecided, non-same-document part/other/none, same-document none) was indeed not held then |
| 17 | 297-299 | `decided_by` | script or hand | TS | live | MATCH |
| 18 | 300-312 | hand `verdict`, `library9_key` | a hand present names a live copy | DB keys | live | MATCH |
| 19 | 316-320 | script `verdict`, `reason` | unedited script row | TS | live | MATCH |
| 20 | 321 | `match_kind == none` | unmatched | TS `match()` | live | MATCH |
| 21 | 323 | `verdict in VERDICTS` | valid verdict | VERDICTS | live (an unknown carried verdict fails 211-212 closed) | MATCH |
| 22 | 325 | `pdfs` (written) | count of live PDF hashes | DB | live | MATCH; nothing reads it |
| 23 | 328 | carried rows re-added | as the live rows hold them | prior CSV | frozen | MATCH (`--check` current) |
| 24 | 338-340 | `present and not held()` + text | "no copy and no same-document verdict, or a same-document verdict whose central copy holds no stored file" | held() | live + frozen | MATCH (both clauses of held(); carried same-document rows now counted, probed) |
| 25 | 343 | `len(libs)-1`, carried groups | "N live and K retired libraries" | DB groups, carried | live/frozen | MATCH ("1 live and 4 retired") |
| 26 | 0276 141-147, 161 | API `contentType`, `md5` | central item holds a stored PDF / file bytes | API children | live | MATCH (fails closed) |
| 27 | 0276 211-212 | `verdict == present`, `library9_key` | copy exists and is that key | check() 263 | - | MATCH |
| 28 | 0276 239 | `library9_key` | central copy of an upload row | TS | - | MATCH; idempotent by md5 |
| 29 | 0276 263 | `verdict`, `MERGED in reason` | copy row describes the triage | 0276W 323 | - | MATCH (substring, accepted) |
| 30 | 0276 268 | `verdict`, `library9_key` | upload row is a present naming its copy | TS | - | MATCH |
| 31 | 0276 274 | `files`, `why` | go together | merges CSV | - | MATCH |
| 32 | 0276 277 | `verdict == merge` | every merge has a row | triage | - | MATCH |
| 33 | 0276 321 | `verdict == merge` | first landing of a copy | triage | - | MATCH |
| 34 | 0276 324 | `reason.startswith(SAME)` | already recorded same-document | 0276W/hand | - | MATCH |
| 35 | 0276 96-107 | DB `linkMode`, `path`, `storageHash` | a stored file on disk | DB, re-hashed at 156 | live | MATCH (fails closed; a retired group fails per row at 308-309) |
| 36 | 209-210 | `verdict == discard` | let go | frozen | frozen | MATCH |
| 37 | 213 (else) | `central_file in (same, "")` | non-same-document files held then | frozen | frozen | MATCH |
| 38 | 213 (same-document) | `central_file != none` | the only state it can rule out | frozen | frozen | MATCH (stated in 207-208 and module docstring 47-48) |
| 39 | 281-282 | `verdict != present` | skip carried discards | frozen | frozen | MATCH |
| 40 | 283 | `library9_key not in idx["keys"]` | central copy no longer live | DB | live | MATCH (probed) |
| 41 | 286 | `not held()` | carried same-document copy no longer holds a stored file | held() rows 2, 5-6 | live for same-document rows | MATCH (probed for frozen `same` and `other`); for non-same-document carried rows held() reads frozen `central_file` and never fires, which the docstring does not claim (but research does: finding 1) |
| 42 | 227-229 | KEPT label | kept on both branches | KEPT | - | MATCH |
| 43 | 338-340 | summary | see 24 | held() | - | MATCH |
| 44 | 202-203 (new) | `same_document()` | hand + `same document:` prefix | 0276W 323/325, hand | either | MATCH; the one predicate held() and ready_at_retirement() share |
| 45 | 211-212 (new) | carried `verdict` not discard/present -> not ready | merge or undecided carried is refused | frozen | frozen | MATCH |
| 46 | 192-194 (comment, new) | held() comment | same-document held exactly while named copy holds a file, read live | code 197-198 | - | MATCH |
| 47 | 207-208 (docstring, new) | ready_at_retirement docstring | "for a same-document row `none` is the only state it can rule out" | code 213 | - | MATCH |
| 48 | 38-40 (module docstring, new) | when a row's files are held | same-document: named copy holds a stored file; any other present: `same` or blank | held() 195-199 | - | MATCH |
| 49 | 44-48 (module docstring, new) | what a retired group is refused for | not discard, not present at same/blank, same-document: anything but `none` | ready_at_retirement 209-213, 264-266 | - | MATCH (R4 finding 2 fixed) |
| 50 | 48-50 (module docstring) | what is warned | copy not live, or a same-document copy with no stored file | 280-288 | - | MATCH (probed) |
| 51 | CLAUDE.md 155-156 | same-document present "counts its files as held while its central copy holds a file" | held() 197-198 | - | - | MATCH, now for every row (was "for live rows" in R4) |
| 52 | research 50 | "counts as held while the central copy holds a file" | held() 197-198 | - | - | MATCH, now for every row |
| 53 | research 81-85 (new sentence) | "refuses ... one whose carried rows, as last read, were not all ready" | ready_at_retirement | - | - | MATCH |
| 54 | research 83 (new sentence) | "warns when the central copy a carried row names later goes or loses its file" | 280-288 | - | - | **MISMATCH: warns on a lost file only for same-document rows (finding 1, probed)** |
| 55 | research 11-26, 48, 53 | counts (168; 164/4; 51 copied; 12; 3; 15; per-group table; "12, and 3 carried in part") | CSVs | - | - | MATCH (re-counted) |
| 56 | CLAUDE.md 157-158, 309-312; scripts/README 177-179, 578-588 | 0276 behaviour, upload rows, four retired / one kept, summary per group | code and data | - | - | MATCH (unchanged since R4) |
| 57 | 0276 docstring 23-26, 35-39 | `files`/`why` and the triage row written after files are held | 0276 274, 317-328 | - | - | MATCH |

Observation, not a finding: a same-document row whose own `central_file` is blank (the satellite item held no file)
reads not held when its named copy holds no file, and if carried would warn "no longer holds a stored file" though it
may never have; ready_at_retirement() calls it ready. That is the documented rule (docstring 38-40) and no row is in
that state (no same-document row is blank), so it is not reported.

## Findings

1. **[fragile]** `research/zotero_libraries.md:83` (sentence added by round 4) against
   `data-raw/zotero_library_triage.py:280-288` and `held()` 195-199. The research file says the triage script "warns
   when the central copy a carried row names later goes or loses its file". The "goes" half holds for every carried
   `present` (283). The "loses its file" half holds only for `same document:` rows: for every other carried `present`,
   held() returns on the frozen `central_file` (`same` or blank, which 276 guarantees), so the warning at 286 can never
   fire. Probe: dropping `8TTQDGMV`, the central copy of carried merged row 2796596 6RCA5H4G (hand `present`,
   `merged into the central library`, frozen `same`), from `with_file` printed no WARNING and "0 `present` items are
   not held". Every carried merged and script-matched row (the large majority of the four retired groups' rows) is in
   that state. The module docstring (48-50) states the narrower, true scope; the research sentence widened it.
   Narrow it to "or, for a same-document row, loses its file".
   - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a restatement that widens a guard's
     population; compression adding a claim); code-check.md "A proxy is not the property".

No other finding: R4 finding 1 (frozen `same` same-document rows not warned) and R4 finding 2 (module docstring
claiming a refusal ready_at_retirement() could not make) are both fixed, by probe and by reading; `same_document()`
is the single predicate both functions use; `scripts/0276`, `scripts/0153`'s `upload()` content type and `scripts/0275`
are unchanged since R4.

index, diff and changed files read from file
