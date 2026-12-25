## Checklist read

- code-check-python.md: in full
- code-check-r.md: 25 of 138 headings read ("Read-back shape must match write-back shape"; "A `data-raw/` script must load the source tree, not the installed package"; "Tests that silently do not run"; "`nzchar(NA)` is TRUE — non-empty checks silently pass NA"; "`paste()` with a zero-length argument returns length ONE, not zero"; "`strsplit()` drops a trailing empty field, so a trailing separator vanishes"; "`identical()` on two reader results tests the reader, not the file"; "Under `R CMD check`, tests run from a temp dir against the INSTALLED package"; "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests"; "readr crashes R on a byte its declared encoding does not define"; "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent"; "`match()` treats NA as a matchable VALUE, so two unknowns join to each other"; "`expect_message(expr, regexp)` checks only the FIRST condition, so a progress line hides the message under test"; "`tolerance` in testthat is RELATIVE, so it pins a published figure far more loosely than it looks"; "`data.frame()` recycles a scalar against a zero-length column"; "A dot-prefixed column name can be swallowed by the verb's own formal"; "`summarise()` and `mutate()` evaluate in order, so a later argument sees the summarised column"; "Verify a float-formatting fix in its consumer, not through `as.numeric()`"; "Rscript reads a script as it runs, so never edit a script while a run of it is in flight"; "A `pkg::` call in a test passes `devtools::test()` and fails `R CMD check` if `pkg` is undeclared"; "Inside a dplyr verb, a column named like a local variable wins"; "`c()` dispatches on its first argument, so `c(NULL, <Date>)` is a plain number"; "`bind_rows()` of all-`NULL` is a 0 x 0 tibble, and a typed template must take its types from the rows' source"; "`normalizePath()` renames through a symlink and returns a missing path as it was"; "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are"). The longest sections were read to about 2,300 characters, not to their end. 113 not read.
- code-check-shell.md: 1 of 77 headings read ("`pwd` keeps typed case; key on `env pwd -P`"); 76 not read
- code-check-spatial.md: 2 of 103 headings read, the same way ("A GeoPackage is a SQLite database, and that leaks in three ways"; "The same leak reaches R and OGR SQL, and a GeoPackage's bytes are not its content"); 101 not read
- code-check.md: the prose of all 14 headings under Mechanisms, and "Do not edit files a long test run is reading", "Test the cold/create path of idempotent code, not just the warm no-op", "A preview flag is only safe if it previews", "Documentation Staleness", "An ordered dispatch makes severity ordering load-bearing, and nothing enforces it", "An assertion that matches an interpolated value cannot see the claim around it"; 19 not read

index, diff and changed files read from file. For the shell, spatial and code-check.md parts the index was read by its headings, not every first sentence.

## Findings

No defect found in the changed code. The six places round 4 fixed all hold now. Four sentences in the two enumerated classes do not.

- **[severity: bug]** research/fdis_export.md:126 — "4,770 visits have no fished-area length …; 1,084 have no UTM". Both are counts of `visits.csv` rows, not visits. Recounted from the export: 4,770 rows have a blank length, on 3,834 visits, and 3,784 visits have none on any row; 1,084 rows have no UTM, on 984 visits. This is round 4's class (rows given another name), in a line older than the branch. planning/active/progress.md:126-127 repeats the first as "4,770 visits have none", inside round 4's commit and marked for the final report, so the wrong count would be passed on. Round 4's own note (review-round4.md:164) says the same.
  - **Rule:** code-check.md "One fact derived twice"
- **[severity: bug]** research/fdis_export.md:51 — `habitat.csv`'s grain is given as "pass". It has 26,565 rows on 23,450 `KEY`s: 2,134 `KEY`s hold 2 to 12 rows, and on 2,114 of those the rows differ. `scripts/0230-fdis-load.R:33-35` says as much ("some sites carry several differing survey rows"), and takes their median. A reader who joins the file to `visits.csv` on `KEY` as the table says gets 26,305 rows for 23,254. Older than the branch; round 4's row 97 passed it as "the grains read".
  - **Rule:** code-check.md "One fact derived twice"
- **[severity: bug]** data/fdis_README.md:17-18 — the 2020 export holds "only passes with a recorded fishing-area length". 4,770 of its 62,892 `visits.csv` rows have none, though the saved query filters on it. This README is the source of the public one. Older than the branch; round 4 noted it and left it out of its findings. It sits two lines above the line round 4 corrected.
  - **Rule:** code-check.md "Documentation Staleness"
