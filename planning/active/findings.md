# Findings — Tuning: the fixed-effects fit keeps a column constant within groups when its values are not dyadic (#474)

## Issue context

**If we do it:** the prior's fallback fires when the fixed-effects fit meets a column that is constant within every group, rather than the fit keeping that column with a coefficient of rounding noise. **If we never do:** the fe fit carries an unidentified near-zero coefficient now and then; the scores are unaffected at the precision reported, and the guard added in #203 stays silent because the fallback rarely fires.

## What was seen

`.tune_glm_fe()` (`R/tune_score.R`) projects each column onto the within-group space and treats a column as constant when the projected column is zero. A column constant within each group projects to zero exactly only when its values are dyadic (representable without rounding); otherwise the projection leaves rounding noise, so the column is kept and fitted with a tiny coefficient instead of being dropped, and the dense `glm.fit` fallback is not taken. Found while measuring #203's fallback guard (move 8, #177): on the published run the guard never fired.

## Plan

- [ ] Compare the projected column's norm with the original's (a relative tolerance), not with zero, and add a test with a non-dyadic per-group constant.
- [ ] Check on a DEV run that no key's pick or score moves.


The issue's one comment is the claim; it asks for nothing.

## Probes while planning (2026-12-21, made-up data, no database)

Each compares today's `.tune_glm_fe()` with a copy that zeroes a projected column at or below 1e-11 of its norm before
the projection. 4,000 visits in 10 groups; the ratio is the projected weighted norm over the weighted norm.

| column | today | with the tolerance | smallest ratio |
|---|---|---|---|
| `log_area`, a power of two per group | dropped, falls back | the same | 0 |
| `log_area`, `log(runif())` per group, no prior | kept, coefficient -0.175 | dropped, falls back | 1.9e-15 |
| the same under the prior | kept, coefficient -0.144 | dropped, falls back | 3.0e-15 |
| rule in for whole groups | dropped | the same | 0 |
| rule in for whole groups and one other visit | kept, -10.498 | the same | 3.5e-4 |

- On ordinary data the two fits are `identical()`. The other coefficients of the constant-column fits agree to 1e-15.
- 200 fits took 0.66 s today and 0.75 s with the tolerance, in a form that makes an extra pass over the rows.
- **The kept coefficient is not near zero.** It is one rounding error over another, so its size is arbitrary.
- **It can reach a score.** A held-out group refits its own intercept, which takes up a coefficient on a column constant in
  that group, so the scores agree there (721.2135 both ways). With `log_area` varying in the two held-out groups and
  constant in every training group, the absorbed fit scored 720.7154 and the dense fit 720.6325.
- **No published fold is such a case.** The published evidence holds 219 watershed groups; `area_m2` takes one value in 5
  of them, one of which has more than one visit. The review found 4 of 206 in the tuning's own population, one of them
  among coho's 63 modelled groups (5 visits, all 400 m2); the other 62 vary, so no training set is all constant. Of the
  scorer's columns only `log_area` can be affected: the rule and the data-set and era columns are 0 or 1, which project
  exactly.

## Reproduced from the plan review (2026-12-21)

- **The scorer's workers run the installed package** (#496). With `load_all()` on this checkout and 0.19.0 installed, a
  worker did not see a replaced `.tune_glm_fe()`; with the checkout installed in a library named by `R_LIBS`, it loaded
  that copy.
- **At rank 0 nothing is marked dropped.** With a constant `log_area` and a rule that is empty or in for whole groups, and
  no ridge, `fallback` is `FALSE` with the tolerance alone and `TRUE` with the `dropped` line changed. Today's code does
  the same for powers of two.
- **A tolerance that is not squared passes the first set of planned tests.** With `log_area` off by 1e-4 at one visit, the
  squared form keeps the column and the unsquared one drops it.

## Phase 1 measurements (2026-12-22, made-up data)

