# Code-check review, round 5 (#345): enumeration of restatements against their sources; round 4's fixes (38b74296)

## Checklist read

- code-check-python.md: in full (no Python in the diff; nothing applies).
- code-check-r.md: read by heading. Read in full: "`match()` treats NA as a matchable VALUE, so two unknowns join to each other", "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are", "Inside a dplyr verb, a column named like a local variable wins", "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires", "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests" (5). About 147 from their index lines only.
- code-check-shell.md: index only (no shell in the diff); no headings read in full.
- code-check-spatial.md: index only (the UTM distance is plain arithmetic; no sf/terra/GDAL); no headings read in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (evidence tables skipped); "Rules that stand alone" from the index only.

index, diff and changed files read from file

## How the candidate set was built

(A) every added line of the diff in NEWS.md, research/fdis_export.md, research/grayling_habitat.md, data-raw/README.md,
scripts/README.md, CLAUDE.md, inst/NOTICE.md, the roxygen blocks (R/bcfishobs_match.R, R/bcfishobs_match_workbook.R,
R/fiss_method.R, R/fiss_visits.R) and the script headers (data-raw/fiss_visits_effort_check.R,
data-raw/workbook_bcfishobs_class.R, data-raw/grayling_workbook_use.R, scripts/0250-fiss-evidence.R); the bodies of
#381, #384, #386, #387 and #345's "### Decided at the resume" (read with `gh issue view`, 2026-12-06).
(B) every `stop()` / `stopifnot()` the branch added in the two data-raw scripts and 0250.

Recounts ran in a detached worktree of HEAD, reading the tracked `data/fiss_bcfishobs_class.csv`,
`data/fiss_site_species.csv` and `data/<wsg>/fiss_step2_fishcoll_<wsg>.csv` with readr (`cols(.default = "c")`); no
database.

## (A) Verdicts

