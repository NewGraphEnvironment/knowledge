# Code-check round 1: the 2027-01-02 backlog pass (#580)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 headings under "Mechanisms" (table rows skipped), then "Documentation Staleness", "An
  assertion that matches an interpolated value cannot see the claim around it", "Secrets in Committed Files" and "A link to a
  repo-hosted artifact must be *tracked*, not merely present". The other headings were read in the index only.
- `code-check-shell.md`: "Paths", "git pathspec excludes: use the long form", "Quoting" and "`gh` CLI" (its first part). The
  other 77 were read in the index only.
- `code-check-r.md`: "Copy a live SQLite database with its `-wal`". The rest in the index only.
- `code-check-spatial.md`: none; the diff uses no spatial tool. Headings read in the index.
- index, diff and changed files read from file

## Mechanical checks

| check | result |
|---|---|
| `backlog_edits.py` on `git show a7c1f747:planning/backlog.md` | 6 edits, byte-identical to the file in the diff |
| second run on that output | refuses, exit 1, file unchanged |
| the `git grep` of batch 46, run as written | works: 15 lines in 8 scripts |
| that search against every `fresh_default` in `data-raw`, `scripts`, `R` | misses no script that reads a fixed plain name |
| the `0280` command of batch 103, run as written | fails, exit 126 (finding 1) |
| the same with `Rscript` in front | 14 of 14 quotes verified, exit 0, poppler 26.08.0 |
| frozen set | 54 numbers, and 14 + 13 + 24 + 2 + 1 = 54 |
| moves, Order rows, sections | 84/103/#573, 85/104/#574, 86/105/#575 agree in all three; lanes AK, AL and AM are new |
| public sweep, `tree` mode; a search of the plan and the backlog for local paths and machine labels | no hit |

## Sentences added to `planning/backlog.md`

