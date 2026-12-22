# Code-check round 4, branch for #474: enumeration of round 3's fixes

## Checklist read

- index: in full, through the project instructions, which hold the same lines (compared by script: 745 of 745 lines identical)
- code-check-python.md: in full (no Python in the diff)
- code-check-r.md: in full, "testthat counts an uncaught error under `error`, not `failed`" (to its last evidence lines), "Rscript reads a script as it runs, so never edit a script while a run of it is in flight", "A range total taken as the difference of two large running totals loses the small ranges" and "Numeric routines that err at their edge, and `round()`"; in part, "Tests that silently do not run", "`expect_gt()` and friends take no `info` argument", "Under `R CMD check`, tests run from a temp dir against the INSTALLED package", "`expect_false(identical(x, y))` cannot fail when the two are different types" and "`tolerance` in testthat is RELATIVE, so it pins a published figure far more loosely than it looks". The other 127 of 136 not read.
- code-check-shell.md: none of 77 read (no shell in the diff)
- code-check-spatial.md: none of 101 read (nothing spatial in the diff)
- code-check.md: the prose of all 14 headings under Mechanisms, tables skipped, and "Documentation Staleness". The other 24 not read.

Of the code and prose, round3_fix.diff, the issue body, NEWS.md's new bullet, findings.md, progress.md and task_plan.md were read whole; R/tune_score.R from line 190 to 470, the tests from 365 to 470, and the research file and the article at the passages listed below. The branch's older run logs were not read again.

## Enumeration