| where | claim | verdict, against |
|---|---|---|
| NEWS #346 | old read: `EF` rows only, every row's seconds summed | holds (old `step2$sampling_method %in% "EF"` and `tapply(sum)`, diff of R/fiss_visits.R) |
| NEWS #346 | reads every row `knw_fiss_method()` reads as electrofishing; each pass once, summed; a two-seconds pass withholds the site | holds (R/fiss_visits.R `pass_n`, `site_sec`) |
| NEWS #346 | boat electrofishing presence-only | holds (`scores <- ef & ...`, line 109) |
| NEWS #346 | 1,249 first read, 2,277 fewer | holds (effort log, section 2) |
| NEWS #346 | 190 rows over 182 sites newly score, all electrofishing | holds (effort log; and by construction, line 109) |
| NEWS #346 | `gr_use_workbook.csv` rerun; #381 for `knw_fiss_nfc()` | holds |
| NEWS #333 | 0250 writes every site x species x method, all species | holds (0250 drops no-fish labels and zero catches, which it states in its comment) |
| NEWS #333 | match: own report, same species, same day, 100 m | holds (`.knw_workbook_class()`; zone also matched) |
| NEWS #333 | 26,263 = 12,422 + 10,204 + 2,953 + 684 | holds (class log; CSV recount 26,263 units) |
| NEWS #333 | "12,422 are in the export" | **does not hold** wholly (finding 1) |
| NEWS #333 | bcfishobs_only "mostly boat electrofishing and other methods" | holds (5,952 of 10,204 list boat electrofishing) |
| NEWS #333 | "an effort for the 524 fished by backpack electrofishing" | **does not hold** (finding 3: 525 fished, 524 with an effort) |
| NEWS #333 | 11.5 %; 9.5 to 15 % across tolerances | holds (2,953 / 25,579; 2,423 / 25,579 = 9.47 %; 3,755 / 25,579 = 14.7 %) |
| NEWS #333 | `table` on both functions, #384 uses the workbook one | holds |
| research/fdis_export.md header | dates, issues, producers | holds |
| research/fdis_export.md | each workbook pass's seconds once; published evidence predates | holds |
| research/fdis_export.md | 375,959 records, newest 2026-10-10 | holds (class log line 3) |
| research/fdis_export.md | table units and fish 154,088 / 160,682 / 25,783 / 3,702 | holds (class log; 154,088.07, 25,783.35 rounded) |
| research/fdis_export.md | "23,801 of them one report's fractional estimates, 17042" | holds (120 units with non-integer counts, all report 17042, sum 23,801.42) |
| research/fdis_export.md | unmatchable "a label read as no bcfishobs code, #387" | holds (all 477 rows of the 474 units have `species_code` blank) |
| research/fdis_export.md | 9.5 to 15 % within 50 to 250 m and ±1 day; none postdates 2021 | holds (sensitivity table; year table ends 2021) |
| research/grayling_habitat.md | 24 of 25 backpack sites carry an effort; 17 the area | holds (grayling log "25 sites ... 24 score"; funnel row 1 `sites_ef_effort` 17; `ef_effort` = scores and area 10 to 10,000 m², grayling_workbook_use.R:172) |
| research/grayling_habitat.md | 10 stream sites, 5 with the area | holds (funnel last row; each class block of `gr_use_workbook.csv` sums to 5) |
| research/grayling_habitat.md | boat effort not read, decided at #345's plan gate | holds (#345 body, gate answer 1) |
| data-raw/README.md (effort) | the four stops; tracked inputs, no database | holds (fiss_visits_effort_check.R:542, 564, 568-571, 588) |
| data-raw/README.md (classes) | four classes; logs; needs sites.rds and bcfishobs; stops on every unit and fish and the band | holds (it lists two of the five stops, without saying it lists all) |
| scripts/README.md, CLAUDE.md, 0250 header | `fiss_site_species.csv` content and the class table's grain | holds |
| inst/NOTICE.md | the class table's bcfishobs fields; workbook fields under EcoCat | holds |
| roxygen `knw_fiss_method()` | four codes spelled out, lower-case labels folded, other codes upper case | holds (R/fiss_method.R) |
| roxygen `knw_fiss_visits()` | pass key, boat exclusion, first-pass area, a two-group report changes neither reading | holds (the 16 two-group reports' rows are identical across groups; 19642 holds one exact duplicate row within each form, which neither reading counts twice) |
| roxygen `knw_bcfishobs_match()` `table` | holds |
| roxygen `knw_bcfishobs_match_workbook()` `in_export` | "which already carries the catch" | **does not hold** (finding 1) |
| roxygen `knw_bcfishobs_match_workbook()` `bcfishobs_only` | "where it was fished by backpack electrofishing, its effort" | **does not hold** for one unit (finding 3) |
| roxygen `knw_bcfishobs_match_workbook()` `unmatchable` | "a label the codes table does not read and bcfishobs does not use as a code" | holds |
| workbook_bcfishobs_class.R header, line 5 | in_export "already carries the catch" | **does not hold** (finding 1) |
| workbook_bcfishobs_class.R header, lines 6-7 | bcfishobs_only adds effort "where fished by backpack electrofishing" | **does not hold** for one unit (finding 3) |
| workbook_bcfishobs_class.R header, line 9 | unmatchable "a species bcfishobs does not code" | **does not hold** (finding 2) |
| workbook_bcfishobs_class.R header | tolerance and sensitivity grid; what it logs; the written table | holds |
| fiss_visits_effort_check.R header | the two reads; boat counted by group | holds (log: PINE 1,013, UPCE 758 = 1,771) |
| grayling_workbook_use.R header | effort from every electrofishing row, each pass once; area only for electrofishing sites with an effort | holds |
| #381 | `R/fiss_nfc.R:67-68`; 17042:72 reads 1,962, six rows | holds (round 4) |
| #384 | 375,959; 2,953 of 25,579; "375,962 ... may be two copies"; `table` on both | holds (research/fdis_export.md:228 records 375,962) |
| #386 | 448 of 4,759, 54, 27; `.tune_base()`; 0230 sums area | holds (recount: 4,759 electrofishing sites) |
| #386 | area "from whichever `method_number` sorts first" | **does not hold** (finding 4) |
| #386 | "no tuning reads `workbook_sites.csv`" | holds (0310:450 writes it; no tuning reader) |
| #387 | 52 rows; TP 138 in_export; `to_code()` exact | holds (52 Trout Perch / Peamouth rows; log TP 138) |
| #345 decided | 15 %, 11.5 %, 9.5 % of matchable units; 26,493 placeable dated rows | holds (26,493 recounted) |
| #345 decided | rows in class 3: 4,338 / 3,505 / 2,934 | **does not reproduce** (finding 5) |

## (B) Stops

| stop | header says | can catch | verdict |
|---|---|---|---|
| effort_check:517 `identical(fw_old[key], fw_new[key])` | (not listed) | a change in row identity between reads | holds |
| effort_check:542 newly scoring not electrofishing | listed | nothing today: `scores` requires method `electrofishing` (fiss_visits.R:109) | holds (header claims no more) |
| effort_check:553 site lists identical | (not listed) | row-order drift | holds |
| effort_check:564 seconds risen | "no site's seconds rise but those read for the first time" | exactly that (old and new both present, new > old) | holds |
| effort_check:568-571 the two example sites | listed | wrong values; an absent site errors in `&&` (also a stop) | holds |
| effort_check:588 direct sum | site count and total equal a site x method_number x pass sum without the package | a disagreement in label reading (except all-capitals, accepted), pass key, clash rule | holds |
| class:740 core read again identical | (not listed) | a difference between the exported path and the core | holds |
| class:744 duplicate unit x record | "no unit and record pair appears twice" | doubled pairs (unit rows with no record carry one NA key each) | holds (round 4's fix) |
| class:753 unit count and fish total | units = distinct site x species of the input, "no unit lost"; fish equal | a lost or added unit; a fish total moved | holds |
| class:755, 761 export checks | hold by construction | only the table as written | holds |
| class:764 band | at least `agree_min` of in_fdis units in_export | a fall in agreement | holds |
| class:836 rows after the effort join | (not listed) | a duplicated effort row | holds |
| 0250:1228 duplicate key | a site x species x method twice | a duplicate from the joins (`sites` doubled, NA keys matched) | holds |

## Findings

- **[severity: fragile]** R/bcfishobs_match_workbook.R:11-12 (and man/knw_bcfishobs_match_workbook.Rd:55-56), data-raw/workbook_bcfishobs_class.R:5 and NEWS.md:4 ("12,422 are in the export"). The `in_export` class says the export "already carries the catch". The class tests only that a matched record's collection is in the export. A unit gathers every method's rows, though, and the export is electrofishing only. In `data/fiss_bcfishobs_class.csv`, 562 of the 12,422 `in_export` units list a method besides electrofishing (SN 162, TN 209, minnow trapping 74, boat electrofishing 24, ... in the log's method table). The script's own log line shows the export does not carry that catch: "At in_export units, rows of another method than electrofishing (catch the electrofishing export lacks): 610 rows, 13,607 fish". Its header (line 14) says the same, "the non-electrofishing catch at in_export units (which the export lacks)", so the header contradicts itself. This is round 3 and round 4's mechanism: a class described by what it means rather than what it tests. Write "which carries that survey's electrofishing catch", or name the 562.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** data-raw/workbook_bcfishobs_class.R:9: `unmatchable ... or a species bcfishobs does not code`. The reason tests the unit's key (its code, or the label where the codes table reads none) against the codes the bcfishobs table uses: `!un$species_code %in% codes`. It does not test the species. 52 rows (Trout Perch 50 units, Peamouth 2) are species that bcfishobs codes. The class log shows `TP` with 138 units `in_export` and `PCC` with 5, and #387 exists for exactly this. The roxygen states it correctly ("a label the codes table does not read and bcfishobs does not use as a code"), and so does research/fdis_export.md ("a label read as no bcfishobs code"). Only the header's copy drifted.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** NEWS.md:4 ("and an effort for the 524 fished by backpack electrofishing"), R/bcfishobs_match_workbook.R:14-15 ("where it was fished by backpack electrofishing, its effort") and data-raw/workbook_bcfishobs_class.R:6-7. 525 `bcfishobs_only` units list `electrofishing` among their methods (the log's method table, and the CSV recount). 524 of them carry an `ef_seconds` or `ef_area_m2`. The 525th, 19729:77 LSU ("TN; electrofishing"), carries neither. So NEWS calls the 524 with an effort the units fished by backpack electrofishing, and the roxygen and header promise an effort wherever a unit was fished that way. Round 4's fix took the 524 from the effort count and the description from the method. Write "an effort for 524 of the 525 fished by backpack electrofishing", or "where an effort was read".
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** #386 body, Problem ("from whichever `method_number` sorts first"; the phrase came from round 1's review). The area is taken from `first <- s2[order(s2$site_key, s2$pass), ]` (R/fiss_visits.R), which does not sort on `method_number`. It is the first row in the forms' order among the site's lowest `haul_pass`. Recount on the tracked forms: at 4 of the 54 sites with more than one `method_number`, that row carries a number other than the lowest. #386's fix has to choose a pass, and the body describes the current choice wrongly. Write "from the first row, in the forms' order, of the lowest pass number, whatever its `method_number`".
  - **Rule:** none

- **[severity: fragile]** #345 body, "### Decided at the resume" (also planning/active/task_plan.md:80): "measured on site × species × method rows: 4,338 at 50 m, 3,505 at 100 m, 2,934 at ±1 day and 250 m, of 26,493 placeable dated rows". The 26,493 recounts. The shipped table does not reproduce the 3,505 at 100 m: the rows of `data/fiss_site_species.csv` whose unit is `not_in_bcfishobs` number 3,024. The rows of the 474 units that are unmatchable as `species not in bcfishobs` number 477, and 3,024 + 477 = 3,501. That suggests the exploration counted unread labels as matching nothing, a class definition the shipped table does not use. This is not verified, because the exploration's code is not on the branch. The row-level 50 m and 250 m figures cannot be checked from tracked files either. Say they come from the pre-build exploration, under that definition, or replace them with the unit counts the log carries (3,755, 2,953, 2,423).
  - **Rule:** code-check.md "Written data outlives the fix"

## Round 4's fixes (38b74296)

- NEWS's `table` sentence now credits `knw_bcfishobs_match_workbook()` for #384. It holds.
- The header's unit-count parenthesis now claims only "no unit lost". The new duplicate-pair stop (class:744) makes "no unit and record pair appears twice" true. Planting a doubled `pairs` row would trip it, since that row repeats the same `observation_key`. It holds.
- #384 now says the two counts may come from two copies, and #386 now says 4,759. Both hold.
- The `bcfishobs_only` rewording replaced "count, effort and span" with "count ... and an effort for the 524 fished by backpack electrofishing". It is closer, but one off in what it describes (finding 3).

## Checked and clean apart from the findings above

- The 16 reports parsed in two groups repeat their Step 2 rows identically across groups (recount), so neither reading changes, as the roxygen says.
- No host names, home paths, ports or credentials in the added tracked text or in the four issue bodies.
