# Code-check round 3, branch for #474: enumeration

## Checklist read

- index: in full
- code-check-python.md: in full
- code-check-r.md: read "Tests that silently do not run"; "testthat counts an uncaught error under `error`, not `failed`"; "`expect_false(identical(x, y))` cannot fail when the two are different types"; "`tolerance` in testthat is RELATIVE, so it pins a published figure far more loosely than it looks"; "Under `R CMD check`, tests run from a temp dir against the INSTALLED package"; "Numeric routines that err at their edge, and `round()`"; "A range total taken as the difference of two large running totals loses the small ranges"; "`expect_gt()` and friends take no `info` argument"; "Rscript reads a script as it runs, so never edit a script while a run of it is in flight" (the longest three in part). 127 of 136 not read.
- code-check-shell.md: none of 77 read (no shell in the diff)
- code-check-spatial.md: none of 101 read (nothing spatial in the diff)
- code-check.md: the prose of all 14 headings under Mechanisms, tables skipped; also "Documentation Staleness" and "An assertion that matches an interpolated value cannot see the claim around it". The other 23 not read.

R/tune_score.R was read from line 190 to 509 and the prose files in their changed parts. The two run logs were searched, with their heads and tails read.

index, diff and changed files read from file

## Enumeration

**The set: 139 claims**, taken from every sentence, comment, table row, test title and ticked box the branch added or changed, and the copies found elsewhere. 11 are false, in five findings. "Made-up" means simulated visits; "probe" means rerun in this round on a copy of the branch. In task_plan.md only the problem statement and the ticked boxes are judged.

**1. NEWS, code comments, tests, research, article**

