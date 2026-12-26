## Checklist read

- `code-check.md`: the prose of all 14 headings under Mechanisms (table rows and evidence blocks skipped, lines cut at 600 to 900 characters), and 4 headings outside it (Do not edit files a long test run is reading; A preview flag; Documentation Staleness; An assertion that matches an interpolated value). 21 of its 39 headings not read.
- `code-check-r.md`: 15 of 138 headings, each to about 2,600 characters: `load_all()` runs every `.R` file, `data-raw/` loads the source tree, Rscript reads a script as it runs, tests that do not run, testthat's error count, `skip_if_not()`, `system2()`, `function(...)` mocks, `on.exit()`, `$` partial matching, roxygen blocks, tests under `R CMD check`, `expect_message()`, `expect_false(identical())`, `load_all()` and an `Imports:` floor. 123 not read.
- `code-check-shell.md`: 4 of 77 headings (Git plumbing, `git check-ignore`, `aws s3 cp`, a verification command). 73 not read.
- `code-check-spatial.md`: none of 103 headings; the round 3 diff has no spatial code.
- `code-check-python.md`: not read; no Python changed.
- index, diff and changed files read from file (the index in part, as printed headings).

## 1. The 44 inputs again

"Token" is `.knw_review_code()`, now taken at the start and compared again at the end (`.knw_review_code_held()`). "Gate" is `.knw_review_passed()`, now called inside `knw_publish()` on the manifest of the files just written, so a changed part is refused.

| # | input | held now by |
|---|---|---|
| 1 | `R/` | token, both ends |
| 2 | `DESCRIPTION`, `NAMESPACE` | token, both ends |
| 3 | `inst/` | token, both ends. An edit put back before the end is not seen (below). `0326` opens the receipt declaration after its end check: that can change the receipt, not a grade |
| 4 | the text of `0326` | token, both ends |
| 5 | the text of `review_grade_check.R` | token, both ends; as 3 for an edit put back |
| 6 | `tests/testthat/helper*.R` | no longer read: `helpers = FALSE` in both scripts |
| 7 | `.R` and `.rda` at the top of `data/` | refused, tracked or not, at both ends |
| 8 | `.Rprofile`, the user's profile and `.Renviron` | a tracked edit must be committed; the gate for what they change in a set |
| 9 | R, mgcv | token, by version |
| 10 | other packages | gate; `known` compares values |
| 11 | `data/thresholds.csv` | token; its rules held to the records |
| 12 | `data/tune/grade_reference.csv` | token; its table md5s held to the records |
| 13 | `data/archive_index.csv` | token |
| 14 | the tracked grade records | token |
| 15 | an untracked file named like a record | the reference, rule and one-run checks, as before |
| 16 | HEAD and the tree's state | goes in the provenance only |
| 17 | the five curve files | md5 in 13, and their records |
| 18 | the published grade tables | size and md5 in 14 |
| 19 | the two CSVs | read for one build only, and what was built is gated: round 3's second read is gone |
| 20 | the local set and its manifest | gate on the sha256s taken as each part was written. The copies are then read from disk (below) |
| 21 | `review_grade_checks.csv` | out of scope by the brief |
| 22, 23 | `log_recompute`, `log` | the build check |
| 24, 25, 26 | `streams`, `streams_access`, `streams_habitat_<sp>` | groups by the build check; contents by the gate |
| 27, 28 | the logged thresholds and dimensions | the config hash; gate |
| 29 | the flow table and its comment | the comment, against the records; gate |
| 30 | the Freshwater Atlas tables | gate |
| 31 | the walk cache | keyed on the flow load and the walk's md5; gate |
| 32 | the published minimal build (`known`) | its run id, and the sizes, distances and rates it must reproduce |
| 33 | link's bundle files | read at the commit the build logged |
| 34 | link's published export | the one-to-one join when `export` ran; not read again |
| 35 | the manifest already at the target | `knw_publish()`, on tables and schemas |
| 36 | the uploaded set (`readback`) | sha256 against the local copy, which is now the gated one |
| 37 | the public address (`readback`) | must answer 403 |
| 38 | `SCHEMA`, `CONFIG`, `WSG` | the build check; columns of `keys.parquet`, so the gate |
| 39 | `PUBLISH`, `STAGE`, `WORKERS`, `REMOTE`, `LOG`, `LINK_REPO`, connection settings | choose where and how; `LOG` can now fail a run (finding 1) |
| 40 | the grade records (`grade_reference.R`) | tracked, and the test |
| 41 | the grade tables (`grade_reference.R`) | size and md5 in the records |
| 42 | that script and `R/` | its output is tracked, in the token, and `known` holds each rate |
| 43 | duckdb, readr | as 42 |
| 44 | `grade_reference.csv`, read by the test | the test |

**Count: 44 walked.**

- **A grade no check passed reaching the bucket: 0 of 44** from an input that changed between a check and the upload, or during the run that uploads. What is left is not an input changing but the set's own files being rewritten in the seconds between the gate and the last copy, since `aws s3 cp` reads them from disk. Reproduced with the bucket calls mocked: a part rewritten after the gate is sent with another sha256 and no error. It takes a second build in the same checkout during the upload, next to the case the brief puts out of scope, and `STAGE=readback` fails on a mixed copy. Not a finding.
- **A pass naming something it did not run: 1 way left**, an edit made and put back within one run (rows 3 to 5; a branch switched away and back is the same). Reproduced: the walk's SQL was changed, `knw_walk_md5()` read the changed file, the file was put back, and the end check passed. `known` must still reproduce the published distances and rates on that walk, so the harm is small. Not a finding.
- Round 3's findings 1, 2 and 3 are closed for the cases they reproduced.

