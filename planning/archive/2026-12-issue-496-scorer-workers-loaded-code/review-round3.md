# Code-check round 3: #496

Reviewed: `git diff 2c213089...87f2580d`. No defect in the fix (`R/tune_score.R`), its tests or the history check
script; four false or overbroad statements in the records.

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of the 14 sections under "Mechanisms" (their table rows skipped), and "Documentation
  Staleness", "Do not edit files a long test run is reading" and "An assertion that matches an interpolated value cannot
  see the claim around it"; the other 22 headings not read.
- `code-check-r.md`: 21 of 137 headings, evidence blocks skipped, 116 not read: `on.exit()` at a script's top level; a
  `data-raw/` script must load the source tree; Tests that silently do not run; testthat counts an uncaught error under
  `error`; Under `R CMD check`, tests run from a temp dir; `deparse(body(f))` excludes formal defaults;
  `system2(stdout = TRUE)` warns; a `function(...)` mock; `clusterApply()` returns `NULL`; Read-back shape; CSV
  whitespace; `tolerance` is RELATIVE; Rscript reads a script as it runs; `strsplit()`; as.POSIXct on a Date;
  `load_all()` refuses an installed dependency; `identical()` on two reader results; `unlist()` prefixes; `match()`
  treats NA as a value; Regenerated binaries churn git; `paste()` with a zero-length argument.
- `code-check-shell.md`: 3 of 77 headings, 74 not read: git pathspec excludes; Git plumbing calls; `git diff a..b`.
- `code-check-spatial.md`: none of 103; the branch has no spatial code.
- Input files: this round's prepared folder was incomplete. Its index was empty, and the changed-files list and every
  checklist file but Python's were never written. The checklist was read from round 2's copies, which differ from the
  current files only by a front-matter block. The diff was present and byte-identical to git's; it was read from git, and
  the changed files from the tree. So: diff from git, changed files from the tree, index not read.

## Findings

- **[severity: fragile]** planning/active/findings.md:70: "2026-10-22 and 10-23, before the prior | not shown, and
  nothing rests on them: their tables were replaced" is false. The `fit` row of `inst/method/settings.csv` (line 37)
  still says `fe` "reproduced the dense fit on six species rule by rule (#73)". That rests on two parallel runs of
  2026-10-23, both before the prior: the dense reference at `8a204611` and the `fe` run, 6 workers each, started by a
  script that calls `knw_tune_run(workers = )` from a checkout (#73's archive, `scratch/ref_fit.R` and its logs). The
  result does stand, for a reason the row can give: #73's findings (lines 362-366) have bull trout rearing agreeing to
  2.5e-9 relative, and an older `.tune_group_dev()` on one side only would have moved it by about 150. Not a line an
  earlier round is listed as changing.
  - **Rule:** code-check.md "One fact derived twice"
- **[severity: fragile]** planning/active/task_plan.md:19-21 and issue #496's body, "Past runs": both claim more than
  was shown. The plan says "each tuning run scores a few rules in the main process … and the two agree exactly in every
  committed run". The issue says "What its workers computed can [be shown]" and, under "The published run and those
  before it", "Each run scores a few rules per key in the main process". Tuning tables committed from 2026-10-17 to 10-23
  (`c72fc58f`, `84c3c785`, `ca771ca6`, `887f7f8e`) have no smoke table, because the smoke run began at `8a204611`. For
  the 10-22 and 10-23 runs findings.md:70 itself says "not shown". What was shown is seven sets of tables at five commits
  from 2026-10-24, as the issue's next sentence says. **This hits the issue's "Past runs" text that an earlier round
  changed** (its count is right; the sentences around it are not).
  - **Rule:** code-check.md "One fact derived twice"
- **[severity: fragile]** planning/active/findings.md:59-70 (with data-raw/tune_worker_history_check.R:15): the script's
  header says "A run that (a) to (c) do not reach is accounted for in #496's archive", and the table that does so leaves
  out recorded parallel runs that scored the published grids after the prior: #111's `DEV=1` run of 2026-10-28 (14
  workers, 8 of 8 keys kept the published pick), #120's `DEV=1` run on the provincial minimal network (2026-11-03) and
  #145's on the full build (2026-11-04), whose picks were reported. "#120's setups" does not name the second. Their
  conclusions probably stand: #145's picks equal those of run `20261104_0543`, which (a) covers, and an older helper needs
  an install from a window of under 17 hours. But the list reads as complete and is not. The header line itself is one an
  earlier round touched the block of.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** planning/active/findings.md:35 (and planning/active/review-plan.md:11): "it scores 151 to 158
  too high on the three rules tried". Rerun with the helper of `84c3c785` and of `ca78ca61` on the published evidence,
  the three are the no-rule model and two rules (`default` and the published pick), scored on size and gradient only,
  and the differences are 151.57, 151.05 and 157.47. The range
  covers them; "three rules" is what is wrong, and the reader is not told the size-and-gradient limit. Minor. **This is in the installed-version table an earlier
  round changed**, though in a cell it did not. Coho, westslope cutthroat and bull trout spawning were not tried, which
  the cell does not say.
  - **Rule:** code-check.md "One fact derived twice"

## The mechanism behind the four earlier findings