| # | where | claim | measured on | checked by | verdict |
|---|---|---|---|---|---|
| 1 | NEWS.md:3 | the scorer drops a log area of one value per group, whatever the values | code; draws of 4,000 to 400,000 visits | probe: dropped in every draw, noise at most 5.0e-12 | holds |
| 2 | NEWS.md:3 | before, a term was constant only when exactly zero was left, which rounding prevents for most values | old line put back | probe: powers of two and 0 dropped, others kept | holds |
| 3 | NEWS.md:3 | it stayed with an arbitrary coefficient and #203's check did not see it | old line put back | coefficients -0.43 to 0.02, `fallback` FALSE | holds |
| 4 | NEWS.md:3 | now compares what is left with the size before | code | lines 378-379 | holds |
| 5 | NEWS.md:3 | no published score or pick changes | seven DEV tables, main seed | logs; the folds cannot hold a constant log area (row on findings:88) | holds |
| 6 | NEWS.md:3 | no fold of the published run holds such a log area | tuning population | recomputed: one constant group of 63 in coho, none in the other keys | holds |
| 7 | R/tune_score.R:324 | a column constant within every group is one of these | the nuisance column of the sentence before | code 424-432; a penalised one is covered at 332, the rule at 420 | holds, as said of nuisance columns |
| 8 | R/tune_score.R:325 | leaves rounding error rather than zero unless every value is zero or a power of two | made-up data of 4,000 visits | probe on small fits: exactly zero in 94 % of fits of 8 visits, 56 % of 20, 8.5 % of 40 | **false** as a universal; holds at 200 visits and up (finding 4) |
| 9 | R/tune_score.R:326 | taken as zero when what is left is no more than `tol` of its weighted norm before | code | line 379; the two terms add to the norm before | holds |
| 10 | R/tune_score.R:327 | the QR alone cannot tell: it judges against the norm on entry, already projected | `.lm.fit()` | tolerance line removed: 15 expectations fail | holds |
| 11 | R/tune_score.R:328 | in fits to 400,000 made-up visits in two groups the error reached 5e-12 | over the fit's steps | probe, 3 draws: 5.0e-12 | holds |
| 12 | R/tune_score.R:329-333 | the ridge text, rewrapped | unchanged | read against 338-345, 380-383 | holds |
| 13 | R/tune_score.R:358 | `tol` is the size for both QRs, `glm.fit()`'s at this `epsilon`, and the projection | code | min(1e-7, 1e-8/1000) = 1e-11; used at 379, 384, 428 | holds |
| 14 | R/tune_score.R:377 | the squared norm left and, with the means' share added back, the one before | code | algebra; round 2 measured it | holds |
| 15 | tests/testthat/test-tune_score.R:373 | area constant per group is an unpenalised column that is a combination of the groups | the fixture | `fallback_cols` names it | holds |
| 16 | tests/testthat/test-tune_score.R:374 | logs of areas leave rounding error; powers of two leave exactly zero | the fixture, 400 visits | old line put back: only the logs case fails | holds |
| 17 | tests/testthat/test-tune_score.R:386 | with no prior the dense fit is the same model and scores the fold | the fixture | 190 expectations, 0 failed | holds |
| 18 | tests/testthat/test-tune_score.R:391 | title: constant by its size before, not by zero | code | 4 fail with the tolerance unsquared | holds |
| 19 | tests/testthat/test-tune_score.R:412 | one visit off by 1e-4 is kept | the fixture, 600 visits in 10 groups | passes; at 4,000 visits the smallest size is 2.7e-9 | holds |
| 20 | tests/testthat/test-tune_score.R:418 | a rule in for whole groups and one visit of another | the fixture | kept; the whole-group rule is `NA` | holds |
| 21 | tests/testthat/test-tune_score.R:425 | every column constant and no prior row: nothing left to fit, log_area still named | the fixture | 6 fail with the old `dropped` line | holds |
| 22 | tests/testthat/test-tune_score.R:434 | title: with area varying in held-out groups only, both fits score the same | the fixture, no prior | passes; 1 fails with the tolerance line removed | holds |
| 23 | research/bayesian_alignment.md:3 | verified 2026-12-22: fallback re-read, the scorer's lines current | file | every `R/tune_score.R:<line>` lands on its code | holds |
| 24 | research/bayesian_alignment.md:4 | 2026-12-20, #203: the three choices re-read | carried over | unchanged fact | holds |
| 25 | research/bayesian_alignment.md:107 | that is a check: under the prior such a fold stops, naming fold and column | code | lines 291-295 | holds |
| 26 | research/bayesian_alignment.md:108 | the absorbed fit finds such a column by its size once the means are out, against before | code | line 379 | holds |
| 27 | research/bayesian_alignment.md:109 | from 0.18.0 until #474 it looked for exactly zero | old code | the diff; old line put back | holds |
| 28 | research/bayesian_alignment.md:109 | which rounding leaves only where every group's value is zero or a power of two | 4,000 visits | as the row on the code comment | **false** as a universal (finding 4) |
| 29 | research/bayesian_alignment.md:110 | a constant log area was kept with an arbitrary coefficient and the check said nothing | old line put back | probe | holds at the tuning's sizes |
| 30 | research/bayesian_alignment.md:111 | no fold of the published run holds one | tuning population | recomputed | holds |
| 31 | research/bayesian_alignment.md:111 | of the groups the seven keys model, one coho group has a single area | tuning population | recomputed: 5 visits, all 400 m2 | holds |
| 32 | research/bayesian_alignment.md:112 | on the main folds log area, data set and era keep at least 0.14 of their size | visits weighted alike | rerun over the fit's own steps: 0.119, 0.137 and 0.070 in three keys | **false** on the size the paragraph defines (finding 1) |
| 33 | research/bayesian_alignment.md:308 | such a fold stops the run, so no fold is scored without its prior | code | 291-295 | holds |
| 34 | research/bayesian_alignment.md:308 | for any log area constant within the groups from #474 | code; made-up data | probe | holds |
| 35 | research/bayesian_alignment.md:308 | before it, only where rounding left exactly zero | old code | probe | holds |
| 36 | research/bayesian_alignment.md:306,307,311,312 | four moved line numbers | file | 465, 452, 498, 505 hold the code named | holds |
| 37 | vignettes/tuning-bayesian-practice.Rmd:312 | a run stops if a fold under the prior would be sent there, so that rests on a check | code | 291-295 | holds |
| 38 | vignettes/tuning-bayesian-practice.Rmd:313 | the published tables predate it | records | the published run is of November, the guard 0.18.0 | holds |

