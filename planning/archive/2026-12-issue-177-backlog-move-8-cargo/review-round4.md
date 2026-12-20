# Code-check round 4 (#177, move 8): branch diff origin/main...HEAD at b37acb4e

## Checklist read

- `code-check-python.md`: in full (no Python in the diff).
- `code-check.md`: the prose of every H3 under `## Mechanisms` (table rows and evidence blocks skipped). Not read: the
  headings under "Rules that stand alone", "Security" and "Spreadsheets and PDFs" (no shape in the diff), bar
  "Documentation Staleness" by its index line.
- `code-check-r.md`: "`$` on a list partial-matches, so a longer sibling key answers for a missing one", "`[[` on a
  named ATOMIC vector with an absent key is an error, not `NULL`", "`paste()` with a zero-length argument returns
  length ONE, not zero", "`match()` treats NA as a matchable VALUE, so two unknowns join to each other", "Inside a dplyr
  verb, a column named like a local variable wins", "`system2(stdout = TRUE)` warns on a non-zero exit…" (6 read; the
  rest not, no shape in the diff).
- `code-check-shell.md`: none read (no shell in the diff beyond `system2("git", …)`).
- `code-check-spatial.md`: none read (no spatial code in the diff).

Index, diff and changed files read from file.

## Findings

- **[fragile]** `data-raw/parameter_sets_score.R:269-271` and `data-raw/chinook_window_tune.R:215-217` (round 3's fix)
  — the nesting explanation ("from knowledge 0.18.0 the nested check is nested, #203, so a run published before it is
  given back only from a checkout of an earlier commit, until the next chinook promotion") is appended to every
  failure of the guard it sits on, not only to the part nesting can move. In `parameter_sets_score.R` the `guard`
  vector holds eleven checks (`folds`, `population`, `rules`, `dev_heldout`, `pick`, `recommended`, `in_region`,
  `n_in`, `n_detect_in`, `converged`, `summary`); #203 changes none of the first ten, and within `summary` only the
  `honest` sum (`seeds` and `boot` are the scorer's main reading, which #203 leaves alone). In `chinook_window_tune.R`
  `ctl_summ` holds `honest`, `seeds` and `boot`, again only `honest` moved by #203. So a refusal for a wrong
  evidence directory (`population`), another fold map, a moved pick or a moved seed agreement now tells the reader the
  cause is #203 and the remedy an earlier checkout, which would not fix it. The stop at
  `parameter_sets_score.R:348` (honest only) is right as worded. Append the sentence only when the failing names are
  `summary` alone and only its `honest` part differs (and in `chinook_window_tune.R`, only when `seeds` and `boot`
  agree).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[fragile]** `R/tune_run.R:57-61` (and `man/knw_tune_run.Rd`), round 3's fix — round 3's commit says "The cache
  spec's roxygen and 0320's header name every field", and the roxygen now lists `fit`, `prior_sd`, `seed`, `folds`,
  `d_floor`, `extra`, `grad`, `cols`, `src` and `nested` as the settings a cache must match, but the spec
  (`R/tune_run.R:236-238`) also holds `evidence`, which `sc$spec[names(spec)]` compares like the rest (a cache scored
  on another evidence build is rescored). The omission predates the branch, but it is the one copy of the field list
  the round-3 fix left short (CLAUDE.md:700 and `scripts/0320-tune-run.R:83-84` both name evidence).
  - **Rule:** code-check.md "Documentation Staleness"

- **[fragile]** `scripts/README.md:659` — `data-raw/exception_evidence_check.R` is described as "held first to
  each summary's `dev_curve`". The script holds the refit to `dev_curve` only for a key whose curve reads no held-out
  visit at an unseen level (`exception_evidence_check.R:93`, `with_d$unseen_level_visits == 0L && rel > 1e-6`);
  westslope cutthroat rearing, the one key with such a visit, is reported and never held (its refit differs by
  8 × 10⁻⁶ relative, `data/tune/exception/exception_evidence.csv`). The script's header and
  `research/exception_evidence.md` say this correctly; this copy says "each".
  - **Rule:** code-check.md "Documentation Staleness"

## Enumeration

46 items. (A) round 3's fixes; (B) the branch's added or changed prose that states what code does or a number, and
every copy elsewhere in the tree of each changed fact; (C) every script or test that holds the output of
`knw_tune_score()`, `knw_tune_run()` or `knw_tune_curve()` to a value the old code wrote.

### A. Round 3's fixes (b37acb4e)

| # | item | source checked | verdict |
|---|---|---|---|
| 1 | `R/tune_run.R:57-61` roxygen: the cache's matched settings, `nested` added | `R/tune_run.R:236-238`, `:259` | **wrong in one field** (evidence missing; finding 2) |
| 2 | `R/tune_run.R:60-61` "a cache whose record lacks grad, cols, src or nested is rescored" | `sc$spec[names(spec)]` gives an NA-named element for an absent field, so `identical()` fails; `test-tune_run.R:96-99` | holds |
| 3 | `scripts/0320-tune-run.R:83-85` header: spec fields incl. d_floor and nested | `R/tune_run.R:236-238` | holds |
| 4 | CLAUDE.md:705 "`0330`, `0325` (bar `ONLY=thresholds`) and `vignette_chinook.R` the reference edge types against the curve's" | `scripts/0330-compare.R:308`, `scripts/0325-publish.R:113-125`, `data-raw/vignette_chinook.R:106-111` | holds |
| 5 | `research/bayesian_alignment.md:36` "A fourth" | the paragraph names three #203 changes first | holds |
| 6 | `research/bayesian_alignment.md:304` `unseen_reference`: one visit (WCT), none in six keys, the same on the published run | `unseen_level_visits` in `data/tune/*_tune.csv`: WCT 1, the other six 0 | holds |
| 7 | three moved citations `R/tune_run.R:322`, `:319`, `:293` | lines read: `d$U <- as.integer(d$present)`, the range/blocked filter, the gate | holds |
| 8 | `data-raw/parameter_sets_score.R:271` refusal message | the guard's eleven names | **misattributes** non-nesting failures (finding 1) |
| 9 | `data-raw/parameter_sets_score.R:348` refusal message | honest only | holds |
| 10 | `data-raw/chinook_window_tune.R:217` refusal message | `ctl_summ` holds seeds and boot too | **misattributes** seeds/boot failures (finding 1) |
| 11 | NEWS.md:4 "Until the next chinook rearing promotion, ... refuse and say why" | both scripts' controls; CH honest 1322.68 → 1329.22 in the nested-check logs | holds |

### B. Prose and copies of each changed fact

Cache spec's fields

| # | item | source | verdict |
|---|---|---|---|
| 12 | CLAUDE.md:699-701 spec list (fit … `src` and `nested`; rescored since #203) | `R/tune_run.R:236-238` | holds (the no-record read-back, `:248-257`, is reachable only on `fwa_gradient`, which 0320 scores main-only, `0320:146`, so no nested table is read back) |
| 13 | `R/tune_run.R:234-235` comment "a cache from before it records none … so it is rescored" | as 12 | holds |
| 14 | `R/tune_score.R:167-169`, `:478-480` (`.tune_nested`, recorded in the score's spec) | code | holds |
| 15 | NEWS.md:4 "The score cache records the change, so a cache scored before it is rescored" | as 12 | holds |

The nested check

| # | item | source | verdict |
|---|---|---|---|
| 16 | `R/tune_score.R:28-34` roxygen (each fold's pick on the other folds' inner fits, scored from the main fit) | `R/tune_score.R:195-207` | holds |
| 17 | `R/tune_score.R:190-194` comment | same | holds |
| 18 | NEWS.md:4 nested sentence | same | holds |
| 19 | `research/bayesian_alignment.md:77-79` (nested from 0.18.0, aligned) | same | holds |
| 20 | `research/bayesian_alignment.md:205-206` steps 7 and 8 | same | holds |
| 21 | `research/bayesian_alignment.md:308` `honest_nesting` at `R/tune_score.R:203` | line 203 is the inner pick | holds |
| 22 | `research/bayesian_alignment.md:320-325` "Done in knowledge 0.18.0 …" incl. 0.013, gates 3.4 and 16.2 | exception CSV (1546.0507 − 1546.037964); `BT_spawn_summary` 403.8524 − 400.4256, `GR_rear_summary` 822.6371 − 806.412 | holds |
| 23 | `vignettes/tuning-bayesian-practice.Rmd:153-156`, `:213`, `:265-268`, `:451-454` | code; DESCRIPTION 0.17.1 with `Bump: minor` planned (progress.md:151) | holds |
| 24 | `vignettes/tuning-method.Rmd:436-438` | same | holds |
| 25 | CLAUDE.md:684 "`honest` picks from the whole grid on four folds and scores the fifth" | still true after nesting | holds |
| 26 | `data-raw/tune_score_nested_check.R` header (before/after, fallback verdict, no database) | script body; logs `20261220_tune_score_nested_check-{before,after}` | holds |
| 27 | scripts/README.md:655-656 nested-check line | same | holds |
| 28 | `research/README.md:61` bayesian row "#203's three fixes from knowledge 0.18.0" | research file | holds |

Unseen-level handling and its count

| # | item | source | verdict |
|---|---|---|---|
| 29 | `R/tune_curve.R:47-53` roxygen (`heldout`, `heldout_fold`, `unseen_level_visits`) | `R/tune_curve.R:134-168`, `:200-201` | holds |
| 30 | `R/tune_curve.R:147-149` comment (first level = zero contrast, counted) | code; an unseen data set or era counts the visit once | holds (each model's zero contrast in its own parameterisation) |
| 31 | `scripts/0320-tune-run.R:529-531` summary column `curve_unseen_level_visits`, scorer's count in the tune table | `res$unseen_level_visits <- sw$unseen` | holds |
| 32 | `research/bayesian_alignment.md:305` `curve_unseen_mode` at `R/tune_curve.R:155` | line 155 | holds |
| 33 | `vignettes/tuning-bayesian-practice.Rmd:388-392` (one WCT visit, 0.013 of 1,546) | exception CSV | holds |
| 34 | `research/exception_evidence.md` "reproduces each summary's dev_curve to a relative 1.1 × 10⁻⁷ or better, except westslope cutthroat's (8 × 10⁻⁶)" | exception CSV: worst non-WCT is BT spawning 1.1e-7, WCT 8.2e-6 | holds |

The fallback stop

| # | item | source | verdict |
|---|---|---|---|
| 35 | `R/tune_score.R:54-59` `fit` roxygen; `:271-276` comment; `:289-295` stop | `.tune_glm_fe()`'s `fallback_cols` | holds |
| 36 | `research/bayesian_alignment.md:105-108`, `:303` `fallback_no_prior` at `R/tune_score.R:291` | line 291 is the stop | holds |
| 37 | Bayesian article `:308-313` | same | holds |

`.knw_grade_edge_ok()` and the readers' gates

| # | item | source | verdict |
|---|---|---|---|
| 38 | `R/grade_record.R:156-166` comment and helper | readers' calls; `data-raw/grade_edge_check.R` log: all 7 keys pass, altered copies refused | holds |
| 39 | NEWS.md:5 (#72): 0330, 0325, vignette_chinook; `ONLY=thresholds` holds records to each other; 0322 keeps its gate | `0325:113-125`, `:167-168`; `0322:266` | holds |
| 40 | `scripts/0320-tune-run.R:727-730` "no reader gates on it [ref_population]" | 0325, 0330, vignette_chinook; 0322 gates on its own grad_ext grades, not 0320's | holds |
| 41 | `data-raw/grade_edge_check.R` header | body | holds |

`exception_gap` and `knw_tune_curve(dist =)`

| # | item | source | verdict |
|---|---|---|---|
| 42 | `R/tune_exception.R:1-6` comment; NEWS.md:7 | `.knw_exception_gap()`; `0320:532-535` | holds |
| 43 | `research/exception_evidence.md` table and opening (gaps, SEs, regions, recommended, curve gains; ST's and BT spawning's in-region no-exception rule and its departures) | exception CSV; `ST_rear_tune.csv` row `mad>=0.15|g<=0.0549|none` (2 departures, 356.05 vs 343.19), `BT_spawn_tune.csv` row `width>=1.5|g<=0.13|none` (2, 418.17 vs 413.34) | holds |
| 44 | `research/exception_evidence.md` tie-break paragraph (`.tune_pick()` steps, d_floor 200 m) | `R/tune_score.R:492-497`, `R/tune_grid.R:92` (exception is one departure) | holds |
| 45 | scripts/README.md:657-661 exception check line "held first to each summary's dev_curve" | `exception_evidence_check.R:93` | **wrong for WCT** (finding 3) |
| 46 | CLAUDE.md:236-239 `data/tune/exception/` line; `R/tune_curve.R:40-43` `dist` roxygen | 0325/0330/`knw_thresholds_table()` list `data/tune` non-recursively; `dist_in_model <- use_dist && …` on the same `dd` and folds | holds |

`near_river_lfid` and the fresh floor (counted under 46's neighbours, verified separately): `R/compare_rules.R:694-703`
(the helper and its comment, `.knw_compare_bin()` exists at `:580`), the bin worker's `linear_feature_id` check
(`:640-645`), DESCRIPTION `fresh (>= 0.54.0)`, NEWS.md:3 and `data-raw/compare_fresh_check.R`'s header against its
log (both groups' km equal the tracked rows): all hold. fresh 0.61.2's `frs_habitat_predicates()` requires
`near_river_lfid` with a table and takes TRUE or FALSE, as the helper passes.

### C. Scripts and tests holding new scorer or curve output to values the old code wrote

- `data-raw/parameter_sets_score.R` (`summary` guard, `:348`) and `data-raw/chinook_window_tune.R` (`:215`): hold the
  nested check to the published one; refuse until the next chinook promotion, as NEWS says (message: finding 1).
- `data-raw/exception_evidence_check.R`: holds `dev_curve` only where no unseen-level visit; the WCT difference is the
  #203 change, reported (holds).
- `data-raw/database_compare.R`: holds `_summary.csv` (decision-read) and `_honest.csv` (noted) to a reference copy; a
  rerun on this code against the published copy would read `different` on every key's summary (honest sums, three
  new columns not in `added`). Its purpose is two runs of one recipe, so that verdict is correct; noted, not a finding.
- `scripts/0322-tune-grad-extend.R`: regression check on `dev_heldout` only, which #203 leaves alone (holds).
- `data-raw/snap_limit_sensitivity.R`: `extra = FALSE`, no nested table (holds).
- `data-raw/tune_table_compare.R`, `data-raw/baseline_repick.R`, `data-raw/vignette_method.R`,
  `data-raw/vignette_chinook.R`, `tests/testthat/test-vignette-data.R`, `test-tuning-report.R`: read tracked tables
  only, never rescore (hold).
- `tests/testthat/test-tune_score.R`, `test-tune_run.R`, `test-tune_curve.R`, `test-tune_smoke.R`: no numeric pin
  of an old `honest`, `dev_curve` or `null_heldout_curve` value (hold).
