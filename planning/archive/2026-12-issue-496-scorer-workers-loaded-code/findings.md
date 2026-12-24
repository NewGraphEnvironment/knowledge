# Findings — Tuning: the scorer's parallel workers run the installed package, not the checkout's code (#496)

## Issue context

**If we do it:** a parallel scoring run uses the code of the checkout it was started from. **If we never do:** a change to the scorer, tested by a parallel run from a checkout, is scored by whatever version of the package is installed, and the run reports no difference.

## What was seen

`.tune_score_wsg()` (`R/tune_score.R`) scores the grid on socket workers with `parallel::parLapply(cl, pats, .tune_score_one, ...)`. The function travels with its environment as a reference to the `knowledge` namespace, and a worker resolves that to the installed package. The copies `clusterExport()` puts in the worker's global environment are never reached, because the installed namespace is searched first. The comment there ("a worker loads no package"), and the one in `tests/testthat/test-tune_score.R`, hold only where the package is not installed.

Reproduced while planning #474: with `pkgload::load_all()` on a checkout of 0.20.0 and 0.19.0 installed, `.tune_glm_fe()` was replaced in the loaded namespace by a function that only stops; a worker still saw the installed function, and its namespace path was the installed one. With the checkout installed into a library put first with `R_LIBS`, the worker loaded that copy.

`R/link_walks.R` already states the rule for its own workers and passes its helpers as arguments. The smoke run is serial, so it does run the checkout's code, which hides the difference.

## Plan

- [ ] Make the scorer's workers run the loaded code, or stop when the installed package's scorer differs from the loaded one, with a test that fails on the present code.
- [ ] Read the package's and the scripts' other clusters (`R/compare_rules.R`, `scripts/0320-tune-run.R`, `scripts/0330-compare.R`, `scripts/0322-tune-grad-extend.R`) for the same thing.
- [ ] Say which past checks relied on a parallel run from a checkout, #203's before-and-after of the nested check among them (`data-raw/tune_score_nested_check.R`), and rerun any whose installed version cannot be shown to hold the code it tested.


**Also found (2026-12-22):** `data-raw/grayling_use.R` line 173 starts a cluster and exports functions to it by name too, so it belongs in the list of clusters to read.


## What the workers ran (2026-12-23)

`parLapply()` sends `.tune_score_one()` itself, body and arguments, so that function was always the checkout's. Only the
names it looks up, `.tune_glm_fe()` and `.tune_group_dev()`, came from the installed package. A name the installed package
lacks is found in the worker's global environment, where `clusterExport()` put the checkout's copy (probed). So, for a run
from a checkout with the prior (`fa638f24`, 2026-10-23 14:20, or later):

| installed version | what the workers ran |
|---|---|
| none, or before `84c3c785` (2026-10-22 18:26) | the checkout's helpers |
| `84c3c785` to before `8a204611` (2026-10-23 11:16) | the checkout's solver with an older `.tune_group_dev()`: a silent mix. Tried on the published records with no rule, `default` and the published pick, their size and gradient limits only: bull trout rearing scores 151 to 158 too high; chinook, grayling and steelhead rearing do not change; the other three keys were not tried |
| `8a204611` to before `9d8f1369` (2026-10-23 13:35) | the checkout's solver and today's `.tune_group_dev()`: today's numbers |
| `9d8f1369` to before `fa638f24` | stops: "unused argument (ridge = ridge)" |
| `fa638f24` or later, before `823bf2eb` | today's numbers: the changes between are a `stats::` prefix and the fall-back columns' names |
| `823bf2eb` (2026-12-22) or later | today's solver |