**2. planning/active/findings.md**

| # | where | claim | measured on | checked by | verdict |
|---|---|---|---|---|---|
| 39 | findings.md:1-15 | title, issue context, the plan's two boxes | quoted original issue | accepted as quoted | record |
| 40 | findings.md:17 | the issue's one comment is the claim | issue | one comment; its text not read again | holds as to the count |
| 41 | findings.md:21 | compares today's fit with a copy that zeroes at 1e-11; 4,000 visits in 10 groups | probe | same design rerun | holds |
| 42 | findings.md:26 | power of two: dropped, falls back, 0 | made-up | probe | holds |
| 43 | findings.md:27 | log(runif()), no prior: kept, then dropped | made-up | behaviour reproduced; the exact -0.175 needs its seed | holds |
| 44 | findings.md:28 | the same under the prior | made-up | behaviour reproduced | holds |
| 45 | findings.md:29 | rule in for whole groups: dropped, the same, 0 | made-up | probe | holds |
| 46 | findings.md:30 | whole groups and one visit: kept, 3.5e-4 | made-up | probe: kept at -10.5, 3.4e-4 | holds |
| 47 | findings.md:32 | on ordinary data the two fits are `identical()` | made-up | 60 fits, with and without the ridge: all identical | holds |
| 48 | findings.md:32 | the other coefficients agree to 1e-15 | made-up | 4e-16 at most | holds |
| 49 | findings.md:33 | 200 fits, 0.66 s and 0.75 s | timing | not timed, as asked | not checkable |
| 50 | findings.md:34 | the kept coefficient is not near zero; its size is arbitrary | two fits | 300 draws: -0.43 to 0.02, 13 % within 0.05 of zero | holds as arbitrary |
| 51 | findings.md:35 | a held-out group's intercept takes the column up, so scores agree | code; one fit | by reading 306-309 | holds |
| 52 | findings.md:36 | with log area varying in the held-out groups 720.6 against 720.7 | one fit | the new test shows the effect; the figures need the seed | holds in kind |
| 53 | findings.md:38 | 219 groups; one value in 5, one with several visits | published evidence, visits with an area | recomputed: 219 of 220 groups have an area; 5; 1 | holds |
| 54 | findings.md:39 | 4 of 206 in the tuning's population, one among coho's 63 (5 visits, 400 m2) | tuning base | recomputed | holds |
| 55 | findings.md:40 | the other 62 vary, so no training set is all constant | tuning population | recomputed | holds |
| 56 | findings.md:41 | only log area can be affected; the others are 0 or 1 and project exactly | code | probe: a 0/1 column constant within the groups leaves exactly 0 | holds |
| 57 | findings.md:46-48 | workers run the installed package; with R_LIBS the checkout's | probe of the plan | proof log | holds |
| 58 | findings.md:49-51 | at rank 0 nothing is marked dropped; today's code the same for powers of two | code | the old line fails 6 expectations | holds |
| 59 | findings.md:52 | off by 1e-4 the squared form keeps, the unsquared drops | made-up | 4 expectations fail | holds |
| 60 | findings.md:57 | cost +3.1 % and -1.9 %, inside the noise | timing | not timed, as asked | not checkable |
| 61 | findings.md:58 | on both, the two fits are `identical()` | made-up | as row on :32 | holds |
| 62 | findings.md:59 | noise over the fit's steps: 8e-15, 4.8e-14, 3.8e-14, 5.1e-12 | 6 draws each | 7.4e-15, 4.9e-14, 3.5e-14, 5.0e-12 | holds |
| 63 | findings.md:61 | a first probe drew random weights and gave 3e-14 at most, too low | record | round 1 measured the same | holds |
| 64 | findings.md:62 | the review's larger figures were the nearer ones; the tolerance must not be tightened | record | 5e-12 against 1e-11 | holds |
| 65 | findings.md:63 | the old code dropped those whose every value is zero or a power of two | 4,000 visits | as the row on the code comment | **false** as a universal (finding 4) |
| 66 | findings.md:63 | 1 to 10, or 0.75 to 6, were kept | 4,000 visits | probe: kept | holds |
| 67 | findings.md:65 | 1e-4 off starts at 2e-7 to 4e-7 and falls to 2.7e-9 over 30 draws, kept | one visit of 4,000 | 2.3e-7 to 4.4e-7; 2.7e-9; 0 of 30 dropped | holds |
| 68 | findings.md:66 | one 1e-7 off starts above the tolerance and falls below it, so it is dropped | round 2, a visit with no detection | no detection: 15 of 15 dropped; a detection: 0 of 15 | **false** for a visit with a detection (finding 2) |
| 69 | findings.md:67 | as the plan accepts | task_plan:40 | read | holds |
| 70 | findings.md:68 | 15, 4 and 6 expectations fail | the test file | mutated copies: 15, 4, 6 | holds |
| 71 | findings.md:69 | `<` for `<=` changes nothing | the test file | mutated copy: 0 fail | holds |
| 72 | findings.md:70 | 67 files, 3,721 expectations, 0 failed, 3 skipped | suite logs | summed: 3,721, 0, 3; 67 test files | holds |
| 73 | findings.md:72 | no published fold holds a constant column | log area, data set and era | recomputed; the rule's column is set aside at :86 | holds |
| 74 | findings.md:74 | the tuning's population, group counts equal the summaries', unweighted | code | recomputed | holds |
| 75 | findings.md:78-84 | BT rear: 76, 0, 0.188 | unweighted, main folds | recomputed, the same | holds |
| 76 | findings.md:78-84 | BT spawn: 22, 0, 0.141 | unweighted, main folds | recomputed, the same | holds |
| 77 | findings.md:78-84 | CH rear: 45, 0, 0.192 | unweighted, main folds | recomputed, the same | holds |
| 78 | findings.md:78-84 | CO rear: 63, 1, 0.201 | unweighted, main folds | recomputed, the same | holds |
| 79 | findings.md:78-84 | GR rear: 27, 0, 0.177 | unweighted, main folds | recomputed, the same | holds |
| 80 | findings.md:78-84 | ST rear: 11, 0, 0.227 | unweighted, main folds | recomputed, the same | holds |
| 81 | findings.md:78-84 | WCT rear: 6, 0, 0.181 | unweighted, main folds | recomputed, the same | holds |
| 82 | findings.md:86 | the rule's column is not in it: a whole-group rule goes to 0, which both fits drop | code | probe: `NA`, `fallback` FALSE | holds |
| 83 | findings.md:88 | a fold of any seed or of the nested check trains on more than one group, so none is constant | population | the smallest key has 6 groups and at least 3 train; at most one group is constant | holds |
| 84 | findings.md:92 | six workers each, 4.7 and 5.4 min, the workers shown to run the branch | run logs, proof log | read | holds |
| 85 | findings.md:93 | 50,439 rules in seven keys, largest difference 0, picks the same from both starts | comparison logs | 8,385 + 7,095 + 6,149 + 6,622 + 7,740 + 7,224 + 7,224; all zero; four picks each | holds |
| 86 | findings.md:94 | no key stopped at the smoke run | run logs | no failure line | holds |
| 87 | findings.md:98 | `.lm.fit()` compares with the norm on entry, already projected | code | as above | holds |
| 88 | findings.md:99 | stops under a finite prior, refits dense under none | code | 291-299 | holds |
| 89 | findings.md:99-101 | the smoke run covers the main seed's five folds; another fold could stop a run later | code | read | holds |
| 90 | findings.md:102 | the research file names lines and the check holds them; no test does | tests | no test names the file | holds |
| 91 | findings.md:104 | the evidence's md5s match; the DEV run can be made here | md5s | three tables equal all seven summaries' field | holds |
| 92 | findings.md:106 | no open issue or pull request names `tune_score` | a GitHub search | the bodies read: five open issues name it | **false** (finding 5) |

