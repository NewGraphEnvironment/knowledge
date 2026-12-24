# Code-check round 4: #496

Reviewed: `git diff 2c213089...ef3e3510`, and issue #496's body as of 2026-12-24 03:14 UTC. No defect in the fix, its
tests or the history check. Four statements in the records do not hold: three in the issue's "Past runs" (one of them
also in the plan), one in the plan review's record.

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of the 14 sections under "Mechanisms" (table rows and evidence blocks skipped), and
  "Documentation Staleness", "An assertion that matches an interpolated value cannot see the claim around it" (its first
  part) and "Do not edit files a long test run is reading"; the other 22 headings not read.
- `code-check-r.md`: the first 1,500 characters of 15 headings (longer ones not in full, evidence blocks skipped), the
  others not read: a `data-raw/` script must load the source tree; Tests that silently do not run; Under `R CMD check`,
  tests run from a temp dir; `deparse(body(f))` excludes formal defaults; `system2(stdout = TRUE)` warns; a
  `function(...)` mock; `clusterApply()` returns `NULL`; CSV whitespace; `tolerance` is RELATIVE; `strsplit()`;
  `load_all()` refuses an installed dependency; Read-back shape; `paste()` with a zero-length argument; `identical()` on
  two reader results; `match()` treats NA as a value.
- `code-check-shell.md`: "Git plumbing calls whose default answers a different question" (in part); the other headings
  not read.
- `code-check-spatial.md`: none read; the branch has no spatial code.
- index, diff and changed files read from file (the index by comparing it with the copy in the repository's `CLAUDE.md`,
  which was read, and reading the 11 lines that differ; the diff through git by path; of the changed files, the parts the
  diff touches)

## Findings

- **[severity: fragile]** issue #496's body, line 23 ("Past runs", third bullet): "The chosen limits give the same pick
  and the same region as that day's published tables, for both species" is false. They match that day's Atlas-gradient
  sensitivity tables (`data/tune/grad_fwa/` at `b573db4b`), which are never published. The published tables of the same
  day (`5500b94a`) differ on both keys: chinook rearing `g<=0.11` with 164 rules in the region against `g<=0.15` with 117,
  bull trout rearing `g<=0.3` with 161 against `g<=0.25` with 91. `findings.md:64`, the script and the plan say "Atlas-gradient"
  and are right. "That day's Atlas-gradient tables" fixes it. Not a line an earlier round is listed as changing.
  - **Rule:** code-check.md "One fact derived twice"
- **[severity: fragile]** planning/active/task_plan.md:19-21 and issue #496's body, line 21: "the others whose tables were
  committed from 2026-10-24 ... each scored a few rules in the main process" (the issue: "those committed from
  2026-10-24. Each scored a few rules per key in the main process") takes in runs that did not. Tables of parallel runs
  committed since then with no smoke run beside them: #91's snap limit (2026-10-27), #276's
  `data/tune/parameter_sets/ch_rear_scores.csv` (2026-12-02) and #203's two nested-check tables (2026-12-19, by commit
  date); the script's own header says "no smoke run" of the first and last. #226's (2026-11-21) have a smoke table and no
  grid table to hold it to. The population is the runs whose smoke and grid tables are both committed, as the issue's next
  sentence has it. The conclusion stands. **This is inside round 3's fix, in both places.**
  - **Rule:** code-check.md "One fact derived twice"
- **[severity: fragile]** issue #496's body, line 25: "The DEV runs of #111, #120 and #145 gave the picks of a run covered
  above" is false for #120's four-group DEV runs of 2026-11-02. All four picked `mad>=0.021` for bull trout rearing
  (`scripts/logs/habitat/minimal_network_120/dev_zz415_*`), which no covered run picked, and that is the key an older
  helper would have moved. `findings.md:70` is right: it says "of #120 on the provincial minimal network", and its last
  row takes the four-group runs. The issue dropped the limit. **This is inside round 3's fix.**
  - **Rule:** code-check.md "One fact derived twice"
