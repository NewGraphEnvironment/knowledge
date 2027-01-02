# Code-check round 2: the 2027-01-02 backlog pass (#580)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 headings under "Mechanisms" (table rows and evidence blocks skipped), then "Documentation
  Staleness", "An assertion that matches an interpolated value cannot see the claim around it" (most of it), "A link to a repo-hosted
  artifact must be *tracked*, not merely present" and "Secrets in Committed Files". The other 21 of its 39 were read in the index only.
- `code-check-shell.md`: "Quoting" and "Paths" (the first part of each) and "git pathspec excludes: use the long form". The other 78
  were read in the index only.
- `code-check-r.md`: "Copy a live SQLite database with its `-wal`". The other 143 in the index only.
- `code-check-spatial.md`: none of its 103; the diff uses no spatial tool. Headings read in the index.
- index, diff and changed files read from file

## Mechanical checks

| check | result |
|---|---|
| `backlog_edits.py` on `git show a7c1f747:planning/backlog.md` | 6 edits, byte-identical to the file in the diff |
| second run on that output | refuses, exit 1, file unchanged |
| `origin/main` | still a7c1f747 |
| batch 46's `git grep`, run as written | 15 lines in 8 scripts; read against every `fresh_default` in `data-raw`, `scripts` and `R`, it misses no script that fixes a plain name for its queries |
| the quote check of batch 103, joined on one line | 14 of 14 `verified_text`, exit 0, poppler 26.08.0 |
| the same, pasted as the file's two lines | the three settings do not reach `Rscript` (finding 2) |
| #491's batch section against the file | the new paragraph and the rest of the section are identical |
| open issues, open pull requests | 54 and 0 |
| public sweep, `tree` mode (clients, projects, hosts, local paths) | no hit |

## Round 1's fixes

| fix | source opened | verdict |
|---|---|---|
| batch 46: the published tables are of the minimal build alone | the archive index's promotion events; the grade records' run | holds |
| batch 46: `0300`, `0310`, `0320`, `0330` take `SCHEMA=`, default `fresh_default` | the four `Sys.getenv("SCHEMA", ...)` lines | holds for all four |
| batch 46: when each dated build can go, and what reads the full one | link#502's decision of 2026-12-31; `data-raw/cut_points_stage.R` (a plain name at lines 47 and 48, `knw_parent_read()` at 117 and 165, held to the full run) | holds |
| batch 103: `Rscript` and `.csv` | run | right, but the command now breaks over two lines (finding 2) |
| batch 103: "the published minimal build and the full one" | `CLAUDE.md:878` | holds |
| `task_plan.md`'s batch 46 decision; #491 and #573 | read against the file | agree |

## Sentences added to `planning/backlog.md`

