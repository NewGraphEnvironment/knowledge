Plan review of #177 (backlog move 8: rides the next retune and promotion), 2026-12-19, before the baseline.

Blockers raised: 3
Owner forks: 1

One read-only reviewer read the plan against #177, its seven members and their comments, the backlog's sections for
batches 13, 23, 46 and 50, and the code the plan names. It read fresh at its tags from 0.53.0 to 0.61.2 and probed no
database. Each finding below was probed against the file it cites before it was folded or declined. Counts are of what
the review raised, before anything was folded.

## Checked and found correct

- Every `file:line` anchor in the plan and in `findings.md`.
- `near_river_lfid = TRUE`: the scratch `streams` copy carries `linear_feature_id`, fresh's walk writes the column
  whenever the streams table has it, and a hand-built parameter list compiles under the installed fresh with no
  database and joins on that column.
- `fresh` is in `Suggests` with no floor, and in `Remotes`; the argument first exists at 0.54.0. The two fresh files
  the spawning predicate compiles from are unchanged between 0.57.1 and 0.61.2.
- The plan's exception table reproduces from the tune tables; `se_diff` is the standard error of a rule's difference
  from the grid's best; no rule is unconverged.
- The nested check is not nested today. No test returns a key from `not_modelled`.
- `data/tune/exception/` is safe: every publisher and the promotion list `data/tune/` without recursing.
- No test holds `data/thresholds.csv` to a fresh `knw_thresholds_table()` run; new summary columns break no reader.
- `DEV=1 0320` needs no database. The moves this one waited on are ticked.
- Leaving #348, #349 and the remainders of #63 and #148 unplaced matches the split rule and its precedents.

## Blocker

- **B1. #72 on `0322` cannot work, and `0322` is frozen.** Confirmed: `scripts/README.md` calls it "not rerun", and its
  grade files carry `ref_population` only (`scripts/0322-tune-grad-extend.R:283-284`). **Folded:** `0322` is declined
  for #72, with the reason, under "Decided at the gate" and in #72's body; the plan covers three readers.
- **B2. #72 on `0325`: the fallback compared a record with itself.** Confirmed: under `ONLY=thresholds` the heads are
  the records (`scripts/0325-publish.R:105-106`), and `0325` loads no curve. **Folded:** full mode reads each curve as
  `0330` does; `ONLY=thresholds` keeps the agreement across records and says the edge types were not held to a curve;
  the "tracked grade record instead" fallback is gone. The chinook bundle's curve read moves above its gate.
- **B3. New thresholds columns would not wait for a promotion.** Confirmed: `knw_thresholds_table()` writes one column
  list for every run, a test holds `config, link_tokens` last (`tests/testthat/test-thresholds_table.R:224-228`), the
  generated pages pin the table's rows (`R/tuning_report.R:395`), and `0325` publishes under a fixed `v1`.
  **Folded:** the thresholds table gains no column in this PR; #63's column there and the set's new version go to the
  retune's PR through #348's and #349's bodies. The summary's columns are written by a package helper at the next run.

## Gap

- **G1. Phase 1's baseline and proof.** Confirmed: the last comparison ran on fresh 0.53.0, and
  `test-compare_rules.R` has no database test. **Folded:** fresh is read from 0.53.0 forward; the acceptance is a live
  comparison of chinook rearing on two groups in one bin; without it #355 stays open.
- **G2. Three fresh calls were missing from the read** (`frs_params`, `frs_habitat_overlay`, `frs_edge_types`), and
  three other callers went unnamed. Confirmed by grep. **Folded** into Phase 1's read.
- **G3. Old score caches would serve the un-nested check.** Confirmed: the cache is validated on `spec` alone
  (`R/tune_run.R:233-258`). **Folded:** `spec` gains a field, with a test.
- **G4. The nested design had no inner folds, timing harness or stop rule.** **Folded:** the inner folds are the other
  four of the main fold map; `data-raw/tune_score_nested_check.R` times and compares the seven keys; above three times
  the cost the nesting is taken back out and reported.
- **G5. Summary columns unnamed, and one anchor wrong.** Confirmed: `unseen_level_visits` is a column of the tune
  table, not the summary. **Folded:** the anchor is corrected and the three column names are stated (see G8).
- **G6. The gap must be a package function to be testable.** Confirmed: the summary is assembled inline in `0320`.
  **Folded:** one helper taking a tune table.
- **G7. `knw_tune_curve()` has no argument to drop distance.** Confirmed (`R/tune_curve.R:89-96`). **Folded:** the
  argument is named `dist`, default unchanged.
- **G8. Open decisions.** Decision 2 lacked a criterion for "supports" and named the wrong keys at stake; decision 3's
  cost line was unsound; decision 5 asked a mechanism (numeric or text) and stated the real fork, a new version of the
  public thresholds set, as a given; and the new tracked table and summary columns were decided silently.
  **Folded:** decision 2 defines the criterion, names bull trout rearing and grayling, and is marked provisional;
  decision 3 carries the 1.8 times estimate and the stop rule; the thresholds set's version leaves this PR (B3) and
  goes to the retune's gate; **decision 5 is rewritten as the owner's fork the review raised: whether this PR may add
  the tracked table and the three summary columns under the stated names.**
- **G9. The owed list dropped obligations that live only in #177's body, and the plan did not say what the PR
  closes.** **Folded:** the list gains the evidence rebuild's three carried fixes, the archive index row, the chinook
  parameter-set tables and the thresholds version; "What the PR closes" is under "Decided at the gate".