| sentence (short) | source opened | verdict |
|---|---|---|
| **Verified paragraph** | | |
| three open issues the file did not place, no comments | the three issues | held |
| 4,050 words against 3,000; the 40 m³/s limit said to stand | the file; count taken from the plan | held (count not redone) |
| `default` and `default_tuned` cleared it in 0.129.0 | `rear_mad_max` at link v0.128.0, v0.129.0, v0.130.0 | held |
| first archived run called pending; index holds five runs, first 2026-10-30 | the file's status line; `data/archive_index.csv` | held |
| Zotero 10.0.7 first, 10.0.11 installed | the #127 archive; the installed application | held |
| move 44's, 11's and 65's waits | the Moves rows; link#502 and its comments | held |
| minimal and full builds made; reload, flow-sized minimal build and #162 to come; three faults for a later build | link#502, its decisions and comments | held |
| no `discharge.wet_load` in that database | not opened (read only, no database) | not checked |
| no move claimed, no pull request open at the read | a past state | not checked |
| link's and cred's open work | the searches, run again | held |
| eight files flagged, all carried | the members' rows | held (the check itself not rerun) |
| **Moves and Order rows** | the sections and issues | held |
| **Batch 46** | | |
| link renamed the two builds on 2027-01-01, with these runs and names | the comment on #303 | held |
| they are "the two builds the published tables were made on" | the grade records, `data/thresholds.csv`, `data/compare/`, the archive index | **false for the full one** (finding 2) |
| plain names hold link's new builds | link#502's comments | held |
| "the scripts that take `SCHEMA=` default to a plain name" | every `Sys.getenv("SCHEMA"` | **false for five** (finding 3) |
| some scripts write a plain name in their code | the search | held |
| `knw_parent_read()` stops on either name | `R/parent_read.R`: the schema check, then the run check; the comment on #303 | held |
| the owner decided the dated builds are deleted once the new pass and nothing here reads them | link#502, decision of 2026-12-31 | held |
| "The published tables are of those builds until this batch's promotion" | as for "the two builds" above | **false for the full one** (finding 2) |
| three small faults, the largest 52 km, fixes in a later build | link#502, comment of 2027-01-01 21:02 UTC and its later decision | held |
| **Batch 103** | | |
| file says 40 stands in the answer's text and table and two sections; that decision is made | the file | held |
| `default_tuned` cleared 100, 40 and 60 in 0.120.0; `default` holds them at 0.130.0 | thresholds at v0.119.0, v0.120.0, v0.130.0 | held |
| `default` sizes by width; two bundles take its thresholds and size by flow | every bundle's config and method table at v0.130.0 | held |
| `default_minimal_mad` is the one #348 waits for | #348 | held |
| "What that says of the limit" reads as if it stood | the file | held |
| the README row, the instructions line, the words in the two scripts | each line opened; the repo searched for others | held, none missing |
| the 40 stays in both scripts; the NEWS entry is released | both scripts; `NEWS.md` | held |
| one passage of the instructions file gives the builds by old names | `CLAUDE.md:878` | held |
| link's review map quotes the Elk finding | link's review segment and tile contracts at v0.130.0 | held |
| the quotes are checked with the command given | run | **fails as written** (finding 1) |
| poppler 26.04.0 stops on one PDF | not reproducible here (26.08.0) | not checked |
| three issue bodies say the same | #558, #491, #301 | held (in #558 a "Relates to" line follows that paragraph) |
| **Batch 104** | | |
| 285 rows, 249 objects, 36 promotion events, five runs, one search store, first 2026-10-30 | the index, counted | held |
| "What is kept, and where" lists runs and evidence only | the file | held |
| no receipt in the index or under `data/tune/` | the index; both checkouts | held |
| five folders, none archived, two kinds of file match archived copies | every file's md5 against the index: `bcfishobs_fdis_match.csv` and one `visits_species.csv` match | held |
| what the two runs and their two evidence folders are | each `BT_rear_summary.csv`, whose checksums match the folders; `research/minimal_network_tuning.md` | held |
| `minimal_network_check.R` reads the two by default | its lines 27 and 28 | held |
| `derived_window` feeds `chinook_window_tune.R` and is on the 2026-10-24 load | the script's line 51; the folder's run table | held |
| **Batch 105** | | |
| verified dates; versions; later logs name no Zotero version; cred 0.17.0 is installed and latest | the file, the logs, cred's `main` | held (1,224 words counted) |
| stored-file rule read from Zotero's sync code; counts given as of a date | the file | held |
| three of those scripts act on that reading | `R/zot_check_files.R`, `R/literature_verify.R`, `0270`'s `file_state()` | held |
| **Closed lines** (#571 in PR #578, #568 in PR #577) | move rows 82 and 83 | held |

**Touches.** Each new section's line names every file its text says it edits. Batch 46's paragraph adds no edit.

**Issue bodies.** #573, #574 and #575 agree with the file. #491 carries batch 46's new paragraph word for word, so findings 2
and 3 hold there too. #573 does not repeat the command of finding 1.

## Findings

- **[severity: bug]** planning/backlog.md:2624 (and `backlog_edits.py`, batch 103) — the quote check is given as
  `ONLY=research QUOTED=research/large_rivers.md LOG=<scratch> scripts/0280-literature-verify.R`, with no `Rscript`. The
  script is tracked as mode 100644, so the command as written exits 126, "Permission denied". Run with `Rscript` before the
  script's path it passes, 14 of 14. This is the proof the move rests on, so it should run as written: put `Rscript` in, and say
  `LOG=<scratch>.csv`, since the script documents `LOG` as a csv.
  - **Rule:** none
- **[severity: bug]** planning/backlog.md:1326 and 1333 to 1334 (and `backlog_edits.py`, batch 46; #491's body) — the full build
  (`fresh_default_20261103`, run `20261103_163715-269b585a`) is not one the published tables were made on. Every tracked table
  under `data/` that names a link run of November names the minimal one, `20261102_203300-60ab009d`; the full run appears only in
  `data/archive_index.csv`, whose rows show its tables promoted on 2026-11-04 and superseded on 2026-11-13. So "the two builds the
  published tables were made on" and "The published tables are of those builds until this batch's promotion, so that is not before
  it" give a reason to keep the full build that does not hold, and suggest the promotion is what releases it. What needs it
  is other work: the stream-splits article's stage, the scripts the search lists, and the parent table it holds. Say that the published
  tables are of the minimal one, and that the full one is read by those.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** planning/backlog.md:1328 (and `backlog_edits.py`, batch 46; #491's body) — "the scripts that take
  `SCHEMA=` default to a plain name" is not true of five of them. `data-raw/compare_parallel_check.R`,
  `data-raw/compare_structures_check.R`, `data-raw/snap_candidate_check.R` and `data-raw/walk_batch_check.R` default to
  `fresh_default_20261017`, an older build, and `scripts/0326-review-grade.R` to `fresh_default_tuned_review`. The conclusion, that a
  run on the published build names the dated schema, stands. "Most scripts that take `SCHEMA=`" would be true, or
  name the ones meant (`0300`, `0310`, `0320`, `0330`).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