- **[severity: fragile]** research/run_archive.md:28-30 — the list of what `evidence/<id>/` holds, and of what is read from `BUILD_DIR`, leaves out `fish.rds`. `R/archive.R:25-31` has archived it from `BUILD_DIR` since #214, and `data/archive_index.csv` lists it for the two newest builds, the published one among them. The file does not mention `fish.rds` anywhere. Older than the branch, in the bullet whose end round 4 rewrote.
  - **Rule:** code-check.md "Documentation Staleness"

### Tokens: what each covers

| token | computed from | what the guarded code reads | not covered |
|---|---|---|---|
| ledger `md5_sites`, `md5_fish` (`0230` `PLACE=KEEP`) | the published `sites.rds`, `fish.rds` | the placement; `fish.rds` for the copy | none |
| archive index md5s of `reconcile.csv` and `sites.rds`, on one evidence id | both files | the snap limits and excluded lines carried over | none |
| `catch.rds`, no token (`PLACE=KEEP`) | none | compared in contents with the table just built, and copied only where equal | nothing to cover: a differing one is not used |
| `n_pass`, time and area (`PLACE=FALSE`) | the visit sums of the passes just built | the `sites.rds` beside them | its other columns, which `PLACE=FALSE` neither reads nor writes |
| md5 of `data/fdis_repeat_surveys.csv` | the repeat list just built | the tracked list, left as it is | none |
| `KEY`s of `data/fdis_split_hauls.csv` | the groups rebuilt from the export | the rows joined | none |
| directory identity (`.knw_same_dir()`) | the resolved path | where `0230`, `0240` and `0310` may write | a path that does not exist is compared as spelled, as its comment says |
| ledger `build_dir`, `md5_{sites,catch,fish}` (`0310`) | `BUILD_DIR` | the three tables read | `reconcile.csv` has no md5 there; its rows are read, and the archive holds the file |

### The six places round 4 fixed, and the rest of its commit

| place | source | verdict |
|---|---|---|
| R/archive.R:40-41 | `0240` and `0336` both take `SITES_DIR`; their defaults are the two directories named | holds |
| data/fdis_README.md:20 | 62,892 rows, 62,892 `KEY`s; 62,700 passes once joined | holds |
| research/fdis_export.md:50 | the same | holds |
| research/fdis_export.md:58 | 23,254 rows have a habitat row | holds |
| research/run_archive.md:30-32 (the `fdis_sites.csv` clause) | `0336`, `SITES_DIR` and its default | holds |
| tests/testthat/test-archive.R:675 | `0240`'s defaults; the file passes | holds |
| progress.md, "114 claims, 6 did not hold (2 findings), one left by round 3's fix" | review-round4.md | holds |
| progress.md, "Not pushed since 0f3bc575" | the remote branch as last fetched is at that commit; the reason was not checked | holds |
| progress.md, "4,770 visits have none" | export | **no** (finding 1) |

### Set (a): what a row, a `KEY` or a pass is, or a count of either

44 places. A place is a passage resting on one source; an R file's place includes its man page. 4 do not hold.