**2. planning/active/progress.md**

| # | where | claim | measured on | checked by | verdict |
|---|---|---|---|---|---|
| 93 | progress.md:5-7 | explored, branched, scaffolded | git log | read | holds |
| 94 | progress.md:8 | two blockers and six gaps; #496 filed | review-plan.md | B1, B2, G1 to G6 | holds |
| 95 | progress.md:9 | parked 2026-12-21, resumed 2026-12-22 | commits | read | holds |
| 96 | progress.md:11,13 | of the plan's files only NEWS.md had moved | git diff from the park to the merged main | only NEWS.md | holds |
| 97 | progress.md:14-15 | tolerance, `dropped` line, tests, comment | commit 823bf2eb | read | holds |
| 98 | progress.md:19 | both runs on 823bf2eb in a library of its own; seven of seven the same | logs | read; later commits change only comments in R/ | holds |
| 99 | progress.md:25-26 | the research file, the article, NEWS, the issue's body | commit 8e82bce8, GitHub | live body equals the copy | holds |

**2. planning/active/task_plan.md: the problem statement and the ticked boxes**

| # | where | claim | measured on | checked by | verdict |
|---|---|---|---|---|---|
| 100 | task_plan.md:4 | projects to exactly zero only when zero or powers of two | 4,000 visits | as the row on the code comment | **false** as a universal (finding 4) |
| 101 | task_plan.md:32 | ticked: the #203 test in two cases, comment corrected | commits and logs | test file | done |
| 102 | task_plan.md:35 | ticked: the five direct-fit cases, none with `workers` | commits and logs | test file: all present | done |
| 103 | task_plan.md:43 | ticked: the tolerance in squares, `tol` a local | commits and logs | code 360, 379 | done |
| 104 | task_plan.md:54 | ticked: the `dropped` line | commits and logs | code 387 | done |
| 105 | task_plan.md:57 | ticked: the comment, with why not tightened | commits and logs | code 324-329 | done |
| 106 | task_plan.md:59 | ticked: each part put back, a case fails | commits and logs | 15, 4, 6 reproduced | done |
| 107 | task_plan.md:61 | ticked: timed and recorded | commits and logs | findings:57; not timed again | done |
| 108 | task_plan.md:62 | ticked: suite in shards, lintr on the two files | commits and logs | suite and lint logs | done |
| 109 | task_plan.md:70 | ticked: evidence copied, md5s held | commits and logs | md5s equal; no symlink | done |
| 110 | task_plan.md:73 | ticked: workers proved to run the branch, logged | commits and logs | proof log | done |
| 111 | task_plan.md:90 | ticked: seven comparisons, all the same | commits and logs | seven logs | done |
| 112 | task_plan.md:101 | ticked: 7 of 7 picks kept, no stop, logs committed, no home path | commits and logs | 2 of 2 and 5 of 5; no local path found | done |
| 113 | task_plan.md:106 | ticked: the row, the paragraph, the anchors | commits and logs | read | done |
| 114 | task_plan.md:110 | ticked: the article's sentence with `issue()` | commits and logs | read | done |
| 115 | task_plan.md:113 | ticked: NEWS heading and bullet, DESCRIPTION alone | commits and logs | diff | done |
| 116 | task_plan.md:115 | ticked: the issue's body corrected | commits and logs | live body | done |
| 117 | task_plan.md:117 | ticked: the alignment check after the last edit, both exit 0 | commits and logs | logs equal a run made after round 2's edit; quote lines still land | done |
| 118 | task_plan.md:79 | ticked: two runs side by side, own `DEV_DIR` | logs | done with six workers, not the seven written; findings:92 says six | done |

