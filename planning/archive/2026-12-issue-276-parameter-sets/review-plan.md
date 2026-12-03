# Plan review for #276 (Plan agent, 2026-12-02, before the baseline)

Blockers raised: 3
Owner forks: 1

Each finding was probed where cheap before it was folded: the full-grid control took 3.3 min in
`scripts/logs/flow_window/20261122_chinook_window_tune.txt` (line 46) and gave the published run back to 1e-6
(line 51); the population cut gives 4,858 visits, 234 detections, 45 groups; `cw_deploy` is NA on all 1,082
first-order visits of the population.

## Blockers

1. **The guard contradicted "if a set beats the best, the best and region move".** `.tune_sel()` reads `ddev_best`
   and `se` against the best of the grid it is given, so a guard on the joint call would refuse exactly when a set
   wins. Folded: the guard sits on a control call of the published grid alone; the sets are read from a second call.
2. **A small grid cannot give the published region, bootstrap share or seed checks, and the full grid is cheap**
   (3.3 min on 12 workers). Folded: the "small grid" decision is gone; control on the 6,149-rule grid from
   `CH_rear_tune.csv`, joint call with the sets, one `extra = FALSE` call per extra seed. (The grid holds 6,149 rules;
   the plan's 6,150 counted the header.)
3. **The first-order exception as worded was not bcfishpass's predicate; rendered faithfully it never fires.** The
   SQL's `channel_width <= max` is NULL on a missing width, and `cw_deploy` is NA on every first-order visit. Folded:
   the closure needs a width for the exception, the database stage and its staged file are dropped, and the report
   counts the 1,082 visits.

## Gaps (all folded)

1. Reading (3) needed an all-MAD rule: `allmad` (wet and fwapg) added; on fwapg the cw/MAD contrast exists only in the
   29 groups with an fwapg MAD.
2. The fair comparator is the nested selection (1322.677), not the pick chosen on the same deviances: added, with
   per-fold sums beside `CH_rear_honest.csv`.
3. The extra seeds are among the tests the tuned rules face: region on seeds 55 to 58 added.
4. Set rows' grid columns specified: `departures` NA so a set is never the pick, unique `bfp_` names, joint pick
   columns not reported.
5. "Where they agree, where they differ" had no table: a visit-level cross-tab (`ch_rear_agree.csv`) added.
6. Published rules must go through `knw_rule_in()` with the walk index and `src = "pick"`; the closure returns no NA:
   written into Phase 4.
7. Spawning listing: strict floors and the SQL's extra pass rules added; link's `default` read at the published link
   sha, not the installed link.
8. Evidence path from a worktree, and no home path in tracked files: written into Phase 4 and the decisions.
9. Staged directory not ignored: moot, the stage is dropped.
10. The set closure gets testthat cases in `R/` instead of a printed check: Phase 2.

## Assumptions (stated in the plan; all measured by the review)

- `psf_fraser`'s 16 unlisted groups read as no habitat matches the SQL's inner join; a rule constant within a group
  scores about the no-rule deviance there, which the report says.
- The own-29-groups reading is the groups' share of the 45-group score, with a paired SE, never a region.
- Strict `>` on MAD, the 100 m³/s cap and the gradient and width bounds are inert or nearly so in the population.
- The 1e-6 guard is achievable: the scorer is unchanged since before the published run, and workers do not change it.
- Licence: the derived files go under NOTICE's "Terms not yet settled" and into #76's body.

## Scope

1. Width source (`cw_deploy` against bcfishpass's own table with 2,318 field-measured widths): decided as mechanism,
   `cw_deploy`, because CLAUDE.md forbids scoring a width rule against the visits' own measured widths; the report
   names the departure.
2. Region definition for the sets: decided, the sets join the grid as candidates never picked, read in the joint
   call.
3. Tracked outputs under `data/tune/`: decided on the `flow_window/` precedent; the run table names `tune_run`
   20261103_0838 and the report says a promotion stales it.
4. Spawning: an owner fork, under Open decisions in `task_plan.md`.
5. `group_dev` on the exported scorer: kept, with `group_null` added and its shape specified.

## Ordering

- Pre-register the readings before scoring: added as Phase 3.

## Files the plan names

R/tune_score.R
R/tune_run.R
R/rule_in.R
R/tune_grid.R
R/bfp_rule_in.R
tests/testthat/test-tune_score.R
tests/testthat/test-bfp_rule_in.R
data-raw/chinook_window_tune.R
data-raw/bcfishpass_sets_read.R
data-raw/bcfishpass_sets_score.R
scripts/0320-tune-run.R
data/tune/CH_rear_tune.csv
data/tune/CH_rear_groups.csv
data/tune/CH_rear_summary.csv
data/tune/CH_rear_honest.csv
data/tune/CH_spawn_summary.csv
data/tune/bcfishpass_sets/
research/bcfishpass_parameter_sets.md
research/README.md
inst/NOTICE.md
CLAUDE.md
NEWS.md
scripts/README.md