| # | place | source | verdict |
|---|---|---|---|
| 1 | CLAUDE.md:172 | the split-haul list, rebuilt from the export | holds |
| 2 | CLAUDE.md:519-524 | `0230`'s pass and age tables | holds |
| 3 | CLAUDE.md:536-538 | list: 95 hauls, 82 visits | holds |
| 4 | CLAUDE.md:542 | `0230`'s repeat signature | holds |
| 5 | NEWS.md:3 | list and check log: 152, 95, 82, 147,341 s | holds |
| 6 | R/fdis_hauls.R:3-20 | code; list | holds |
| 7 | R/fdis_passes.R:1-34 | code | holds |
| 8 | R/fdis_age_catch.R:1-35 | code; `counts.csv` keyed by pass and species, 13,573 further rows by age or length | holds |
| 9 | R/fiss_visits.R:22 (the FDIS clause) | `0230:289` takes the longest pass's length | holds |
| 10 | scripts/0230:7-10 | recount: 5,748 of 53,018 visits with 2 to 24 rows | holds |
| 11 | scripts/0230:11-18 | code; the joined and recorded runs | holds |
| 12 | scripts/0230:19-28 | 20,122 keys in the 2022 files, 305 more than 2020's 19,817, none with a visit row | holds |
| 13 | scripts/0230:33-35 | habitat rows per `KEY` | holds |
| 14 | scripts/0230:39 | code | holds |
| 15 | scripts/0230:68-77, 88 | code; runs | holds |
| 16 | scripts/0230:271, 372, 551-560, 604-612 | 885 catches, all on site visits absent from the export's visits | holds |
| 17 | scripts/0240:33-42 | code; the four CSVs rebuilt | holds |
| 18 | scripts/0299:23-27, 98 | code | holds |
| 19 | scripts/0299:129-139 | v3 is built from the recorded rows: 61,388 | holds |
| 20 | scripts/README.md:42-50 | code | holds |
| 21 | scripts/README.md:441-447 | code; list | holds |
| 22 | scripts/README.md:459-463 | code | holds |
| 23 | data/fdis_README.md:17-18 | 4,770 rows with no length | **no** (finding 3) |
| 24 | data/fdis_README.md:18-20 | the `KEY`'s five parts; 62,892 rows | holds |
| 25 | data/fdis_README.md:21-24 | recount of `details`, `counts`, `habitat` rows | holds |
| 26 | data/fdis_README.md:40-46 | code; v3 | holds |
| 27 | research/fdis_export.md:44-46, 50 | export | holds |
| 28 | research/fdis_export.md:51 | 26,565 rows on 23,450 `KEY`s | **no** (finding 2) |
| 29 | research/fdis_export.md:52-57 | recount: 326,388; 114,217; 341,607; 15,219 more | holds |
| 30 | research/fdis_export.md:58 | recount: 19,669 of 19,817; 23,254 | holds |
| 31 | research/fdis_export.md:59-61 | recount: 47,270 of 53,018 | holds |
| 32 | research/fdis_export.md:62-67 | the recorded run prints all seven counts | holds |
| 33 | research/fdis_export.md:72-75 | the recorded run: 66,015 and 75,273 | holds |
| 34 | research/fdis_export.md:115-123 (the row and visit counts) | recount: 23, 48, 91, 14, 32, 21, 115 | holds |
| 35 | research/fdis_export.md:126 | 4,770 and 1,084 are rows | **no** (finding 1) |
| 36 | research/fdis_export.md:133-143 | 53,018 less 51,587 is 1,431; the rest not recounted | holds |
| 37 | research/fdis_export.md:149-180 | list recounted: 287, 85 and 42 rows; 82, 37 and 20 visits; check log | holds |
| 38 | research/fdis_export.md:319-322 | the export's columns | holds |
| 39 | data-raw/fdis_split_hauls.R:6-38 | rerun: the same two logs, byte for byte | holds |
| 40 | data-raw/fdis_hauls_check.R:5-29 | code; its log | holds |
| 41 | data-raw/fdis_downstream_end_check.R:63 | as place 16 | holds |
| 42 | inst/receipt/fdis.yaml:6-10; inst/method/pipeline.csv:2 | code | holds |
| 43 | tests/testthat/test-fdis_{hauls,passes}.R, names and comments | read; both files pass | holds |
| 44 | planning/active/progress.md:126-127 | as place 35 | **no** (finding 1) |

### Set (b): which directories the four scripts read or write, and what a mode does

37 places, counted the same way. 1 does not hold.