**3. The issue body**

| # | where | claim | measured on | checked by | verdict |
|---|---|---|---|---|---|
| 119 | issue body:1 | the prior's fallback fires when the fit meets a column constant within every group | log area | a whole-group rule: `fallback` FALSE; a penalised data-set column: 0, `fallback` FALSE | **false** for two kinds of column (finding 3) |
| 120 | issue body:1 | if never: a fold whose groups each hold one value of a term is fitted with an arbitrary coefficient on it, the guard silent | log area | old fit, data-set column constant within the groups: dropped and `fallback` TRUE with no prior, 0 under the prior | **false** for a data-set or era term (finding 3) |
| 121 | issue body:1 | no published fold is one, so no published score is affected | population; DEV | recomputed | holds |
| 122 | issue body:5 | treats a column as constant when the projection is zero | old code | read | holds |
| 123 | issue body:5 | exactly zero only when every value is zero or a power of two | 4,000 visits | as the row on the code comment | **false** as a universal (finding 4) |
| 124 | issue body:5 | otherwise kept, and the dense fallback not taken; on the published run the guard never fired | old code, logs | probe; read | holds at the tuning's sizes |
| 125 | issue body:7 | its size is arbitrary, not small (-0.14 to -0.18 on made-up data) | the two fits tabled at findings:27-28 | 300 draws at the same size: -0.43 to 0.02, 23 % inside the range, 13 % within 0.05 of zero | **false** as a range (finding 3) |
| 126 | issue body:7 | the intercept takes it up; else it moves the held-out score | code | the third test | holds |
| 127 | issue body:7 | one coho group; no training set only of such groups | population | recomputed | holds |
| 128 | issue body:11 | relative tolerance, test, all-zero fit marks its columns | code | done | holds |
| 129 | issue body:12 | the DEV run; workers load the installed package | logs | done | holds |

