# Code check, round 1 (#273 branch)

## Checklist read

- code-check-python.md: in full.
- code-check.md: every H3 under `## Mechanisms` (prose, table rows and evidence blocks skipped): A guard that fails
  toward pass; A fixture that cannot reach the failure mode; A proxy is not the property; Verification that reads its
  own output; A guard's scope, escape hatches, and remedies; A fix lands in one of two callers that share a harness;
  Restore the bug and prove the guard fires; A shared working tree, and what generators leave in it; A wrapper's exit
  is not the work; Zero-length, empty, and unset are three different things; The probe is broken before the world is;
  Written data outlives the fix; Serialization loses meaning silently; One fact derived twice. Plus three stand-alone
  rules: Test the cold/create path of idempotent code, not just the warm no-op; A preview flag is only safe if it
  previews; Documentation Staleness. Not read: the other 20 stand-alone, Security and Spreadsheets/PDFs headings.
- code-check-r.md: Read-back shape must match write-back shape; Copy a live SQLite database with its `-wal` (2 read;
  the rest not read: the diff carries no R).
- code-check-shell.md: 0 headings read (the diff carries no shell).
- code-check-spatial.md: 0 headings read (the diff carries no spatial code).

Index, diff and changed files read from file.

## Token coverage

| token | computed from | guarded code reads | inputs the token does not cover |
|---|---|---|---|
| reason prefix `same document:` (with `decided_by == hand`) | a person's file comparison at decision time, or `0276` writing `why` after `carry()` holds every *chosen* file | triage `held()`: `verdict`, `central_file`, `decided_by`, `reason` prefix; `held()` feeds `readiness()` and the RETIRED `unready` refusal | (1) the current `central_file`: a SAME row is held at `none` (central copy holds no file at all) and at `part`/`other` whatever moved since the decision; (2) the set of satellite files the decision covered: a file added later to the item (live in the KEPT group) is "held" unread; (3) which attachment keys `why` excused (free text, never checked against `files` or the triage) |
| substring `merged into the central library` | `0276` main, after a copy row's files are held | `0276 check()` admits a `copy` row on a `present` triage row; `do_copy()` then skips `group_copy()` and trusts `library9_key` as the copy | (1) position: matched anywhere in the reason, not as `0276` writes it (start, or after `same document: …; `); (2) that `library9_key` names the item `0276` created (no note or provenance read before `in_collection()`/`carry()` write to it) |
| `RETIRED` set (group id -> date) | typed by hand | triage: `still` (group absent from *this machine's* `groups` table), `unready` over the carried CSV rows, `gone` exemption, key-liveness warning | (1) whether the group is gone server-side, not just from this database (a machine that never synced it passes the same test); (2) items added to the group after the last live run (never in the CSV); (3) for carried rows, whether the central copy still holds the file that made `central_file` `same` (the warning reads only `library9_key` liveness, and after retirement that central file is the only copy) |
| `KEPT` set | typed by hand | `readiness()` label only | nothing beyond the label; a KEPT group absent from the database is still refused by `gone` |

## Findings

- **[severity: fragile]** data-raw/zotero_library_triage.py:184-187 — `held()` counts any hand `present` whose reason
  starts `same document:` as holding its files whatever `central_file` reads now. A `same document:` verdict claims the
  satellite's file is the same document as a file the central copy holds; at `central_file == "none"` the central
  library holds no file, so the claim cannot be true, yet the row is held, `readiness()` prints "ready to retire" (or
  "kept, every row held"), and the RETIRED `unready` refusal (line 243) accepts it, so the group can be listed retired
  and its only copy of the file lost. The same blindness covers drift after the decision: `central_file` is recomputed
  every run for live rows, but `held()` never compares it with what was judged, so in the kept group 2517476 (five
  SAME rows: 2F4NB3UZ, 4HXEUIMQ, F9AFFPEF, V54XUDRH, W29RL3H5), a central file later trashed or an extra file the owner
  attaches to the satellite item stays "held", and the summary line that exists to monitor that group says every row
  is held. The prefix stands in for "every file of this row is held centrally" and reads none of the inputs that
  property depends on. Cheapest cover: refuse (or count as not held) a SAME row at `central_file == "none"`.
  - **Rule:** code-check.md "A proxy is not the property" ; code-check.md "A guard that fails toward pass"

- **[severity: fragile]** data-raw/zotero_library_triage.py:311 — the summary prints `{len(rows)} items in
  {len(libs) - 1} libraries`; `rows` now includes the 4 retired groups' carried CSV rows while `libs` counts only the
  database's groups. Measured on this machine's database (via `--check` in a scratch worktree): "168 items in 1
  libraries; 5 unmatched" — 168 rows across five libraries reported as one. The count and the things counted come
  from different producers.
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** CLAUDE.md:312 and research/zotero_libraries.md:81-82 — "an item added there comes back
  undecided". The code does not do that for an item the central library already holds: a new item in 2517476 that
  matches by PDF bytes, DOI, title or title prefix is written as a script `present` ("matched by …"), not undecided
  (zotero_library_triage.py:289). Only an unmatched item comes back undecided.
  - **Rule:** none

- **[severity: fragile]** CLAUDE.md:157-158 — "an `upload` row per `present` item whose central copy lacks its files".
  27 `present` items lacked the satellite's file bytes before the merges; `data/zotero_library_merges.csv` has 12
  `upload` rows, which are exactly the 12 whose central copy held no file (`central_file` `none`). The other 15 were
  decided the same document and 3 replaced by `0275`. Nothing enforces the "per" (unlike the copy rows, which
  `0276 check()` holds to every `merge` verdict). The quantifier holds for "whose central copy held no file".
  - **Rule:** none

No other defects found. Checked and clean: `0276 check()` refuses a merge verdict with no row, a copy row on any other
verdict, two rows for one item, and `files`/`why` given apart; the triage row is written only when `carry()` reports
every chosen file held; an imported attachment with no md5 (an upload that stopped) is refused; a second distinct PDF is
refused before upload; `0153 upload()`'s new `ctype` falls back exactly as before when `None`; `0275`'s
`mimetypes.guess_type()` gives `application/pdf` for `.pdf` names, as before. The data files agree with the prose
counts (168 rows: 164 present, 4 discard; 51 copy and 12 upload rows; 51 `merged into` reasons matching the 51 copy
rows; 15 `same document:` rows; 0 rows not held), and every key appended to `detection_members.csv` and
`temperature_members.csv` resolves to exactly one live central item in a copy of the local database. The triage
`--check` reads the file as current on this machine.
