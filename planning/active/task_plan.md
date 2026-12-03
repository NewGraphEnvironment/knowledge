# Task: Backlog move 18: FDIS counts by age class and the workbook second source (#270)

**If we do it:** each FDIS visit carries its catch by age class, and the Fish Data Submission workbooks add the catch,
effort and fished span of the sites the export lacks, each classed against bcfishobs. **If we never do:** counts stay
summed over ages, and the workbook years and methods the export lacks join bcfishobs records with no count, effort or
span.

Backlog move 18, batch 27: #245 alone. Its gate: one PR or two (the age classes touch the FDIS load, the workbook
source the FISS scripts); the age tables rebuilt through `PLACE=FALSE 0230`, which reads no database, never a full
rerun, whose placement does not reproduce (#246); whether the age tables join `knowledge/fdis/v3` before its first
upload (#219).

## Decided at the gate

Parked for the coordinator's plan gate: nobody approved this draft in its pane. The decisions below are mechanism,
decided in the plan (mechanism is a promoted class); the two real forks are under `## Open decisions`. The Plan review
(`review-plan.md`) changed several of them; each says so.

- **The age tables are rebuilt only through `PLACE=FALSE 0230`**, never a full `0230`, whose placement does not
  reproduce (#246). This is the repo's rule already (CLAUDE.md, the FDIS section).
- **The age split goes in two new tables, not new columns.** `catch.rds`, `pass_catch.rds`, `fish.rds` and
  `passes.rds` keep their bytes: `PLACE=FALSE` keeps a present file only when its contents are equal, so a new column
  would make it refuse every restored build. New: `pass_catch_age.rds` and `catch_age.rds`, and their CSVs
  `fdis_pass_catch_age.csv` and `fdis_catch_age.csv`. Adding `age_code` to `counts` in `0230` touches none of the four
  (review A5: `catch` and `knw_fdis_passes()` summarise it away, and the repeat signature reads `catch` and `fish`).
- **Each age table is built from `counts` at its own grain, as its sibling is** (review B1, B2). `catch_age` groups
  `counts` by visit, species and age code over every `KEY` of a kept visit, as `catch` does; `pass_catch_age` groups
  only the `counts` rows whose `KEY` is a kept pass, as `knw_fdis_passes()` does. A count on a `KEY` with no
  `visits.csv` row (885 visit × species in the published build's log) is therefore in `catch_age` and not in
  `pass_catch_age`, as it is in `catch` and not in `pass_catch`. The visit table is not the passes summed.
- **The age tables carry the counted number per age code, not `n_caught`.** `counts.csv` is the only source with an
  age per count; `n_caught` takes the larger of counted and measured, which no age split reproduces. The measured fish
  keep their own `age` in `fish.rds`. A row of `counts` is a count by species and age, and often by length range too:
  of 10,292 fish-code pass × species pairs with several rows, 1,685 hold more than one age (review G2), so an age row
  sums length bins and keeps the envelope of their bounds; the function's doc says so.
- **The sum rule, written out** (review G1). Codes in the `zero_catch` and `not_fish` classes are left out, as in
  `catch`. A sentinel count is `NA` with `flag_count_sentinel`; an age group is `NA` only where every row in it is a
  sentinel, else the non-sentinel rows summed. An age group summing to 0 is dropped. The check in `0230`: full-join
  each age table's sums by pass × species (visit × species) to `pass_catch`'s (`catch`'s) `n_counted`; a group with no
  age rows reads 0 where its `n_counted` is 0 (fish measured, a counted 0) and `NA` where `n_counted` is `NA`; stop on
  any difference beyond `all.equal`, and on the totals, `sum(age n_counted, na.rm = TRUE) == sum(n_counted, na.rm = TRUE)`.
- **The age tables carry the code as recorded and nothing read from it** (review A3). `age_code` is the export's
  value after `0230`'s reader (`rd()`: latin-1, `na = c("", "NA")`, whitespace trimmed, so a blank, a written `NA` and a
  lone space are one `NA` code, review A1). The reading is its own tracked table, `data/fdis_age_codes.csv`, joined by
  whoever reads the age tables, so revising a reading never changes the age tables or, once published, their version.
  `knw_fdis_age_catch()` takes the table only to refuse a code it lacks.
- **The reading's rules, by class** (review A2). `data/fdis_age_codes.csv` has one row per distinct code in
  `counts.csv` and in the 2022 fish files, `age_code` unique, one `NA` row: `age_min`, `age_max` (whole years, `NA`
  where not read), `age_status` (`known`, `range`, `set`, `open`, `unreadable` or `unknown`), `life_stage` (`fry`,
  `parr`, `juvenile`, `adult` or blank) and `note`. `N` and `N+` (and spaced forms such as `3 +`) read `N`; a range
  (`2+-3+`, `0+ - 1+`, `2-5`) gives both ends; a set (`1+,2+`, `0+/1+`, `1+, 3+`) gives its envelope with status
  `set`; an open bound (`>2`) one end; `YOY` and `O+` read 0 (`O+` a letter O typed for a zero, said in its note);
  unambiguous words (`PARR`, `ADULT`, `J` for juvenile) give a life stage and no age; an ambiguous letter (`F`, `M`, `P`,
  `A` where it may be adult or age class A) is `unknown`, never guessed; a scale that could not be read (`REGEN`, `NO
  SCAL`, `POOR`) is `unreadable`; a fraction, a typo with no clear value, or an implausible age (`.75`, `14`, `0+-8+`,
  27 to 59 in the fish files, likely lengths in the wrong field) is `unknown` with a note. The table is built from a
  count-weighted list of the codes, so the review of each class sees how many fish it carries.
- **`ONLY=passes 0240` writes the age CSVs too**, since `0230` builds them in the same step and from the same restored
  build. Its guard (review G4): the age files are checked by subset, not by `setequal` (a visit with no fish catch has
  no age rows): `catch_age` visits within `sites.rds`, `pass_catch_age` `KEY`s within `passes.rds`; age files from
  another build refuse, as pass files do. Where the pass files are present and the age files absent (every build made
  before this branch, and every restore), `0240` writes the pass CSVs, removes any stale age CSVs, and says to run
  `PLACE=FALSE 0230` for the age files.
- **A new exported function, `knw_fdis_age_catch()`**, beside `knw_fdis_passes()`, so the rule is tested on fixtures
  and `0230` only calls it. `inst/NOTICE.md` already covers `data/fdis_*.csv` (its FDIS row), so the codes table needs
  no NOTICE edit (review G5).

## Open decisions

1. **One PR or two.** Recommended: two. This PR carries the age split (the FDIS load, no database, checked byte for byte
   by `PLACE=FALSE`); the workbook second source becomes its own issue naming move 18 (Phase 1), because it needs the
   database's bcfishobs snapshot, a fresh bcfishobs load to check the class-3 rate against, and the workbooks, which are
   ignored and held on one machine. If the owner says one PR, Phase 1's issue draft becomes phases here instead and the
   build needs the database's host.
2. **Whether the age tables, and the code reading, join `knowledge/fdis/v3` before its first upload.** Recommended: yes,
   as three tables: the two age tables, carrying the code as recorded, and `fdis_age_codes`, the reading as its own
   lookup. v3 is not yet uploaded, and #219's owed upload already runs `PLACE=FALSE 0230` and `ONLY=passes 0240` for the
   pass tables, so the age CSVs come from the same two commands; added after the upload they would be a new version (a
   change of tables is a new version, CLAUDE.md, the FDIS section). Publishing the reading as a lookup, not inside the
   age tables, keeps a revised reading from moving the age tables (the review's S1: which form is published is a
   data-meaning choice, so it is named here). If yes, Phase 4's v3 items run, and #219's body names the three tables in
   its owed upload step. If no, Phase 4 stops at the CSVs and the tables stay local.

## Phase 1: Before building

- [ ] `bash "$T/skills/_shared/members_check.sh" <origin> 270 270-backlog-move-18-fdis-counts-by-age-class --batch 27`
  (`T` from `soul_published_tree`). On a non-zero exit or any line but `FREE`, build nothing of this batch: write the
  line under `## Open decisions` and stop.
- [ ] Read the owner's answers first: the issue body's last `### Answered at the plan gate` subsection, if any; record
  them under "Decided at the gate" and move them out of `## Open decisions`. Each phase below that depends on one says
  which.
- [ ] If open decision 1 is two: file the workbook second source as its own issue, naming move 18 and #245, carrying
  #245's "The workbook second source" section and what planning found: `0310` already writes
  `data/fdis/derived/workbook_sites.csv` and `workbook_species.csv` (review S3) and `knw_fiss_visits()` turns `0250`'s
  evidence into site × species × method rows with the step-2 effort; `0250` dedupes against the export by date, UTM
  zone, 50 m and a shared fish length, and reads no bcfishobs; `knw_bcfishobs_match()` matches by the FDIS collection
  id, which a workbook record lacks, so the workbook match is a new one by species, date and distance on
  `bcfishobs.observations`; it needs the database's host, a fresh bcfishobs load for the class-3 check, and the ignored
  workbooks under `data/<wsg>/fiss_xls/`. Leave it out of `planning/backlog.md`: the next `/backlog-sweep` places it.
  Edit #245's body: the age half is this PR's, the workbook half continues in the new issue, linked (review O2: done
  first, so the body is right before the PR).
- [ ] Assemble the proof build (review B3, O1). In this worktree make `data/fdis/` a real directory; link into it every
  top-level entry of the main checkout's `data/fdis/` except `build/` and `derived/` (`0230` md5-checks all 26 files
  `MANIFEST.md5` lists, `fiss-database-structure/` and `queries/` among them); make `data/fdis/build/` a copy of the main
  checkout's `catch.rds`, `fish.rds`, `sites.rds` and `reconcile.csv` and of the `passes.rds` and `pass_catch.rds` held in
  the `knowledge-231` worktree's build (the only built pass files; its `catch.rds`, `fish.rds` and `sites.rds` share the
  main checkout's md5s, checked before copying). Record every md5.
- [ ] Baseline: on this branch before any code change, `PLACE=FALSE Rscript scripts/0230-fdis-load.R` must print
  "wrote nothing; kept catch.rds, fish.rds, passes.rds, pass_catch.rds (contents equal)". If it does not, stop and write
  why under `## Open decisions`. Log to `scripts/logs/fdis/`.

## Phase 2: The age split in the FDIS load

- [ ] `data/fdis_age_codes.csv` by the rules above, from a count-weighted list of every distinct code that `0230`'s
  reader returns from `counts.csv` and from the 2022 `Details*` files (`age_code` unique; one `NA` row). A small
  `data-raw/fdis_age_codes.R` writes the count-weighted list beside it to `scripts/logs/fdis/` and refuses a code the
  table lacks, so a re-read finds any new code.
- [ ] Tests first, `tests/testthat/test-fdis_age_catch.R`: two age codes on one pass and species keep two rows and sum to
  `knw_fdis_passes()`'s `n_counted`; two rows of one code (length bins) sum to one row with the envelope of their bounds;
  a sentinel row is `NA` with its flag, and a group is `NA` only where every row is a sentinel; a group summing to 0 is
  dropped; a `zero_catch` or `not_fish` code is left out; a count on a `KEY` that is not a kept pass is in the visit
  table and not the pass table; a visit outside `keep` is in neither; a code missing from the codes table is refused; an
  `NA` code is kept as its own row.
- [ ] `R/fdis_age_catch.R`: `knw_fdis_age_catch(counts, passes, keep, codes, ages)`, returning `pass_age` (`KEY`,
  `site_visit`, `species_code`, `age_code`, `n_counted`, `flag_count_sentinel`, `min_length_mm`, `max_length_mm`) and
  `visit_age` (`site_visit`, `species_code`, `age_code`, the same counts and bounds, length bounds taken as `catch`
  takes them). roxygen with a runnable example; `_pkgdown.yml` reference index beside `knw_fdis_passes`;
  `devtools::document()` writes `man/` and `NAMESPACE`.
- [ ] `scripts/0230-fdis-load.R`: read `AGE` into `counts` as `age_code`; after the repeat drop and the passes, call
  `knw_fdis_age_catch(counts, pp$passes, keep = sites$site_visit, ...)`; in the checks above the `PLACE=FALSE` gate,
  the sum rule's full-join and totals checks against `pass_catch` and `catch`; add `pass_catch_age.rds` and
  `catch_age.rds` to the `PLACE=FALSE` outputs and to the full run's writes and final message; header OUTPUT and RUN.
- [ ] Prove it on the proof build: `PLACE=FALSE Rscript scripts/0230-fdis-load.R` prints "wrote pass_catch_age.rds,
  catch_age.rds; kept catch.rds, fish.rds, passes.rds, pass_catch.rds (contents equal)", the four keep their md5s, and
  nothing is written outside this worktree. A second run prints "wrote nothing". Log to `scripts/logs/fdis/`, with the
  two tables' row counts.

## Phase 3: The age CSVs in 0240

- [ ] `scripts/0240-fdis-evidence.R`: `write_passes()` also writes `fdis_pass_catch_age.csv` and `fdis_catch_age.csv`,
  under the guard decided above; `ONLY=passes` message and header name them.
- [ ] On the proof build: `ONLY=passes` writes the four CSVs with row counts equal to the RDS; with the age RDS files
  moved aside it writes the pass CSVs, removes the age CSVs and names `PLACE=FALSE 0230`; record both in the log.
- [ ] `scripts/README.md`: the `0230` and `0240` entries and their section (`ONLY=passes`, the age files).
- [ ] CLAUDE.md, the FDIS section: the passes paragraph names the age tables, the codes table, and what `ONLY=passes`
  writes.

## Phase 4: v3, if the owner says so (open decision 2)

- [ ] If yes: `scripts/0299-fdis-publish.R`'s `tables_v3` gains `fdis_catch_age`, `fdis_pass_catch_age` and
  `fdis_age_codes` with descriptions; its header (INPUT, the v3 notes) and the `knw_publish` note that names the pass
  tables; `inst/receipt/fdis.yaml` declares them (exact, provisional on the pass tables' terms) and its comment's count;
  `tests/testthat/test-receipt.R`'s table count moves from 13 to 16; `data/fdis_README.md` describes them beside the pass
  tables (it reaches the bucket only with #219's upload); #219's body owed upload step names the three (the two commands
  it already runs write the age CSVs). If no: skip, and say so in the PR body.

## Phase 5: How the age codes sit against the size classes

- [ ] `data-raw/fdis_age_size_check.R`: the measured fish's own `age` (`fish.rds`, read through
  `data/fdis_age_codes.csv`, refusing a code it lacks) against `knw_size_class()` on `data/fdis_size_breaks.csv` per
  species group; from the raw `counts` rows through `0230`'s reader (not the age tables, which sum bins: review G2), the
  rows whose bounds both fall in one size class against their age, after screening rows with a bound at or above 9999,
  min above max, or one bound only, each counted (review G3); the share of fish counted with a read age by species and
  decade, sentinels excluded, on the kept visits. Log to `scripts/logs/fdis/<date>_age_size_check.txt`.
- [ ] `research/fdis_export.md`: a section on counts by age class, with the numbers from that log only (the planning
  numbers in findings.md are on the raw export: review A4); the source table's grain for `counts.csv` corrected to "pass
  × species, by age and often by length range"; the age tables in its list of outputs; header `Verified` line.
- [ ] NEWS.md bullet under a development heading (new export: `Bump: minor` in the PR body).

## Phase 6: Close out

- [ ] `devtools::document()`, `devtools::test()` (with `r$failed > 0 | r$error`), `lintr::lint_package()` per file and
  linter against `origin/main`, `pkgdown::check_pkgdown()`.
- [ ] `/code-check branch`, three rounds at least.
- [ ] `/planning-archive`, with the archive README's Measurement and Evidence sections.
- [ ] `/gh-pr-push`; the PR body closes #245 and #270 (or #270 alone and names #245's remaining half, if the owner
  keeps one issue), `Bump: minor`.

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: the function by its fixtures; `0230` by its own stops (the full-join and totals checks
against `pass_catch` and `catch`) and by `PLACE=FALSE` on the proof build, before the change ("wrote nothing") and
after ("wrote" the two age files, the four existing ones kept by md5); `0240` by its CSV row counts against the RDS and
by its run with the age files absent; the codes table by its script's refusal of an unlisted code and its uniqueness;
the receipt, if v3, by `test-receipt.R` at 16 tables; the research numbers by the committed log they cite.