- **The fit's cost:** medians of 7 rounds of 40 fits, 6,000 visits 0.291 s to 0.300 s (+3.1 %), 15,000 visits 0.874 s to
  0.857 s (-1.9 %): inside the noise. On both, the two fits are `identical()`.
- **Rounding noise of a column constant within groups**, over its weighted norm. Over the fit's own steps, the largest of 6
  draws: 8e-15 at 4,000 visits in 10 groups, 4.8e-14 at 4,000 in 2, 3.8e-14 at 10,000 in 5, 5.1e-12 at 400,000 in 2.
  A first probe drew the weights at random, not from a fit, and gave 3e-14 at most: too low, and corrected after review
  round 1. The review's larger figures were the nearer ones, and the tolerance must not be tightened.
- **Which constants the old code dropped:** those where rounding cancelled in every group. At 4,000 visits it dropped
  powers of two and zero, and kept 1 to 10, or 0.75, 1.5, 3, 5 and 6, though they are dyadic, the issue's word. In small
  fits other values can cancel too: 3, 5, 6 and 7 were dropped in 48 of 100 fits of 20 visits, 0 of 100 at 100.
- **What varies stays above the tolerance:** a log area 1e-4 off its group's at one visit of 4,000 starts a fit at 2e-7 to
  4e-7 and falls as the fit goes on, to 2.7e-9 at the least over 30 draws, and is kept. One 1e-7 off is dropped
  where that visit has no detection and kept where it has (15 of 15 draws each, review round 3).
- **Each part of the change is needed:** with `Xd` untouched 15 expectations fail, with the tolerance not squared 4, with
  the old `dropped` line 6. `<` for `<=` changes nothing, since a zero column stays zero.
- **Suite:** 67 files, 3,721 expectations, 0 failed, 3 skipped for data not on this machine.

## No published fold holds a constant column (2026-12-22, `data/fdis/derived_minimal`)

The tuning's own population (`.tune_population()`, `.tune_modelled()`; group counts equal the summaries'), unweighted:

| key | modelled groups | one area throughout | smallest ratio of the log-area, data-set and era columns, main folds |
|---|---|---|---|
| BT rear | 76 | 0 | 0.188 |
| BT spawn | 22 | 0 | 0.141 |
| CH rear | 45 | 0 | 0.192 |
| CO rear | 63 | 1 | 0.201 |
| GR rear | 27 | 0 | 0.177 |
| ST rear | 11 | 0 | 0.227 |
| WCT rear | 6 | 0 | 0.181 |

The rule's column is not in it: a rule in for whole groups goes to 0, which both fits drop alike.

A fold of any seed, or of the nested check, trains on more than one group, so none can hold a constant area.

## Phase 2: the published scores come back exactly (2026-12-22)

DEV runs on six workers each, side by side, bull trout 4.7 min and the other five species 5.4 min, the workers shown to
run the branch. Over 50,439 rules in seven keys every compared column agrees with the published table with a largest
difference of 0, and the pick and the recommended rule are the same from both starts. No key stopped at the smoke run.

## What the code and records say

- `.lm.fit(Xd, zd, tol = 1e-11)` compares a column's remaining norm with its norm on entry, and `Xd` is already projected.
- The caller stops under a finite prior and refits with the dense fit under none (`.tune_score_one()`, #203). The smoke run
  scores through the same function on the main seed's five folds, so it would stop a run on one of those; a fold of the
  nested check or of another seed could still stop a full run later.
- `research/bayesian_alignment.md` names lines of `R/tune_score.R`, and `data-raw/bayesian_alignment_check.R` holds them. No
  test does, so only running the check shows a moved line.
- The published evidence's md5s match the main checkout's `data/fdis/derived_minimal/`, and link's commit from the grade
  records is in `../link`, so the DEV run can be made on this machine.
- No open pull request names `tune_score`; five open issues do (this one, #496, #139, #348, #349), none of which competes with this change.
  A GitHub search for the word returns nothing, so the first reading, "none", was wrong (review round 3).

## Errors Encountered

| Error | Resolution |
|-------|------------|
