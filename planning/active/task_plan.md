# Task: Backlog move 38: workbook catch and effort read again, the class-3 rate on a fresh bcfishobs load (#394)

**If we do it:** the workbook tables count fish caught, effort as fished and area over the passes the catch covers, every
species label the code table holds reads as its code, and the class-3 rate is read against a fresh bcfishobs load as well
as the database's snapshot. **If we never do:** report 17042's estimates stay counted as catch, multi-species sites keep
their effort multiplied, multi-pass sites keep one pass's area under the whole catch, and "not in bcfishobs" cannot be
told from "not yet loaded".

One phase per batch, one pull request (the move's body). Batch 56 is #381, #386, #387 and #391; batch 57 is #384.
The Plan review ran before the park (`planning/active/review-plan.md`); its corrections are folded in below, and each
phase says what it changed.

## Decided at the gate

No plan gate in this pane: a `park review` dispatched by the coordinator, which gates it at the resume (step 4a,
`GATE=coordinator`, 2026-12-06). Decided in the plan, as mechanism (each with its reason):

- **One pass reader, one estimate rule.** `knw_fiss_nfc()` (#381) and `knw_fiss_visits()` (#346's fix, #386's area)
  read a pass the same way: site × `method_number` × `haul_pass`, a missing number a value of its own, each pass once.
  That read becomes one internal helper in `R/fiss_visits.R`, called by both, so the two readers cannot drift apart
  again (#381 is #346's defect in the second reader). Its contract: `haul_pass` required, `method_number` optional, as
  `knw_fiss_visits()` takes them today; `knw_fiss_nfc()`'s `chk` names, `@param`, example and `test-fiss_nfc.R`'s
  `s2_row` gain `haul_pass` (`0220` already passes both: the tracked Step 2 header carries them). The estimate rule
  (decision 1) is likewise one internal function in `R/`, read by `0250` and `knw_fiss_nfc()`.
- **`knw_fiss_nfc()` changes only its effort columns and `total_fish`.** `effort_recorded`, `caught`, `fish_counted`,
  `nfc`, `nfc_source` and `any_caught` keep reading every raw row of every method; an estimate is withheld inside the
  `total_fish` sum only, never by editing `total_number` before `caught` (a 0 there flips `nfc`). The rerun refuses any
  site whose `nfc`, `nfc_source` or `any_caught` differs from the baseline.
- **The workbooks are linked, not copied.** This worktree has no `data/<wsg>/fiss_xls/`; the main checkout on this
  machine holds all five groups' (cotr, lnth, pine, unth, upce; 1.3 GB). Each is symlinked in, read only. `.gitignore`'s
  `data/*/fiss_xls/` does not match a symlink (a trailing slash matches directories only; `git check-ignore` exits 1),
  so `data/*/fiss_xls` goes in `.git/info/exclude` first, and every commit stages by path, never `git add -A`.
- **Inputs copied after an md5 check**, from the main checkout: `data/fdis/build/{sites,fish}.rds` (`0250`; md5s
  39f751b1, 8cf27351 against the published ledger) and `data/fdis/derived/{visits_link,visits_species,walks}.csv`
  (`data-raw/grayling_workbook_use.R:46-63` refuses them unless they match `data/thresholds.csv`'s `evidence_md5`).
  The grayling script also needs schema `fresh_default_minimal` of the published run and the published flow load
  (`:150-162`) in the database `PGSERVICE=fresh_local` names.
- **"The baseline holds" means** (the review's blocker): CSVs byte-identical except `fiss_xls_reconcile.csv`'s
  `clip_polygon_source` row, which records `current_database()` (`0220:325,404`; tracked `local_fwapg` for four
  groups, `fwapg` for pine, and this server's database is `fwapg`); GeoPackages equal by content (`st_read` attributes
  and geometry), since `0220` writes `gpkg_contents.last_change` from the wall clock (`0220:362`, no
  `OGR_CURRENT_DATE`). Then `git checkout` the baseline's outputs. If `0250`'s evidence does not reproduce (placement on
  another fwapg), stop and write it under `## Open decisions`.
- **#387's labels are read in `0250`, never in `data/fdis_species_codes.csv`** (#387's note: that table is a source of
  the methodology bundle). A name matches with case, punctuation and spacing folded; the review checked that no two
  names or codes of the table fold alike and that over every label in the forms only "Trout Perch" changes (60 Step 2
  rows, 114 Step 3 fish). The written-out list is `Peamouth` → `PCC` and `Lamprey` → `L` ("Lamprey (General)");
  code-like labels the table lacks (PMC, WSC, YSU, NFP, ACT, SC, RT, LNS, LSC, MU) are logged as unread, not mapped. None
  of these maps to a grouped species.
- **The class script names its output from `TABLE`** (#384's note, `data-raw/workbook_bcfishobs_class.R:51`): the
  default table writes `data/fiss_bcfishobs_class.csv`; another table writes what decision 5 says and never the default
  file. The log records `current_database()` beside the table (`:91` names only the table).
- **`n_estimated` reaches the class table by a join in the class script** on the unit key from
  `data/fiss_site_species.csv`, not through `knw_bcfishobs_match_workbook()`, so the matcher, its test and man page stay
  as they are.
- **The fresh load, if decision 4 says now**, is upstream's published file, not upstream's steps run by hand: the same
  `sql/process.sql` built it, and it cannot publish anything. `ogr2ogr`: `CREATE SCHEMA bcfishobs_20261201` first, then
  `-nln observations -lco SCHEMA=bcfishobs_20261201 -lco FID=ogc_fid -lco GEOMETRY_NAME=geom -dim XY`; check that
  `observation_key` holds the source's text values and make it the primary key. The matcher reads `observation_key`,
  `fish_observation_point_id`, `species_code`, `observation_date`, `source`, `utm_zone`, `utm_easting`,
  `utm_northing` and `acat_report_url` (`R/bcfishobs_match_workbook.R:57-59`), not the geometry; their types come
  through. If its keys equal `bcfishobs.observations`'s, the class run is still made and logged, and the research text
  says the snapshot was current to upstream's 2026-12-01 build; it cannot speak to records missing from the Province's
  own layer.
- **`data/fiss_evidence.csv` must not move**, and now for a measured reason (the review): #387's and #391's species have
  no size-class group; the GR rows of report 17042 (sites 72, 77, 79) are not at its 34 estimated sites; the
  whole-number rows there are CAS, CC, CCG, CSU, LNC, LSU, MW, NSC, RSC and SU, none grouped; the set of sites judged
  FDIS surveys stays 2,939. The rerun refuses a changed evidence file. `scripts/0310`'s `workbook_sites.csv` (#386's
  area) is rebuilt by move 8's evidence build, not here.
- **#346's check script stays its record.** `data-raw/fiss_visits_effort_check.R` pins `old_commit` 366c9b8 and the
  1,962 → 327 read; the new reads get a script of their own, `data-raw/fiss_effort_area_check.R`, based on 770dfe41.
- **No package install.** Every script here loads the source tree; the stale installs the check listed (link, fresh,
  wet) are not read by `0220`, `0225`, `0250`, the class script or the grayling script.
- **Site 51767:8** ("Observed 7 rainbow trout ... Not captured or measured", counted as 7 caught) is not an estimate by
  decision 1's rule; it goes to an issue of its own, filed in Phase 1 naming move 38, and is placed nowhere in the
  backlog file.

## Open decisions

Each shapes a tracked table; decisions 1 to 3 were left "to be set at this move's plan gate" by the backlog sweep, and the
review added the parts marked. Recommended option first.

1. **#391: how a workbook estimate is kept.** Report 17042's comment reads "Total numbers of fish were estimated from
   subsample at sites with high abundance"; 120 Step 2 totals are fractional, at 34 of its 86 sites, and 24
   whole-number rows (308 fish) sit at those sites: 144 rows, 24,109.42 fish. (a) A total is an estimate when it is
   fractional or its site in that report has a fractional total; it is withheld from `n_caught`, the row staying with
   `n_caught` blank (the report has no Step 3 fish, so withheld-as-0 would drop 144 rows from the site-species and class
   tables and move #384's denominators), and the value kept in a new `n_estimated` column of
   `data/fiss_site_species.csv` and `data/fiss_bcfishobs_class.csv`; the site tables' `total_fish` withholds it the same
   way; (b) the same, with no `n_estimated` column; (c) rounded and counted.
2. **#381: the site tables' effort columns** (numbers corrected by the review). On the tracked forms, de-duplicated
   across groups: boat electrofishing carries seconds at 1,770 sites, electrofishing at 4,586 of its 4,759, no site
   carries both, and 9 sites carry seconds only on minnow traps, visual observation or no method. (a) Per method:
   `total_ef_secs` and `total_ef_len_m` read electrofishing, new `total_boat_ef_secs` and `total_boat_ef_len_m` read boat
   electrofishing, each pass once, other methods' seconds dropped; (b) electrofishing only, boat sites blank. Two parts
   the review found no decision named: **a site with no seconds or length reads blank, not 0** (recommended, the
   function's own rule that a blank is never read as zero; 3,308 site rows read `total_ef_secs` 0 today and 6,837
   `total_ef_len_m` 0, and `test-fiss_nfc.R:35` expects 0), or keeps 0; and **the length column** reads as decision 3
   does for each pass, with `ef_length_m` falling back to `length_m` as `knw_fiss_visits()` reads it (recommended;
   11,192 rows carry `ef_length_m`, 13,458 `length_m`), or `ef_length_m` alone as today.
3. **#386: length and area over passes.** (a) `fished_length_m` takes the longest pass, as FDIS visits do
   (`scripts/0230-fdis-load.R:191-192`), since it places the fished span on the stream; (b) the sum over passes. 25 of
   the 448 multi-pass electrofishing sites record more than one length. Part the review added: **one ambiguity rule** —
   a pass whose rows disagree on seconds, length or area is ambiguous for all three, so its site reads none of them
   (recommended: 200 sites withhold seconds today for a pass with two seconds, mostly passes with no number, such as
   29177:48 at 942 s over 180 m and 595 s over 289 m; 20 of them keep one area and score on it, 9 in the evidence, which
   is #386's own defect), or area withheld only where a pass records two areas (7 sites); and **a multi-pass site where
   some passes lack an area** (6 sites) sums what is there, as `0230` does (recommended), or reads none.
4. **#384: now, or after fresh's loader is fixed.** fresh's loader cannot load bcfishobs from a current checkout until
   its open fix lands. (a) Now, from upstream's published processed file (rebuilt 2026-12-01, 375,959 records, the count
   this machine's `bcfishobs.observations` holds) into `bcfishobs_20261201.observations` in this machine's local
   database, the one the class script reads; (b) wait, and batch 57 leaves this pull request.
5. **#384: whether the second reading is a table of its own.** (a) A tracked `data/fiss_bcfishobs_class_<yyyymmdd>.csv`
   named from `TABLE`, beside the current one, with its `inst/NOTICE.md` row; (b) a second class column in the one table;
   (c) the log and the research table only, the script writing nothing tracked for a table other than the default.

## Phase 1: Batch 56, workbook catch and effort read again (#381, #386, #387, #391)

The review moved this phase's checks from a read diff to scripted ones, put a commit between `0220` and `0225`, and
added the grayling inputs, the exclude line and the expected-moves list.

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 394 394-backlog-move-38-workbook-catch-and-effor --batch 56`
  (T from `soul_published_tree`); on a non-zero exit or any line but `FREE`, build nothing of this batch: write the
  line under `## Open decisions` and stop
- [ ] Read the owner's answers first: the issue body's last `### Answered at the plan gate`; record each under "Decided
  at the gate" and take it out of `## Open decisions` (the last one out takes the heading)
- [ ] Set up the run: `data/*/fiss_xls` into `.git/info/exclude`; symlink the five groups' `fiss_xls` from the main
  checkout; copy `data/fdis/build/{sites,fish}.rds` and `data/fdis/derived/{visits_link,visits_species,walks}.csv` after
  their md5 checks; `PGSERVICE=fresh_local PGCONNECT_TIMEOUT=10`; confirm `fresh_default_minimal` is the published run
- [ ] Baseline: rerun `0220` (each group, `WSG_TARGET` in upper case) and `0250` on the unchanged branch; hold it to
  "the baseline holds" above with a script (`data-raw/fiss_effort_area_check.R`'s first part), then `git checkout` the
  outputs
- [ ] Pass helper in `R/fiss_visits.R`; `knw_fiss_visits()` reads its seconds through it with no change in output
  (`test-fiss_visits.R` green before and after)
- [ ] #381: `knw_fiss_nfc()` reads effort through the helper per decision 2; `haul_pass` in its `chk` names, `@param`,
  example and `test-fiss_nfc.R`'s `s2_row`; `man/knw_fiss_nfc.Rd`; tests: a six-species pass of 327 s reads 327, not
  1,962; boat seconds and blank-not-0 per decision 2; `nfc`, `nfc_source`, `any_caught` unchanged on the fixtures
- [ ] #386: area summed over distinct passes, `fished_length_m` per decision 3, the ambiguity rule per decision 3;
  roxygen and `man/knw_fiss_visits.Rd`; `test-fiss_visits.R:88-89` (today's "the area still reads") rewritten to the
  decided rule, and a multi-pass area test
- [ ] #387: `0250`'s `to_code()` folds case, punctuation and spacing, plus the written-out list; a reconcile row
  `labels_fold_unread` (labels a fold reads that the script leaves unread; 0, and "Trout Perch" on main) and the log
  listing every label still unread
- [ ] #391: the estimate rule (one function in `R/`) in `0250` and in `knw_fiss_nfc()`'s `total_fish`, per decision 1;
  a reconcile row counting estimates withheld, held to 144 rows and 24,109.42 fish computed straight from the forms;
  `0250`'s other reconcile checks still hold
- [ ] File site 51767:8's issue (an observation counted as caught), naming move 38
- [ ] `data-raw/fiss_effort_area_check.R` (base 770dfe41): site 17042:72's site-table seconds read 327; the sites whose
  area, length and seconds move under the new reads, and the rows entering or leaving the tuning's `area_range` (10 to
  10,000 m², `R/tune_run.R:110`); stops unless the helper's totals equal a distinct-pass sum taken straight from the forms;
  log under `scripts/logs/fdis/`
- [ ] Rerun in order, committing where `0225` needs it: `0220` (five groups) → commit → `0225` → commit → `0250` →
  `data-raw/workbook_bcfishobs_class.R` → `data-raw/grayling_workbook_use.R`. The check script compares each tracked
  table with `git show <base>:<file>` and stops on any column outside its expected moves:
  - group site tables (`_all.csv`, `.csv`, `.gpkg`): effort columns, new boat columns, `total_fish` (upce), 0 → blank;
    the `.gpkg`'s `last_change`; the reconcile's `clip_polygon_source`
  - `data/nfc.gpkg`: the same columns, `knowledge_commit`, `last_change`; `data/nfc_coverage.gpkg`: `knowledge_commit`,
    `last_change`
  - `data/fiss_site_species.csv`: TP, PCC and L codes, `n_caught` at report 17042, `n_estimated`, and the inherited
    method of other unread labels (`0250:176-178`)
  - `data/fiss_fdis_overlap.csv`: report 52187 (`fish_matched` 1,481 → 1,486)
  - `data/fiss_evidence_reconcile.csv`: the buckets row (`species_unmapped` falls by 114), the unmapped note, the new rows
  - `data/fiss_bcfishobs_class.csv`: units, `n_caught`, `n_estimated`, `ef_area_m2`, `ef_fished_length_m`
  - `data/gr_use_workbook.csv`
  - unchanged, byte for byte: `data/fiss_evidence.csv`, `data/fiss_stage_vs_class.csv`, the Step 2 and Step 3 forms
- [ ] `research/fdis_export.md` ("The submission workbooks": the class table and its estimate note) and
  `research/grayling_habitat.md` (its workbook section), each with its verified date
- [ ] `/code-check` on the phase's commits

## Phase 2: Batch 57, the class-3 rate on a fresh bcfishobs load (#384)

The review fixed the load command, the matcher's columns and the database in the log. Under decision 4(b) this phase
leaves the pull request: tick nothing, and leave #384 out of the PR's closing lines.

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 394 394-backlog-move-38-workbook-catch-and-effor --batch 57`
  (T from `soul_published_tree`); on a non-zero exit or any line but `FREE`, build nothing of this batch: write the
  line under `## Open decisions` and stop
- [ ] Class script names its output from `TABLE` (decision 5) and logs `current_database()`
- [ ] Load per decision 4 into `bcfishobs_20261201`, `bcfishobs` untouched; record its count, newest real
  `observation_date` (upstream's file carries a 9999 sentinel date), and the keys it adds and drops against
  `bcfishobs.observations`
- [ ] `TABLE=bcfishobs_20261201.observations Rscript data-raw/workbook_bcfishobs_class.R`; a tracked log of the run
- [ ] Read the 957 units `0250` judges FDIS surveys that match no bcfishobs record (#384's last box): species recorded
  differently, or records not loaded; counts in the log
- [ ] `research/fdis_export.md`: the fresh load's classes beside the snapshot's; `data-raw/README.md` row;
  `inst/NOTICE.md` row for any new tracked file
- [ ] `/code-check` on the phase's commits

## Phase 3: Close

- [ ] `NEWS.md` bullet under the development heading (no version change; `Bump:` line in the PR body)
- [ ] `/code-check branch`, three-round floor
- [ ] `/planning-archive`, then `/gh-pr-push`: `Closes #381`, `Closes #386`, `Closes #387`, `Closes #391`,
  `Closes #384` (unless decision 4 is (b)), `Closes #394`

## Validation

- [ ] Tests pass (`devtools::test()`, error grep)
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: the baseline rerun reproduces every tracked table before the fixes, by the stated rule; each
reader fix carries a test that fails on main (restore the bug, watch it go red); #387 and #391, script changes with no
test, each carry a reconcile row that fails on main; the check script stops unless its named sites read the values
above and the helper's totals equal a sum taken straight from the forms; the rerun's diff is held by script to each
table's expected moves, with `data/fiss_evidence.csv` byte-identical; the class run's log carries both snapshots'
counts, dates and database.