- **[severity: fragile]** planning/active/review-plan.md:10-12: round 3's fourth finding named this passage beside
  `findings.md:35`, and only `findings.md` was changed. It still says an older helper "moves bull trout rearing by 151 to
  158" with neither the three scores tried nor the size-and-gradient limit, and that "an install from 2026-10-22 or 10-23
  would mix an older group helper in silently", which holds only to 11:16 on 10-23: a later install that day gives today's
  numbers or stops (`findings.md:36-38`). Minor: it records what the review said before the table was made.
  - **Rule:** code-check.md "Documentation Staleness"

## What was checked

- The history check was rerun at HEAD in a detached worktree, since removed: exit 0, its log byte-identical to the
  committed one.
- The older `.tune_group_dev()` of `84c3c785` and `ca78ca61` was rerun on the published evidence for four keys, three
  scores each.
- `test-tune_score.R` (202 expectations) and `test-compare_rules.R` (59) pass on a copy of HEAD, over an older installed
  version.
- Both setup runs' logs (#120) print the smoke run's scores and the workers' gaps from the best: `default` and the
  `link`-tuned rule agree to 0.1 in each. The record could cite this; it rests on the solver table now, which is enough.
- Not checked: which version was installed for any past run; the full suite was not rerun (its output was read).

## Enumeration

163 claims, one row per factual sentence or table row (a sentence with several facts has several rows; a run of plain
messages or like sentences has one). 152 hold: 101 checked this round, 51 carried as "holds (round 3)", their text
unchanged since `87f2580d`, some of them in groups round 3 or an earlier round checked under one row. 6 are intent or
plan. 5 do not hold, one of the four findings covering two rows. Of the 17 rows round 3's fixes changed (in bold), 3
do not hold.

### NEWS.md

| # | line | claim | verdict | checked against |
|---|---|---|---|---|
| 1 | 4 | workers score with the code the run was started from | holds | `R/tune_score.R` builder; both worker tests pass |
| 2 | 4 | a helper change tried from a checkout with several workers was scored without it, silently | holds | round 2's run of the old scorer over an installed 0.19.0 |
| 3 | 4 | no published number changes | holds | the published run's row in the log |
| 4 | 4 | at every commit holding both, main process and workers agree exactly | holds | history check rerun this round, log byte-identical |

### scripts/README.md

| # | line | claim | verdict | checked against |
|---|---|---|---|---|
| 5 | 674 | the script asks whether past parallel runs scored with their checkout's code, from tracked tables and history | holds | the script |
| 6 | 675 | since then a run's workers always do, whatever version is installed | holds | the builder's parent is the global environment |

### R/tune_score.R, comment above `.tune_score_worker()`

| # | line | claim | verdict | checked against |
|---|---|---|---|---|
| 7 | 487 | the function and the two it calls travel in one environment | holds | code; `all.names()` of the three bodies |
| 8 | 488 | a function sent as it is keeps the namespace, which a worker takes from the installed package | holds (round 3) |  |
| 9 | 490 | a function left out stops the run rather than being read from there | holds (round 3) |  |

### tests/testthat/test-tune_score.R, comments

| # | line | claim | verdict | checked against |
|---|---|---|---|---|
| 10 | 105 | the next test shows whose code the workers run | holds | the test |
| 11 | 111 | each helper is replaced in the loaded namespace alone | holds (round 3) |  |
| 12 | 112 | a worker reading the installed package would score with the helper as it was | holds (round 3) |  |
| 13 | 113 | the stand-ins return values and never stop; the no-rule model is scored in the main process | holds (round 3) |  |
| 14 | 114 | with no installed copy a pass says nothing | holds (round 3) |  |
| 15 | 141 | default arguments too: a worker evaluates them | holds | R evaluates a formal's default in the callee |

### tests/testthat/test-compare_rules.R, comment

