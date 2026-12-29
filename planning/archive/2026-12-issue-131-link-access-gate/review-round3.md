# Review round 3: code, by enumeration (#131)

Read at commit 02446b0a. Counts are from the published evidence tables (md5s equal to the summary's), the published build's schema and the committed
tables. Neither `data-raw/` script and no test file was run.

## Checklist read

- `code-check-python.md`: not read; it does not apply (no Python in this diff).
- `code-check.md`: the prose of all 14 sections under `## Mechanisms`, table rows skipped and very long lines cut at 600 to 700 characters. Of the other 25 sections,
  4 in full or nearly (cold and create path, ordered dispatch, interpolated values, documentation staleness); 21 as headings only.
- `code-check-r.md`: 29 of 142 sections, some long lines cut: `on.exit()`, `data-raw/` loading, driver values, `::text`, `nzchar(NA)`, `paste()` at length zero, sorting,
  both `deparse()` sections, `match()` and NA, tests that do not run (its start), row order, CTEs, `sprintf("%g")`, `information_schema`, `bind_rows()`, `system2()`,
  `ifelse()`, `$` partial matching, `identical()` on readers, tests under `R CMD check`, `tolerance`, `function(...)` mocks, CSV whitespace, durable hashes, `data.frame()`
  recycling, `tempfile()`. Also `Rscript` reading as it runs and `clusterApply()`. The other 113: headings only.
- `code-check-shell.md`: 1 of 79 (git plumbing defaults, in part); there is no shell script in the diff.
- `code-check-spatial.md`: 5 of 103, the Freshwater Atlas ones; the other 98 as headings only.

## Findings

None of the three changes a number committed on this branch; each says how that was checked.

- **[severity: fragile]** `R/access_gate.R:87-98` — a species `lifts` was not read for comes back `open`, and every visit with access is kept.
  The function stops when a visit's point is not in `lifts$points`, but nothing holds `species` to the species `lifts` was read for. With no row for a species in `lifted` or
  `barred`, "no barrier below" and "never looked up" are the same, so `n_lifted` is 0, the leave-one-out never runs, and `keep` is just `access > 0`, which a visit's own catch can set.
  Reproduced: `lifts` holding one barrier lifted for WCT only by visit `1_1_1`'s own record, both species' access 1, `species = c("WCT", "BT")`: WCT gives
  `lifted_own_only`, FALSE; BT gives `open`, TRUE for both visits. The build script passes one `species` vector to both calls, so its tables are right; the hole is in the
  exported function. Same shape as round 1's foot-of-barrier finding (two inputs assumed to describe the same thing), in a place that fix did not cover. Fix: have
  `knw_link_lifts()` return the species it read, and stop on any other.
  - **Rule:** code-check.md "Zero-length, empty, and unset are three different things"
- **[severity: fragile]** `data-raw/access_gate_build.R:196-210` — the records are held to the evidence in one direction only.
  The check counts, prints and deletes records the database has and the evidence's match table lacks. A record the match table has and the database no longer holds is
  neither counted nor printed, though losing it makes a lift rest on fewer surveys: `lifted_own_only` where the build's own records say `lifted_independent`. The lifted-or-not comparison
  cannot see that, which is the script's own reason for this check (header, "THE RECORDS ARE HELD ON THEIR OWN"). It is happening now: of the match table's records, 29 WCT, 23 CO, 10 ST
  and 6 CH keys are not in the database, and 25 more WCT and 21 BT records sit at another place, so they are deleted and not replaced.
  **No committed result moves.** For the 21 `lifted_own_only` cutthroat visits, no barrier that rests on their own record alone has a lost record above it. Over the lift rules of
  BT, WCT, GR, ST and CH (which CM, CO, PK and SK share), 12 lifted barriers have a lost record above and few enough others for one survey to undo them, and none lies below any
  visit. Another reload could change that with no sign. This is beside round 1's match-table fix: that pinned the file, not what the database is missing from it. Fix: count the
  match table's records absent from the build's observation table (allowing for link's exclusions and presence filter), print them, and record the count.
  - **Rule:** code-check.md "A guard that fails toward pass"
- **[severity: fragile]** `data-raw/access_gate_tune.R:66` and `data-raw/access_gate_build.R:77` — the clean-tree check is a typed list that leaves out tables the results are made from.
  `STAGE=tables` evaluates `inst/method/checks.csv` with `inst/method/settings.csv` into `wct_checks.csv` (its limits and the way each check points). Neither file is in the list, in `ran_on` or in
  `wct_tune_run.csv`, so an uncommitted edit, to `se_region` say, changes the table under a commit that does not hold it. In the build, `data/fdis_species_codes.csv` decides which codes
  count as char for bull trout's spawner evidence, so BT spawning's rows in `population.csv` and `totals.csv`; it is not in the list and has no md5 in `build_run.csv`, where
  `fdis_repeat_surveys.csv` does. The published-population check would catch most such edits, but not one that touches only visits above a barrier. Reproduced in a clone: with `checks.csv` and
  `fdis_species_codes.csv` edited, both scripts' `git status` lists come back empty. The three files are unmodified here. Fix: add them to the two lists.
  This is the gap left by round 2's rebuild of `ran_on`, which covers what scoring reads and not what the tables stage reads.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## The sets walked

Beyond reading: 7,824 single-visit flips of a catch on made-up streams (barriers at 100.4, 101.1 and 4,000.2 m; one or two rules at thresholds 1 to 3; link's 20 m and 200 m
distances; habitat; a second copy of the catch with no collection id or an unlinked one within 150 m; linked surveys; visits at a barrier's foot; both `independent`
settings): no flip changed the visit's own `keep`, and all of `open`, `blocked`, `lifted_own_only` and `lifted_independent` were reached.

### A. Routes from a visit's own record to its own `keep` (39 rows)

| # | input or branch | can the visit's own record change it? | what stops it reaching `keep` |
|---:|---|---|---|
| 1 | `visits$site_visit` | no | the collection id, never the catch |
| 2 | `visits$date` | no | none is missing in the evidence |
| 3 | `visits$blue_line_key` | no | placement reads no catch |
| 4 | `visits$downstream_route_measure` | no | as 3 |
| 5 | `visits$access_<sp>`, read from the build | yes, 0 to above 0 | it can only move `blocked` to a class judged on the barriers; a lift by its own record alone is `lifted_own_only`, also FALSE |
| 6 | access code 2 against 1 | yes | only `> 0` is read |
| 7 | access NA or -9 | no (the group's presence row) | `blocked` either way |
| 8 | `visits$access_measure`, from the segment's start | in principle, where a record cuts a segment | none of the 1,423 rows moved off a line's start sits on a start that is neither a barrier nor an Atlas break, and none has a barrier in the gap that is not that start |
| 9 | the segment's codes for a moved visit | as 8 | as 8 |
| 10 | `lifts$points` (`coded`) | no | the point's codes; no codes gives `no_evidence` |
| 11 | `lifts$barred` | yes, its record can lift the barrier | then the barrier is in `lifted` and rests on its own record: FALSE both ways |
| 12 | `lifts$lifted`: which barriers lie below | no | geometry and codes |
| 13 | `lifts$lifted`: which are lifted, `lift_measure` | yes | recounted without its records in `.access_own_only()` |
| 14 | `lifts$evidence$evidence_key` | yes | its keys are taken from `spare` |
| 15 | `lifts$evidence$lift_rule`, `observation_threshold` | no | the rule table; two rules are never added together |
| 16 | `lifts$evidence$evidence` = `habitat` | not from the record itself | a hand-kept table: `spare` is infinite. A row in it that was written from the same survey cannot be told apart; the documentation says habitat stands |
| 17 | `lifts$evidence$species_code` | no | rows of the visit's species rule only; a species absent altogether is finding 1 |
| 18 | `lifts$records$fshclctn_id` | names it | own by survey; every one of the 38,940 FDIS records of the lift codes parses to an id |
| 19 | `lifts$records$observation_date` | names it | own by survey whatever the date, or by date near it |
| 20 | `lifts$records$blue_line_key`, measure | names it | the near rule |
| 21 | `lifts$records$source` | names it | only through 18 |
| 22 | a record under another species code a rule counts (DV for BT, salmon together) | yes | own records are found with no species filter |
| 23 | one record under two codes or two rules | yes | distinct keys per rule; its key is taken from each rule |
| 24 | a record with no collection id | yes, if its own catch were there too | same date within 200 m on its line. No such record lies within 2 km of a visit on its date |
| 25 | a record with no date | no | link's rules need a date; if one came, the survey rule takes it under both settings |
| 26 | a visit with no date | yes for 24's near rule | the survey rule still holds; no visit lacks one |
| 27 | a survey under two linked collections | yes | `.access_trips()` gives both one id |
| 28 | a survey under two collections `repeats` does not link | yes | the near rule. 9,150 pairs share a visit's own coordinates and date, and 36 (27 visits) are missed by both rules because the two snapped to different lines. The 3 (bull trout) above a lifted barrier are separate tributaries with fish of their own, over a barrier with hundreds of other records; none is a cutthroat record. No defect |
| 29 | `.access_trips()` chains | no | smallest id of the linked set |
| 30 | barrier, NULL `wscode` and `localcode` | no | second arm, own line only. link's lift needs both codes, so no record can lift one: `barred` |
| 31 | barrier, `wscode` and NULL `localcode` (153, gradient) | no | none is on a code above any visit; the first arm would find it on its own line, as link's walk does, and nothing can lift it |
| 32 | barrier, NULL `wscode` and a `localcode` | no | the build has none; second arm |
| 33 | barrier on the visit's line whose `wscode` does not contain the visit's | no | neither arm would find it; the build has none below any visit |
| 34 | barrier on a parent line | yes, lifted by it | first arm, then recounted; every barrier below has to stand |
| 35 | `USER_DEFINITE` barrier | no | joined to no lift, so `barred` |
| 36 | two barriers within a metre | yes | each barrier counts once and stands if a rule at either position does, as link's access join reads it |
| 37 | link's 20 m distance | yes, a record under 20 m above a barrier does not lift it | the evidence lists only records that counted, so nothing else is recounted |
| 38 | `.access_own_only()`: no own record behind a lift, or no lift below | no | returns none; the visit is `lifted_independent` or `open` on others' records |
| 39 | `why`'s order: access, then no codes or `barred`, then none lifted, then own only | yes, through 5, 11 and 13 | its own record moves it only among classes that are all FALSE |

### B. What the results depend on

**`data-raw/access_gate_build.R` (24 rows)**

| # | input | covered by | could an unseen change alter a committed result? |
|---:|---|---|---|
| 1 | `visits_link`, `visits_species`, `walks` | md5 against the summary; recorded | no |
| 2 | `bcfishobs_fdis_match.csv` | md5 against a literal; recorded | no |
| 3 | `fish.rds` | md5 against the ledger | no |
| 4 | `data/tune/WCT_rear_summary.csv` | tracked; its md5s, run and commit are what 1, 7 and 9 are held to | no |
| 5 | the evidence ledger it names | tracked; its link commit is held to its version (row 9) and recorded | no |
| 6 | the other keys' summaries | tracked; used only to stop | no |
| 7 | the schema's `barriers`, `streams`, `barrier_overrides` | the run's id, and the lifts both ways | no |
| 8 | `bcfishobs.observations` | the match table, one way; Dolly Varden not at all, as the header and `records_unchecked` say | **yes: finding 2** |
| 9 | link at the build's commit | commit from the ledger, version checked; recorded | no |
| 10 | link at `LINK_TAG` | commit recorded, version checked in each worker | no |
| 11 | fresh at `FRESH_TAG` | tag recorded, not its commit | only if the tag moved; the two link functions called run their own SQL |
| 12 | `LIB_DIR` | folder named by both commits, with a finished mark | only by hand edits inside it |
| 13 | the database's `fwa_upstream()`, `fwa_downstream()`, stream network | the lifts and the access agreement | not without a disagreement that stops it |
| 14 | `data/fdis_repeat_surveys.csv` | md5 recorded, taken at the end of the run; not in the clean-tree list | recorded, so visible |
| 15 | `data/fdis_species_codes.csv` | nothing but the published BT spawning population | **yes: finding 3** |
| 16 | code under `R/`, the script, the research page | clean tree and commit, both read at the start | no |
| 17 | installed R packages (dplyr, readr, DBI) | nothing | not found to |
| 18 | `SCHEMA` | the run's id; recorded | no |
| 19 | `EVIDENCE_DIR`, `BUILD_DIR` | rows 1 to 3 | no |
| 20 | `LINK_REPO`, `FRESH_REPO`, `LINK_TAG`, `FRESH_TAG` | rows 9 to 11 | no |
| 21 | `WORKERS`, `LOG`, `PGCONNECT_TIMEOUT` | nothing | no: points are split by line, and duplicates across workers are made distinct before use |
| 22 | the connection (`PG*`, `PGSERVICE`) | rows 7 and 8 | as row 8 |
| 23 | slope breaks, gate names, scratch name | the script, by commit | no |
| 24 | the tuning's defaults (`edge_stream`, `area_range`, `near_m`) | `R/`, by commit | no |

**`data-raw/access_gate_tune.R` (22 rows)**

| # | input | covered by | could an unseen change alter a committed result? |
|---:|---|---|---|
| 1 | `visits_link`, `visits_species`, `walks` | md5; in `ran_on` and the cache's settings | no |
| 2 | `wct_gate.csv` | clean tree, md5 against `build_run.csv`; in `ran_on` by visit and `keep` | no |
| 3 | `build_run.csv` | clean tree; its evidence md5 | no |
| 4 | `totals.csv` | nothing | no: used only to stop |
| 5 | `WCT_rear_summary.csv` | tracked; its rule and md5s are in `ran_on` | no: the rest is control |
| 6 | `WCT_rear_tune.csv` | tracked | no: control only |
| 7 | `WCT_rear_groups.csv` | the reading's visits, in `ran_on` | no |
| 8 | the ledger, and link's thresholds at its commit | read by commit; the cache's grid is compared column by column | no |
| 9 | code under `R/` | all of it in `ran_on`, comments apart | no |
| 10 | the `tune()` call | `ran_on` | no |
| 11 | the rest of the script (readings, tables) | the readings through `ran_on`; the tables by commit | no |
| 12 | `inst/method/checks.csv` | nothing | **yes: finding 3** |
| 13 | `inst/method/settings.csv` | nothing | **yes: finding 3** |
| 14 | each `WCT_rear_smoke.csv` | `ran_on` in it | no |
| 15 | each `WCT_rear_score.rds` | `score_md5` and `ran_on` in `WCT_rear_scored.csv` | no: read back only if both match, and stopped if rescored |
| 16 | each `WCT_rear_scored.csv` | its two md5s | only its `head`, by hand |
| 17 | mgcv | version recorded by the stage that fits the curves | no |
| 18 | the R that scored | not recorded with the cache; the tables stage records its own | not found to: `drop` is held to the published run at 1e-6 |
| 19 | the scoring workers | they are sent the checkout's functions, not the installed package's | no |
| 20 | `nested_published`, `steep` | the script by commit; `steep` through `ran_on` | no |
| 21 | `EVIDENCE_DIR`, `LINK_REPO` | rows 1 and 8 | no |
| 22 | `STAGE`, `READING`, `WORKERS`, `LOG` | the first two are checked | no |

Recomputed now, `ran_on` equals the value in all four smoke files and all four scored files; all four caches have their recorded `score_md5`; and `gate_md5` is the committed gate's.
`.tune_population()` with no gate returns the same frame as `origin/main`'s for WCT, BT, CH and KO rearing (WCT 1,809 visits, 577 caught); with the gate, 2,978 and 1,121, as `totals.csv` has.

### C. The stops and checks (47 rows)

| # | where | compares | can it pass when the thing is wrong? |
|---:|---|---|---|
| 1 | `access_gate.R:63-70` | types, column names, the five elements of `lifts` | columns inside `lifts` are not checked; `knw_link_lifts()` makes them all |
| 2 | `:71` | a visit twice | no |
| 3 | `:75` | NA `access_measure` | no; without the column the visit's own measure is used, as documented |
| 4 | `:81` | each point is in `lifts$points` | not for points; **species are not checked: finding 1** |
| 5 | `:83` | the collection id parses | no |
| 6 | `:129-130` | `repeats` and its columns | a row whose id does not parse is skipped; none in the file used |
| 7 | `:159` | each lifted position has evidence | not run when nothing is lifted, rightly |
| 8 | `:160` | a record rule's threshold is not NA | no |
| 9 | `:166` | one threshold per rule and place | NA dropped, but row 8 has refused those |
| 10 | `:173` | each position meets a rule as recorded | no: a NULL or NA would error |
| 11 | `link_lifts.R:48-52` | types and columns | no |
| 12 | `:53-54` | table names are `schema.table` | a missing table errors in the query |
| 13 | `:59` | a point with two codes | no |
| 14 | `:116` | a record key twice | no |
| 15 | `:117` | every record behind a lift is found | no |
| 16 | `access_gate_build.R:74` | git's status | no |
| 17 | `:78` | clean tree over a list | **yes, for a file not listed: finding 3** |
| 18 | `:86` | evidence md5s | no: a missing file gives `NA`, which does not match |
| 19 | `:89` | one link commit | no: none or several stop |
| 20 | `:91` | `fish.rds` | no |
| 21 | `:94` | the match table | no |
| 22 | `:98` | the schema's run | no |
| 23 | `:119` | a moved visit's segment is one row | no |
| 24 | `:124` | a point with two codes | no |
| 25 | `:143` | the install's status | no |
| 26 | `:153` | the scratch schema is absent | no |
| 27 | `:176` | the inputs process's status | no; the file it writes is then read |
| 28 | `:179` | link's version at the commit | no |
| 29 | `:181` | one rule per species | no |
| 30 | `:196-210` | records the evidence lacks | **yes, for records the database lacks: finding 2** |
| 31 | `:274` | each worker's link version | no |
| 32 | `:310` | lifts both ways | counts are never NA; an empty barrier table passes here and is stopped by row 35, since every shut visit would have no barrier |
| 33 | `:340` | the scratch schema is gone | no |
| 34 | `:404-413` | the published populations | an empty file list would pass; seven keys were compared in the log. Unfitted keys are skipped, as stated |
| 35 | `:470` | access against the barriers left | no: an NA share stops. Visits with no access value or no codes are outside it; all have codes |
| 36 | `access_gate_tune.R:47`, `:108` | the stage and reading names | no |
| 37 | `:61` | git's status | no |
| 38 | `:67` | clean tree over a list | **yes, for a file not listed: finding 3** |
| 39 | `:74` | evidence md5s | no |
| 40 | `:77` | the gate's evidence and md5 | no |
| 41 | `:91` | the thresholds file | no |
| 42 | `:141` | every reading's smoke run | no |
| 43 | `:148` | a smoke pass for this code | a file with no `checks` row would pass, but the writer always writes four; an NA errors |
| 44 | `:170-179` | the cache, its record, not rescored, a curve | no |
| 45 | `:185-192` | `drop` against the published run | a zero-length item would drop out of `same`, but only with no pick, which `recommended` stops |
| 46 | `:198` | two readings' visits against `totals.csv` | not run for the other two readings, which have no row there |
| 47 | `tune_run.R:337`, `:359-363` | the gate covers each visit in range, one TRUE or FALSE each | no |

index, diff and changed files read from file (large CSVs, the logs and the planning files in part).
