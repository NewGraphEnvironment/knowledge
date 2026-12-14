# Progress — Backlog move 38: workbook catch and effort read again, the class-3 rate on a fresh bcfishobs load (#394)

## Session 2026-12-06

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `394-backlog-move-38-workbook-catch-and-effor` off origin/main
- Scaffolded PWF baseline from issue #394 with the drafted phases
- Next: parked 2026-12-06; paste the block under ## Phase 1, 2026-12-07 (UTC)
- Resumed from the park: no plan file moved on main; merged origin/main. The owner's answers to decisions 1-4 read from
  #394's body (OWNER) and recorded.
- Members check: batch 56 FREE. Workbooks symlinked, inputs copied after md5 checks, `PGSERVICE=fresh_local`.
- Baseline: `0220` (five groups) and `0250` reproduce every tracked table (`STAGE=baseline` of
  `data-raw/fiss_effort_area_check.R`); two reconcile rows name the database, not one.
- The pass helper and #386 landed in one commit (the decided ambiguity rule covers all three measures, so the
  seconds could not stay unchanged through a refactor); then #381 and #391 in `knw_fiss_nfc()`; each new test block
  red on the old reader.
- `0250` folds labels (#387) and withholds estimates (#391); the class script joins `n_estimated`. Filed #403 (site
  51767:8). Reran `0220` → commit → `0225` → commit → `0250` → class script → grayling script; the check holds every
  table to its expected moves. Research files revised.
- Commits: 854c6483, 13fbd56c, 873b1ba5, 0adb0f64 (0220 outputs), the 0225 outputs, f5d91b9d, c60cb6ad.

## Phase 2, 2026-12-13 (UTC)
- Decision 5 asked and answered (a). A week passed while it was open; main merged again (no plan file moved).
- Upstream's weekly build had replaced the 2026-12-01 file: loaded the 2026-12-08 build as `bcfishobs_20261208`.
- Class script names its output from TABLE, logs the database, reads the 957 FDIS-judged unmatched units. Both loads
  give every unit the same class. NOTICE, data-raw README, CLAUDE.md and research revised.
- Commit: cbd54992.

## Phase 3, 2026-12-13 (UTC)
- NEWS bullet; full suite 3,095 pass, 0 fail; the branch's added lints fixed (6a5c9b13); `/code-check branch` started.

### Resume into a fresh session

### Resume

```
Continue knowledge#394 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `394-backlog-move-38-workbook-catch-and-effor`,
parked 2026-12-07 by `/planning-init knowledge#394 park review`, branched from origin/main at 770dfe4.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[394-backlog-move-38-workbook-catch-and-effor]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-394 394-backlog-move-38-workbook-catch-and-effor and cd there
git checkout 394-backlog-move-38-workbook-catch-and-effor   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 770dfe4183de3781f00125aec5f8f9729ab30e3a origin/main -- R/fiss_nfc.R R/fiss_visits.R R/tune_run.R R/bcfishobs_match_workbook.R man/knw_fiss_nfc.Rd man/knw_fiss_visits.Rd   # plan files that moved on main since the park
git diff --name-only 770dfe4183de3781f00125aec5f8f9729ab30e3a origin/main -- tests/testthat/test-fiss_nfc.R tests/testthat/test-fiss_visits.R scripts/0220-fiss-xls-parse-nfc.R   # plan files that moved on main since the park
git diff --name-only 770dfe4183de3781f00125aec5f8f9729ab30e3a origin/main -- scripts/0225-fiss-nfc-rollup.R scripts/0230-fdis-load.R scripts/0250-fiss-evidence.R data-raw/workbook_bcfishobs_class.R   # plan files that moved on main since the park
git diff --name-only 770dfe4183de3781f00125aec5f8f9729ab30e3a origin/main -- data-raw/grayling_workbook_use.R data-raw/fiss_visits_effort_check.R data-raw/fiss_effort_area_check.R data-raw/README.md   # plan files that moved on main since the park
git diff --name-only 770dfe4183de3781f00125aec5f8f9729ab30e3a origin/main -- data/fdis_species_codes.csv data/fiss_evidence.csv data/fiss_site_species.csv data/fiss_bcfishobs_class.csv   # plan files that moved on main since the park
git diff --name-only 770dfe4183de3781f00125aec5f8f9729ab30e3a origin/main -- data/fiss_fdis_overlap.csv data/fiss_evidence_reconcile.csv data/fiss_stage_vs_class.csv data/gr_use_workbook.csv   # plan files that moved on main since the park
git diff --name-only 770dfe4183de3781f00125aec5f8f9729ab30e3a origin/main -- data/nfc.gpkg data/nfc_coverage.gpkg data/thresholds.csv data/cotr/fiss_sites_cotr_all.csv   # plan files that moved on main since the park
git diff --name-only 770dfe4183de3781f00125aec5f8f9729ab30e3a origin/main -- data/lnth/fiss_sites_lnth_all.csv data/pine/fiss_sites_pine_all.csv data/unth/fiss_sites_unth_all.csv   # plan files that moved on main since the park
git diff --name-only 770dfe4183de3781f00125aec5f8f9729ab30e3a origin/main -- data/upce/fiss_sites_upce_all.csv research/fdis_export.md research/grayling_habitat.md inst/NOTICE.md NEWS.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/394 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-07 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words and
my option. Record each under the decisions, move it out of "## Open decisions" (when the
last item moves out, delete the heading) and do not ask it. One whose words do not match
its numbered decision is not an answer: ask that one. No such subsection: nothing answered.
Then anything task_plan.md still lists under its "## Open decisions" heading is not
settled. Ask me each before the phase that needs it, move it to the decisions once I
answer (when the last item moves out, delete the heading), and write a fork you meet
yourself under that same heading.
If echo "${CLAUDE_CODE_SESSION_ATTENDED:-}" prints 0, this run is headless and ends when a
turn ends: never end a turn to wait on a subagent, a background Bash or a Monitor. Spawn
each review (a Plan review, each /code-check round) with run_in_background: false, and go
on in the same turn once it returns. A headless run that must stop short (a fork it may
not decide) writes the fork under that heading, commits, and pushes the branch before it
ends: the coordinator reads origin, never this checkout.
Start Phase 1 and run every phase to the PR (/code-check branch, /planning-archive,
/gh-pr-push). This message is the resume instruction that starts the run-to-PR
mandate; the merge stays with me.
```
