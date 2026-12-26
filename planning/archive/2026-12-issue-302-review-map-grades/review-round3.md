## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of every heading under Mechanisms (tables and evidence blocks skipped, as in the files below), and 5 headings outside it (Documentation Staleness; An assertion that matches an interpolated value; A preview flag; Do not edit files a long test run is reading; "Public bucket" ≠ listable). The other headings there not read.
- `code-check-r.md`: 28 of 138 headings (long lines cut): `data-raw/`, `load_all()` and `data/`, `Rscript` reads a script as it runs, tests that do not run, `skip_if_not()`, `system2()`, `nzchar(NA)`, CSV whitespace, `sort()`, database driver values, `--args`, testthat's error count, `sprintf("%g")`, `on.exit()`, Postgres row order, `pkg::` in tests, `paste()`, `match()`, `$` on a list, readr's bytes, arrow, `tolerance`, `function(...)` mocks, `ifelse()`, `data.frame()`, `expect_false(identical())`, float formatting, regenerated binaries. 110 not read.
- `code-check-shell.md`: 4 of 77 headings (Git plumbing, `git check-ignore`, `aws s3 cp`, S3 multipart ETag). 73 not read.
- `code-check-spatial.md`: 4 of 103 headings (FWA `upstream_route_measure`, FWA main flow, A coordinate stored as an attribute, A label slice). 99 not read.
- index, diff and changed files read from file (the index through its printed headings; the changed files in the repo).

## A. What each script reads, and what holds it

"Token" is `.knw_review_code()`. "Set bytes" is the upload rebuilding the set and comparing every part's sha256 with the passes.

### `scripts/0326-review-grade.R` and `data-raw/review_grade_check.R` (39 inputs)

| # | input | held by | if it differs between the check and the upload |
|---|---|---|---|
| 1 | `R/`, tracked or not | token | refused |
| 2 | `DESCRIPTION`, `NAMESPACE` | token | refused |
| 3 | `inst/`: the walk's SQL, `settings.csv`, the receipt declarations | token, taken at the start; the files are opened later, by path | refused between runs; **a change during a check is not seen (finding 2)** |
| 4 | the text of `0326` | token | refused |
| 5 | the text of `review_grade_check.R` | token at the start; `Rscript` reads on as it runs | as 3 (finding 2) |
| 6 | `tests/testthat/helper*.R`, which `load_all()` sources | a tracked edit must be committed; nothing else | **not seen, committed or untracked (finding 1)** |
| 7 | `.R` and `.rda` files at the top of `data/`, which `load_all()` runs or loads | a test refuses tracked ones | **not seen (finding 1)**; none there now |
| 8 | the repo's `.Rprofile`; the user's profile and `.Renviron` | a tracked edit to the first must be committed | not seen; the set's bytes hold what they change in a set |
| 9 | R, mgcv | token, by version | refused |
| 10 | every other package (arrow, DBI, RPostgres, duckdb, readr, crate, pkgload) | set bytes for a set; the known answers compare values | a changed part is refused |
| 11 | `data/thresholds.csv` | token; its rules held to the records | refused |
| 12 | `data/tune/grade_reference.csv` | token; its table md5s held to the records | refused |
| 13 | `data/archive_index.csv` | token | refused |
| 14 | the tracked grade records | token | refused |
| 15 | an untracked file in `data/tune/` named like a record, which `0326` lists | nothing in the token | not seen, but harmless as far as I can find: the reference, rule and one-run checks stop a record that matters |
| 16 | HEAD and the tree's state | read at the start | goes in the provenance, not the set's parts |
| 17 | the five curve files | md5 in 13, and their records | refused |
| 18 | the published grade tables | size and md5 in 14 | refused |
| 19 | `data/publish/review_grade_{grades,keys}.csv` | written by the run, then **read twice**: before the gate and again for the upload | **the second read is held to nothing (finding 3)** |
| 20 | the local set and its manifest | sha256 of every part | refused |
| 21 | `review_grade_checks.csv` | out of scope by the brief | |
| 22-23 | `log_recompute`, `log` | the build check | refused |
| 24-26 | `streams`, `streams_access`, `streams_habitat_<sp>` | groups by the build check; contents by set bytes | refused |
| 27-28 | the logged thresholds and dimensions | the config hash; set bytes | refused |
| 29 | the flow table and its comment | the comment, against the records; contents by set bytes | refused |
| 30 | the Freshwater Atlas tables | set bytes | refused |
| 31 | the walk cache | keyed on the flow load and the walk's md5; set bytes | refused |
| 32 | the published minimal build (`known`) | its run id; its flow load is printed, not compared, but the sizes and rates are | the pass stands for the day it ran |
| 33 | link's bundle files | read at the commit the build logged | cannot differ |
| 34 | link's published export | the one-to-one join when `export` ran | not read again; the grades uploaded are still the checked ones |
| 35 | the manifest already at the target | `knw_publish()`: a change of columns is refused | |
| 36 | the uploaded set (`readback`) | sha256 against the local copy | that copy is the upload's own, so finding 3 passes it |
| 37 | the public address (`readback`) | must answer 403 | |
| 38 | `SCHEMA`, `CONFIG`, `WSG` | the build check; run and config are columns of `keys.parquet`, so set bytes | refused |
| 39 | `PUBLISH`, `STAGE`, `WORKERS`, `REMOTE`, `LOG`, `LINK_REPO`, and the connection and AWS settings | none | choose where and how, not what |

