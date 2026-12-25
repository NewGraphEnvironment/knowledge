## Checklist read

- `code-check-python.md`: in full (9 headings).
- `code-check-r.md`: 40 of 138 headings read, the longer ones only in their first part, 98 not read past the index. Read, by subject: read-back shape; `data-raw/` loading the source tree; tests that silently do not run, errors against failures, `skip_if_not()`, `expect_gt()`, `tolerance`, `expect_false(identical())`, tests under `R CMD check`, an undeclared `pkg::`; the two `.Rbuildignore` headings; `$` on a list; database driver values; a helper after a roxygen block; `nzchar(NA)`; `paste()` and `strsplit()`; `identical()` on two reads; CSV whitespace; readr and undefined bytes; `sort()` collation; global options; `aggregate()`; `match()` and NA; `unlist()` names; `[[` on an atomic vector; `data.frame()` recycling; `summarise()` order; `tempfile()`; Postgres row order; a script edited during its run; a column named like a local; `bind_rows()`; `c(name = x)`; `tryCatch()` nesting; `normalizePath()`; `file.info()`; `load_all()` and `data/`; `ifelse()`.
- `code-check-shell.md`: 5 of 77 headings read, 72 not. Read: `git diff a..b`; `git checkout <path>`; Assert capabilities; `grep -c`; A failed `git fetch`.
- `code-check-spatial.md`: 4 of 103 headings read, 99 not. Read: the two on a GeoPackage as SQLite; FWA `upstream_route_measure`; an ogr2ogr load's column order.
- `code-check.md`: the prose of the 14 headings under Mechanisms (table rows skipped, long lines cut) and Documentation Staleness. The other 24 of 39 not read past the index.
- index, diff and changed files read from file

## Findings

### Each guard token, and what it covers

| guard | computed from | the guarded code reads | not covered |
|---|---|---|---|
| directory guards, `0230` `PLACE=KEEP`, `0240`, `0310` | both paths resolved by the filesystem | the directory written to | two absent directories are compared as spelled; nothing is there to overwrite |
| `PLACE=KEEP`, ledger md5s | `sites.rds`, `fish.rds` | those, `catch.rds`, `reconcile.csv`, the repeat list | `catch.rds` is compared by contents, `reconcile.csv` through the archive index, the repeat list by md5: nothing left |
| `PLACE=KEEP`, columns | the visits, their points and dates; the set of 20 columns | the placement | nothing |
| list check in `0230` | `reading` against `haul`, row by row | the list | a whole group misread, which only a reader can see |
| `knw_fdis_hauls()` | visit, method, date, time, length, width, a fish on each row | the rows joined | electrofisher settings, which the load does not read |
| `PLACE=FALSE` | passes, time and area per rebuilt visit | the `sites.rds` beside it | a visit only that file holds (read in the code, not tried) |
| `data-raw/fdis_split_hauls.R` | the groups found again in the export | the list | nothing |
| `data-raw/fdis_hauls_check.R` | md5s of the published site, fish, catch and visit tables; the export for the effort | both builds | the pass and age tables are logged, not compared |
| `0310` ledger | md5s of `sites`, `catch`, `fish`; the build directory | the build | `reconcile.csv` has no md5 there, as before this branch; its two snap limits are recorded |

### Defects

No defect in the load, the join, the guards or the species rule. Two facts this branch changed still stand as they were in other places.

