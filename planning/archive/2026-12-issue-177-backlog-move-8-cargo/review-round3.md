# Code-check round 3 (#177, move 8): branch diff origin/main...HEAD at 07db8f61

## Checklist read

- `code-check-python.md`: in full (no Python in the diff).
- `code-check.md`: the prose of every H3 under `## Mechanisms` (table rows skipped), and "Documentation Staleness",
  "An assertion that matches an interpolated value cannot see the claim around it". Not read: the other 16 headings
  under "Rules that stand alone", "Security" and "Spreadsheets and PDFs" (no shape in the diff).
- `code-check-r.md`: "Inside a dplyr verb, a column named like a local variable wins", "`[[` on a named ATOMIC vector
  with an absent key is an error, not `NULL`", "A `function(...)` mock hides arguments the real callee no longer
  accepts", "`tolerance` in testthat is RELATIVE…", "`system2(stdout = TRUE)` warns on a non-zero exit…",
  "`summarise()` and `mutate()` evaluate in order…", "`match()` treats NA as a matchable VALUE…",
  "`clusterApply()` returns `NULL` for no tasks…", "`bind_rows()` of all-`NULL` is a 0 x 0 tibble…",
  "`identical()` on two reader results tests the reader, not the file" (10 read; the rest not, no shape in the diff).
- `code-check-shell.md`: none read (no shell in the diff beyond `system2("git", …)`, covered by the R heading above).
- `code-check-spatial.md`: none read (no spatial code in the diff).

Index, diff and changed files read from file.

## Findings

- **[fragile]** `data-raw/parameter_sets_score.R:262-271` and `:348`, `data-raw/chinook_window_tune.R:211-218` — both
  scripts' controls hold a rescored chinook rearing run to the published `honest_dev_rec` and `CH_rear_honest.csv`
  (to 1e-3). This branch changes what the nested check returns: `scripts/logs/habitat/20261220_tune_score_nested_check-{before,after}.txt`
  read CH rearing's nested sum 1322.68 before (the published summary's `honest_dev_rec`, 1322.677) and 1329.22 after
  (folds 1, 3 and 5 move). `chinook_window_tune.R` goes through `knw_tune_run()`, whose cache now carries `nested`,
  so its control is rescored on the new code; `parameter_sets_score.R` calls `knw_tune_score(extra = TRUE)` directly.
  So from the merge until the next chinook promotion, both scripts stop at their control ("the control does not give
  the published run back: summary" and "the nested selection moved"; "the control's nested selection … are not the
  published summary's"). Nothing on the branch says so: NEWS's #203 bullet says the fixes "reach the published tables
  at the next retune", and neither script, `research/parameter_sets.md`, `research/chinook_window_flow.md` nor the
  retune issues name it. Either the controls compare the nested check only where the summary was written by the same
  nesting (e.g. skip `honest` with a message until a summary carries the new columns), or NEWS and the retune issues
  name the two scripts as refusing until the promotion.
  - **Rule:** code-check.md "Written data outlives the fix"

- **[fragile]** `R/tune_run.R:53-64` (and `man/knw_tune_run.Rd`, `cache_dir`) — the roxygen still lists the settings a
  cache is matched on as `fit`, `prior_sd`, `seed`, `folds`, `d_floor`, `extra`, `grad`, `cols`, `src`, and "a cache
  whose record lacks `grad`, `cols` or `src` is rescored". The branch added `nested` to the spec (`R/tune_run.R:237`)
  and a cache lacking it is now rescored (`test-tune_run.R`'s pre203 case). This is the same list round 1 fixed in
  CLAUDE.md, one more copy of it.
  - **Rule:** code-check.md "Documentation Staleness"

- **[fragile]** `scripts/0320-tune-run.R:83-85` — the header the branch rewrote enumerates the spec as "the fit,
  prior, seed, folds, extras, evidence, gradient, size columns, flow source and, from #203, how the nested check is
  made" and concludes that a scorer change "none of those names needs the <key>_score.rds removed". `d_floor` is in
  the spec (`R/tune_run.R:235`) and missing from the list. It errs toward an unneeded delete, but it is the same
  incomplete field list.
  - **Rule:** code-check.md "Documentation Staleness"

- **[fragile]** `CLAUDE.md:702-705` — the readers' paragraph still says "`0325` the reference edge types across
  tables" and lists `data-raw/vignette_chinook.R`'s checks as "the rule, walk, evidence and gradient". After #72,
  `0325` (full mode), `0330` and `vignette_chinook.R` each hold the grade's `ref_edge` to the curve's `edge_stream`
  (`.knw_grade_edge_ok()`), and `ONLY=thresholds` holds the records only to each other. The branch edited the
  sentence before this one (the `spec` list), not this one.
  - **Rule:** code-check.md "Documentation Staleness"

- **[fragile]** `research/bayesian_alignment.md:34-36` — "What changed" now names three #203 fixes (the curve's
  unseen level, the nested check, the stop under the prior) and then says "A third, the rules reading a gradient …".
  The count was right when the paragraph named two ("the curve…, and the 'nested' selection check…"); the branch's
  rewrite made it the fourth. (The article's matching sentence, `vignettes/tuning-bayesian-practice.Rmd:153-157`,
  still names two and keeps "A third" correctly.)
  - **Rule:** none

- **[fragile]** `research/bayesian_alignment.md:304` (`unseen_reference`) — "not recounted on the minimal network's
  run" is false against the published tables: every published `data/tune/<key>_tune.csv` (the minimal network's run)
  carries `unseen_level_visits`, 1 for westslope cutthroat rearing and 0 for the other six. The sentence predates the
  branch, but the branch's header says every unkeyed choice's line was brought current, and its new rows beside it
  (`curve_unseen_mode`, the "Done" bullet) cite the curve's count on that run.
  - **Rule:** code-check.md "Documentation Staleness"

## Short-token guards (confirming round 2)

- `spec$nested`: written by `knw_tune_score()` (`R/tune_score.R:168-169`) on every score, compared by
  `knw_tune_run()` through `sc$spec[names(spec)]` (a cache without it gains an `NA`-named NULL element and is not
  identical, so rescored). The callers that read a cache are `knw_tune_run()`'s (0320, 0322,
  `data-raw/chinook_window_tune.R`, `data-raw/tune_score_nested_check.R`, the latter into a fresh `tempdir()`);
  `parameter_sets_score.R` and the smoke run cache nothing. No uncovered input: confirmed.