**4. Copies elsewhere of what the branch changed**

| # | where | claim | measured on | checked by | verdict |
|---|---|---|---|---|---|
| 130 | R/tune_score.R:55-59, man/knw_tune_score.Rd:47-51 | falls back where a nuisance level is a combination of groups, with no prior only | code | 291-299; leaves log area unnamed, as before the branch | holds |
| 131 | R/tune_score.R:53-55 and its .Rd | the two fits give the same coefficients and deviances | code | now also with a constant log area and no prior | holds |
| 132 | R/tune_score.R:273-276 | falls back where the two would drop different columns, with no prior only | code | read | holds |
| 133 | R/tune_score.R:289-290, 292-294 | the comment and the stop message | code | read | holds |
| 134 | R/tune_score.R:420-423 | which dropped columns the dense fit keeps | code | read | holds |
| 135 | research/bayesian_alignment.md:35, 105, 326 | a run stops if the scorer would drop its prior; the fallback is guarded | code | read | holds |
| 136 | vignettes/tuning-bayesian-practice.Rmd:452 | a run stops if the scorer would fit a fold without its prior, from 0.18.0 | code | true before and after: the kept column was still fitted under the prior | holds |
| 137 | NEWS.md:24 | under the prior a fold the absorbed fit would hand over stops | 0.18.0 | read | holds |
| 138 | inst/method/settings.csv:37, data-raw/tune_score_nested_check.R:7,12 | the `fit` setting; the guard's verdict in the harness | code | read | holds |
| 139 | CLAUDE.md, README.md, scripts/, scripts/README.md | no copy of the fact | search of the fact's words | none found | none |

**The code, read again.** No defect found. The changed lines do what the comment says, 60 ordinary fits gave `identical()` results on the old and new code, and the test file passes (190 expectations) and fails when each part of the change is taken out (15, 4 and 6). No local path was found in the new logs, and the repo's own sweep of tracked files reports no hits.

**Not checked:** the two timings, exact figures that need the planning probe's seeds, the quotes against their PDFs, and any platform but this one.

## Findings

All five are false statements in the prose or a comment. The first four take a measurement on one basis as true of another. None changes a result.