**A claim is written from the artifact at hand, and its unit, its population or its pin is taken from what sits beside
it instead of from what produced it.** A table's rows are counted and called commits; a file's rows are counted and
called cells; the versions someone thought of are listed and read as every version; a log is compared with whatever a path
holds today, as if that were what the log was made from. In the checklist this is `code-check.md` "One fact derived twice".
Its tell here is a count, "every", "each" or "nothing" with no producer named beside it. Findings 1 to 3 above are the
same mechanism applied to populations: tables committed with a smoke run stand in for all runs, and tables replaced stand
in for nothing resting on a run.

### Every place it reaches, with a verdict

Counts, dates and ranges:

| claim | where | checked against | verdict |
|---|---|---|---|
| seven sets of tables at five commits | findings runs table, progress Phase 3, issue, log | `git log` of the smoke tables, `--full-history` too (adds only merges) | holds (changed earlier) |
| 8 or 7 keys, 24 or 21 rules in both | findings runs table | recounted per commit: 32 or 28 smoke rows, less one no-rule row per key, all in the grid | holds |
| largest difference 0 | findings, progress, issue, log | script rerun in a copy: exit 0, log byte-identical | holds |
| commit dates and run ids | findings runs table | `git log`, summaries | holds |
| installed-version boundaries and times | findings:34-39 | bodies of the two helpers hashed at every commit touching the scorer | holds; the intervals now meet with no gap (changed earlier) |
| "the changes between are a `stats::` prefix and the fall-back columns' names" | findings:38 | the same hashes, `702c595d` and `38028a6e` | holds |
| "on one branch for part of two days" | findings:41 | 2026-10-22 18:26 to 10-23 14:20 | holds |
| 151 to 158 on three rules | findings:35 | rerun | **finding 4** |
| chinook, grayling and steelhead unchanged | findings:35 | rerun | holds |
| 50,439 rules, seven tables | findings:61 | the seven #474 comparison logs, summed | holds |
| 117 and 91 rules | findings:64, log | the region rules of that day's tables | holds |
| "All six cells ran in one process" | findings:64 | the snap-limit script and its 12-row CSV (6 cells × 2 keys) | holds (changed earlier) |
| #203: seven keys, each fold | findings:63, issue | both CSVs, 35 rows, 7 keys × 5 folds | holds |
| 680 expectations | progress Phase 1 | five test files rerun: 202 + 57 + 88 + 274 + 59 = 680, 0 failed | holds |
| 3,774 expectations, 4 skipped | progress Phase 4 | not rerun | not checked |
| `file:line` references into the scorer | research/bayesian_alignment.md:299-314 | the 12 cited `R/tune_score.R` lines read | holds |

"Every", "each", "all", "none", "nothing":

| claim | where | checked against | verdict |
|---|---|---|---|
| "Compared at every commit holding both" | findings:43 | every commit that changed a smoke table; a later commit holds the same tables | holds |
| "Bull trout rearing is in each" | findings:57 | the seven sets | holds |
| "agree exactly in every committed run" | task_plan:21 | tune tables committed with no smoke table | **finding 2** |
| "Each run scores a few rules" | issue, "Past runs" | the same | **finding 2** |
| "What its workers computed can" | task_plan:19, issue | findings:70 | **finding 2** |
| nothing rests on the 10-24 to 10-27 runs | findings:62 | `research/`, `inst/method/`, tracked tables | nothing found that does |
| nothing rests on the 10-22 and 10-23 runs | findings:70 | `inst/method/settings.csv` | **finding 1** |
| "called no function of this package" before 10-22 | findings:69 | the scorer's body before `84c3c785` | holds |
| each control gave the table back (#226, #276, #280, #331) | findings:65-66, issue | the scripts' own stops and the two control logs | holds |
| #203's change: the stop travelled, the other edit names columns only | findings:63, issue | the diff of both functions | holds (changed earlier) |
| past runs are all accounted for | script header, findings:59-70 | committed tuning logs | **finding 3** |
| no other cluster looks up a package name | findings:74-86, task_plan:23 | each worker function read; a search of `R`, `scripts`, `data-raw` and `tests` for clusters | holds; no cluster missing |
| every name in the functions sent is itself sent | the test | the test fails when a helper is left out (phase record); bodies read | holds |

Inputs the script reads:

| input | pinned? | verdict |
|---|---|---|
| (a) smoke and tune tables | each read at the commit that wrote it | pinned; the walk grows on purpose |
| (b) published nested check | `honest_commit` `4dee2e2a` | pinned (changed earlier); header, log line and task_plan agree with it |
| (b) the before and after CSVs | working tree | dated records nothing rewrites; no defect |
| (c) Atlas-gradient tables | `snap_commit` `b573db4b` | pinned |
| (c) the snap-limit CSV | working tree | a dated record, last changed 2026-10-27; no defect |

## What was checked

- The script was rerun in a detached copy (since removed), and once with its tolerance made impossible: it then stops and
  names all seven table sets and all seven nested-check keys.
- The five affected test files pass in that copy, with an installed version older than the checkout.
- The added lines were searched for home paths, temporary paths, addresses, local hosts and ports: none.
- Not checked: the full suite, lint, documentation regeneration, and which version was installed for any past run.