- `.knw_grade_edge_ok()`: its `h` arrives as a grade table's first row read all-character (0325 full, 0330) or as
  the record (`knw_grade_record_read()`, 0325 `ONLY=thresholds` does not call it, `vignette_chinook.R`), both carrying
  `ref_edge` as the `;`-joined string 0320 writes (`paste(g$ref_edge, collapse = ";")`); `cv` is `<key>_curve.rds`
  in all three, whose `$curve$edge_stream` is the integer vector `knw_tune_curve()` stores. The published records and
  curves agree for all seven keys (`20261220_grade_edge_check.txt`), and I re-read CH rearing's: record
  `1000;1100;2000;2300`, curve `1000 1100 2000 2300`. Confirmed.

## Enumeration

Mechanism behind rounds 1-2: a sentence written from what the author believed the code or the data said (the
comment, the issue, one key, the field list in memory) rather than from the code path or the table itself, and a
fact the branch changed that lives in several copies, of which only some were edited. Each item below was checked
against the code at HEAD or the tracked table/log it cites.

| # | place | claim | verdict |
|---|---|---|---|
| 1 | NEWS #355 | predicates compile in one helper passing `near_river_lfid`; the bin worker stops unless both tables carry `linear_feature_id`; fresh suggested at ≥ 0.54.0; two groups' km equal on fresh 0.61.2 vs 0.53.0 | holds (`R/compare_rules.R:640-645, 698-703`, DESCRIPTION, `20261220_compare_fresh_check.txt`) |
| 2 | NEWS #203, curve | unseen level read at the zero contrast, counted, written as `curve_unseen_level_visits` | holds (`R/tune_curve.R:147-158`, `0320:531`) |
| 3 | NEWS #203, guard | under the prior a fold handed to the dense fit stops with fold and column named | holds (`R/tune_score.R:291-295`) |
| 4 | NEWS #203, nested | each fold's rule picked on the other four, every rule rescored on fits trained without the fold | holds (`R/tune_score.R:195-206`) |
| 5 | NEWS #203 | "the score cache records the change, so a cache scored before it is rescored" | holds (`R/tune_run.R:237, 258`) |
| 6 | NEWS #203 | "reach the published tables at the next retune" | holds for the tables; two data-raw controls refuse meanwhile (finding 1) |
| 7 | NEWS #72 | readers compare `ref_edge` with the curve; `ONLY=thresholds` holds records to each other and says so; 0322 keeps its gate | holds (`0325:110-131, 167`, `0330:307`, `vignette_chinook.R:106-111`, `0322:266`) |
| 8 | NEWS #148 | a returning key's fitted files replace the retired summary and curve; rows join compare; "tested both ways" | holds (`test-tune_promote.R`, both directions) |
| 9 | NEWS #63 | summary gains `exception_gap(_se)`; `dist` fits size alone on the same folds | holds (`0320:533-534`, `R/tune_curve.R:157, 166`) |
| 10 | CLAUDE.md `data/tune/exception/` line | reading on the run its run table names; promotion does not rerun it; 0325/0330/`knw_thresholds_table()` do not read it | holds (those list `data/tune` non-recursively; nothing matches `exception_evidence*`) |
| 11 | CLAUDE.md spec list | adds `nested`, "since #203 one from before the nested check was nested" | holds |
| 12 | CLAUDE.md readers paragraph | what each reader compares | stale (finding 4) |
| 13 | `R/tune_run.R` `cache_dir` roxygen / `man/knw_tune_run.Rd` | the settings matched | stale (finding 2) |
| 14 | `R/tune_run.R:233-234` comment | why `nested` joins the spec | holds |
| 15 | `R/tune_score.R` roxygen (nested selection, `fit`) | nested description; fallback with no prior only | holds against `:195-206`, `:291-295` |
| 16 | `R/tune_score.R:190-194` comment | inner folds are the main map's other folds, not dealt again | holds (`fold_of = fo_k`, no RNG) |
| 17 | `R/tune_curve.R` `@return`/`@param dist` | first level, zero contrast, `heldout_fold`, `unseen_level_visits`, same visits and folds | holds (`dd` is the same with `dist = FALSE`; the scorer's zero contrast is its own parameterisation's, which differs only where training lacks the full factor's first level; not a finding) |
| 18 | `R/tune_exception.R` header | gap, SE, 0 where best has none, NA where none without | holds (`test-tune_exception.R`) |
| 19 | `R/grade_record.R:155-161` comment | readers named, FALSE where either side records none | holds |
| 20 | `0320:83-85` header | spec field list | incomplete, no `d_floor` (finding 3) |
| 21 | `0320:727-730` comment | "no reader gates on" `ref_population` | holds for 0320's tables (0322's gate is on its own rds) |
| 22 | `0325`/`0330` stop messages | name the edge-type gate | holds |
| 23 | `exception_evidence.md` opening | per key: CH 2.25 SE and curve +189.8; CO 2.21 SE, curve −166.8; BT spawn 1.03 SE, curve −4.4; ST 0.89 SE, curve +31.7; BT rear, GR, WCT under one SE or 0 | holds (`exception_evidence.csv`) |
| 24 | same | CH and CO regions hold no rule without it; ST's and BT spawn's one each (`mad>=0.15\|g<=0.0549\|none`, `width>=1.5\|g<=0.13\|none`), each with the recommended rule's departures (2) and a worse score | holds (`ST_rear_tune.csv` 356.05 vs 343.19; `BT_spawn_tune.csv` 418.17 vs 413.34) |
| 25 | same, tie-break | `.tune_pick()`'s order (region ∩ converged, departures then score, `d_floor` 200) | holds (`R/tune_score.R:492-498`; departures count the exception as one, `R/tune_grid.R:92`) |
| 26 | same, grid | best of every rule scored, sub-200 m included; SE is `se_diff` | holds (`.knw_exception_gap()` takes `which.min` over all rows) |
| 27 | same, curve | 10 m³/s where the pick has none; reproduces `dev_curve` to 1.1e-7 except WCT 8e-6 | holds (log: max 1.1e-07 BT spawn; WCT 8.2e-06) |
| 28 | same, table | every cell | holds against the csv |
| 29 | same, "other side" | two keys only (BT rear, GR); BT rear's best reaches 100 m; GR's 500 m lost on departures (3 vs 1) | holds (`*_tune.csv`) |
| 30 | same, "what these are" | #348 and #349 owe the rerun | holds (both bodies name the script) |
| 31 | `research/README.md` rows | exception row; bayesian row "#203's three fixes from 0.18.0" | holds |
| 32 | `bayesian_alignment.md` "What changed" | three fixes, none moves a pick | holds, but "A third" now miscounts (finding 5) |
| 33 | same, nested paragraph and step 7/8 rows | nested from 0.18.0, published tables predate it | holds |
| 34 | same, `fallback_no_prior`, `curve_unseen_mode`, `honest_nesting` rows and line anchors | all 18 anchors | holds (each line at HEAD holds its quoted code) |
| 35 | same, `unseen_reference` row | "not recounted on the minimal network's run" | false (finding 6) |
| 36 | same, "Done" bullet | one unseen visit (WCT), 0.013; gates BT spawn 3.4, GR 16.2 | holds (1546.0507 − 1546.037964; summaries 3.427, 16.225) |
| 37 | `tuning-bayesian-practice.Rmd` four edited passages and table rows | two fixes listed then "A third"; nested described; guard; one visit, 0.013 of 1,546 | holds |
| 38 | `tuning-method.Rmd:436-438` | "Two things differed until 0.18.0" | holds |
| 39 | `data-raw/bayesian_alignment_check.R` anchors | three changed anchors | holds (present at HEAD; log PASS) |
| 40 | `scripts/README.md` new bullet | which needs a database, what each writes | holds |
| 41 | `research/habitat_thresholds_tuned.md` | pointer to `exception_evidence.md` | holds |
| 42 | `inst/method/pipeline.csv` step 8, `checks.csv` `nested` | "made on four folds and scored on the fifth" | holds under the new nesting (unchanged, as the constraint requires) |
| 43 | other readers of the nested check's values | `vignette_chinook.R` (reads the tracked table), `vignette_method.R`, `database_compare.R` | unaffected; `parameter_sets_score.R` and `chinook_window_tune.R` refuse (finding 1) |

Private facts: none found in the branch's tracked non-planning text (scan of every changed file for home paths,
host labels, ports and private-repo references; matches were the pre-existing CLAUDE.md conventions only).
