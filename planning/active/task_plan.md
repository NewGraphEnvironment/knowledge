# Task: Backlog move 8: Rides the next retune and promotion (#177)

**If we do it:** the next promotion carries the register row #112 owed, a measured verdict on the near-a-river
exception for every species, and a tested path for rainbow trout's return. **If we never do:** the register misstates
the comparison's default, the coho and rainbow tie-break stays unstated, and the first `not_modelled` key to return is
also its path's first run.

Move 8 of `planning/backlog.md`: batches 13 (#63, #148, #72), 23 (#203), 46 (#348, #349) and 50 (#355). Every move it
waited on has merged (12, 13, 19, 27, 32, 38, 43). The register row #112 owed landed with move 12 (#115,
`inst/method/settings.csv`, the `structures` row).

## What the plan found (2026-12-19, against `origin/main` ea29d632)

- **Neither retune can run yet.** #348 needs a provincial run of link's minimal-network bundle on wet's filled
  discharge. The bundle exists since 2026-12-15 (`default_minimal_mad`, on `default_mad`'s method table, tokens
  `cut-min-2 acc-v10 grad-seg q-wet-fill`); its provincial run is owed on link's operator's word. #349 needs link's
  province-wide builds at the current tokens, which link's backlog still lists as waiting, behind three of its own moves.
  wet's blended build has been live in the bucket since 2026-12-15, so the database's flow load is reloaded before any
  evidence build on it.
- **#348's method-table question is answered.** The owner chose `default_mad`'s table at the plan gate of link's move
  that made the bundle (2026-12-14): on `default`'s all-channel-width table the fill reaches no group.
- **The minimal network itself has moved.** The published run is `cut-min acc-v5`; link's bundle resolves
  `cut-min-2 acc-v10`. #348's retune therefore moves network, access and flow together, not flow alone.
- **link models rainbow trout and kokanee again** (its `default`'s modelled-species table at v0.112.3 reads both as
  modelled). #148's second half, the read of rainbow trout's and steelhead's outcomes, falls to the first evidence build
  on a link build that models them, and kokanee returns by the same path.
- **#63's premise has moved on the published tables** (`data/tune/<key>_tune.csv`, read 2026-12-19 and reproduced by
  the Plan review; the gap is the best rule with no exception minus the best rule overall, in held-out deviance, with
  that rule's `se_diff`, the standard error of its difference from the grid's best):

  | key | best rule | best rule with no exception | gap (SE) | recommended carries a pair | exception-free rules in the region |
  |---|---|---|---|---|---|
  | CH rear | `mad>=0.75\|g<=0.09\|Q3@D1000` | `mad>=0.1\|g<=0.07\|none` | 177.6 (78.9) | yes | 0 of 102 |
  | CO rear | `mad>=0.1\|g<=0.04\|Q3@D2000` | `mad>=0.03\|g<=0.04\|none` | 59.3 (26.8) | yes | 0 of 13 |
  | BT rear | `mad>=0.1\|g<=0.2\|Q20@D100` | `mad>=0.1\|g<=0.2\|none` | 0.7 (9.9) | no | 30 of 241 |
  | BT spawn | `width>=2\|g<=0.25\|Q1@D500` | `width>=2\|g<=0.13\|none` | 4.2 (4.1) | yes | 1 of 97 |
  | GR rear | `width>=2\|g<=0.0549\|Q50@D500` | `width>=2\|g<=0.0549\|none` | 3.9 (5.3) | no | 14 of 843 |
  | ST rear | `mad>=0.5\|g<=0.0549\|Q1@D250` | `mad>=0.15\|g<=0.0549\|none` | 24.5 (27.6) | yes | 1 of 89 |
  | WCT rear | `mad>=0.03\|g<=0.25\|none` | the same rule | 0 | no | 3 of 104 |

  Coho's recommendation now carries a pair because no exception-free rule is in its region, and rainbow trout is not
  fitted. The two keys whose best rule carries a pair the recommendation lacks (BT rearing, grayling) have gaps inside
  one standard error. So on the published tables the tie-break hides no suggestive exception.