Those older versions were on one branch for part of two days, so such an install is unlikely. It is also ruled out by the
runs' own tables. The smoke run scores each key's `default`, `link`-tuned and previous rules in the main process
(`<key>_smoke.csv`), and the workers score the same rules in the grid (`<key>_tune.csv`). Compared at every commit holding
both (`data-raw/tune_worker_history_check.R`, `scripts/logs/habitat/20261224_tune_worker_history_check.txt`, which also
holds #203's and #91's rows below):

| tables | commit | keys | rules in both | largest difference |
|---|---|---|---|---|
| `data/tune` | `eb7b382c`, 2026-10-24 | 8 | 24 | 0 |
| `data/tune` | `5500b94a`, 2026-10-27 | 8 | 24 | 0 |
| `data/tune` | `91ae2f5d`, 2026-11-04 (run `20261104_0543`) | 7 | 21 | 0 |
| `data/tune` | `4dee2e2a`, 2026-11-13 (run `20261103_0838`, the published one) | 7 | 21 | 0 |
| `data/tune/grad_fwa` | `b573db4b`, 2026-10-27 | 8 | 24 | 0 |
| `data/tune/grad_fwa` | `91ae2f5d`, 2026-11-04 | 7 | 21 | 0 |
| `data/tune/grad_fwa` | `4dee2e2a`, 2026-11-13 | 7 | 21 | 0 |

Bull trout rearing is in each, the key an older helper would have moved.

| past parallel run | stands because |
|---|---|
| the published run and the runs in the table above | main process and workers agree; and #474 reproduced the seven published tables, 50,439 rules, largest difference 0, on workers shown to run its branch (`20261222_tune_table_compare-474-*`, `20261222_tune_worker_proof-474.txt`) |
| the `0320` runs of 2026-10-24 to 10-27 whose tables were replaced | nothing rests on them |
| #203's nested check, before and after (2026-12-20) | its "before" rows are the published nested check exactly (rules and deviances), and `default`'s and no rule's deviance per fold are the published ones in both runs, for all seven keys. The stop on a fold the prior cannot cover sits in `.tune_score_one()`, which travelled |
| #91's snap limit (`data-raw/snap_limit_sensitivity.R`, 2026-10-27) | the chosen cell (200 m, 500 m) has the pick and every rule of the region of that day's Atlas-gradient tables, for both keys (117 and 91 rules); those tables' workers agree with the main process. All six cells ran in one process |
| #226's window readings, #276's parameter sets | each run's control gave the published chinook table back, in the same process |
| #280's and #331's DEV runs | each control run reproduced the published table (`20261204_tune_table_compare-gr-control`, `20261205_tune_table_compare-ch-control`) |
| #120's setups, #158's and #165's second-database runs | the solver table above; #158 reproduced the published run of its day |
| #474's DEV runs | the branch was installed for the workers, and shown |
| 2026-10-17 to 10-19, the 30 % ladder `data/tune/grad_ext/` (#67) among them | `.tune_score_one()` then called no function of this package |
| the DEV runs of #111 (2026-10-28), of #120 on the provincial minimal network (2026-11-03) and of #145 on the full build (2026-11-04) | their picks are those of a run in the table above, key for key: #111's 8 of 8 are `5500b94a`'s, #120's are run `20261103_0838`'s and #145's are run `20261104_0543`'s (their archives) |
| #73's two runs of 2026-10-23 that compared the group-absorbing fit with the dense one, which `inst/method/settings.csv` (`fit`) cites | the two agree to 2.5e-9 relative on bull trout rearing, which an older `.tune_group_dev()` in one of them would have moved by about 150; in both, it would score the two fits alike and leave the comparison standing |
| the other runs of 2026-10-22 and 10-23, before the prior | not shown; their tables were replaced |
| any other parallel run from a checkout after the prior | the solver table: today's numbers, a stop, or, from an install made in the 17 hours to 2026-10-23 11:16, the mix. None is known to have been |

## The other clusters (2026-12-23)

Package names in the body of each function a worker runs, from `all.names()` against the namespace; reread at Phase 2,
2026-12-24, after the fix, with the same result and no script edited:

| cluster | what a worker looks up in this package |
|---|---|
| `R/tune_score.R` | `.tune_glm_fe()`, `.tune_group_dev()`: the defect; from Phase 1 both travel with the function that calls them |
| `R/compare_rules.R` (`.knw_compare_bin()`) | nothing; its environment is the global one, and a test holds it |
| `R/link_walks.R` (`.knw_walk_chunk()`) | nothing; `.knw_pg_array()` and `.knw_walk_batches()` arrive as arguments and call nothing of the package |
| `scripts/0330-compare.R`, GeoPackages | nothing; `.knw_segment_water()` and `.knw_rule_class()` arrive as arguments, in the global environment |
| `scripts/0322-tune-grad-extend.R` | `knw_compare_rules()`, after the worker itself runs `pkgload::load_all()`: the checkout's |
| `scripts/0320-tune-run.R` | starts none of its own; scoring and walks go through the package |
| `data-raw/grayling_use.R` | nothing; its functions are defined in the script's global environment, where the exported copies are found |
| `scripts/0291`, `0293`, `0295`, `0297`, `0298` (frozen) | nothing; each script's own functions |

## For the build

- A mock that stops cannot show the defect: `.tune_score_wsg()` scores the no-rule model in the main process, which runs
  the mock too.
- `inst/method/settings.csv` and `pipeline.csv` name `R/tune_score.R` with no line number, so only
  `research/bayesian_alignment.md`'s lines move.
- One open pull request, #514, edits `NEWS.md` and `scripts/README.md`, and no scorer or test file this plan names.
- `data/tune/flow_window/control/` holds no `_tune.csv`, so part (a) cannot read #226's control; its log can.

## Errors Encountered

| Error | Resolution |
|-------|------------|