## 2. Sentences the round 3 diff wrote or changed

**23 checked, 21 true, 2 not** (findings 2 and 3). The earlier review file that the commit also adds was not re-read as claims.

| file | sentences | not true |
|---|---|---|
| `CLAUDE.md` | 1 | 0 |
| `R/publish.R` (roxygen) and `man/knw_publish.Rd` | 4 | 0 |
| `R/review_grade.R` (5 comments, 2 messages) | 7 | 1 (finding 2) |
| `scripts/0326-review-grade.R` | 2 | 0 |
| `data-raw/review_grade_check.R` | 1 | 0 |
| `planning/active/progress.md` | 2 | 1 (finding 3) |
| `planning/active/task_plan.md` | 2 | 0 |
| `tests/testthat/test-review_grade.R` (3 comments, 1 test name) | 4 | 0 |

The three sockeye sentences hold. From the real bundles at `ec033c70`, nine keys are drawn as `default`. Eight have a flow floor in the tuned build and a width floor in `default`'s own. Sockeye rearing has neither, and is `rear_lake_only` in both. "All of them at least partly inside that fix" matches `review-round2.md`. The help page is what roxygen writes from the source.

## 3. The new code, and its guards removed one at a time

Each was changed in a scratch worktree and `test-review_grade.R` run (16 tests, none failing or skipped before).

| change | result |
|---|---|
| the `gate` call removed from `knw_publish()` | red |
| the `gate` call moved after the uploads | red |
| `.knw_review_code_held()` never refuses | red |
| the `data/` refusal removed | red |
| `helpers = FALSE` dropped from `0326` | red |
| `helpers = FALSE` dropped from the check script | red |
| the gate also called with `s3 = NULL` | **green** |
| `0326` no longer hands `knw_publish()` its gate | **green** |
| the end check dropped from `0326` | **green** |
| the end check dropped from the check script | **green** |

So every guard has a test, and no test sees that the two scripts use them. The code as written is right, so this is an answer to the question asked and not a finding. The one that matters is the second green row: without that line every set uploads unchecked and the suite stays green. `task_plan.md`'s "the refusals each by a test that fails with the refusal removed" is true of the functions, not of these calls.

## Findings

- **[severity: fragile]** R/review_grade.R:361 and :375-377, data-raw/review_grade_check.R:210, scripts/0326-review-grade.R:226 — **a defect inside a round 3 fix.** The end check calls `.knw_review_code()` again, and that refuses any uncommitted change to any tracked file in the repo, not only to what the run reads. So a run that did everything right is refused at its end by an unrelated edit. Reproduced twice in a scratch worktree: a line added to `planning/active/progress.md` after the start gives "the tree holds changes no commit has, so a run could not name its code"; the same line committed is accepted. A tracked `LOG` does the same with no one touching anything, because the check script appends to it as it runs: a second check logged to a file already committed (Phase 3 commits its log) does all its work, then stops with no pass recorded. This is likely in practice: `task_plan.md` was edited in this checkout while this review ran, and `.knw_review_code()` refused the tree for it. It fails on the safe side and costs a rerun. At the end, ask only about the listed files and `data/`, and leave the whole-tree rule to the start.
  - **Rule:** code-check.md "A guard that fails toward pass" (its paragraph "Where the guard sits": a clean-tree check placed after the run writes its own logs)

- **[severity: fragile]** R/review_grade.R:346-348 — **half of round 3's finding 4 is still there.** The sentence now separates the two scripts correctly, but still reads "What they read that is not tracked is held elsewhere:" over a list that omits two things: link's published export, which `STAGE=export` reads and only its join holds, and link's bundle files, which `0326` reads at the commit the build logged. The export is the one untracked input nothing pins, so the comment should name it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** planning/active/progress.md, Phase 2 — "round 3 ... found six, fixed by gating the upload inside `knw_publish()` on the files it sends and by asking the token again at a run's end". Those two fix two of the six (findings 3 and 2). Finding 1 was fixed by `helpers = FALSE` and the `data/` refusal, and the other three by rewording.
  - **Rule:** code-check.md "Documentation Staleness"

## Checked, with no finding

- The `data/` refusal's pattern misses four spellings `load_all()` loads: `.Rda`, `.RDa`, `.Rdata` and `.rData` (`test-data-dir.R` has the full pattern). Reproduced with an untracked `data/zz.Rda` holding its own `knw_grade_species()`: the token was given, and the function the scripts call was still the package's. Such objects reach only the lazy-data environment, and `DESCRIPTION` declares no `LazyData`, so nothing a run uses can change. Every `.R` spelling, which does run code, is refused.
- `gate` is the last argument, so no positional caller moves, and the other three scripts that call `knw_publish()` pass none. It is given the manifest in memory, and the set token from it equals the one from the JSON the checks read (tested).
- `code` is reused for the HTTP status in `STAGE=readback`, which reaches neither the end check nor a pass.
- `test-publish.R` (7 tests), `test-receipt.R` (14), `test-data-dir.R` (2) and `test-grade_reference.R` (2): none failed, errored or skipped. The full suite was not run, and no database was used.
- Private text: `data-raw/public_sweep.py`'s `tree` and `commits` modes, no hits outside the generated conventions, which it lists and does not fail. This file was not yet written when it ran.