- **[severity: bug]** data/fdis_README.md:20 and research/fdis_export.md:50 and 58 — "`visits.csv`: 62,892 passes", the grain "pass" for the same file, and "habitat covers 23,254 of the 62,892 passes". 62,892 is the count of rows. Joined, they are 62,700 passes (the corrected build's `reconcile.csv` says so), and the README's own lines 42 and 43 now say that some hauls take several rows, "so on those visits the passes are fewer than the rows". This hits round 3's fix: it reworded lines 44-46 and 59-61 of the same section of the research file to say a `KEY` is a row, and left the table row and the bullet between them. The README is the one published beside the export, so a reader there is told to count the rows as passes, which is the error #499 is about.
  - **Rule:** code-check.md "Documentation Staleness"
- **[severity: fragile]** R/archive.R:40 — "0240 reads and writes data/fdis/{build,derived} alone, so a rerun of it remedies only the checkout's own build". False since this branch gave `0240` a `BUILD_DIR` and a `SITES_DIR` (`scripts/0240-fdis-evidence.R:60-61`); run on a second pair of directories, it read the one and wrote the other, besides the tracked tables. tests/testthat/test-archive.R:675 says the same ("which writes only data/fdis/{build,derived}"), and research/run_archive.md:30-31 names `data/fdis/derived` as where `0240` writes the table, with no word that a build of its own has it elsewhere. The two messages the comment explains are still right, so nothing misbehaves; the reason given for them is wrong, and the corrected build the next retune reads (#491) is a build of that kind.
  - **Rule:** code-check.md "Documentation Staleness"

### The enumeration

114 rows: 88 for the sentences the diff wrote or changed, taken file by file from the diff, and 26 for copies elsewhere of a fact it changed. A row can hold several sentences that rest on one source, so the count is of claims checked, not of sentences. 6 do not hold, or hold only in part. Quoted issue text in `planning/` is checked as a quotation.

The copies were found by reading the files that name the export, its passes, the five scripts' directories or the block lists; a copy that uses none of those words would be missed.

| # | place | claim | source | verdict |
|---|---|---|---|---|
| 1 | CLAUDE.md:93 | a build from before #214 gets `fish.rds` back with `HAULS=recorded PLACE=FALSE 0230` | ran it: exit 0, all six tables equal in contents | holds |
| 2 | CLAUDE.md:172 | `fdis_split_hauls.csv`: rows sharing a method and time with two or more species, read three ways | groups rebuilt from the export equal the list, 414 rows | holds |
| 3 | CLAUDE.md:525 | `PLACE=FALSE` needs `HAULS=recorded` on the published build | ran both: joined is refused, recorded writes nothing | holds |
| 4 | CLAUDE.md:534 | `PLACE=KEEP BUILD_DIR=` keeps every visit where it is | rebuilt: `sites.rds` byte for byte the logged one; the check finds no placement column moved | holds |
| 5 | CLAUDE.md:535 | `0240` needs `BUILD_DIR` and `SITES_DIR`; `0310` needs `BUILD_DIR` and `EVIDENCE_DIR` | `0240` refused twice; `0310` read, not run | holds |
| 6 | CLAUDE.md:536-537 | the time and area of such a haul repeat on every row | export | holds |
| 7 | CLAUDE.md:537-538 | 95 hauls on 82 visits, read group by group; real passes can carry equal times | recount: 95, 82; 92 groups hold one species | holds |
| 8 | CLAUDE.md:538-539 | edit a reading with its `haul` and `reason`, rerun the script, which checks the list | a reading changed alone stops both scripts | holds |
| 9 | CLAUDE.md:539-540 | the published build and v3 predate both changes | `HAULS=recorded` reproduces the published passes | holds |
| 10 | CLAUDE.md:540-541 | `blocks_absence_of` names codes, a group or `any`; lists stay for scripts that search them | table; `0230:800-801`, `0240:298-299` | holds |
| 11 | NEWS.md:3 | 152 groups, 95 joined, 82 visits lose 147,341 s | recount and check log | holds |
| 12 | NEWS.md:3 | time and area repeat, so effort was summed several times and rows read as passes | export | holds |
| 13 | NEWS.md:3 | `SP` and `AF` block every fish species | planted defect: removing `any` fails a test | holds |
| 14 | NEWS.md:3 | a general trout or char code blocks brook trout, a general whitefish code mountain whitefish | table rows `TR`, `SLV`, `WF` | holds |
| 15 | NEWS.md:3 | hybrid, either-of-two and general char codes block Dolly Varden | the four char codes other than `BT` and `DV` | holds |
| 16 | NEWS.md:3 | the tuned species' rows do not change | old and new function and table on 51,587 visits: identical for all eleven | holds |
| 17 | NEWS.md:3 | `PLACE=KEEP` needs no database; `HAULS=recorded` loads as before | ran both | holds |
| 18 | NEWS.md:3 | published definitions and v3 unchanged | no tuning, comparison or publish output in the diff | holds |
| 19 | R/archive.R:22-23 | a restore without `fish.rds` is remedied by `HAULS=recorded PLACE=FALSE 0230`, `sites.rds` left alone | ran it | holds |
| 20 | R/fdis_hauls.R:3-7 (and man/) | a row is meant to be a pass; the list names the rows; the script finds the groups | export, list, script | holds |
| 21 | R/fdis_hauls.R:9-12 | joined pass is the row `haul` names; rows agree on visit, method, date, time, length, width; blank on all agrees | code and tests; planted no-join fails three tests | holds |
| 22 | R/fdis_hauls.R:11 | a row that caught nothing is never in a haul | refusal at the `fish_keys` test | holds |
| 23 | R/fdis_hauls.R:12 | other rows left as they are | test | holds |
| 24 | R/fdis_hauls.R:14-20 | arguments and the two parts returned | code; `n_rows` sums to 61,388 over 61,196 passes | holds |
| 25 | R/fdis_passes.R:6-8 | a pass is one row, or the rows of one haul joined first; order by method then haul | code | holds |
| 26 | R/fdis_passes.R:22-34 | `n_rows` in and out only where given | test; 15 columns in the joined table | holds |
| 27 | R/fdis_species.R:14-16 | `any` reads as every fish species | code, test | holds |
| 28 | R/fdis_species.R:18-20 | for `DV`, any char code but `BT` | planted `BT` blocking `DV` fails a test | holds |
| 29 | R/run_ledger.R:61-62 | one directory however spelled; a missing path compared as spelled | test; two spellings refused by `0230` and `0240` | holds |
| 30 | data-raw/fdis_downstream_end_check.R:22-24, 70 | `catch.rds` comes back with `HAULS=recorded PLACE=FALSE`; it is not archived | ran it; `R/archive.R` lists no `catch.rds` | holds |
| 31 | data/fdis_README.md:40-41 | `fdis_passes`: one row per row of the export of a kept visit | v3 predates the join: 61,388 rows | holds |
| 32 | data/fdis_README.md:42-43 | some hauls take several rows, so passes are fewer than rows and summed effort too high | recount | holds |
| 33 | data/fdis_README.md:43-44 | the rows are listed in the tracked list | list | holds |
| 34 | research/fdis_export.md:44-46 | `KEY` is one row, meant as one pass (round 3 fix) | export, 62,892 distinct keys | holds |
| 35 | research/fdis_export.md:59-61 | 47,270 visits of one row, the rest 2 to 24 (round 3 fix) | recount: 47,270; 5,748; most 24 | holds |
| 36 | research/fdis_export.md:122 | 115 codes and what each block list holds | table read by script | holds |
| 37 | research/fdis_export.md:150-152 | rows repeat time and area; `151746_1_1` 21,491 s to 10,919 s | recount, check log | holds |
| 38 | research/fdis_export.md:154-155 | 152 groups; 92 more hold one species on every row | recount | holds |
| 39 | research/fdis_export.md:156 | settings and clock times equal in nearly every group of both kinds | equal in 98.7 to 100 % of groups, both kinds | holds |
| 40 | research/fdis_export.md:157-158 | read by what the rows hold, then group by group | list and its reasons | holds |
| 41 | research/fdis_export.md:160-165 | the table of four shapes by three readings, 16 cells | recount, every cell | holds |
| 42 | research/fdis_export.md:167-169 | 41 candidate visits in one survey; 45 with several rows, all at one time; no single-row visit with two species | recount: 41, 45, 45, 0 of 59 visits | holds |
| 43 | research/fdis_export.md:168-169 | in 10 hauls every measured fish sits on the first row | recount | holds |
| 44 | research/fdis_export.md:170-171 | 287 rows to 95 passes, 82 visits, 147,341 s of 32.4 million, 32,102 m² of 48.7 million | recount for rows and seconds; check rerun for area | holds |
| 45 | research/fdis_export.md:171-173 | 68 on segments, 56 on the stream branch, one lost | check rerun: log identical but its commit line | holds |
| 46 | research/fdis_export.md:173 | no catch, fish or placement moves | md5s; check rerun | holds |
| 47 | research/fdis_export.md:174-176 | what it may get wrong; seven groups differ in length or width (round 2 fix) | recount: seven, four of the first shape | holds |
| 48 | research/fdis_export.md:177 | 62 visits with a no-fish row beside a fish row | recount | holds |
| 49 | research/fdis_export.md:179-180 | published build and v3 count each row | 61,388 passes | holds |
| 50 | scripts/0230-fdis-load.R:7-10 | a `KEY` is one row; 5,748 visits have 2 to 24; most above 8 rows are sweeps by several methods | recount: 39 of 53 above 8 | holds |
| 51 | scripts/0230-fdis-load.R:11-15 | a split haul is one pass; `fish.rds` and `catch.rds` the same either way | md5s equal between the two builds | holds |
| 52 | scripts/0230-fdis-load.R:64-66, 95-97 | inputs, outputs, and what `PLACE` accepts (round 3 fix) | another `PLACE` or `HAULS` value refuses | holds |
| 53 | scripts/0230-fdis-load.R:80-82 | refused beside a `sites.rds` the passes do not sum to | ran it, and with one second added to one visit | holds |
| 54 | scripts/0230-fdis-load.R:83-88 | what `PLACE=KEEP` reads, writes and copies | ran it | holds |
| 55 | scripts/0230-fdis-load.R:168-196 | messages: publish placement only, ledger md5s, `reconcile.csv` from the archive index | an edited `reconcile.csv` is refused | holds |
| 56 | scripts/0230-fdis-load.R:254-277 | no-fish conflicts, the join, a catch row with no `visits.csv` row stays on its `KEY` | code; 885 such catches in both modes | holds |
| 57 | scripts/0230-fdis-load.R:623-635, 652-656, 776, 826-844 | comments on the refusal, the kept columns, the limits carried over, the repeat list, the copied files | code; the repeat list is compared by md5, `catch.rds` and `fish.rds` by contents | holds |
| 58 | scripts/0240-fdis-evidence.R:29-31, 48-53 | `BUILD_DIR`, `SITES_DIR`, `ONLY=passes`; tracked tables unchanged where no catch moves | ran it: git status clean | holds |
| 59 | scripts/0240-fdis-evidence.R:58-59, 69-72 | a separate build takes its own site-table directory; how passes come back | two spellings refused | holds |
| 60 | scripts/0240-fdis-evidence.R:85-128 | four messages naming `HAULS=recorded` for a build from before #499 | ran the command they name | holds |
| 61 | scripts/0299-fdis-publish.R:129 | v3: a pass is one row of the export; some hauls take several | 61,388 rows | holds |
| 62 | scripts/0310-evidence-build.R:49, 69, 131-136, 198 | `BUILD_DIR` names the build; the default evidence directory refuses another; the ledger names it | read, not run | holds |
| 63 | scripts/0336-archive.R:37-38 | `fish.rds` for an older build, by `HAULS=recorded PLACE=FALSE` | ran the command | holds |
| 64 | scripts/README.md:45-47 | `PLACE=FALSE`, `HAULS=recorded` and `PLACE=KEEP` in the run order | ran each | holds |
| 65 | scripts/README.md:441 | a visit sums passes of one method or several | 3,179 of 5,748 visits use one method | holds |
| 66 | scripts/README.md:444-447 | the list, the join, the script seeds and stops | code; list edit stops it | holds |
| 67 | scripts/README.md:448-459 | the five-command recipe, and what the last one does | ran commands two to five; the first restores from the archive and was not run | holds |
| 68 | data-raw/fdis_split_hauls.R:7-11 | why; 92 groups of one species | recount | holds |
| 69 | data-raw/fdis_split_hauls.R:12-18 | what a group is; the log lists the 62 visits (round 3 fix); the 68th visit | rerun: same `.csv` and `.txt` bytes | holds |
| 70 | data-raw/fdis_split_hauls.R:19-27 | the reading by shape, where unsure (round 2 fix), and that the list wins | `rule_reading()`; three groups depart | holds |
| 71 | data-raw/fdis_split_hauls.R:29-38 | inputs, outputs, checks, writes nothing on a stop | code; stopped before writing | holds |
| 72 | data-raw/fdis_hauls_check.R:5-18 | what is held equal and what may move | code; an effort change on another visit stops it | holds |
| 73 | data-raw/fdis_hauls_check.R:20-29 | inputs, outputs, run | rerun | holds |
| 74 | data/fdis_species_codes.csv, five notes | why `SP`, `AF`, `SLV`, `TR`, `WF` block what they do | their own block lists | holds |
| 75 | tests/testthat/test-fdis_{hauls,species}.R, test-run_ledger.R | names and comments of the 12 new tests | read; all pass | holds |
| 76 | planning/active/findings.md:3-44 | the issue as filed: 67 visits, 59 with area | recount: 67 and 59; a quoted plan | holds |
| 77 | planning/active/findings.md:46-68 | 67 visits, 188 rows, 75 groups, 71 agree; 1,588 pairs at 92 % and 330 at 47 %; the shape table and its totals | recount, each | holds |
| 78 | planning/active/findings.md:69-77 | no visit in the repeat list; 62 and 20; 58 on segments, 42 in the stream branch and its four species counts | recount; the 42 is with each time and area counted once | holds |
| 79 | planning/active/findings.md:79-89 | the code counts, seven rows | recount: 503, 1,016, 434, 462, 914, 987, 633 (575 of 32,943) | holds |
| 80 | planning/active/findings.md:91-105 | what Phase 1 read, by group | recount: 10 groups, 45 of 59, 95, 287, 37, 20, 92 against 91; 48 series visits each at one time | holds |
| 81 | planning/active/findings.md:107-114 | the load three ways | ran each: 61,196 against 61,388 | holds |
| 82 | planning/active/findings.md:116-121 | absences before and after for four species; `method.rds` moved in `meta` alone | recount of all four; one md5 entry moved | holds |
| 83 | planning/active/findings.md:123-132 | the corrected build against the published | check rerun | holds |
| 84 | planning/active/findings.md:134-143 | where each fact lives (two are round 3 fixes) | code; md5 of the restored table | holds |
| 85 | planning/active/task_plan.md:3-23 | the decisions | the issue body | holds |
| 86 | planning/active/task_plan.md:25-44 | mechanism: seven groups left, blank on every row agrees, directories of their own | recount; code | holds |
| 87 | planning/active/task_plan.md:46-149 | ticked boxes of phases 1 to 5, 12 ledgers, 20 columns | 12 ledgers, two with another md5; the `cols_placed` list | holds |
| 88 | planning/active/task_plan.md:155-169 | how each change is proved | rerun | holds |
| 89 | data/fdis_README.md:20 | `visits.csv`: 62,892 passes | 62,892 rows, 62,700 passes once joined | **no** (finding 1) |
| 90 | research/fdis_export.md:50 | the grain of `visits.csv` is a pass | 287 rows are 95 passes | **no** (finding 1) |
| 91 | research/fdis_export.md:58 | habitat covers 23,254 of the 62,892 passes | 23,254 rows of 62,892 | **no** (finding 1) |
| 92 | R/archive.R:40 | `0240` reads and writes the default two directories alone | `0240:60-61`; ran it on two others | **no** (finding 2) |
| 93 | tests/testthat/test-archive.R:675 | `0240` writes only the default two directories | the same | **no** (finding 2) |
| 94 | research/run_archive.md:30-31 | `fdis_sites.csv` comes from the default directory, where `0240` writes it | true of a default build; `0336:65-69` reads `SITES_DIR` for another | **in part** (finding 2) |
| 95 | R/archive.R:19, 170; scripts/0336-archive.R:29; scripts/README.md:149 | `fdis_sites.csv` is read where `0240` writes it, by default `data/fdis/derived` | code; the default is unchanged | holds |
| 96 | research/fdis_export.md:62-67 | published build: 61,388 passes, 73,567, 35,642, 25,279, 467, 885, 161 | `HAULS=recorded` run prints each | holds |
| 97 | research/fdis_export.md:51-54, 57 | the other grains and counts of the export files | 19,669 of 19,817 recounted; the grains read | holds |
| 98 | research/fdis_export.md:72; R/fdis_age_catch.R:4-9 | a `counts.csv` row counts a species on a pass | still so: a split haul adds rows, each on one pass | holds |
| 99 | scripts/0230-fdis-load.R:16-18, 23-25 | the pass tables; 36,446 of 41,916 chinook in pairs with no measured fish | recount: 36,446 by row and by joined pass | holds |
| 100 | scripts/0230-fdis-load.R:68-77 | what each output and `PLACE=FALSE` hold | ran it | holds |
| 101 | scripts/0240-fdis-evidence.R:35-47 | the outputs by default | code | holds |
| 102 | scripts/0299-fdis-publish.R:23-27, 130 | the pass and age tables of v3 | built from the recorded rows | holds |
| 103 | inst/receipt/fdis.yaml:7-8 | which script builds each published table | code | holds |
| 104 | CLAUDE.md:516-524 | the passes and age tables, what `PLACE=FALSE` writes, keeps and refuses | ran it | holds |
| 105 | NEWS.md:170, 240 | the passes and age counts at their release | true of that release | holds |
| 106 | inst/method/pipeline.csv:2 | step 1: one row per visit, repeat loads kept once | true of the published build; its change waits for #491 | holds |
| 107 | inst/NOTICE.md:101 | the FDIS-derived tables, by pattern | covers the new list | holds |
| 108 | research/README.md, `fdis_export.md` row | what the file covers | its headings | holds |
| 109 | R/species.R:4-7 | a code that blocks `char` blocks bull trout | code | holds |
| 110 | scripts/0290, 0293, 0294, 0310, 0320 headers | presence, and no code blocking the absence | the tuned rows are identical | holds |
| 111 | scripts/0240-fdis-evidence.R:294-295 | absence needs a known catch, by the code table | the evidence tables did not move | holds |
| 112 | research/bayesian_alignment.md:175, 181, 300 | a blocked absence is left out of the tuning | the tuned rows are identical | holds |
| 113 | vignettes/tuning-method.Rmd:284 | sites with no fished area, time or known catch drop out | unchanged for the published build | holds |
| 114 | data-raw/ scripts that read the published build by path | they read `data/fdis/build` | the published build stays there | holds |

### Also checked

- **Rebuilt in a clone:** every `.rds`, `.csv` and `reconcile.csv` of the corrected build and its site table came out byte for byte as the committed log records; only the GeoPackage's bytes differ, and its contents were not compared. The check's log differs in its commit line alone, and the split-hauls log not at all.
- **Planted defects:** five in the package code, each failing at least one test; an edited `reconcile.csv`, a reading changed without its haul, a second added to one visit's time and one taken away, each refused.
- **Tests:** nine files run in the clone (hauls, species, passes, age catch, run ledger, archive, vignette data, settings register, navbar): 0 failures, 0 errors, 2 skipped. The whole suite was not run this round. `devtools::document()` changed nothing and `pkgdown::check_pkgdown()` found no problem.
- **Private text:** the public sweep in its tree and commits modes reported nothing on the repo's own text; it searches for hosts, internal references, local paths and client identifiers. The clone's base was an older `main`, so the commits it searched include all of this branch's.
- **Older than this branch, and not a fact it changed:** data/fdis_README.md:17-18 says the 2020 export holds only passes with a recorded fishing-area length, while research/fdis_export.md:126 counts 4,770 visits with none. Left for its own issue.
- **The repo's `data/fdis`:** all 56 files have the md5s they had at the start.
- **Not run:** a full `0230` or `0310`, `0336`, `vignette_method.R`, and anything else that needs the database or the archive.