### `data-raw/grade_reference.R` and `test-grade_reference.R` (5 inputs)

| # | input | held by |
|---|---|---|
| 1 | the grade records | tracked; the test holds every row of the output to them |
| 2 | the grade tables | size and md5 in the records |
| 3 | the script and `R/` | nothing at run time; its output is tracked, in the token, and `known` holds each rate to the published grades |
| 4 | duckdb, readr | as 3 |
| 5 | `grade_reference.csv`, read by the test | the test: interval, percentile and record fields |

44 inputs listed. Three gaps reach a finding.

## B. Sentences

The added prose of 18 files (inside the scope asked, plus the test comments and `0335`), split by script on sentence ends, semicolons and colons: 384 fragments. I read them against the code or tracked data. The splitter also splits headings and lists, so 384 is more than the number of true sentences.

| file | fragments | false or misleading |
|---|---|---|
| `CLAUDE.md` | 10 | 1 (finding 5) |
| `NEWS.md` | 7 | 0 |
| `scripts/README.md` | 6 | 0 |
| `scripts/0326-review-grade.R` | 50 | 1 (finding 5) |
| `scripts/0335-promote.R` | 2 | 0 |
| `data-raw/review_grade_check.R` | 32 | 1 (finding 2) |
| `data-raw/grade_reference.R` | 22 | 0 |
| `R/review_grade.R` | 55 | 3 (findings 1, 2 and 4) |
| `R/grade.R`, `R/grade_species.R`, `R/publish.R` | 9 | 0 |
| `inst/receipt/review_grade.yaml` | 10 | 0 |
| test files | 34 | 1, trivial: "`load_all()` would run these" is not so of `inst/new.csv` |
| `planning/active/progress.md` (to the parked block) | 22 | 2 (findings 1 and 6) |
| `planning/active/task_plan.md` | 122 | 1 (finding 5) |
| `planning/backlog.md` | 3 | 0 |

Not checked, because the tree cannot settle them: the count of 36 guards; the bucket's public prefixes and its 30-day expiry; that one checkout holds October's curves; the state of link's pull request; and the rehearsal's figures.

## Findings

- **[severity: fragile]** R/review_grade.R:348 (`.knw_review_reads`), :344 and :354 — **a defect inside a round 2 fix.** The list is typed, and it leaves out code that `load_all()` runs. By default `load_all()` also sources `tests/testthat/helper*.R` into the attached package, ahead of the package's own functions for any call a script makes itself, and runs `.R` files at the top of `data/`. Reproduced in a scratch worktree: a new `tests/testthat/helper-zz.R` redefining `knw_grade_species()` replaced the function both scripts call, and the token was the same with the file untracked and with it committed. An untracked `data/zz.R` ran and was accepted too. A `known` pass then outlives such a change, and names code it did not run. It is unlikely today: the two helpers there define three names, none of them the package's, and calls inside the package are not affected. "Everything tracked that the grading (0326) and its checks read" and progress.md's "the list of everything the checks and the grading read" are therefore not true, and the new test cannot see it, because it reads only the two scripts' own string literals. The narrowest fix is `load_all(quiet = TRUE, helpers = FALSE)` in both scripts, with a refusal of any `.R` or `.rda` file at the top of `data/`. (`load_all()` would also compile a `src/` and run a root `configure` or `cleanup`; there is none here.)
  - **Rule:** code-check-r.md "`load_all()` runs every `.R` file at the top of a package's `data/` as a data script"