**The set: 85 rows** (23 from round 3's fix, 13 from the issue body, 11 places round 3 marked false, 38 for the remaining copies, a row holding neighbouring sentences that state one fact). **82 hold and 3 are false, all three in `planning/active/task_plan.md`.** Nothing round 3's fix wrote is false, nothing in the issue body is false, and all 11 places are mended or gone.

"Probe" means run in this round on a copy of the branch, on made-up visits, with the fit from before the change beside the new one. "Round 3" means that round's measurement, not repeated; the code it was made on is unchanged.

**1. Every sentence of round 3's fix**

| # | where | claim | checked by | verdict |
|---|---|---|---|---|
| 1 | R/tune_score.R:324 | a column constant within every group is one of these (a nuisance column that is a combination of the groups) | code 424-433 | holds |
| 2 | R/tune_score.R:325 | taking the group means out mostly leaves rounding error, not zero | probe: 4,000 visits, four sets of values other than powers of two, 0 of 80 fits left zero; 20 visits, 85 of 200 did | holds, as "mostly" |
| 3 | R/tune_score.R:325-326 | taken as zero when what is left is no more than `tol` of its weighted norm before | code 378-379 | holds |
| 4 | R/tune_score.R:326-327 | the QR alone cannot tell: it judges against the norm on entry, already projected | probe: the old fit kept it in the same 80 of 80 | holds |
| 5 | R/tune_score.R:327-328 | in fits to 400,000 visits in two groups the error reached 5e-12 | probe: 4.7e-12 in 4 draws; round 3 5.0e-12 | holds |
| 6 | R/tune_score.R:328-333 | the ridge text, rewrapped | same words as before; code 336-345, 380-383 | holds |
| 7 | planning/active/findings.md:63 | the old code dropped those where rounding cancelled in every group | probe: in 400 small fits, dropped exactly when a step left zero | holds |
| 8 | planning/active/findings.md:63-64 | at 4,000 visits it dropped powers of two and zero, and kept 1 to 10, or 0.75, 1.5, 3, 5 and 6 | probe, 20 fits each: 20 of 20 and 0 of 20 | holds |
| 9 | planning/active/findings.md:64 | those are dyadic, the issue's word | arithmetic | holds |
| 10 | planning/active/findings.md:64-65 | 3, 5, 6 and 7 dropped in 48 of 100 fits of 20 visits, 0 of 100 at 100 | probe, same seeds: 48 and 0; other seeds: 37 and 0 | holds |
| 11 | planning/active/findings.md:66-67 | 1e-4 off at one visit of 4,000: starts at 2e-7 to 4e-7, falls to 2.7e-9, kept | probe, 80 draws: 2.3e-7 to 4.4e-7; 2.7e-9; none dropped | holds |
| 12 | planning/active/findings.md:67-68 | 1e-7 off: dropped with no detection there, kept with one | probe: 40 of 40 dropped (least 6e-12 to 9e-12), 0 of 40 (least 2.8e-11) | holds |
| 13 | planning/active/findings.md:107 | no open pull request names `tune_score` | the three open ones: title, body and file list | holds |
| 14 | planning/active/findings.md:107 | five open issues do: this one, #496, #139, #348, #349 | every open issue's title and body: those five | holds |
| 15 | planning/active/findings.md:107 | none competes with this change | the passages naming it | holds |
| 16 | planning/active/findings.md:108 | a GitHub search for the word returns nothing, so the first reading was wrong | the search: 0 issues, 0 pull requests | holds |
| 17 | planning/active/task_plan.md:4 | exactly zero only where rounding cancels, as it does for powers of two | rows 7 and 8 | holds |
| 18 | planning/active/task_plan.md:4-6 | otherwise noise is left, the column is kept with an arbitrary coefficient and the guard does not fire | probe: the old code scored such a fold under the prior, coefficient -0.14 | holds |
| 19 | research/bayesian_alignment.md:108-109 | the absorbed fit finds such a column by its size after, against before | code 378-379 | holds |
| 20 | research/bayesian_alignment.md:109-110 | from 0.18.0 until #474 it looked for exactly zero, which rounding mostly prevents | old code; row 2 | holds |
| 21 | research/bayesian_alignment.md:110-111 | such a log area could be kept, with an arbitrary coefficient, and the check said nothing | row 18 | holds |
| 22 | research/bayesian_alignment.md:111-112 | no published fold holds one: one coho group was fished over a single area throughout | round 3, recomputed there on the published evidence | holds |
| 23 | scripts/logs/habitat/20261222_bayesian_alignment_check.txt | the lines of 17 quotes | each line opened: 14 start the quote, 3 are the paragraph a quote sits in | holds |

**2. The issue body** (the live body equals the copy, a last blank line apart)

| # | where | claim | checked by | verdict |
|---|---|---|---|---|
| 24 | line 1 | under the prior such a fold stops and is named, rather than fitted with an arbitrary coefficient | probe through the scorer: new code "fold 1: log_area is a combination of the groups"; old code scored it | holds. Where every group shares the same one area the term is left out before the fit, so nothing stops and nothing arbitrary is fitted |
| 25 | line 1 | if never, the guard mostly stays silent on such a fold | rows 2 and 18 | holds |
| 26 | line 1 | no published fold is one, so no published score is affected | round 3; the comparison logs | holds |
| 27 | line 5 | treats a column as constant when the projected column is zero | old code | holds of the code before |
| 28 | line 5 | rounding mostly leaves a little noise, so it is kept and the dense fit is not taken | rows 2 and 4 | holds |
| 29 | line 5 | data-set, era and rule columns are 0 or 1 and project exactly, so this concerns the log area | probe: a 0/1 constant dropped by the old code in 20 of 20 | holds |
| 30 | line 5 | found while measuring #203; the guard never fired on the published run | round 3 | holds |
| 31 | line 7 | one rounding error over another, so its size is arbitrary | probe: -0.51 to 0.06 over 80 fits | holds |
| 32 | line 7 | a held-out group's intercept takes it up where constant there too | code 306-309 | holds |
| 33 | line 7 | else it moves the held-out score | code 306; findings.md:36-37 | holds |
| 34 | line 7 | one modelled group of one key, coho rearing; no training set only of such groups | round 3 | holds |
| 35 | line 11 | relative tolerance, a test on a constant not a power of two, a fit whose every column is zero marks them | code 379, 387; tests 374-431 | holds |
| 36 | line 12 | the DEV run; parallel workers load the installed package | logs; #496 | holds |

**3. The 11 places round 3 marked false**

| # | round 3's row | was | now | verdict |
|---|---|---|---|---|
| 37 | 8, R/tune_score.R:325 | "unless every value is zero or a power of two" | "mostly" | mended |
| 38 | 28, research/bayesian_alignment.md:109 | "only where every group's value is zero or a power of two" | "mostly prevents", "could be kept" | mended |
| 39 | 32, research/bayesian_alignment.md:112 | "keep at least 0.14 of their size" | cut; no copy elsewhere | gone |
| 40 | 65, findings.md:63 | "whose every value is zero or a power of two" | where rounding cancelled; sizes given | mended |
| 41 | 68, findings.md:66 | 1e-7 off is dropped | by detection | mended |
| 42 | 92, findings.md:106 | no open issue names `tune_score` | five do | mended |
| 43 | 100, task_plan.md:4 | "only when its values are zero or powers of two" | "only where rounding cancels" | mended |
| 44 | 119, issue line 1 | the fallback fires for any column | log fished area | mended |
| 45 | 120, issue line 1 | one value of a term | log fished area, "mostly" | mended |
| 46 | 123, issue line 5 | "only when every value is" | "mostly" | mended |
| 47 | 125, issue line 7 | "not small (-0.14 to -0.18)" | cut | gone |

**4. The remaining copies**

| # | where | claim | checked by | verdict |
|---|---|---|---|---|
| 48 | NEWS.md:3 | drops a log area of one value per group, whatever the values | probe: 20 of 20 for each of 8 sets of values | holds |
| 49 | NEWS.md:3 | before, exactly zero, which rounding prevents for most values, so it stayed and the check did not see it | rows 2 and 18 | holds |
| 50 | R/tune_score.R:321-324, 420-423 | which dropped columns the dense fit keeps | probe: a rule in for whole groups `NA`, `fallback` FALSE; a data-set column with no prior TRUE | holds |
| 51 | R/tune_score.R:55-59 and man/knw_tune_score.Rd | falls back with no prior only; under one the fold stops | code 291-299 | holds |
| 52 | R/tune_score.R:273-276, 289-294 | the same, and the stop message | row 24 | holds |
| 53 | R/tune_score.R:358-359 | one size for both QRs and the projection | used at 379, 384, 428 | holds |
| 54 | R/tune_score.R:377 | the squared norm left, and the one before with the means' share added back | algebra | holds |
| 55 | tests/testthat/test-tune_score.R:373-374 | the logs of areas leave rounding error, powers of two leave zero | rows 2 and 8; the file passes (190 expectations, 0 failed, 0 errors) | holds |
| 56 | tests/testthat/test-tune_score.R:386 | with no prior the dense fit is the same model | the file passes | holds |
| 57 | tests/testthat/test-tune_score.R:391, 412, 418 | judged by its size before; 1e-4 off is kept; a rule off at one visit is kept | rows 3 and 11; the file passes | holds |
| 58 | tests/testthat/test-tune_score.R:425, 434 | nothing left to fit, still named; both fits score the same | the file passes | holds |
| 59 | research/bayesian_alignment.md:3 | the scorer's lines brought current | all 12 `R/tune_score.R:<line>` land on the code named | holds |
| 60 | research/bayesian_alignment.md:105-108 | only an unpenalised column aliased with the groups could reach the fallback | probe: a data-set column constant within the groups gets 0 under the prior, `fallback` FALSE | holds |
| 61 | research/bayesian_alignment.md:307 | the stop holds for any log area constant within the groups from #474, before only where zero was left | rows 7 and 48 | holds |
| 62 | research/bayesian_alignment.md:35, 324-326 | the fallback is guarded | code 291 | holds |
| 63 | vignettes/tuning-bayesian-practice.Rmd:310-313 | a run stops if a fold under the prior would be sent there (#203, #474) | row 24 | holds |
| 64 | vignettes/tuning-bayesian-practice.Rmd:450-453 | a run stops if the scorer would fit a fold without its prior | code 291 | holds |
| 65 | findings.md:24-30 | the table of five columns | round 3; probe of the last: least 3.5e-4 | holds |
| 66 | findings.md:32 | ordinary fits are `identical()` | round 3, 60 fits | holds |
| 67 | findings.md:34 | the kept coefficient is not near zero; its size is arbitrary | the two fits tabled above it, -0.175 and -0.144 | holds of those two; over many fits some are near zero (round 3, row 50) |
| 68 | findings.md:35-42 | when it reaches a score; no published fold; only the log area can be affected | rows 29 and 32-34 | holds |
| 69 | findings.md:49-53 | rank 0; the unsquared tolerance drops 1e-4 | round 3's mutated copies: 6 and 4 fail | holds |
| 70 | findings.md:59-62 | the rounding noise at four sizes | row 5; round 3 for the other three | holds |
| 71 | findings.md:69-70 | 15, 4 and 6 expectations fail | round 3 | holds |
| 72 | findings.md:73-89 | the smallest unweighted sizes per key; no fold constant | round 3, recomputed there | holds |
| 73 | findings.md:99-102 | the QR's norm on entry; stops under a prior, refits under none | code | holds |
| 74 | task_plan.md:14-15 | the QR then drops it by the path a dyadic column takes today | row 8: 0.75, 1.5, 3, 5 and 6 are dyadic and were kept, 0 of 20 dropped | **false** |
| 75 | task_plan.md:17-19 | noise near 1e-15, a column off at one visit at 3e-4, "so nothing sits near it" | the two figures are that probe's; rows 5 and 12: noise 5e-12, and a column 1e-7 off falls to 6e-12, against 1e-11 | **false** in its conclusion |
| 76 | task_plan.md:32-36 | the "non-dyadic" test cases, and that the first fails on the present code | a label for `log(runif())`; rows 2 and 4 | holds |
| 77 | task_plan.md:39-40 | do not go down to 1e-7, where the correct form drops it too | probe on the test's own fixture: visit 7 has no detection, dropped, least 7.9e-12 | holds of that test |
| 78 | task_plan.md:43-58 | the squared form; rank 0; the noise grows with the visits | code; findings.md:60, 4.8e-14 to 5.1e-12 in two groups | holds |
| 79 | task_plan.md:67-68 | no column of the published evidence comes near the tolerance | round 3: 0.070 the smallest nuisance column; the comparisons differ nowhere | holds |
| 80 | task_plan.md:106-108 | the row and the paragraph say the guard fires for any column constant within the groups | both say log area; rows 50 and 60: it does not fire for a whole-group rule or, under the prior, a data-set column | **false** |
| 81 | task_plan.md:110-112 | the article's sentence was true from 0.18.0 only where zero was left | old code | holds |
| 82 | task_plan.md:115-116 | the coefficient is arbitrary, and would move a held-out score | rows 31-33 | holds |
| 83 | progress.md:14 | the tolerance, the `dropped` line, tests, comment | code 379, 387 | holds |
| 84 | inst/method/settings.csv (`fit`), data-raw/tune_score_nested_check.R:7, 12, NEWS.md's 0.18.0 entry | the fit setting and the guard as #203 made it | read by round 3; unchanged | holds |
| 85 | CLAUDE.md, README.md, scripts/, research/ and vignettes/ otherwise | no further copy | a search of the facts' words | none |

**Also confirmed.** `git diff 823bf2eb HEAD -- R/` changes comment lines only. `tests/` is unchanged since cc300c79. A search of the branch's added lines for local paths, host names, ports, credentials and addresses found none.

**Not checked:** the two timings, figures that need the planning probe's seeds, and the quotes against their PDFs.

## Findings

- **[severity: fragile]** planning/active/task_plan.md:14-15, 18-19 and 106-107 — three copies of facts later rounds corrected elsewhere still stand in the plan. None is in the code, the tests, `NEWS.md`, `research/`, the article or the issue, and none changes a result; the first two sit in the section dated 2026-12-21.
  - Lines 14-15: "the QR then drops it by the path a dyadic column takes today". The old code kept dyadic values that are not powers of two (0.75, 1.5, 3, 5 and 6: 0 of 20 fits dropped), as `findings.md:63-64` says. "A power of two" is what it means.
  - Lines 18-19: "so nothing sits near it". The planning probe's two figures are right, but Phase 1 found otherwise: the rounding error reaches 5e-12 at 400,000 visits and a column 1e-7 off its group's falls to 6e-12, both within a factor of two of the 1e-11. It is the sentence that would let a reader tighten the tolerance, which the code comment forbids. Point it to the Phase 1 measurements, or cut the clause.
  - Lines 106-107, a ticked box: the row and the paragraph "say the guard fires for any column constant within the groups". Both say log area since round 1, because the wider claim is false: a rule in for whole groups, and a data-set or era column under the prior, give `fallback` FALSE. Say "any log area constant within the groups".
  - **Rule:** code-check.md "Documentation Staleness"

index, diff and changed files read from file