| sentence (short) | source opened | verdict |
|---|---|---|
| **Verified paragraph** | | |
| three issues unplaced, no comments | the three issues | held |
| 4,050 words against 3,000; 40 m³/s said to stand | the file; a rough count gives about 3,970 | held (the check itself not rerun) |
| cleared in 0.129.0 in `default` and `default_tuned` | `rear_mad_max` at v0.128.0, v0.129.0, v0.130.0 | held |
| first archived run called pending; five runs, first 2026-10-30 | the status line; the index, counted | held |
| Zotero 10.0.7, 10.0.11 | the #127 archive; the installed application | held |
| the waits of moves 44, 11 and 65 | #429 and #162 open; link#502 | held |
| minimal and full builds made 2027-01-01; reload, flow-sized minimal build, #162 to come; three faults left for later | link#502's decisions and comments | held |
| no `discharge.wet_load` there | no database opened | not checked |
| no claim, no pull request at the read | a past state; no pull request open now | not checked for claims |
| link's and cred's open work | the four searches, run again | held (link#743 and link#744 also match now; not dated against the read) |
| eight files flagged, all carried | the Moves rows and members | held (the check itself not rerun) |
| **Moves and Order rows** | sections and issues | held: 84/103/#573, 85/104/#574, 86/105/#575; lanes AK to AM new |
| **Batch 46** | | |
| renamed 2027-01-01, two runs, two new names | the comment on #303 | held |
| plain names hold link's new builds | link#502, comments of 2027-01-01 | held |
| two kinds of script cannot be pointed at a dated build | every script that connects, and how it takes its schema | held: the rest take `SCHEMA=`, a directory or a ledger's name |
| `knw_parent_read()` stops on either name | `R/parent_read.R`: the plain minimal name fails the run check, the dated one the name check | held |
| deletion once checked and unread here; not before this promotion for the minimal one | link#502, 2026-12-31 | held |
| the full one is read by scripts of those two kinds | `cut_points_stage.R`, `pscis_gradient_check.R`, `sample_site_gradient_check.R`, `setup_compare.R` | held |
| three faults, largest 52 km, bull trout, read as blocked, fixed in a later build | link#502, 2027-01-01 21:02 UTC and the later decision | held |
| **Batch 103** | | |
| filed 2026-12-31; two logs in the header | #573; the file | held |
| where the file treats 40 m³/s as standing | its lines 18, 27, 43 to 45, 196 to 200, 265 | held |
| `default_tuned` cleared three in 0.120.0; `default` holds them at 0.130.0 | thresholds at v0.119.0, v0.120.0, v0.130.0 | held |
| `default` sizes by width; two bundles take its thresholds and size by flow | the method table and `extends` of every `default*` bundle at v0.130.0 | held |
| `default_minimal_mad` is the one #348 waits for | #348 | held |
| other places that state it | a search of the repo for the limit in words and in figures | held, none missing (`data-raw/README.md` says "set", which stays true) |
| the 40 stays in both scripts; `NEWS.md`'s entry is released | both scripts; `NEWS.md` | held |
| one passage gives both builds by old names | `CLAUDE.md:878` and 879 | held |
| link's review map quotes the Elk finding | its review segment and tile contracts at v0.130.0 | held |
| the quote check | run | passes on one line; see finding 2 |
| poppler 26.04.0 stops on a PDF | not reproducible here | not checked |
| three issue bodies say the same | #558, #491, #301, and a search of all 54 open bodies | held, no fourth |
| **Batch 104** | | |
| 285 rows: 249 objects, 36 events, five runs, evidence, one store, first 2026-10-30 | the index, counted | held |
| "What is kept, and where" lists runs and evidence only | the file | held |
| no receipt in the index or under `data/tune/` | the index; two checkouts | held |
| "so the sentence that the first ones arrive with the next retune still holds" | the published sets | **false** (finding 1) |
| five folders, none archived, two kinds of file match | each file under 400 MB by md5 against the index: `bcfishobs_fdis_match.csv` and one `visits_species.csv` | held |
| what the two runs are, and the evidence each was scored on | each `BT_rear_summary.csv` | held |
| no threshold rests on them | `research/minimal_network_tuning.md`, "The four-group test" | held |
| `minimal_network_check.R` reads both by default | its lines 27 and 28 | held |
| `derived_window` feeds `chinook_window_tune.R` | its line 51 | held |
| **Batch 105** | | |
| dates, versions, cred 0.17.0 installed and latest | the file; cred's `main` | held |
| what the check does not reach | the file; the check's header | held |
| three of the five act on the stored-file reading | every `syncState` in `R`, `scripts` and `data-raw` | held |
| **Closed lines** | #571 in PR #578, #568 in PR #577, both merged | held |

**Touches.** Each new section's line names every file its text says it edits, and the fix to finding 1 needs no other file. Batch 46's
paragraph adds no edit.

**Issue bodies.** #573, #575 and #491 agree with the file. #574 agrees too, and its second box ("What is still to come (the first
receipts)") carries finding 1's premise.

## Findings

- **[severity: bug]** planning/backlog.md:2643 to 2644 (and `backlog_edits.py`:123 to 124; #574's second box) — "No receipt is in the
  index or under `data/tune/` yet, so the sentence that the first ones arrive with the next retune still holds; give it the date it was
  read." The premise is true and the conclusion is not. `research/run_archive.md` counts a receipt beside each published set as well as
  each grade table ("each grade table and each published set also carries a receipt", and its table of declarations has both), and three
  published sets already carry one: `receipt.json` answers 200 beside the manifest of `knowledge/nuseds/v1` (2026-11-18),
  `knowledge/thresholds/v1` (2026-12-04) and `knowledge/fdis/v3` (2026-12-23). `NEWS.md` (0.21.2) says so of v3. So the
  move, whose job is to read each statement against what it describes, is told to keep a false one and put a fresh date on it. What holds is narrower: no grade
  table's receipt and no evidence build's receipt has been written or archived yet, and those come with the next retune. Say that, name
  the three published sets, and change #574's box to match. Round 1 passed this sentence on its premise; this is not one of round 1's fixes.
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: fragile]** planning/backlog.md:2625 to 2626 (and `backlog_edits.py`:105 to 106) — on a line round 1's fix changed. The
  quote check now breaks inside the code span, after `LOG=<scratch>.csv` and before `Rscript`. Copied from the file, where sessions read
  it, that is two commands: the first sets `ONLY`, `QUOTED` and `LOG` in the shell without exporting them, and the second starts
  `0280` with none of them (tried with an echo in `Rscript`'s place: all empty). That is the full evidence gate, which writes the day's
  logs under `scripts/logs/habitat/`, the outcome `ONLY=research` refuses to run without `LOG` to prevent. Before the fix the same
  break failed loudly (exit 126); now it runs the wrong thing. Keep the command on one line.
  - **Rule:** none
