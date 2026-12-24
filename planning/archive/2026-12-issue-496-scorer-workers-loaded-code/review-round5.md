# Code-check round 5: #496

Reviewed: the sentences changed by `45de8e2b` in `task_plan.md` and `review-plan.md`, and issue #496's body as of
2026-12-24 03:21 UTC ("Past runs" in full, and the "Plan" boxes), each clause against its producer.

## Checklist read

- `code-check.md`: the prose of "One fact derived twice" and "Documentation Staleness" in full, and most of "A guard's
  scope, escape hatches, and remedies" (its last paragraphs, the table rows and the evidence blocks not read). No other
  heading, and no other checklist file, was read.

## Clean

No clause of the changed sentences is false, and the four corrected facts have no other copy that disagrees.

## Enumeration

20 sentences or clauses: 20 hold. "Own script" is a separate reading of git history and the logs, written for this round;
it does not use the branch's check.

| # | where | sentence | verdict | source |
|---|---|---|---|---|
| 1 | task_plan.md:18 | no published or past run needs rescoring, so the gate does not arise | holds | rows 2 to 4, and the table in findings |
| 2 | task_plan.md:19 | which version was installed for a past run cannot be shown | holds | for the runs meant; #474's own runs are the exception, stated in findings and the issue |
| 3 | task_plan.md:19-21 | in the seven sets of tables committed with both, main process and workers agree exactly, the published run's among them | holds | own script: 7 sets, 8/8/7/7/8/7/7 keys, 24/24/21/21/24/21/21 rules, difference 0; `4dee2e2a` is the published run's |
| 4 | task_plan.md:21 | the other runs are taken one by one in findings | holds | findings, second table of "What the workers ran" |
| 5 | review-plan.md:9-11 | an install from a window on those two days would mix an older group helper in silently | holds | findings' version table: 2026-10-22 18:26 to 10-23 11:16. "Those two days" is not named earlier in this file; the pointer to findings supplies it |
| 6 | review-plan.md:11 | findings has the window and its effect | holds | the same row: the window, 151 to 158, and what was tried |
| 7 | issue, Past runs, opening | the installed version cannot be shown; the scores can be compared; nothing needs rescoring | holds | as rows 1 and 2; its last sentence gives #474's exception |
| 8 | issue, opening | the script reads tracked tables and git history alone | holds | its reads: `git show`, two nested-check logs and the snap-limit log, all tracked |
| 9 | issue, tuning runs | seven sets, five commits, 2026-10-24 to 2026-11-13 | holds | `eb7b382c`, `5500b94a`, `b573db4b`, `91ae2f5d`, `4dee2e2a` and their dates |
| 10 | issue, tuning runs | a run scored the rules in its main process, on the checkout's code, and again on its workers | holds | `0320` calls `load_all()`. The seventh set's grid tables have the same bytes as the sixth's, but are a run of their own: its log scores every key on 12 workers, on other evidence md5s |
| 11 | issue, tuning runs | the two agree exactly in all seven, the published run's among them | holds | row 3 |
| 12 | issue, #203 | the rows from before are the published nested check exactly, all seven keys | holds | own script: 35 folds, rule and three deviances, against the tables at HEAD |
| 13 | issue, #203 | `default`'s and no rule's scores are the published ones before and after | holds | own script, both logs |
| 14 | issue, #203 | its stop sat in the function that travelled; its one edit to a function that did not only names the columns | holds | `38028a6e` parsed against its parent: of the three functions a worker runs, `.tune_score_one()` (the stop) and `.tune_glm_fe()` (`fallback_cols`, with `fallback` the same test) changed; no other #203 commit touches the file |
| 15 | issue, #91 | the chosen limits give the pick and region of that day's Atlas-gradient sensitivity tables, both species | holds | own script: `b573db4b` (2026-10-27) matches, 117 and 91 rules; that day's main tables (`5500b94a`) do not, and the sentence no longer names them |
| 16 | issue, last | #226, #276, #280 and #331 had a control that gave the published table back | holds | the window run's log (6,149 rules to 1e-6), the parameter-set log (difference 0), the two control comparisons ("the same") |
| 17 | issue, last | #474's ran on workers shown to hold its branch | holds | `20261222_tune_worker_proof-474.txt`, four TRUE |
| 18 | issue, box 1 | the function and the two it calls travel in one environment, parent the worker's global; the tests fail on the code before, both ways | holds | `.tune_score_worker()` and the two tests read; the failing runs are progress.md's record, not rerun here |
| 19 | issue, box 2 | no other cluster looks up a function of this package on a worker, bar `0322`, which loads the checkout first; a test holds the package's own | holds | every `makeCluster()` in the repository listed; the five frozen scripts name nothing of the package; `0322`'s and `grayling_use.R`'s workers read; `test-compare_rules.R` holds the package's own and `0330`'s two helpers; the body of `0330`'s worker not reread (round 4) |
| 20 | issue, box 3 | which past checks relied on a parallel run is said, and none is left to rerun | holds | "Past runs" and findings |

Other copies of the four corrected facts, in the files the branch changed (review-round files left out):

| fact | copies | agree |
|---|---|---|
| #91 matched the Atlas-gradient tables | findings, the script's header and part (c), its log, `task_plan.md` Phase 3, `review-plan.md` item 4 | yes |
| the population is the tables holding both scores | `NEWS.md` ("at every commit holding both"), findings, `progress.md` Phase 3, `review-plan.md` item 1, the script's header | yes |
| #120's DEV runs are the provincial ones | findings alone; the issue no longer states it | yes |
| the older helper's window and effect | findings alone; `review-plan.md` points there | yes |

`scripts/README.md` says only what the check reads and that workers now run the run's own code, which agrees with
`NEWS.md` and the code. The history check and the test suite were not rerun this round.