| # | place | source | verdict |
|---|---|---|---|
| 1 | CLAUDE.md:93 | ran `HAULS=recorded PLACE=FALSE 0230` | holds |
| 2 | CLAUDE.md:280-284 | `0230`, `0299`, `0336` | holds |
| 3 | CLAUDE.md:524-534 | ran it: writes nothing on the published build, and refuses the joined reading | holds |
| 4 | CLAUDE.md:534-535 | ran `PLACE=KEEP`; `0240` and `0310` each refuse without a directory of their own | holds |
| 5 | CLAUDE.md:802-818 | `0310`, `R/archive.R`, `0336` | holds |
| 6 | CLAUDE.md:822-830 | `0310`, `R/run_ledger.R` | holds |
| 7 | NEWS.md:3 | the runs above | holds |
| 8 | R/archive.R:18-34 | the file table under it | holds |
| 9 | R/archive.R:40-43 | defaults of `0240` and `0336` | holds |
| 10 | R/archive.R:151-172 | code | holds |
| 11 | R/archive.R:208-222, 291-304, 335-343, 503, 704 | code | holds |
| 12 | R/evidence_receipt.R:4, 83-137; R/receipt.R:101-139 | code of `0310` | holds |
| 13 | R/run_ledger.R:3, 44-62, 91-119 | code | holds |
| 14 | R/fdis_age_catch.R:99-126; R/fdis_species.R:31-33; R/spawner_evidence.R:12 | the tables `0230` writes | holds |
| 15 | scripts/0230:64-88 | ran four modes | holds |
| 16 | scripts/0230:91-97, 168-196, 617-659, 826-844 | ran them; code | holds |
| 17 | scripts/0240:29-31, 48-60 | ran `ONLY=passes` on another build, and the refusal | holds |
| 18 | scripts/0240:66-75 and its messages | code; the command they name ran | holds |
| 19 | scripts/0250:63; 0290:17; 0293:46-47; 0294:16; 0296:10 | each script's reads | holds |
| 20 | scripts/0299:23-60, 172, 223-267 | code | holds |
| 21 | scripts/0300:22-39 | code of `0310`'s settle log | holds |
| 22 | scripts/0310:49-71, 131-136, 199-208 | code; the refusal ran, before the database | holds |
| 23 | scripts/0320:55-57, 155; 0322:41; 0325:28; 0330:49 | code | holds |
| 24 | scripts/0335:78, 98, 146 | `0336`'s variables | holds |
| 25 | scripts/0336:21-48 | code | holds |
| 26 | scripts/0336:64-69 | code | holds |
| 27 | scripts/README.md:42-50 | the runs above | holds |
| 28 | scripts/README.md:101, 145-152, 174 | code | holds |
| 29 | scripts/README.md:448-458 | ran its second, third and fourth commands (the fourth with `ONLY=passes`) | holds |
| 30 | scripts/README.md:474-481 | code; the run of place 1 | holds |
| 31 | research/run_archive.md:28-30 | `R/archive.R:25-31`; the index | **in part**: no `fish.rds` (finding 4) |
| 32 | research/run_archive.md:30-40, 77 | code | holds |
| 33 | research/fdis_export.md:36-38, 62, 73, 133, 184-196; research/minimal_network_tuning.md:299-300 | code | holds |
| 34 | inst/receipt/evidence.yaml:1, 22-36; inst/receipt/fdis.yaml:6-8 | code | holds |
| 35 | data-raw/fdis_downstream_end_check.R:22-24, 50, 70; fdis_age_size_check.R:17; fdis_age_codes.R:7-19; fdis_hauls_check.R:20-29 | code; the command ran | holds |
| 36 | data-raw/vignette_method.R:35, 116, 210-214, 274-280; segment_gradient_check.R:15, 33; minimal_network_check.R:17; site_gradient_check.R:28; snap_limit_sensitivity.R:13-26 | code | holds |
| 37 | tests/testthat/test-archive.R:66-72, 528-529, 608-679, 706; test-evidence_receipt.R:122 | code; the first file passes | holds |

In both tables "code" means the script or function was read against the passage, not run.

How the sets were found: a search for passes, hauls, `KEY`, the four script numbers, the three directory variables and the modes over the tracked text the task names, each hit read as a line and its passage where it makes a claim. A sentence that uses none of those words would be missed: finding 1 has only "visits". NEWS entries below the top one, the archive and the logs are outside the set. Hits on the word "pass" in another sense (tests, a gradient a fish can pass, the submission forms' own passes) are not places.

### Also checked

- **Run in a clone:** `PLACE=KEEP` into a new directory gave all seven tables and `reconcile.csv` byte for byte as the corrected build here; `0240 ONLY=passes` on it gave the same four CSVs. `HAULS=recorded PLACE=FALSE` on the published build wrote nothing. Refused, each with its own message: the joined reading beside the published site table, `PLACE=KEEP` into the published directory, `0240` on another build into the default directory, and `0310` the same.
- **Tests in the clone:** hauls, passes, species, age catch, run ledger, archive, settings register: 681 expectations, 0 failures, 0 errors, 0 skipped. The whole suite was not run.
- **The repo's `data/fdis`:** the 27 files of the four build and site-table directories have the md5s they had before the runs, and the export's files match its manifest.
- **One deviation from the brief:** the clone was made without the export's README and manifest, so a `0230` run there synced from the public bucket, through the linked export directories. The manifest check above, and the unchanged file dates, say it wrote nothing into the originals.
- **Not run:** a full `0230`, `0240` or `0310`, `0336`, `vignette_method.R`, `fdis_hauls_check.R`, and no defect was planted this round.
- **Private text:** not searched this round, beyond reading the changed lines.