| # | line | claim | verdict | checked against |
|---|---|---|---|---|
| 16 | 92 | four functions are handed to workers as arguments, by the walk and by `0330`'s GeoPackages | holds | `R/link_walks.R:169`, `scripts/0330-compare.R:446,448` |

### data-raw/tune_worker_history_check.R

| # | line | claim | verdict | checked against |
|---|---|---|---|---|
| 17 | 3 | until #496 the workers took two helpers from the installed package | holds (round 3) |  |
| 18 | 4 | no log says which version that was | holds | tuning logs name no installed knowledge; #474's proof log is the exception its row states |
| 19 | 5 | what the workers computed can be shown from tracked tables alone | holds | for (a) to (c), which it introduces |
| 20 | 6-8 | (a) the smoke run scores a few rules in the main process before the workers score the whole grid, those rules in it | holds | `knw_tune_smoke()` takes no workers at any of the five commits |
| 21 | 8 | (a) every commit that changed a smoke table in the two directories is compared | holds (round 3) |  |
| 22 | 9 | a commit that compares no rule stops the check | holds | the two `stop()` calls |
| 23 | 10-12 | (b) 2026-12-20, no smoke run; what is compared before and after | holds | `tune_score_nested_check.R:84`, `smoke = FALSE` |
| 24 | 13-14 | (c) 2026-10-27, no smoke run; both keys, pick and region, against the Atlas-gradient tables of that day | holds | `snap_limit_sensitivity.R`, `smoke = FALSE`, `fwa_gradient`; `b573db4b` |
| 25 | 15 | **the other parallel runs, and why each stands or does not matter, are in the archive** (round 3's fix) | holds | findings:59-73, whose last row takes every run not named |
| 26 | 17-18 | INPUT: the tables read; (b) and (c) read the commit their run was measured beside | holds | `honest_commit`, `snap_commit` |
| 27 | 19-20 | INPUT: the two dated logs | holds | paths exist |
| 28 | 21 | OUTPUT: a second run of the day is numbered; stops after writing the log on a difference past 1e-6 | holds | this round's rerun wrote `-2.txt`; code order |
| 29 | 23 | seconds, no database | holds | rerun |
| 30 | 29 | `honest_commit` is the published run, whose nested check #203 ran beside | holds | `4dee2e2a` 2026-11-13; next promotion: none before 2026-12-20 |
| 31 | 30 | `snap_commit`: tables of 2026-10-27 on the evidence the chosen limits built | holds | commit messages of `5500b94a` and `b573db4b` |
| 32 | 47 | message: a shallow clone lacks the history | holds | git |
| 33 | 53-59 | messages of (a): each run's smoke rules against the workers' table; no commit touches a smoke table | holds | log, code |
| 34 | 68-74 | messages of (a): no smoke rule in the grid; keys, rules and largest difference | holds | log, code |
| 35 | 79-92 | messages of (b): the published check of `4dee2e2a`; folds; rules and differences | holds | log, 7 keys of 5 folds |
| 36 | 97-109 | messages of (c): the chosen limit; a key missing from the log; same pick and region | holds | log; the CSV's 200/500 rows |
| 37 | 112-119 | verdict and final stop | holds | round 2 made each part fail |

### planning/active/findings.md, from line 25

| # | line | claim | verdict | checked against |
|---|---|---|---|---|
| 38 | 27 | `.tune_score_one()` itself, body and arguments, was always the checkout's | holds (round 3) |  |
| 39 | 28 | only the two helpers it looks up came from the installed package | holds (round 3) |  |
| 40 | 28-29 | a name the installed package lacks is found in the worker's global environment | holds (round 3) |  |
| 41 | 29-30 | the prior came in at `fa638f24`, 2026-10-23 14:20 | holds | `git log` |
| 42 | 34 | none, or before `84c3c785` (10-22 18:26): the checkout's helpers | holds | helpers hashed at 17 commits |
| 43 | 35 | `84c3c785` to before `8a204611` (10-23 11:16): an older `.tune_group_dev()` | holds | two older versions, `84c3c785` and `ca78ca61`, both unlike today's |
| 44 | 35 | **tried with no rule, `default` and the published pick, size and gradient limits only: bull trout rearing 151 to 158 too high** (round 3's fix) | holds | rerun on the published evidence: 151.57, 151.05, 157.47, the same for both older versions |
| 45 | 35 | **chinook, grayling and steelhead rearing do not change; the other three keys were not tried** (round 3's fix) | holds | rerun: nine sums equal to 4 decimals; seven keys less four |
| 46 | 36 | `8a204611` to before `9d8f1369`: today's `.tune_group_dev()`, no solver of its own (round 1's row) | holds | hashes |
| 47 | 37 | `9d8f1369` to before `fa638f24`: stops on the unused argument | holds | no `ridge` formal at `9d8f1369` |
| 48 | 38 | `fa638f24` to before `823bf2eb`: a `stats::` prefix and the fall-back columns' names | holds | solver hash moves at `702c595d` and `38028a6e` only |
| 49 | 39 | `823bf2eb` or later: today's solver | holds | one hash from `823bf2eb` to HEAD |
| 50 | 41 | those versions were on one branch for part of two days, so such an install is unlikely | holds (round 3) |  |
| 51 | 41-42 | it is also ruled out by the runs' own tables | holds | for the seven sets the next sentences name |
| 52 | 42-43 | the smoke run scores `default`, `link`-tuned and previous in the main process; the workers score the same | holds (round 3) |  |
| 53 | 43-45 | compared at every commit holding both; the log also holds #203's and #91's rows | holds (round 3) |  |
| 54 | 49-55 | the runs table: seven rows of commit, date, run, keys, rules, difference | holds (round 3) | and the log, rerun |
| 55 | 57 | bull trout rearing is in each, the key an older helper would have moved | holds (round 3) |  |
| 56 | 61 | published run and the table's runs: agree | holds | log |
| 57 | 61 | #474 reproduced the seven tables, 50,439 rules, difference 0, on workers shown to run its branch | holds (round 3) | seven logs and the proof log |
| 58 | 62 | 0320 runs of 10-24 to 10-27 whose tables were replaced: nothing rests on them | holds (round 3) |  |
| 59 | 63 | #203: before rows are the published check; `default` and no rule the same in both runs, seven keys | holds (round 3) | and the log |
| 60 | 63 | #203's stop sits in `.tune_score_one()`, which travelled | holds (round 3) |  |
| 61 | 64 | #91's chosen cell has that day's Atlas-gradient pick and region, 117 and 91 rules | holds | recomputed from `b573db4b` |
| 62 | 64 | all six cells ran in one process | holds (round 3) | the script's loop |
| 63 | 65 | #226's and #276's controls gave the published chinook table back, in the same process | holds (round 3) | both scripts stop otherwise |
| 64 | 66 | #280's and #331's control runs reproduced the published table | holds (round 3) | two compare logs, difference 0 |
| 65 | 67 | #120's setups, #158's and #165's runs: the solver table; #158 reproduced the published run of its day | holds | #158's README; both setup logs also show the workers' `default` and `link`-tuned scores equal to the smoke run's to 0.1 |
| 66 | 68 | #474's DEV runs: the branch was installed for the workers, and shown | holds (round 3) |  |
| 67 | 69 | 10-17 to 10-19, `grad_ext/` among them: the scorer called no function of the package | holds (round 3) |  |
| 68 | 70 | **#111's DEV run of 2026-10-28: 8 of 8 are `5500b94a`'s** (round 3's row) | holds | #111's README; `5500b94a` is the last tune commit before it |
| 69 | 70 | **#120's on the provincial minimal network, 2026-11-03: run `20261103_0838`'s, key for key** (round 3's row) | holds | tracked pick report against `4dee2e2a`: 7 of 7 |
| 70 | 70 | **#145's on the full build, 2026-11-04: run `20261104_0543`'s, key for key** (round 3's row) | holds | tracked pick report against `91ae2f5d`: 7 of 7; its first pass agreed on the seven |
| 71 | 71 | **#73's two runs of 2026-10-23 compared the two fits; the `fit` setting cites it** (round 3's row) | holds | `settings.csv:37`; dense 18:17 to 20:07 UTC, absorbed 20:17 to 20:34 |
| 72 | 71 | **they agree to 2.5e-9 relative on bull trout rearing** (round 3's row) | holds | `fit_compare.csv`: 2.498e-9 |
| 73 | 71 | **an older helper in one would have moved it by about 150; in both, the fits still compare alike** (round 3's row) | holds | no rule 6,180.6 on the old helper against 6,031.2, #73's findings |
| 74 | 72 | **the other runs of 10-22 and 10-23 before the prior: not shown; their tables were replaced** (round 3's fix) | holds | `eb7b382c` replaced all eight; no settings row rests on another of them (the prior's smoke ran on one worker) |
| 75 | 73 | **any other run after the prior: today's numbers, a stop, or the mix** (round 3's row) | holds | the solver table |
| 76 | 73 | **the 17 hours to 10-23 11:16** (round 3's row) | holds | 18:26 to 11:16 is 16 h 50 min |
| 77 | 73 | **none is known to have been** (round 3's row) | holds | no archive or log names one |
| 78 | 77-78 | package names from `all.names()`, reread after the fix, same result, no script edited | holds (round 3) | no script in the branch's file list |
| 79 | 82 | `R/tune_score.R`: the two helpers; both now travel | holds (round 3) |  |
| 80 | 83 | `R/compare_rules.R`: nothing; its environment is the global one; a test holds it | holds (round 3) | lines 254, 256 |
| 81 | 84 | `R/link_walks.R`: nothing; two functions arrive as arguments | holds (round 3) |  |
| 82 | 85 | `0330` GeoPackages: nothing; two arrive as arguments | holds (round 3) |  |
| 83 | 86 | `0322`: the worker itself loads the checkout | holds (round 3) |  |
| 84 | 87 | `0320` starts none of its own | holds (round 3) |  |
| 85 | 88 | `grayling_use.R`: the script's own functions | holds (round 3) |  |
| 86 | 89 | the five frozen scripts: each its own functions | holds (round 3) |  |
| 87 | 93-94 | a mock that stops cannot show the defect | holds (round 3) |  |
| 88 | 95-96 | the two registers name the scorer with no line number; only the alignment file's lines move | holds | search of the tree for `tune_score.R:<line>` |
| 89 | 97 | one open pull request, #514, edits `NEWS.md` and `scripts/README.md`, no scorer or test file the plan names | holds | `gh pr list`, `gh pr view 514` |
| 90 | 98 | `flow_window/control/` holds no `_tune.csv`; its log can show #226's control | holds | `git ls-files` |

### planning/active/task_plan.md

| # | line | claim | verdict | checked against |
|---|---|---|---|---|
| 91 | 3-7 | the problem: function, environment, unreached copies, no difference reported | holds (round 3) |  |
| 92 | 11 | drafted 2026-12-23 with no plan gate; the mechanism choices are the planning session's | holds | progress.md |
| 93 | 13-15 | three functions in one environment, parent global, as `R/compare_rules.R` does | holds | code; there the environment is the global one itself, with the same effect |
| 94 | 15-16 | a helper left out stops the run | holds (round 3) |  |
| 95 | 16-17 | passing helpers as arguments would change the signature and the serial callers | holds | `.tune_score_one()` has serial callers |
| 96 | 18-19 | no run needs rescoring; the backlog's gate, quoted | holds | `planning/backlog.md:496` |
| 97 | 19 | which version was installed cannot be shown | holds | for the runs meant; #474's is shown in findings |
| 98 | 19-21 | **"the others whose tables were committed from 2026-10-24 ... each scored a few rules in the main process ... and the two agree exactly"** (round 3's fix) | DOES NOT HOLD | finding 2 |
| 99 | 21-22 | the rest are taken one by one; the plan review asked for more than the solver's history | holds | findings:59-73; review-plan items 1 and 4 |
| 100 | 23-24 | no other cluster looks up a package name; tests hold the package's own | holds (round 3) |  |
| 101 | 25-26 | the plan first had #203's harness on five keys; the review showed it would match with the defect in place | holds | review-plan item 3; the first version is not in history, so the five is the session's word |
| 102 | 26 | phase 1's tests are the proof; tracked tables answer for #203 on all seven keys | holds | log |
| 103 | 30-34 | mock tests first, seen to fail; what each mock returns; why it never stops | holds (round 3) |  |
| 104 | 35-37 | every name in bodies and defaults is one of those sent; the list is the builder's | holds | the test |
| 105 | 38-41 | seen to fail loaded and installed; with no installed copy the old code passes | holds (round 3) | round 2's four runs |
| 106 | 42-45 | the builder; `clusterExport()` goes; both comments corrected | holds | diff |
| 107 | 46-47 | the alignment file's lines moved, checked twice, the passing log committed | holds | two rows moved; log tracked |
| 108 | 48-49 | the four test files run side by side | holds | progress, phase 1 |
| 109 | 53-55 | four functions added to the #87 test; all four pass | holds | 59 expectations, 0 failed, this round |
| 110 | 56-57 | every cluster recorded, none edited | holds (round 3) |  |
| 111 | 61-62 | the check reads history and tracked files, seconds, stops past 1e-6 | holds | rerun |
| 112 | 63-65 | (a) as built, refusing a commit where none are compared | holds | code |
| 113 | 66-67 | (b) as built | holds | code |
| 114 | 68-69 | (c) as built, `b573db4b`, both keys | holds | code |
| 115 | 70-71 | if any part differs, name the runs | intent |  |
| 116 | 72-73 | findings and the issue updated, its two boxes ticked | holds | issue body |
| 117 | 77-78 | the README names the check and says whose code a parallel run uses | holds | diff |
| 118 | 79 | a NEWS bullet, no version change | holds | diff; the `Bump` line is intent |
| 119 | 80-81 | suite, lint, `document()`, review (open) | intent |  |
| 120 | 82-83 | #514 edits both files; whichever merges second brings `main` in | holds | `gh pr view 514` |
| 121 | 87-88 | the machine note is dropped after the merge | intent |  |
| 122 | 92-95 | validation boxes | intent |  |
| 123 | 97-98 | phase 1 is proved by its tests, 2 by the extended test, 3 by the log | holds | as above |

### planning/active/review-plan.md

| # | line | claim | verdict | checked against |
|---|---|---|---|---|
| 124 | 3-4 | 0 blockers, 0 owner forks | holds | its eight items |
| 125 | 6-7 | a `Plan` agent, 2026-12-23, each finding probed first | holds | the session's own record; not checkable further |
| 126 | 9-10 | 1: a name the installed package lacks is found in the global environment | holds (round 3) |  |
| 127 | 10-11 | 1: "an install from 2026-10-22 or 10-23 would mix"; "moves bull trout rearing by 151 to 158 and leaves chinook, grayling and steelhead as they are" | DOES NOT HOLD | finding 4 |
| 128 | 12-13 | 1: agree exactly at every commit that holds both | holds | log |
| 129 | 14-15 | 2: three earlier solver versions; #474's could reach only its own runs | holds | three solver hashes from `fa638f24` to `38028a6e`; no other run after 2026-12-22 |
| 130 | 16-18 | 3: #203's rows are the published ones on all seven keys | holds | log |
| 131 | 19-20 | 4: #91's run matches that day's Atlas-gradient tables, both keys | holds | recomputed |
| 132 | 21-22 | 5: a checkbox added, with the caveat | holds | task_plan:38-41 |
| 133 | 23-24 | 6: default arguments too, the list from the builder | holds | the test |
| 134 | 25 | 7: every line the check reports | holds | task_plan:46 |
| 135 | 26 | 8: #514 edits two of phase 4's files | holds | `gh pr view 514` |
| 136 | 28-30 | the two points put to the owner, neither left open | holds | task_plan:18-22 |
| 137 | 32-33 | what the review found sound | holds | rounds 1 and 2 repeat it |
| 138 | 35-61 | files the plan names | intent |  |

### planning/active/progress.md, session entries

| # | line | claim | verdict | checked against |
|---|---|---|---|---|
| 139 | 5-8 | drafted, branch cut, baseline scaffolded, gate passed | holds | `git log` |
| 140 | 90-92 | phase 1: one environment; the mock tests failed over 0.19.0 and an installed 0.21.0, and pass after; two cited lines moved | holds | 0.21.0 is `origin/main`'s; round 2; diff |
| 141 | 93 | 680 expectations, 0 failed | holds (round 3) | 202 and 59 of them rerun |
| 142 | 98-99 | phase 2 | holds (round 3) |  |
| 143 | 104-105 | phase 3: seven sets at five commits, #203 and #91 agree; the check stops on a planted difference in each part | holds | log; round 2 |
| 144 | 106 | the issue's body says what was found | holds | bar finding 1 |
| 145 | 111 | phase 4: 3,774 expectations, 0 failed, 4 skipped | holds | the suite's own output, 78 jobs; not rerun |
| 146 | 111-112 | no new lint but the header's and the mocked name's; `document()` changes nothing | holds | lint lists compared; `man/` not in the diff |
| 147 | 94, 100, 107, 113 | what comes next | intent |  |

### Issue #496, body

| # | line | claim | verdict | checked against |
|---|---|---|---|---|
| 148 | 1 | if we do it / if we never do | holds (round 3) |  |
| 149 | 5 | what was seen: five sentences | holds (round 3) |  |
| 150 | 7 | reproduced while planning #474, 0.20.0 loaded over 0.19.0; with `R_LIBS` the checkout's copy | holds | #474's archive, findings:46-48 |
| 151 | 9 | `R/link_walks.R` passes its helpers as arguments; the smoke run is serial | holds | code |
| 152 | 13 | box 1: what travels, and the tests fail on the code before it both ways | holds (round 3) | round 2 |
| 153 | 14 | box 2: no other cluster, bar `0322`; a test holds the package's own | holds (round 3) |  |
| 154 | 15 | box 3: say which checks relied on a parallel run | holds | "Past runs" |
| 155 | 19 | **the installed version cannot be shown; for the published run and the others the tuning's results rest on, what the workers computed can** (round 3's fix) | holds | log; #120's setups by their own logs, to 0.1 |
| 156 | 19 | the script reads tracked tables and history alone | holds | code |
| 157 | 21 | **"those committed from 2026-10-24. Each scored a few rules per key in the main process"** (round 3's fix) | DOES NOT HOLD | finding 2 |
| 158 | 21 | seven sets committed with both, five commits, 2026-10-24 to 11-13, agree exactly | holds | log |
| 159 | 22 | #203: the rows before are the published check; `default` and no rule the same before and after | holds (round 3) | and the log |
| 160 | 22 | #203's stop travelled; its other edit only names the columns in the stop's message | holds (round 3) |  |
| 161 | 23 | #91: "the same pick and the same region as that day's published tables" | DOES NOT HOLD | finding 1 |
| 162 | 25 | **"The DEV runs of #111, #120 and #145 gave the picks of a run covered above"** (round 3's fix) | DOES NOT HOLD | finding 3 |
| 163 | 25 | runs with a control gave the published table back; #474's workers held its branch | holds (round 3) |  |