- **The last comparison ran on fresh 0.53.0** (`scripts/logs/habitat/20261103_compare-20261103_0838.txt`), before the
  argument #355 is about existed. Installed here: fresh 0.57.1 (0.61.2 released), link 0.78.1 (0.112.3), wet 0.13.1
  (0.13.5). `fresh` comes from `Remotes:`, so CI already builds against its newest. Phase 1 installs fresh. link and
  wet are left as installed: nothing in this PR reads a link build, and two checks on this machine are pinned to link
  0.78.x and a link checkout at the published commit (the stream-slope check and the spawning scores); the retune
  installs the link its build was made with.

## Decided at the gate

No plan gate in this pane: the park is for the coordinator's plan gate. These are the plan's own decisions (mechanism),
2026-12-19, several of them changed by the Plan review (`planning/active/review-plan.md`); the forks that are the
owner's are under `## Open decisions`.

- **The plan is written for decision 1's recommended answer:** this PR carries the cargo's code and its proof on the
  published evidence, and leaves the two retunes (#348, #349), with what the cargo owes the next promotion, unplaced for
  the next backlog pass. The issue's own rule is to split what is more than one PR's work. No new issue is filed: each
  piece left already is one.
- **What the PR closes:** #177, #72, #203, and #355 only if Phase 1's live comparison ran. It carries no closing keyword
  for #63, #148, #348 or #349.
- **This PR changes no tracked table a promotion owns** (`data/tune/<key>_*`, `data/compare/`, `data/thresholds*.csv`,
  `inst/vignette-data/`) and adds no row to `inst/method/settings.csv`, `pipeline.csv` or `checks.csv` (a row stales
  `method.rds` and the generated pages' pins). Why: the tracked tables change only by promotion.
- **The thresholds table gains no column in this PR** (review, blocker 3). `knw_thresholds_table()` writes one column
  list for every run, so a new column would appear in any `0325` run, `ONLY=thresholds` included: it would rewrite
  tracked `data/thresholds.csv` outside a promotion, stale three generated pages' row pins, and be refused against the
  published `knowledge/thresholds/v1`. #63's column in that table, and the set's new version, go to the retune's PR
  (Phase 4 writes them into #348's and #349's bodies).
- **#72 covers three readers, not four** (review, blocker 1). `scripts/0322-tune-grad-extend.R` is #67's record
  (`scripts/README.md`: "not rerun"), and its grade files carry `ref_population` only, so a gate on `ref_edge` there
  could never pass. It is left as it is, and #72's body says so.
- **#72: `ref_population` stays as a written column.** The tracked grade records, the grade receipt and the generated
  pages print it. The readers stop gating on the literal and compare the recorded `ref_edge` with the curve's
  `edge_stream`, read from `<key>_curve.rds`. A reader with no curve on hand says it cannot hold the edge types to the
  curve; it never compares a record with itself (review, blocker 2).
- **#63's direct test is a one-off measurement, not a second curve fit in every run** (review, scope): #63 asks for
  "minutes per species; no grading". `knw_tune_curve()` gains an argument, `dist = TRUE`, whose `FALSE` takes the
  no-distance formula it already has (`R/tune_curve.R:91-96`); only the measurement script passes `FALSE`.
- **#63's third task** is met by the new research file. `research/coho_rearing_tuned.md` and
  `research/rainbow_rearing_tuned.md` are not edited: both describe an earlier run and the generated pages replace
  them. The page blocks (`research/tuning/blocks/*.yml`), which batch 13's Touches name, are not touched either: the
  pages print the published run and are rerun at the promotion.
- **#63's fifth task** (each species' prior from the literature tables, the evidence read against it) stays with #63
  for after the retune: reading the evidence against the prior on tables the retune replaces would be done twice, and
  rainbow trout is not fitted until then.
- **#203's fallback stops the run** rather than counting: a fold scored without its prior is not the method the
  article describes, and the smoke gates already stop a run on a failure.
- **#203's nested check, if nested** (decision 3): the inner folds are the other four of the main fold map (no
  re-deal), and the inner pick takes its region, standard errors and convergence flags from the inner fits. The score
  cache's `spec` gains a field for it, so a cache scored before the change is rescored, as #92 and #260 did.
- **#355:** as the backlog's gate decided (2026-12-06): pass `near_river_lfid`, move the compile into a helper, test it
  with a parameter list the test builds itself. Its acceptance is a live comparison, because no test of the file
  touches a database and the worker path has never run on a fresh that requires the argument.
- **Phase order: batch 50, then 23, then 13, then 46** (review, ordering): #63's measurement refits curves, so the
  curve's fix lands before it is measured, once, at the final code.
- **#348's method table:** `default_mad`'s, the owner's answer of 2026-12-14 at link's gate (above). Recorded, not
  asked again.
- **Batch 46's other gate questions** (one candidate run or two; whether #349's run reads wet's discharge; whether the
  published table moves to the full network; whether `knowledge/fdis/v3` goes up before the evidence rebuild) are not
  asked here: none changes this PR, and each needs link's builds to exist. Phase 4 writes them into #348's and #349's
  bodies for the gate of the move that runs them.
- **The member re-check line** names the shared script as this repository's archived plans do; it is a script's name,
  not a link (review, hygiene: left as is).
- **Comments taken in.** #72's comment of 2026-11-09 (reopened: four readers remain) is Phase 3's #72 tasks, less
  `0322` as above. #348's comment of 2026-12-11 (the join onto the minimal network, the missing bundle, the
  method-table question, the blended build's timing) is answered above and written into #348's body in Phase 4. #177's
  one comment is its claim.

## Open decisions

1. **Build the cargo's code now and leave the two retunes for when link's builds exist?** Neither retune can start: link has not run the provincial builds they read.
   - (a) Recommended: yes. This PR lands the fixes and tests (the comparison runs on current fresh again, the readers check how a grade was made, rainbow trout's return is tested, the exception's evidence is measured on the published run). The published tables do not change. #348, #349 and what remains of #63 and #148 stay open for the next backlog pass to place.
   - (b) wait: build nothing until link's builds exist, so code and retune land together. The comparison stays broken on current fresh, and the first retune is also the first run of every fix.
   If not answered: the build goes ahead as (a).
2. **Does the near-a-river exception keep counting as a departure from `default` when the recommendation is chosen?** On the published tables the tie-break drops a pair only for bull trout rearing and grayling, both with gaps inside one standard error. The answer is provisional: the PR reports the curve test's numbers and the question is put again with them, before the retune.
   - (a) Recommended: keep it. The rule is stated in the research file with each key's measured evidence beside it; no published threshold changes.
   - (b) recommend the exception wherever a key's best rule carries it and the curve with distance scores better on held-out groups than the curve without. Only bull trout rearing's and grayling's published rows could change, at the next promotion, and link reads those rows. The change to the pick is written with the retune, not in this PR, and can be reversed at a later promotion.
   If not answered: the tie-break stays, as (a).
3. **Make the check called nested selection truly nested, or keep the computation and reword what it is called?** Today fold k's pick reads scores from fits that trained on fold k.
   - (a) Recommended: nest it. The check becomes what the articles already call it, file and column names stay, and its published numbers change at the next promotion. A full retune's scoring is estimated to take about 1.8 times as long (25 fits per rule pattern today, 20 more nested); the build measures it on all seven keys and does not land it if it comes out above three times, reporting instead.
   - (b) keep the computation and reword. No extra compute. The methodology article, the pipeline and check registers and one generated page's block say "a check on the choosing, given the scores"; that rewording needs the method bundle rebuilt, so it rides the next promotion.
   If not answered: the build nests it, as (a).
4. **Should the fix for the walk's untied landing (#162) land before the retune's runs, so one regrade carries it?** It changes the walk, so every key regrades when it lands; the retune regrades every key anyway. #85 (one walk pass per river size) is speed only.
   - (a) Recommended: #162 first, #85 not. The retune's grades then come out the same on any database holding the build, so a promotion may take keys from two databases. The retune waits for one more PR.
   - (b) neither. The retune runs on today's walk, and #162 later costs a full regrade and a promotion of its own.
   - (c) both first. The retune's grading is also faster, and it waits for two more PRs.
   If not answered: #348's and #349's bodies name #162 as landing first, as (a).
5. **May this PR add one tracked table and three columns to the tuning summary, under these names?** The table is `data/tune/exception/exception_evidence.csv` with its run table (each key's gap, its standard error, and the curve with and without distance). The columns are `exception_gap`, `exception_gap_se` and `curve_unseen_level_visits`; they are written by the next tuning run, so they first reach a tracked summary at the next promotion.
   - (a) Recommended: yes, under those names. A name can still change until the next promotion publishes it; after that a rename is a new version of whatever reads it.
   - (b) the table only. The summary gains no column, the curve's count of unseen levels is logged and not stored, and #63's first task stays open for the retune.
   If not answered: the table and the three columns, as (a).

## Phase 1: Batch 50, the comparison on current fresh (#355)

Changed by the review: the baseline is fresh 0.53.0, not 0.57.1; three more fresh calls are read; the live comparison
is the acceptance; the setup the later phases need is done here.

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" "$(git remote get-url origin)" 177 177-backlog-move-8-rides-the-next-retune-and --batch 50` (T from `soul_published_tree`). Any line but `FREE`, or a non-zero exit: build nothing of this batch, write the line under `## Open decisions` and stop.
- [ ] Setup for Phases 1 to 4: this worktree's ignored `data/` gets the published evidence (`data/fdis/derived`), the
      seven fitted keys' curves and score caches and their grade tables, copied from the main checkout where it holds
      them or restored with `PULL=TRUE scripts/0336-archive.R`. Hold every copy's md5 to the tracked records and each
      summary's `evidence_md5`. Make a detached worktree of `ea29d632` with the same copies for the before-runs, and
      set `LINK_REPO` to a link checkout at the published run's commit for both trees. Record what was copied from
      where (repo-relative paths only) in `progress.md`.
- [ ] Install fresh at its newest release into a scratch library first (never over the shared library before the suite
      is green on it) and run the full suite against it. `R/known_spawning.R:124-125` pins a predicate md5 "under fresh
      0.57.1"; the files it compiles from are unchanged to 0.61.2, so it should hold: report what its test does. Then
      install to the shared library and say so in the report.
- [ ] Read fresh from 0.53.0, the version the last comparison ran on, to the installed one against every call
      `R/compare_rules.R` makes into it: `frs_params()` (`:140`), the private `.frs_near_river_specs()` (`:162`),
      `frs_habitat_predicates()` (`:165`), the private `.frs_run_connectivity()` (`:589`), `frs_near_river()` (`:640`;
      0.60.0 adds a unique key on the near-river table, and the worker keeps one table across a bin's groups, `:593`),
      `frs_habitat_overlay()` (`:672`; it gained `range_mode`) and `frs_edge_types()` (`:734`). A signature or
      behaviour that moved is fixed here; one that cannot be is filed in fresh's repository and reported. Named as
      read and needing no change unless the read says otherwise: `R/known_spawning.R:104-112` (already passes the
      argument), `scripts/0298-ch-rule-compare.R` (frozen; passes no table) and `data-raw/walk_bank_check.R` (calls
      `frs_near_river()` and a private walk function).
- [ ] Test first, in `tests/testthat/test-compare_rules.R`, with no database and no link config: the new helper compiles
      the predicates for a parameter list the test builds itself that resolves a near-river pair, under `cw` and `mad`.
      On `origin/main` it fails because the helper does not exist; the red that matters is the mutation below. Assert
      the predicate names the near-river table and joins it on `linear_feature_id`; a second case with no pair
      compiles with no table.
- [ ] `R/compare_rules.R`: move the `pred_of` closure (`:164-168`) into a helper in the file's naming style, passing
      `near_river_lfid = TRUE`. In `.knw_compare_bin()`, inside `if (nrow(specs[[model]]))` after
      `fresh::frs_near_river()` writes the table (`:640`), stop unless the table and the scratch `streams` copy both
      carry `linear_feature_id`. The assertion uses `DBI::` calls only: `test-compare_rules.R:86-92` fails if the
      worker function names anything of this package.
- [ ] `DESCRIPTION`: a floor on `fresh` in `Suggests` (0.54.0, from which the argument exists; higher if the read above
      finds a call that needs it).
- [ ] Mutation: drop the argument from the helper and the new test goes red with fresh's stop. Put the fix back.
- [ ] The acceptance, live: chinook rearing through `knw_compare_rules()` on two groups in one bin (`workers = 1`), on
      a database holding the published build, with the installed fresh; `data-raw/compare_parallel_check.R` is the
      existing check of each worker's near-river table and may carry it. Its `default` km for those groups equal the
      tracked `data/compare/` rows, or the difference is reported with the fresh versions either side. If no reachable
      database holds the build, say so: #355 then stays open as "compile fixed, worker path unproved", and the PR does
      not close it.
- [ ] `NEWS.md` bullet under the development heading.

## Phase 2: Batch 23, tuning-code fixes (#203)

Changed by the review: moved ahead of batch 13; the nested design, its cost rule and its harness are stated; the score
cache's `spec` gains a field; "the reference" is defined; the alignment check moves to Phase 4.

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" "$(git remote get-url origin)" 177 177-backlog-move-8-rides-the-next-retune-and --batch 23` (T from `soul_published_tree`). Any line but `FREE`, or a non-zero exit: build nothing of this batch, write the line under `## Open decisions` and stop.
- [ ] Before any edit, from the detached worktree: `data-raw/tune_score_nested_check.R` (new; it calls
      `knw_tune_run(extra = TRUE, smoke = FALSE)` with no grading, so it needs no database) scores the seven fitted
      keys on the published evidence and writes each key's scoring minutes and its `honest` rows to a log under
      `scripts/logs/habitat/`. This is the "before".
- [ ] Unseen level, test first (`tests/testthat/test-tune_curve.R`): a held-out fold holding a data set or era the
      training folds lack gives those visits a zero contrast, as the scorer's held-out matrix does: the training
      factor's first level as the model codes it, not the curve's `ref` (the commonest data set and the latest era,
      `R/tune_curve.R:114-116`), which is close to today's behaviour under another name. Confirm against how the
      scorer builds its held-out matrix before writing the test. The result counts such visits
      (`unseen_level_visits`). Then `R/tune_curve.R:135-141`. The `code:` phrases `inst/method/settings.csv:59-60`
      holds in this file must each stay whole on one line.
- [ ] `scripts/0320-tune-run.R` writes the curve's count to the summary as `curve_unseen_level_visits` (decision 5;
      under (b) it goes to the log line only). The scorer's own count is a column of `<key>_tune.csv`, not of the
      summary.
- [ ] The fallback, test first (`tests/testthat/test-tune_score.R`): a forced fallback under a finite `prior_sd` stops
      `.tune_score_one()` (`R/tune_score.R:273`) with the fold and column named. Force it with an unpenalised column
      aliased with the groups (for example `log_area` constant within each group). `prior_sd = Inf` keeps the dense
      refit. The companion case, a level carried by one group not setting `fallback`, is already tested
      (`test-tune_score.R:319-323`) and stays.
- [ ] The nested check (decision 3; unanswered, nest), test first. For fold k: every rule is rescored on the other four
      folds of the main fold map alone, each inner fit trained on three of them; the pick is made on those scores with
      `.tune_pick()`, its region, standard errors and convergence from the inner fits; the pick is then scored on fold
      k from the fit trained without it (`R/tune_score.R:184-191`). Tests: on simulated visits, a rule that leads only
      through fold k's own groups is not fold k's pick; no fit behind fold k's pick has a training row from fold k.
      `<key>_honest.csv` keeps its columns. `knw_tune_score()`'s `spec` (`R/tune_score.R:163`) gains a field saying the
      check is nested, and `knw_tune_run()`'s cache check (`R/tune_run.R:233-258`) rescores a cache without it, with a
      test beside the existing cache tests in `test-tune_run.R`. `scripts/0320-tune-run.R:82-83`'s note on removing
      caches is corrected.
- [ ] The "after": the same harness on the branch. Report per-key minutes before and after and the old against the new
      `honest` totals (grayling, steelhead and westslope cutthroat point away from the pick today). The fallback stop
      must stay silent on every seed and inner fit of the seven keys, or the key and fold are reported and the stop is
      not landed as written. Above three times the before-minutes summed over the keys: take the nesting back out,
      keep the measurement, write it under `## Open decisions` and go on with the other tasks.
- [ ] Under decision 3 (b) instead: no change to the computation; `knw_tune_score()`'s documentation says what the
      check is, and the rewording of the article and the registers is written into #348's and #349's bodies as owed at
      the promotion (it stales `method.rds`).
- [ ] `devtools::document()`; `NEWS.md` bullet.

## Phase 3: Batch 13, promotion cargo (#72, #148, #63)

Changed by the review: `0322` declined; `0325` and the chinook bundle read the curve; the thresholds table gains no
column; the gap is a package helper; the direct test is a one-off; the measurement has a control.

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" "$(git remote get-url origin)" 177 177-backlog-move-8-rides-the-next-retune-and --batch 13` (T from `soul_published_tree`). Any line but `FREE`, or a non-zero exit: build nothing of this batch, write the line under `## Open decisions` and stop.

### #72: the readers check how a grade was made

- [ ] Test first (`tests/testthat/test-grade_record.R`): one checker in `R/grade_record.R` that takes a grade table's
      head (or its record row) and the key's curve, and passes only when the recorded `ref_edge` is the curve's
      `edge_stream`. A row with `ref_population = "stream_branch"` and other edge types must refuse: today's gates
      pass it.
- [ ] `scripts/0330-compare.R:307`: it holds the curves already (`:171`); call the checker in place of the literal.
- [ ] `scripts/0325-publish.R:113`: in full mode read each `<key>_curve.rds` from the tuning directory, as `0330` does,
      and call the checker; the agreement across tables (`:153-154`) stays. Under `ONLY=thresholds` the heads are the
      records themselves (`:105-106`) and no curve need be on disk: keep the agreement across records and say in the
      run's output that the edge types were not held to a curve.
- [ ] `data-raw/vignette_chinook.R:104`: move the curve read (`:276-277`) above it and call the checker.
- [ ] `scripts/0320-tune-run.R:718-723` keeps writing `ref_population`; its comment says what now reads it.
      `scripts/0322-tune-grad-extend.R` is not edited.
- [ ] Prove it without a database: a short script or logged `Rscript` call applies the checker, exactly as each of
      the three readers calls it, to the seven published keys' heads or records with their curves (all pass; the
      chinook bundle is one key) and to copies whose `ref_edge` is altered while the literal stays (each refuses). Log
      it under `scripts/logs/habitat/`. `git status` shows no tracked table changed.
- [ ] #72's body: what landed, and that `0322` is left as #67's record, with the reason.

### #148: a key returns from `not_modelled`

- [ ] `tests/testthat/test-tune_promote.R`: the tracked tables hold a key as `not_modelled` (summary and curve record
      only, as the fixture near `:382` writes one), a candidate run holds it fitted. Promote the whole run, since a
      returning key always arrives on a new build. After `knw_tune_promote()` the fitted files are in place, the key's
      rows are in the combined comparison table, the `not_modelled` summary is replaced and nothing of the retired
      state remains. The file's fixture writes no receipt (`:33-45`): add one as the test at `:470` does, or leave the
      receipt out of what the test claims. The reverse (fitted to `not_modelled`) is pinned beside the
      `too_few_groups` test (`:285`).
- [ ] Mutation: make the promotion keep the `not_modelled` summary and the test goes red. If the return fails as the
      code stands, fix `R/tune_promote.R` (`.knw_no_fit`, `:464`, and the code that reads it), test first.

### #63: the exception's evidence, measured

- [ ] Test first, then one package helper that takes a tune table and returns the gap and its standard error (the
      held-out deviance of the best rule with no exception minus the best rule's, and that rule's `se_diff`). A grid
      whose best rule has no exception reads 0; a table with no exception-free rule reads `NA`, not 0.
      `scripts/0320-tune-run.R` calls it where the summary is assembled (`:508-547`) and writes `exception_gap` and
      `exception_gap_se` (decision 5; under (b) it writes neither). `R/thresholds_table.R` and `scripts/0325-publish.R`
      are not edited.
- [ ] Test first, then `knw_tune_curve(dist = TRUE)`: `FALSE` takes the no-distance formula on the same folds; the
      default leaves today's fit and every caller unchanged (`R/tune_run.R:272` passes nothing). On simulated visits,
      assert a contrast, not a verdict: with a distance effect added to `tests/testthat/helper-tune_sim.R` (as an
      option that leaves its default draws unchanged) the full curve's advantage over the no-distance curve is larger
      than with none.
- [ ] `data-raw/exception_evidence_check.R`, run once at the branch's final code: for the seven fitted keys it reads
      the tune tables through the helper and refits each curve with and without distance on the published evidence
      (md5s held to each summary's `evidence_md5`), main fold seed. Control first: the with-distance refit must equal
      the summary's `dev_curve` to a relative 1e-6 for every key whose curve counts no unseen-level visit, and for a
      key that counts some the difference is reported beside the count; a key that fails the control stops the script.
      It writes `data/tune/exception/exception_evidence.csv` and a run table naming the commit, the evidence and the
      `mgcv` version, and a log under `scripts/logs/habitat/`. The gaps must reproduce the table at the top of this
      plan.
- [ ] `research/exception_evidence.md`, a topic file with the provenance line and a row in `research/README.md`: the
      tie-break stated plainly (the recommendation is the region's rule with the fewest departures from `default`, and
      the exception counts as one), each key's measured evidence, what sat on the other side of the tie-break, that
      the curve test is one summed deviance with no standard error, and that the numbers are the published run's until
      the next promotion. One sentence in `research/habitat_thresholds_tuned.md` links it (if #429 has replaced that
      file's tables by then, in the file that took their place).
- [ ] `CLAUDE.md`: the `data/tune/` paragraph names `data/tune/exception/`; `scripts/README.md` gains the two new
      `data-raw/` scripts where it lists such checks.
- [ ] `NEWS.md` bullets for the three issues.

## Phase 4: Batch 46, what this move carries of the retunes (#348, #349)

Changed by the review: the DEV comparison has a control and carries the gate proof; the alignment check runs here,
once; the owed list is completed; the backlog edit follows the precedent exactly.

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" "$(git remote get-url origin)" 177 177-backlog-move-8-rides-the-next-retune-and --batch 46 --skip 348,349` (T from `soul_published_tree`). Both members are left to the retune, so it prints nothing; a non-zero exit stops the phase.
- [ ] Prove the cargo moves no published pick: `DEV=1 scripts/0320-tune-run.R` on the published evidence, once from the
      detached worktree of `ea29d632` and once on the branch, each into its own `DEV_DIR` (`data/tune/dev_<name>`).
      Control: the `ea29d632` run's `pick_report.csv` must read `same_pick` for every key, or the comparison proves
      nothing and that is what is reported. Then every key's pick agrees between the two runs. A DEV run scores the
      main seed only, with no bootstrap, nested check or extra seeds: it says nothing about the nested check, which
      Phase 2's harness covers.
- [ ] The grade gate, from the same two DEV runs' summaries: `dev_curve`, `null_heldout_curve` and `grade_withheld`
      per key, and the curve's unseen count on the branch. The scorer counts one unseen visit, in westslope cutthroat
      rearing; the curve fits a subset and may count others. A gate that flips (bull trout spawning's published margin
      is 3.43, grayling's 16.23, and one visit can move 55.3) does not stop the build: it is reported in the PR and
      written into #348's and #349's bodies, since the published tables keep their verdicts until the regrade.
- [ ] `research/bayesian_alignment.md` and `data-raw/bayesian_alignment_check.R`, after the last edit to any file under
      `R/`: the script holds every row of the choices table to its file and line, so run it and update every row it
      reports, not three. The rows `curve_unseen_mode`, `fallback_no_prior` and `honest_nesting` (`:302-307`) and the
      summary line (`:320`) say what the code does from this version and that the published tables predate it; each
      keeps exactly one of the table's verdicts, and the three code anchors (`:66-73` of the script) are rewritten.
      Grep `vignettes/tuning-bayesian-practice.Rmd` for the three findings and reword any sentence that says they are
      open, with the version the fix holds from; rerun its quote check only if a quote moved.
- [ ] #348's body, rewritten top to bottom for today's state: link's bundle exists and names its method table (the
      owner's answer of 2026-12-14); its provincial run is still owed; the network is `cut-min-2 acc-v10`, so the
      retune moves network, access and flow together; wet's blended build is live, so the flow load is reloaded before
      `0310`; whether the evidence must apply the main-stem fill itself is measured first (how many visits sit on lines
      only the fill values). It says it was left unplaced at move 8's gate (#177).
- [ ] #349's body the same way: it waits on link's province-wide builds; rainbow trout and kokanee are modelled again,
      so #148's read of their outcomes comes with its evidence build.
- [ ] Both bodies carry one list, word for word, "Owed by the first promotion after move 8's cargo": the evidence
      rebuild carries the workbook effort, area and seen-fish fixes (#346, #386, #403); the thresholds table gains
      #63's columns there, its published set becomes a new version, and `inst/receipt/thresholds.yaml`'s statement
      that every value is a pick or a count is revised; the summary's new columns appear; the method and chinook
      bundles, the bibliography and the README figure rebuild (`0335`); the pins a promotion cannot revise; the
      generated pages rerun, and #398's figures if merged; the chinook parameter-set tables a chinook promotion stales
      are rescored; a row is appended to `data/archive_index.csv`; `data/tune/exception/` and
      `research/exception_evidence.md` are remeasured on the new run; the three `research/bayesian_alignment.md` rows
      drop "the published tables predate it"; #148's outcome read; the link the build was made with is installed
      first. Both also carry batch 46's unanswered gate questions, decision 2's provisional answer with the curve
      test's numbers, decision 4's answer, and any gate flip found above.
- [ ] #63's body: tasks one to three ticked with where each landed (the thresholds-table half of task one named as
      waiting for the retune), decision 2's answer, and that the fifth task waits for the retune. #148's body: the
      first task ticked, the second rewritten for link modelling rainbow trout and kokanee again. Each says it was
      left unplaced at move 8's gate (#177).
- [ ] #177's body gains "Left unplaced at the gate": #348, #349, #63's and #148's remainders, with the reason.
- [ ] `planning/backlog.md`, a hand edit in the form move 25's split took. Move 8's row: the batches cell becomes
      `13, 23, 50:` with its issue count corrected and "(batch 46, and the remainders of #63 and #148, left unplaced
      at the gate, recorded in #177's body)", because the merge ticks the first checkbox of every batch the cell
      names. Batch 46's carry line: "Carried by move 8, #177; not done there: left unplaced at its gate (date), which
      the next `/backlog-sweep` places". Batch 13's carry line names #63's and #148's remainders in the form batch 38's
      takes. The `## Order` row for batch 46 says "(left unplaced at move 8's gate)". A dated `**Verified:**` paragraph
      records the hand edit and that "move 8's promotion" and "move 8's evidence rebuild" elsewhere in the file now
      mean the move that will carry #348 and #349.

## Owed at the end (reported, done after merge)

- [ ] The retunes themselves (#348, #349) and the promotion: the next backlog pass places them; they start on the
      owner's word once link's builds exist.
- [ ] Decision 2 put to the owner again with the curve test's numbers, before the retune.
- [ ] fresh installed on the other machine that runs this repo's database steps, before a comparison runs there.

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved:

- **#355:** the helper's test is green on fresh's newest release and red with the argument dropped; the live
  comparison of chinook rearing on two groups in one bin runs and reproduces the tracked `default` km.
- **#72:** the checker, called as each of the three readers calls it, passes the seven published keys and refuses a
  table whose edge types were altered while its literal stayed.
- **#148:** the return test goes red when the promotion is made to keep the `not_modelled` summary.
- **#63:** the helper reproduces this plan's table from the tune tables; the with-distance refit reproduces each
  summary's `dev_curve`; the simulated contrast separates a distance effect from none.
- **#203:** the unseen-level test, the fallback stop and the nesting tests are red on `origin/main`; the harness shows
  the stop silent and the cost under three times over the seven keys; the DEV runs agree on every pick after the
  baseline reproduces the published picks; no grade gate flips, or the flip is reported.
- **Nothing a promotion owns moved:** `git diff --stat origin/main...HEAD -- data/tune/*.csv data/compare data/thresholds.csv data/thresholds_groups.csv inst/vignette-data inst/method`
  is empty, and `test-vignette-data.R` and `test-tuning-report.R` pass where `data/` and `research/` exist.
- `lintr::lint_package()` per file against `origin/main`; `pkgdown::check_pkgdown()` if an export is added;
  `data-raw/bayesian_alignment_check.R` passes; `data-raw/public_sweep.py` over the tree and the branch's commit
  messages before the PR.