- **[severity: fragile]** R/review_grade.R:352-354, data-raw/review_grade_check.R:31-32 and :210 — **a defect inside a round 2 fix.** Taking the token only at the start is right for `R/`, which is loaded by then. It is not right for the files opened later by path: the walk's SQL (read for every key), each key's grade record, and the check script's own text, which `Rscript` reads as it runs. Reproduced: in one process, after the token was taken, a commit changing `inst/sql/ch_dist_profile.sql` and a record changed `knw_walk_md5()`, the SQL a walk installs and the record read, while the token held was still the old one. `STAGE=known` can so grade its later keys on another walk and record a pass for the first commit. This work has already had a script replaced under a running check (`findings.md`, "Errors Encountered"). An upload is less exposed, because the set's bytes are compared. Fix: keep the token from the start, take it again before writing a pass, and refuse if the two differ. The comment's reason, that a commit "moves HEAD and not the code it loaded", holds for `R/` only.
  - **Rule:** code-check-r.md "Rscript reads a script as it runs, so never edit a script while a run of it is in flight"

- **[severity: fragile]** scripts/0326-review-grade.R:236-240 — **a defect inside a round 1 fix, still there.** The gate checks the first `write_set(NULL)`, and then `write_set("s3://fresh-bc/")` builds the Parquet again from the two CSVs at fixed paths and uploads that. The second build is compared with nothing. Reproduced with the bucket calls mocked: the CSV was changed between the two calls, as a second `0326` in the same checkout would change it, and the uploaded part's sha256 was not the gated one, with no error. `STAGE=readback` compares the bucket with that same second build, so it would pass. The window is the time between the gate and the second read of the CSVs, and it needs two runs at once, so it is narrow, but it is the one path I found by which unchecked grades reach the bucket. Uploading the directory the gate read, or handing `knw_publish()` the expected sha256s to compare before its first upload, closes it. "The second write is the same tables again" is an assumption, not a check.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** R/review_grade.R:346-347 — **a false sentence inside a round 2 fix.** "What they read that is not tracked is held elsewhere: ... the build, its flows and the walk by `.knw_review_build_check()`" is true of `0326` only. The check script never calls that function. `STAGE=known` holds its build by run id, and prints its flow load and walk without comparing them; what protects it is that it compares sizes, distances and rates. The sentence also leaves out link's export, held only by the join, and link's bundle files, read at the build's commit.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** scripts/0326-review-grade.R:20-22, CLAUDE.md:769-771, planning/active/task_plan.md ("Found at the resume", the correction) — each says that a key on `default`'s thresholds does not draw `default`'s own lines. The script adds "and the words say so", and the plan adds "and so is every key with no tuned rule". Sockeye rearing is the exception: at `ec033c70` it is drawn in lakes only, with no size or gradient limit in either bundle, so the sizing method does not reach it. Built from the real bundles, records and thresholds, its row reads "draws rearing in lakes, as link's default does, and none in streams", the opposite of the sentence. The other eight keys drawn as `default` do say their lines differ. Saying "a stream rule on `default`'s thresholds" in the three places fixes it. The key table is right.
  - **Rule:** code-check.md "Documentation Staleness"

- **[severity: fragile]** planning/active/progress.md, Phase 2 — "round 2 found four, three of them inside that fix". `review-round2.md` marks all four as inside the round 1 fix, wholly or in the first of the two places each names.
  - **Rule:** code-check.md "One fact derived twice"

## Checked, with no finding

- The round 2 fix otherwise: the token is accepted on this tree and names 16 paths, R and mgcv. It refuses a tracked change anywhere and an untracked or ignored file under a listed path. `.knw_review_passed()` asks for all three passes on this code and two on this set, and its message names the stages missing. `code` is reused for the HTTP status in `STAGE=readback`, which writes no pass, so nothing is mislabelled.
- Numbers re-derived from the grade tables here: 1,074,054 of 1,921,021 accessible segments graded for bull trout spawning, and 469,172 of 799,926 for grayling rearing. Nearly all the ungraded ones have no size (846,371 of 846,967, and 330,666 of 330,754), as "most of the rest have no channel width" says.
- The key table from the real bundles: 14 rows, bull trout rearing alone drawn as published, upper limits of 100, 40 and 60 m³/s. This run listed all four groups for every species, which changes no word checked here.
- The five curve files match the archive index. The five references agree with progress.md.
- `test-review_grade.R` (15 tests), `test-grade_reference.R` (2), `test-grade_species.R` (8) and `test-receipt.R` (14): none failed, errored or skipped. The full suite was not run.
- Private text: `data-raw/public_sweep.py`'s `tree` and `commits` modes, no hits outside the generated conventions, which it lists and does not fail. This file was untracked when it ran.