- **G10. #63's third task names the coho and rainbow files.** **Declined with the reason, in the plan:** both describe
  an earlier run and the generated pages replace them; the new research file carries the statement.
- **G11. The backlog edit would let the merge tick batch 46.** Confirmed against the commit that recorded move 25's
  split. **Folded:** the cell drops batch 46, and the carry lines and the `## Order` row take that commit's form.
- **G12. No rule for a grade gate that flips.** **Folded:** a flip is reported and written into #348's and #349's
  bodies; the build continues.
- **G13. The member re-check line names a script of a private repository.** **Declined:** it is a script's name, not a
  link, the form this repository's archived plans already carry, and the push's reference scan reads it.

## Ordering

- **O1. The exception table was measured before the curve code it depends on changed.** **Folded:** batch 23 is now
  Phase 2 and batch 13 Phase 3, and the measurement runs once at the final code.
- **O2. The alignment check holds every row to its line, not three.** Confirmed in its header. **Folded:** it runs
  once in Phase 4, after the last edit under `R/`, and every row it reports is updated.
- **O3. Restoring the published evidence is a prerequisite of three phases and of the detached tree.** **Folded:** one
  setup task in Phase 1, for both trees.
- **O4. Decision 2 is asked before the test it rests on exists.** **Folded:** it is marked provisional and put again
  with the numbers (also under "Owed at the end").

## Assumption

- **A1. "About five times" does not hold for a full run:** 25 fits per pattern today, 20 more nested, about 1.8 times.
  **Folded** into decision 3.
- **A2. "One visit differs" is the scorer's count; the curve fits a subset.** **Folded** into Phase 4's gate task.
- **A3. "The reference" means a zero contrast, not the curve's `ref`.** **Folded** into Phase 2.
- **A4. The new #355 test is red on `origin/main` because the helper is missing; the real red is the mutation.**
  **Folded.**
- **A5. The worker assertion may use `DBI::` calls only.** Confirmed (`tests/testthat/test-compare_rules.R:86-92`).
  **Folded.**
- **A6. No row may be added to the three registers.** **Folded** under "Decided at the gate" and into the validation
  diff.
- **A7. The simulation helper has no distance effect, and a verdict is not guaranteed for a seed.** **Folded:** the
  test asserts a contrast.
- **A8. Forcing a fallback needs an unpenalised column aliased with the groups.** **Folded.**
- **A9. The thresholds receipt declaration says every value is a pick or a count.** **Folded** into the owed list,
  since the columns now arrive with the retune.

## Scope

- **S1. A second curve fit in every run goes beyond #63's second task.** **Folded:** the direct test is a one-off in
  `data-raw/exception_evidence_check.R`; no run fits a second curve.
- **S2. Leaving the four pieces unplaced is consistent with the split rule; no new issue is needed.** No change; each
  body names #177.
- **S3. Batch 13's Touches name the page blocks.** **Declined with the reason, in the plan.**

## Acceptance

- **C1. A DEV run says nothing about the nested check** (main seed, no extra). Confirmed in `0320`'s header.
  **Folded:** the harness with `extra = TRUE` over the seven keys is the proof.
- **C2. The #72 proof needed a database as worded.** **Folded:** the checker is called as each reader calls it.
- **C3. The DEV comparison needs a control.** **Folded:** the baseline must reproduce the published picks first; the
  gate proof is read from the same summaries.
- **C4. #63's measurement needs a positive control.** **Folded:** the with-distance refit must reproduce each
  summary's `dev_curve`, with the `mgcv` version recorded.
- **C5. One #203 test is already green on `main`.** Confirmed (`tests/testthat/test-tune_score.R:319-323`).
  **Folded.**
- **C6. #148's test should promote the whole run and assert the combined table's rows; the fixture writes no
  receipt.** **Folded.**

## Files the plan names

```
CLAUDE.md
DESCRIPTION
NEWS.md
R/compare_rules.R
R/grade_record.R
R/known_spawning.R
R/thresholds_table.R
R/tune_curve.R
R/tune_promote.R
R/tune_run.R
R/tune_score.R
R/tuning_report.R
data-raw/bayesian_alignment_check.R
data-raw/compare_parallel_check.R
data-raw/exception_evidence_check.R
data-raw/public_sweep.py
data-raw/tune_score_nested_check.R
data-raw/vignette_chinook.R
data-raw/walk_bank_check.R
data/archive_index.csv
data/compare
data/thresholds.csv
data/thresholds_groups.csv
data/tune
inst/method/checks.csv
inst/method/pipeline.csv
inst/method/settings.csv
inst/receipt/thresholds.yaml
inst/vignette-data
planning/backlog.md
research/README.md
research/bayesian_alignment.md
research/exception_evidence.md
research/habitat_thresholds_tuned.md
scripts/0298-ch-rule-compare.R
scripts/0320-tune-run.R
scripts/0322-tune-grad-extend.R
scripts/0325-publish.R
scripts/0330-compare.R
scripts/0335-promote.R
scripts/0336-archive.R
scripts/README.md
scripts/logs/habitat
tests/testthat/helper-tune_sim.R
tests/testthat/test-compare_rules.R
tests/testthat/test-grade_record.R
tests/testthat/test-thresholds_table.R
tests/testthat/test-tune_curve.R
tests/testthat/test-tune_promote.R
tests/testthat/test-tune_run.R
tests/testthat/test-tune_score.R
tests/testthat/test-tuning-report.R
tests/testthat/test-vignette-data.R
vignettes/tuning-bayesian-practice.Rmd
```
