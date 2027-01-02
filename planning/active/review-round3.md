# Code-check round 3, claims 1 to 63: the 2027-01-02 backlog pass (#580)

An enumeration of the Verified paragraph, the Moves and Order rows, batch 46's paragraph and batch 103.

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 headings under "Mechanisms" (table rows skipped), then "Documentation Staleness", "An assertion
  that matches an interpolated value cannot see the claim around it" and "Secrets in Committed Files". The others were read in the index only.
- `code-check-shell.md`: "git pathspec excludes: use the long form" and most of "Quoting". The others in the index only.
- `code-check-r.md`: none in full; this range uses no R trap. Headings read in the index.
- `code-check-spatial.md`: none; the diff uses no spatial tool. Headings read in the index.
- index, diff and changed files read from file

## Mechanical checks

| check | result |
|---|---|
| `backlog_edits.py` on `git show a7c1f747:planning/backlog.md` | 6 edits, exit 0, byte-identical to `planning/backlog.md` |
| second run on that output | refuses, exit 1, file unchanged |
| batch 46's `git grep`, run as written | 15 lines in 8 scripts |
| every script in `data-raw` and `scripts` that connects, by how it takes its schema | one member outside the two kinds named (finding 1) |
| batch 103's quote check, run as the file's one line | 14 of 14 `verified_text`, exit 0, poppler 26.08.0, 12 s |
| the research-file check, rerun | eight files flagged, the eight named |
| md5, SHA-256 and git blob id of `data-raw/large_river_use.R`, `data-raw/large_river_records.R`, `research/large_rivers.md`, `research/README.md` and `CLAUDE.md` | pinned in no tracked text file |
| every bundle in `inst/vignette-data/`, and every test, for `large_river` | no mention |

## Claims

