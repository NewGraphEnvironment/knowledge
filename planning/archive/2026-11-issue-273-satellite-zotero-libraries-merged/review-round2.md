# Code-check round 2 (#273)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped); "Percent-encode a URL at construction, not at consumption". Not read: the remaining sections under "Rules that stand alone", "Security" and "Spreadsheets and PDFs" (about 24 headings), none of which names a tool or shape this diff uses.
- code-check-r.md: "Copy a live SQLite database with its `-wal`" (the guarded copy the triage script and 0276 read through). Not read: the other headings (about 150), which cover R, a language the diff does not touch.
- code-check-shell.md: no heading read (the diff has no shell code; all of it is Python, CSV and Markdown), about 85 not read.
- code-check-spatial.md: no heading read (no spatial code), about 110 not read.

What was run: the four changed scripts parse under Python 3.9, 3.10 and 3.11; `data-raw/zotero_library_triage.py --check` in a detached throwaway worktree, against a guarded copy of the local Zotero database and with a placeholder API key, reports the tracked file current (168 rows, 1 live and 4 retired libraries, 0 undecided); `held()`, `index()`, `match()` and `central_file()` imported from that worktree and run on fixtures; every one of the 15 `same document:` rows' `library9_key` looked up in a copy of the database (each holds a stored PDF today); the 27 keys appended to `detection_members.csv` and the 1 appended to `temperature_members.csv` each resolve to one live item of the central library. The prose counts in research/zotero_libraries.md (27 = 12 none + 3 replaced + 12 same document; 15 same-document rows, 3 carried in part; 51 copies split 29/1/16/5; 26 into detection, 16 fish passage, the collection placements) and CLAUDE.md's "an `upload` row per `present` item whose central copy held no file" (12 upload rows, the 12 rows that were `none` before the branch) were checked against the CSVs and agree.

The round-1 fixes: (2) the summary's live/retired count and (3), (4) the prose rewordings hold against the code and data. Fix (1) is finding 1 below.

## Token table

| token | computed from | what the guarded code reads it as | input it does not cover |
|---|---|---|---|
| reason starts `same document:` and central_file not `none` (`held()`) | `central_file`: `same`/`part` against every file of the central library (`idx["files"]`); `other`/`none` against every central item the row matched or names (`cands`, which on a hand `present` is the match's candidates plus `library9_key`) | "the named central copy holds a file, and the satellite's files need not be kept" (the readiness lines; the RETIRED unready refusal) | whether `library9_key` itself holds a file (finding 1); the set of satellite files the judgement was made on (finding 2) |
| `merged into the central library` anywhere in reason (0276 `check()`) | text 0276 or a hand writes | lets a `copy` row through on a `present`, after which `do_copy` takes `library9_key` as the copy | accepted (repo conventions) |
| RETIRED / KEPT | hand-kept dicts plus "this database lacks the group" | carried rows bypass enumeration and the `gone` refusal; KEPT changes a label only | items a retired group gained after the last triage run have no row to check (accepted: the RETIRED test is the local database by design, and the retirement is done) |

## Findings

- **[severity: fragile]** data-raw/zotero_library_triage.py:189-191 (with its docstring at lines 38-40, CLAUDE.md:156, research/zotero_libraries.md:50) — the round-1 fix takes `central_file != "none"` to mean "the central copy holds a file", and the comment, docstring, CLAUDE.md and research all say so. It does not mean that. `central_file()` (line 172) decides `other` against every candidate (`any(k in idx["with_file"] for k in cands)`), and for a hand `present` `cands` is the match's candidates plus `library9_key` (line 285), so `other` holds whenever *any* central item the satellite matched by bytes, DOI or title holds a file, including a duplicate or, on a shared generic title, another work. `part` and `same` are judged against the whole library's file set. Fixture: central items K9 (the named copy, no file) and KX (same title, holds a file); a satellite matching by title gives `central_file` `other` and `held()` True for a `same document:` row naming K9. So a row whose named copy lost its file keeps reading held, and the only refusal that rests on `held()`, the RETIRED unready check at line 247, passes it; the readiness line prints "kept, every row held" for the kept group. Today all 15 named copies hold a stored PDF (checked against a database copy), so no published number is wrong; the claim in four places is wider than the code, and the guard fails toward pass the day 2517476 is listed in RETIRED with such a row. Test the property directly: `library9_key in idx["with_file"]`, or reword the four claims to what is computed.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** data-raw/zotero_library_triage.py:189-191 — the `same document:` token records that the files present when the row was judged need not be kept, but nothing pins which files those were. A hand row keeps its verdict and reason on every run (lines 273-274) while `central_file` and `pdfs` are recomputed, so in the kept group 2517476, which its owner can still add to, an item judged same document that later gains a PDF the central library lacks moves to `part` or stays `other` and still reads held (fixture: an item with files {hX, hNEW}, only hX in the central library, gives `part`, held True). The summary then prints "kept, every row held", and if the group is later listed in RETIRED the unready check passes and the unjudged file goes with the group. The script's own design rule for script rows ("a verdict never outlives its evidence") does not reach these hand rows. Pinning the judged set (the `pdfs` count or the files' md5s at judgement, refused on change) would close it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

No other finding. 0276's copy, upload, note and collection steps, its `check()`, the `ctype` threading through 0153's `upload()` and 0275's `mimetypes` call, and the RETIRED/KEPT refusals were read against the data and behave as their docstrings say for every row this run carried.

index, diff and changed files read from file