- **[severity: fragile]** research/bayesian_alignment.md:112 — "on the main folds the log-area, data-set and era columns keep at least 0.14 of their size" is false for the size the paragraph has just defined, which is the one the fit compares. The figure was measured with every visit weighted alike (the findings file says "unweighted"). The fit weights the visits, differently at each step. Rerun on the same evidence and main folds, under the prior, with no rule and with a gradient limit of 10.49 %:

  | key | unweighted, as tabled | smallest over the fit's steps | column |
  |---|---|---|---|
  | BT rear | 0.188 | 0.179 | log area |
  | BT spawn | 0.141 | 0.119 | log area |
  | CH rear | 0.192 | 0.181 | log area |
  | CO rear | 0.201 | 0.197 | log area |
  | GR rear | 0.177 | 0.137 | log area |
  | ST rear | 0.227 | 0.070 | data set |
  | WCT rear | 0.181 | 0.175 | log area |

  The conclusion stands, since all are far above 1e-11. Say "with every visit weighted alike", or give the fit's own figure (at least 0.07 for the two rules tried). The table in planning/active/findings.md is labelled unweighted and is right.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** planning/active/findings.md:66 — "One 1e-7 off starts above the tolerance and falls below it (review round 2), so it is dropped" is true only when the visit has no detection. Round 2 measured that case alone and said so; the fix dropped the condition. Measured at 4,000 visits in 10 groups, 15 draws each:

  | the visit off by 1e-7 | first step | smallest over the steps | dropped |
  |---|---|---|---|
  | no detection | 2.4e-10 to 2.8e-10 | 7.7e-12 to 8.9e-12 | 15 of 15 |
  | detection | 3.9e-10 to 4.3e-10 | 2.9e-11 to 3.3e-11 | 0 of 15 |

  Add "at a visit with no detection".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** issue body:1 and :7 — the body still says of any column what holds for log area alone, the slip round 1 corrected in NEWS.md and research/bayesian_alignment.md.
  - Line 1, "a fold whose training groups each hold one value of a term is fitted with an arbitrary coefficient on it, and the guard ... stays silent": the data-set and era terms are 0 or 1, so the old code already handled them. A data-set column constant within the groups was dropped, with `fallback` TRUE, under no prior, and got 0 under the prior.
  - Line 1, "the prior's fallback fires when the fixed-effects fit meets a column that is constant within every group": it does not for a rule in for whole groups, nor for a data-set or era column under the prior (`fallback` FALSE for both, on the new code). Both sentences hold if they say log area.
  - Line 7, "arbitrary, not small (-0.14 to -0.18 on made-up data)": the range is the two fits tabled in the findings file. Over 300 data sets of the same size the coefficient ran from -0.43 to 0.02; 23 % fell inside that range and 13 % were within 0.05 of zero. "Arbitrary" holds; the range and "not small" do not.
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness" ; code-check.md "A fixture that cannot reach the failure mode"

- **[severity: fragile]** R/tune_score.R:325, research/bayesian_alignment.md:109, planning/active/findings.md:63, planning/active/task_plan.md:4 and issue body:5 — "rounding error rather than zero unless every value is zero or a power of two" (or "only where", "only when") was measured at 4,000 visits and is false for small fits, where the rounding can cancel in every group. The old code dropped a log area drawn as `log(runif())` in this share of 200 fits: 94 % at 8 visits in 2 groups, 56 % at 20 in 2, 8.5 % at 40 in 4, none at 100 in 5 (1.5 % for whole-number values), none from 200 up. The tuning's fits are larger, and the new code is right either way, so this misleads only a reader who builds a small example. NEWS.md has it right: "which rounding prevents for most values". One qualifier ("almost always") in each copy does it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** planning/active/findings.md:106 — "No open issue or pull request names `tune_score`" is false. Read from the issue bodies, five open issues name it: #474 itself, #496, #139 (`R/tune_score.R` for all three), #348 and #349 (only inside the name of a nested-check log). GitHub's search for `tune_score` returns nothing, not even #474, so an empty search is not evidence here. No open pull request names it. None of the five competes with this change; correct the sentence or cut it.
  - **Rule:** code-check.md "The probe is broken before the world is"
