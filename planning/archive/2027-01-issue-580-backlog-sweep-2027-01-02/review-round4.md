# Code-check round 4, an enumeration over the round 3 fixes (#580)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 headings under "Mechanisms" (table rows and evidence blocks skipped), then "Documentation Staleness",
  "An assertion that matches an interpolated value cannot see the claim around it" and "Secrets in Committed Files". The others in the index only.
- `code-check-shell.md`: "git pathspec excludes: use the long form". The others in the index only.
- `code-check-r.md`: "Copy a live SQLite database with its `-wal`". The others in the index only.
- `code-check-spatial.md`: none; the diff uses no spatial tool. Headings read in the index.
- index, diff and changed files read from file (the later part of the index by heading only; of the changed files, the plan files, and
  the backlog's added text with its neighbours)

No database was opened. "Main checkout" is the ignored `data/` of the repo's main checkout on this machine.

## A. Sentences the round 3 fixes wrote or changed

| # | sentence | source opened | verdict |
|---|---|---|---|
| A1 | batch 46: "Some scripts cannot be pointed at one that way" | every script in `data-raw` and `scripts` that reads a link schema, by how it takes the name | held; no count is claimed now |
| A2 | "Some of them write a plain name in their code", with the search | the search, run: 15 lines in 8 scripts; none of the 8 takes `SCHEMA=`; a wider search for the quoted and bare names finds no ninth that reads a schema | held |
| A3 | "whatever calls `knw_parent_read()` stops on either name" (kept; its neighbour changed) | `R/parent_read.R`: the dated name fails the name check, the plain one the run check, and none given takes the plain one; callers: three scripts in A2, `setup_compare.R`, `0310` with `PARENT=TRUE`, and two package functions | held |
| A4 | `data-raw/minimal_network_check.R` with `STORED=TRUE` takes the names from the ledgers and checks no run | the script: `led_of()` and step 5; no run is compared | held |
| A5 | "so on the November evidence it would read link's new builds, with no error" | the `build_record` lines of the November ledgers: `fresh_default` and `fresh_default_minimal`; link#502: both plain names hold finished builds | held from the code; not run, since no database was opened |
| A6 | is A4's script the only silent reader of a ledger's name? | the other users of the ledger's schema: `0294` holds the run, `0296` and `0299` open no database | held, and the text does not say "only" |
| A7 | "The full one is read by several of the scripts above", the stage among them | plain name and the November run pinned: `cut_points_stage.R`, `pscis_gradient_check.R`, `sample_site_gradient_check.R`; also `setup_compare.R` and A4's script | held; "the scripts above" takes in all three descriptions |
| A8 | "for that one it is not before then" (neighbour) | "that one" is still the minimal build | held |
| A9 | batch 104: the sentence on first receipts "is out of date, since some published sets already have a `receipt.json` beside their manifest" | the file's status line; a listing of the bucket | held, premise and conclusion |
| A10 | "List the bucket for the sets that have one, and say what is still to come" | the listing runs; no grade table's or evidence build's receipt is in the index or under `data/tune/`, so something is still to come | held. The listing also shows other repos' receipts, which are not this file's |
| A11 | "Its sentence that" after the cut (neighbour) | the sentence before speaks of the index; the quoted sentence is found only in the file | held, readable |
| A12 | "each run's comparison is in the folder of the same name under `data/compare/candidate/`" | main checkout: both folders, each with a comparison, change and segment table | held |
| A13 | "but `data-raw/minimal_network_check.R` reads the two evidence folders by default" (neighbour) | its `FULL_DIR` and `MIN_DIR` defaults; "the two evidence folders" still means the two named before the bracket | held |
| A14 | batch 105: "What the check does not reach is read by hand" | an instruction, with no count | held |
| A15 | "Its live part never reads the live file's header bytes" | `data-raw/zotero_copy_check.R`:335 runs `0270`'s `db()` on the live file; `scripts/0270-habitat-collection-build.py`:108 to 110 reads bytes 18 and 19 of it, before and after the copy | **false as written** (finding 1): it reads them and reports nothing |
| A16 | "which say the file is in WAL mode" | the research file; `db()` on a WAL fixture reads `02 02` | held |
| A17 | "nor opens that file with a plain read-only connection" | the five ways (four open a copy, `immutable` opens the live file with `immutable=1`) and the three guards (each opens a copy, or the live file immutable) | held |
| A18 | "What the file says of an attachment ... was read from Zotero's own sync code" (neighbour) | the research file; the check reads no attachment | held, and it still follows from A14 |
| A19 | "Three of those scripts act on that reading" (neighbour) | every `syncState` and `storageHash` use: the rule is written in `R/zot_check_files.R`, `R/literature_verify.R` and `0270`; "those" still points at the list two sentences up, and "that reading" at A18 | held |

## B. Other copies of those facts

| # | copy | verdict |
|---|---|---|
| B1 | #491, batch 46's paragraph | the file's paragraph, word for word |
| B2 | #573, the two schema names | agrees |
| B3 | #574, the receipts box | agrees with A9 and A10 |
| B4 | #574, the five folders and the comparison folders | agrees with A12 and A13 |
| B5 | #575, the third box: header bytes and a plain open "read by hand ... which the check's live part does not do" | the same wording fault as A15, milder (finding 1) |
| B6 | #575, the fourth box, naming the three scripts | agrees with A19 |
| B7 | `task_plan.md` | says "some scripts cannot read them under the new names"; nothing on receipts or the check's reach; agrees |
| B8 | the batch 46 row, the other passages of `planning/backlog.md` naming these schemas, scripts or files | closed batches and the rows; none states a changed fact otherwise |
| B9 | the other open issue bodies, searched for the same facts | none contradicts; #349 and #348 name the minimal build by its run, not by a schema |
| B10 | `backlog_edits.py` | holds the same text (D1), so finding 1 is there too |

## C. Counts, lists and universals in the added text

| # | claim | population taken | verdict |
|---|---|---|---|
| C1 | 54 open issues | open issues now: 54, no pull request among them; the frozen set: 54 | held |
| C2 | three issues not placed; no comments | #573, #574, #575: 0 comments each | held |
| C3 | 4,050 words against 3,000; 2,528; 1,224 | the research-file check, rerun | held |
| C4 | `default` and `default_tuned` cleared cutthroat's 40 in 0.129.0 | `rear_mad_max` in both at v0.128.0 (40) and v0.129.0 (9999) | held |
| C5 | `default_tuned` cleared 100, 40 and 60 in 0.120.0; `default` holds "all three" | the same column at v0.119.0, v0.120.0, v0.130.0 | held |
| C6 | "the two bundles that take `default`'s thresholds and size by flow" | all 13 bundles at v0.130.0 by parent, thresholds and method: `default_mad` and `default_minimal_mad` only | held |
| C7 | five tuning runs; 285 rows, 249 objects, one search store, 36 events; first 2026-10-30 | the index, parsed: 249 `archived`, 22 `promoted`, 14 `superseded`; five run names; one store row | held |
| C8 | Zotero 10.0.7 first, 10.0.11 installed; cred 0.17.0 installed and latest | the archived plan of #127; the installed application (its files dated 2026-12-24, after the last reading); the package and cred's `main` | held |
| C9 | the later logs do not name their version | both later check logs | held |
| C10 | moves 44, 11 and 65 wait, with their reasons | every `waiting` cell of the open rows; #429 and #162 open | held |
| C11 | the flow reload, the minimal build on wet's flow and #162 "all still to come" | link#502 and link#687, #162 | held |
| C12 | three small faults, the largest 52 km | link#502's comment: 2.9, 52 and 33 km; fresh#435, fresh#439, fresh#440 | held |
| C13 | the database has no `discharge.wet_load` | no database opened | not checkable here; link#687 is still open, which agrees |
| C14 | no move claimed, no pull request open | open pull requests: 0 | held for pull requests; a claim at that moment is not checkable here |
| C15 | link's open work: none beyond its province-wide move | the three searches, rerun: nothing on rivers, the archive or Zotero | held |
| C16 | cred: one issue | the search, rerun: one (cred#81) | held |
| C17 | eight files flagged, all carried | the check, rerun: eight; the three here, #329, #426 to #429, all open | held |
| C18 | three rows, each of one issue, each its own lane | the rows; lanes AK, AL and AM used nowhere else | held |
| C19 | "every store build rests on it" | `0150` is the one build path, and reads through the guard | held |
| C20 | "the two November builds this repo reads" | the runs pinned in tracked code, tables and ledgers of that month: these two | held |
| C21 | `0300`, `0310`, `0320` and `0330` default to `fresh_default` | the four `Sys.getenv()` lines | held for all four |
| C22 | one of "the two logs the header names" | the file's header: two logs, both tracked | held |
| C23 | where the file treats 40 m³/s as standing: text and table, two sections, and "What that says of the limit" | the file, read whole | held, none missing |
| C24 | other places that state it: the README row, the instructions line, two scripts, `NEWS.md` | a search of the tracked files for the figure and for "upper flow limit" | held, none missing; `data-raw/README.md` says "set", which stays true |
| C25 | in `large_river_use.R`: header, comment and label; in `large_river_records.R`: the header | every "limit" in both | held |
| C26 | "one passage of the instructions file" on the schema names | every `fresh_default` in `CLAUDE.md`: one passage names the two builds as present | held |
| C27 | "one of the PDFs the file quotes" stops poppler 26.04.0 | 26.08.0 is here | not checkable here |
| C28 | "three issue bodies say the same" | all 54 open bodies, searched for the limit: #558, #491, #301, and #573 itself | held, no fourth |
| C29 | "four places, one of them the pond" | the file; link v0.130.0's two review contracts | held |
| C30 | five ignored folders; none archived; two kinds of file match | #574's list; every file of the five by md5 against the index: `bcfishobs_fdis_match.csv` in two folders, `visits_species.csv` in one | held; "five" is the issue's own list |
| C31 | the two runs were scored on the two evidence folders; four groups | each run's summary: the directory and the md5s, which match; the research file's four groups | held |
| C32 | "no threshold rests on them" | the grade records' runs; the research file says so too | held |
| C33 | `derived_window` cannot be made again once the kept load is gone | its run table: the load of 2026-10-24; the evidence script's need of it | held |
| C34 | "What is kept, and where" lists runs and evidence only | that section | held |
| C35 | "deletes and uploads nothing" | #574 and the plan | held |
| C36 | no single, no track member, no closure | the diff | held |
| C37 | #571 and #568 closed, one member each, PRs #578 and #577 | both issues closed 2027-01-01, both pull requests merged | held |
| C38 | "neither is rerun"; "nothing" and "only" in the closing lines of batches 103 and 105 | instructions | held |

**Against round 3.** The verdicts agree on every claim both read. Round 3 said the check's live part never *prints* the header; the fix says it never
*reads* it, which is where finding 1 comes from.

## D. Mechanical

| # | check | result |
|---|---|---|
| D1 | `backlog_edits.py` on `git show a7c1f747:planning/backlog.md` | 6 edits, exit 0, byte-identical |
| D2 | a second run | refuses, exit 1, file unchanged |
| D3 | batch 46's `git grep` | one line, runs as written, 15 hits |
| D4 | batch 103's quote check, its `LOG` in scratch | one line, 14 of 14 `verified_text`, exit 0, no tracked file changed |
| D5 | every code span in the added text | each closes on its own line |

## E. Private text

`planning/active/`, the round files and `progress.md` included, and the added text were searched for home paths, machine labels, addresses, hosts,
ports, logins, credentials, client or project names and private repositories; the public sweep's `tree` and `commits` modes give no hit.
None, beyond what was accepted.

## Findings

- **[severity: fragile]** planning/backlog.md:2670 to 2671 (and `backlog_edits.py`, batch 105; #575's third box, milder) — "Its live part never
  reads the live file's header bytes" is not true, and it is a sentence round 3's fix wrote. The live part runs each guard on the live
  database (`data-raw/zotero_copy_check.R`:335), and `0270`'s `db()` opens that file and reads bytes 18 and 19 of it before and after its copy
  (`scripts/0270-habitat-collection-build.py`:102 to 110 and 112 to 121). Shown on a WAL fixture: `db()` opened the named file three times and
  the bytes read `02 02`. What it never does is report them: it only compares the two readings, so the log says nothing of the mode, and the
  step by hand is still needed. Say "never reports" for "never reads", and in #575 "which the check's log does not show". The second half, no
  plain read-only open, is right. This is the mechanism again: a "never" taken from the script's own lines, not from the guards it calls.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