| # | source opened | verdict |
|---|---|---|
| 1 | open issues listed: 54, none a pull request | held |
| 2 | #573, #574, #575: filed 2026-12-31, 0 comments each; the previous Verified paragraph names all three as filed by that pass | held |
| 3 | the branch's base, a7c1f747; claims 4 to 6 | held |
| 4 | the research-file check (4,050; limit 3,000); the file's lines 18, 27, 44, 265; `rear_mad_max` in both configs at link v0.128.0 (40) and v0.129.0 (9999) | held |
| 5 | `research/run_archive.md`'s status line; `data/archive_index.csv`: five values of `tune_run`, first stored 2026-10-30 | held |
| 6 | the #127 archive's `task_plan.md`:18 (10.0.7); the installed application (10.0.11) | held |
| 7 | a lead-in to claims 8 to 10 | held |
| 8 | the rows of moves 44, 11 and 65; #429 open; #180 waits on the owner's word | held |
| 9 | link#502: both runs finished 2027-01-01 (12:11 and 20:19 UTC), its decisions of that day, link#687 open; #162 open | held |
| 10 | no database opened | not checkable here; link#687, whose reload writes that table, is still open, which agrees |
| 11 | no pull request open now, and the last to close did so before the read; no branch on origin for these moves but this one | held for pull requests; a claim at that moment is not checkable here |
| 12 | the `link` searches rerun; "large rivers" gives 0 | held: nothing on rivers, the run archive or Zotero |
| 13 | `cred` search rerun: one issue, cred#81, on a skipped file named only by citation key | held |
| 14 | the same search | held |
| 15 | the check, rerun: eight `FLAG` lines | held |
| 16 | #329 and #426 to #429, all open, each naming its file | held |
| 17 | claims 15 and 16 leave none uncarried | held |
| 18 | #580 | held |
| 19 | rows 84 to 86 | held |
| 20 | the diff ticks and closes nothing | held |
| 21 | #573, the section, the row's columns; lane AK new | held |
| 22 | #574, the section; lane AL new | held |
| 23 | #575, the section; lane AM new; the rows share only the research index and `CLAUDE.md`, which the file's own rule leaves unordered | held |
| 24 | claim 4 | held |
| 25 | the status line, out of date since the entry of 2026-10-30 | held: two months at the read |
| 26 | `CLAUDE.md` on `crd_zot_snapshot()` and `scripts/0150-store.R`; claim 6 | held |
| 27 | #303's comment of 2027-01-01 01:58 UTC; link#502's first run, started 05:00 UTC. A third November schema was renamed too, and nothing here names it | held |
| 28 | #303's comment; the link run in all 7 grade records and every filled row of `data/thresholds.csv`: the minimal run alone | held |
| 29 | link#502, both run reports | held |
| 30 | `0300`:37, `0310`:79, `0320`:116, `0330`:107 | held for all four |
| 31 | every connecting script, by how it takes its schema | **false**: there is a third kind (finding 1) |
| 32 | the search, run; the 8 scripts it lists | held |
| 33 | `R/parent_read.R`: the dated minimal name fails the name check, the plain one the run check, and no name given takes the plain one | held, and so does the "since" |
| 34 | link#502, decision of 2026-12-31 | held |
| 35 | claim 28; claim 34 | held, and so does the "so" |
| 36 | `data-raw/cut_points_stage.R`:47, 48, 117, 165; `pscis_gradient_check.R`, `sample_site_gradient_check.R`, `setup_compare.R` | the stage held; "scripts of those two kinds" leaves out finding 1's script, which reads the full one too |
| 37 | link#502, comment of 2027-01-01 21:02 UTC (2.9, 52 and 33 km) and the later decision | held |
| 38 | an instruction; the move is link#502, open | held |
| 39 | move row 84 | held |
| 40 | #573's date and text | held |
| 41 | the check; `git log` of the file: about 2,390 words by a plain count before #564, 4,892 by the same count after | held, and so does the "since" |
| 42 | the file's header; both logs of 2026-12-30 are tracked | held |
| 43 | the file, read whole; the other statements about `link` are dated or still true | held |
| 44 | the file's lines 17 to 18, 27, 43 to 45, 265 to 266; link v0.129.0, committed 2026-12-31 04:50 UTC | held |
| 45 | claims 46 to 48 | held |
| 46 | `rear_mad_max` at v0.119.0, v0.120.0 and v0.130.0, both configs | held |
| 47 | every bundle's `extends`, thresholds and method table at v0.130.0: `default` is `cw` in all 188 rows; only `default_mad` and `default_minimal_mad` inherit its thresholds and are `mad` in all 246; #348 | held |
| 48 | the file's lines 196 to 200 | held |
| 49 | claim 50 | held |
| 50 | the README's line 30; `CLAUDE.md`:206; the first script's lines 4, 5, 61 to 65; the second's line 4; the repo searched in words and figures (`data-raw/README.md`:66 says "set", still true) | held, none missing |
| 51 | `limits` in both scripts; the table and logs made on it | held |
| 52 | `NEWS.md`, under 0.24.5 | held |
| 53 | claim 54; move 65 waits | held |
| 54 | `CLAUDE.md`:878 to 879, and every other `fresh_default` in that file: general or dated | held: one passage |
| 55 | link v0.130.0, `review_segment_v1.yaml`:38 to 39 and `review_tiles_v1.yaml`:110 to 111 | held |
| 56 | the command, run | held; the stop on poppler 26.04.0 is not checkable here (26.08.0) |
| 57 | claim 58; a search of the open issues for the figure finds these three and #573 | held, no fourth |
| 58 | the three bodies (#558's paragraph is followed only by its "Relates to" line) | held |
| 59 | move row 84 | held |
| 60 | #573 alone | held |
| 61 | a label | held |
| 62 | #573 | held |
| 63 | claims 42 to 54 against the line; the pin and test searches above | held: every file the text says to edit is there, and nothing pins, tests or is generated from them |

**Issue bodies.** #573 agrees with the file: the same places, the same limits and bundles, the same three bodies, the same two schema
names. #491 carries batch 46's new paragraph word for word, so finding 1 holds there too.

**Private text.** The range was read for home paths, machine labels, database hosts and ports, logins, and client or project names. None.

## Findings

- **[severity: bug]** planning/backlog.md:1330 and 1334 to 1335 (and `backlog_edits.py`:68 and 72 to 73; #491's body): "Two kinds of script
  cannot be pointed at one that way" is not true. There is a third kind, and it is the one that fails quietly.
  `data-raw/minimal_network_check.R` has no `SCHEMA=`, writes no plain name and never calls `knw_parent_read()`. It takes both schema names from
  the evidence ledgers' `build_record` line (its lines 38 to 43), and with `STORED=TRUE` queries the schemas of those names (from line 169). The
  ledgers of the November evidence (`derived_minimal`, `derived_default_20261103`, `derived_parent`) say `fresh_default_minimal` and
  `fresh_default`, which now hold link's new builds. The script compares no run id, so a rerun would read the new builds' stored habitat and print it
  under the November ledgers' run lines. That step was run on this pair: `scripts/logs/habitat/20261103_minimal_network_check.txt`:1182, which
  `research/minimal_network_tuning.md`:225 rests on. Most of the scripts of the two named kinds stop instead. The search the paragraph gives does not find
  this one, and "The full one is read by scripts of those two kinds" leaves it out as well, which matters because what still reads a dated build decides
  when it may be deleted. Round 2 saw that some scripts take "a ledger's name" and passed the sentence on that. Say "Three kinds", add that
  `data-raw/minimal_network_check.R` with `STORED=TRUE` takes the names from the evidence ledgers, which hold the old ones, and checks no run, and change
  "those two kinds" to "those kinds". Both sentences are among those already reworded once (claims 31 and 36). `scripts/0294` and `scripts/0296` read the ledger's name
  too but are not members: the first takes `SCHEMA=` and holds the run, and the second opens no database.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
