## Checklist read

- `code-check.md`: the prose under Mechanisms for the first five headings (A guard that fails toward pass; A fixture that cannot reach the failure mode; A proxy is not the property; Verification that reads its own output; and part of A guard's scope, escape hatches, and remedies), table rows skipped and long lines cut at 230 characters. The other nine Mechanisms were not read. Outside them: Documentation Staleness; An assertion that matches an interpolated value.
- `code-check-r.md`: 7 sections, each to about 2,300 characters: tests that silently do not run, testthat's error count, `skip_if_not()`, tests under `R CMD check`, Rscript reads a script as it runs, `load_all()` runs every `.R` file, `data-raw/` loads the source tree.
- `code-check-shell.md`: Git plumbing calls, to about 2,300 characters.
- `code-check-spatial.md`, `code-check-python.md`: not read; the diff has neither.
- diff and changed files read from file

## 1. What the end check asks about now

The set as built: `DESCRIPTION`, `NAMESPACE`, `R/`, `inst/`, `scripts/0326-review-grade.R`, `data-raw/review_grade_check.R`, `data/thresholds.csv`, `data/archive_index.csv`, `data/tune/grade_reference.csv` and every tracked `data/tune/*_grades_record.csv`; beside it, any `.R` or `.rda` file at the top of `data/`.

Each member (one file standing for each directory and for the records) was changed 12 ways in a scratch repository, after the token was taken, and the end check was run:

| change | end check |
|---|---|
| edited, staged, staged then put back in the tree only, committed | refused, all 10 members |
| deleted, deleted and staged, deleted and committed | refused, all 10 |
| made a symlink, the same committed, a symlink to identical content | refused, all 10 |
| mode changed | refused, all 10 |
| mode changed and committed | refused in `R/` and `inst/`; passes for the 8 single files, whose bytes are the same. Harmless |

| file added | in the tree | staged | committed |
|---|---|---|---|
| to `R/` or `inst/`, ignored by git or not | refused | refused | refused |
| `.R` or `.rda` at the top of `data/` | refused | refused | refused |
| a new grade record | passes | passes | refused |
| a note, a test helper | passes | passes | passes |
| `.Rprofile` changed | passes | passes | passes |

A new grade record is safe: `0326` lists the records once, just after the token, and holds that list to the reference table and to one run; the check script opens records by key name.

Tracked files a run opens, from every reader in the two scripts and the functions they call: all are in the set but `.Rprofile` (finding 1).

## 2. Sentences the round 4 diff wrote or changed

**20 checked: 17 true, 2 not, 1 not true yet.** `review-round4.md`, which the commit adds, was not re-read as claims.

| where | count | result |
|---|---|---|
| `R/review_grade.R`, comments | 3 | the one on what is held elsewhere is true; the export sentence is not (finding 2); "only the files read are asked about" is not, by `.Rprofile` (finding 1) |
| `progress.md`, rounds 3 and 4 | 2 | true against both review files |
| `task_plan.md`: 5 boxes ticked, 1 marked owed, 2 new sentences | 8 | 7 true. The box "`/code-check` on Phases 1 and 2" is ticked while `progress.md` says the rounds are unfinished and the Validation box is open; it becomes true when this round closes, so no finding |
| `test-review_grade.R`: 4 comments, 1 test name | 5 | true |
| commit message | 2 | true |

Checked for the boxes: #301's body carries the four changes its box lists, with link's build still "in progress" since its pull request is open; #302's body lists the run and the hand-over; `NEWS.md`, `CLAUDE.md` and `planning/backlog.md` are in the branch; `public_sweep.py`'s `tree` and `commits` modes give no hits. "Tests pass" was checked for `test-review_grade.R` only (17 tests, none failing or skipped).

## 3. The new tests, with what each pins removed

| removed or changed | result |
|---|---|
| the end check asks about the whole tree again | red |
| the end check no longer asks about uncommitted edits to the files read | red |
| the start no longer asks about the whole tree | red |
| the end check dropped from `0326` | red |
| the end check dropped from the check script | red |
| `0326` no longer hands `knw_publish()` its gate | red |
| the gate also called with `s3 = NULL` | red |
| each of 7 entries taken out of `.knw_review_reads`, one at a time (all but `data/thresholds.csv` and `data/archive_index.csv`, which an assertion from before this diff holds) | red, 7 of 7 |
| `0326`'s end check moved up to just after the token is taken | **green** |

Every removal is caught. The last row is a move, not a removal: the test named "at their end" counts the call and does not see where it sits. The code as written has it in the right place in both scripts, so this is an answer to the question and not a finding.

## Findings

- **[severity: fragile]** R/review_grade.R:344, :351 and :359-360 — **a defect inside the round 4 fix, small.** `.Rprofile` is tracked and a run reads it, but it is not in `.knw_review_reads`. Both scripts read it at start-up, and `0326`'s walks read it again mid-run: `knw_link_walks()` starts its workers with `parallel::makeCluster()`, and each worker is a fresh `Rscript` that reads the `.Rprofile` of its working directory (measured with a marker file). Until round 4 an uncommitted edit to it during a run was refused at the end; now it passes, and a committed one passes as it did before, leaving a `known` pass standing for the new commit. So "Everything tracked that the grading (0326) and its checks read" and "only the files read are asked about" each miss one file. No wrong grade can be uploaded this way, because the gate compares the set's bytes, and today's file only sources the user's profile and sets an unrelated option. Adding `".Rprofile"` to the list closes it at both ends.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** R/review_grade.R:348-349 — **a sentence inside the round 4 fix, not quite true.** "that check is only that the set joins to it": `STAGE=export` also fails when `accessible` differs on any row (data-raw/review_grade_check.R:181 and :184, and its header at :18-19). Say that it checks the join and the accessible flag.
  - **Rule:** code-check.md "Documentation Staleness"

Neither can put an unchecked grade in the bucket, and round 4's three findings are closed for the cases they reproduced.
