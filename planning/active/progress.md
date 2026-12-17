# Progress — Backlog move 27: articles as hubs and spokes, the planning-method article, the terms a readability pass finds (#312)

## Session 2026-12-16

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `312-backlog-move-27-articles-as-hubs-and-spo` off origin/main
- Scaffolded PWF baseline from issue #312 with the drafted phases
- Next: parked 2026-12-16; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#312 from its parked PWF baseline. Repo knowledge (the main checkout), branch `312-backlog-move-27-articles-as-hubs-and-spo`,
parked 2026-12-17 by `/planning-init knowledge#312 park review`, branched from origin/main at ab84cf9.
Run these in order, and stop at the first that fails; each failure means what it says:

cd <the knowledge checkout> && git fetch -q origin
git worktree list | grep -F '[312-backlog-move-27-articles-as-hubs-and-spo]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-312 312-backlog-move-27-articles-as-hubs-and-spo and cd there
git checkout 312-backlog-move-27-articles-as-hubs-and-spo   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only ab84cf94b0c6d84a11fadc271a4aa62696bd9bfa origin/main -- _pkgdown.yml CLAUDE.md NEWS.md README.md R/checks_register.R R/tune_repick.R R/tuning_report.R data-raw/README.md   # plan files that moved on main since the park
git diff --name-only ab84cf94b0c6d84a11fadc271a4aa62696bd9bfa origin/main -- data-raw/bayesian_alignment_check.R data-raw/public_sweep.py data-raw/tuning_reports.R data-raw/vignette_bib.R   # plan files that moved on main since the park
git diff --name-only ab84cf94b0c6d84a11fadc271a4aa62696bd9bfa origin/main -- data-raw/vignette_method.R data/compare data/literature_evidence.csv data/priority_farmed_all.csv data/rag_priorities.gpkg   # plan files that moved on main since the park
git diff --name-only ab84cf94b0c6d84a11fadc271a4aa62696bd9bfa origin/main -- data/thresholds.csv data/tune inst/NOTICE.md inst/method inst/receipt inst/vignette-data planning/backlog.md   # plan files that moved on main since the park
git diff --name-only ab84cf94b0c6d84a11fadc271a4aa62696bd9bfa origin/main -- research/README.md research/bayesian_alignment.md research/tuning scripts/0161-priority-farm-reconcile.R   # plan files that moved on main since the park
git diff --name-only ab84cf94b0c6d84a11fadc271a4aa62696bd9bfa origin/main -- scripts/0162-priority-spatialize.R scripts/0336-archive.R scripts/README.md scripts/wf_farm_priority.js   # plan files that moved on main since the park
git diff --name-only ab84cf94b0c6d84a11fadc271a4aa62696bd9bfa origin/main -- scripts/wf_report_harvest.js tests/testthat/test-pkgdown-navbar.R tests/testthat/test-settings-register.R   # plan files that moved on main since the park
git diff --name-only ab84cf94b0c6d84a11fadc271a4aa62696bd9bfa origin/main -- tests/testthat/test-tuning-report.R tests/testthat/test-vignette-data.R vignettes   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/312 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-17 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words, a
colon and my answer, which is an option letter or my own words. Record each under the
decisions, move it out of "## Open decisions" (when the last item moves out, delete the
heading) and do not ask it. One whose words do not match its numbered decision is not an
answer: ask that one. No such subsection: nothing answered. A line under "## Decisions"
outside that subsection, dated 2026-12-17 or later and naming a decision, may be my answer
written another way: show it to me beside its decision and ask, never record it unasked.
Then anything task_plan.md still lists under its "## Open decisions" heading is not
settled. Ask me each before the phase that needs it, move it to the decisions once I
answer (when the last item moves out, delete the heading), and write a fork you meet
yourself under that same heading.
If echo "${CLAUDE_CODE_SESSION_ATTENDED:-}" prints 0, this run is headless: it ends when a
turn ends with no background work pending, and stops background work 10 minutes after a
turn ends. Spawn each review (a Plan review, each /code-check round) with
run_in_background: false where the Agent tool takes it, and go on in the same turn once it
returns; where it does not, end the turn only to wait for the review's completion
notification, which starts your next turn. Never end a turn to wait on a background Bash
or a Monitor. The review verdict is written only by /code-check step 4b's block, never by
hand. After /gh-pr-push, check the PR body says Closes #312 outside a code span (add it with
gh pr edit if not), wait for the PR's checks in one foreground Bash call with a deadline,
and on a failing check read its --log-failed, then fix it or write its cause in the PR body
as a Blocked by line naming what must land first; say which in your last message.
A headless run that must stop short (a fork it may not decide) writes the fork under that
heading, commits, and pushes the branch before it ends: the coordinator reads origin,
never this checkout.
Start Phase 1 and run every phase to the PR (/code-check branch, /planning-archive,
/gh-pr-push). This message is the resume instruction that starts the run-to-PR
mandate; the merge stays with me.
```

## Session 2026-12-17 (m4, worktree knowledge-312)

- Resumed; nothing moved on main since the park. Decision 1 answered "a" in #312's body: #1 split out, its plan in #1's body.
- Phase 1: evidence restored (archive), "before" site built, bundle control identical, blind pass before, #291's before measure.
- Phase 2: `.knw_report_outcomes()` and `method.rds`'s `outcomes` (6b45c34f, 174df195).
- Phases 3 and 5: the outcomes hub, the method hub's list, `#bayes`, `#cuts`, spokes' back-links, menu and navbar test,
  the cuts table and builds sentence (39961b4f).
- Phase 6: labels, step texts, Terms, the 200 m rule, terms per article (acabfcc0); bundle and pages rebuilt (fd7dfb35).
- Phase 7: README, NEWS, CLAUDE.md, research index, #291's after measure (1b28a9a2). Blind pass after saved as
  `readability-after.md`.
- Next: read `readability-after.md` against #299's items (clear or answer each; likely fixes: "6 species" in the
  method article where the outcomes say 7, the 52,000/45,529/6,100 counts, `default`/`default_tuned` words in the
  outcomes article, "observation records" unnamed there); write #291's report into its body; tick the Phase 6 "after"
  box; then `/code-check branch`, `/planning-archive`, `/gh-pr-push`. The full `devtools::test()` run was in flight at
  the save (background task); rerun it if its result is lost.
- Full `devtools::test()` at 1b28a9a2 (15:36 UTC): 3,401 pass, 3 fail, 0 error, 3 skip. All 3 failures are the new
  test "the methodology bundle's outcomes are chinook rearing's comparison, as the chinook bundle holds it"
  (`test-vignette-data.R`). Next: get the `file:line` and the compared values (likely the chinook bundle's `compare`
  ALL row differs from `data/compare/compare.csv`'s, e.g. another run or a column the bundle holds as another type),
  then fix the test or the claim before `/code-check branch`.

## Validation, 2026-12-17

- The outcomes test's 3 failures were compare.csv's three-decimal rounding against the chinook bundle's unrounded km;
  the test now allows half the last decimal (commit "Hold the outcomes row to compare.csv's three decimals").
- After pass cleared or answered (`readability-after.md`'s closing section); #291's report written into its body.
- R CMD check: 0 errors, 0 warnings, 1 note (Rd example widths, in files the branch did not touch). `check_pkgdown`
  clean. Public sweep: two home paths in this file's resume block removed. Lints: 17 more than main, the new ones in
  vignette prose strings, three false "no visible global function" for internal helpers, and the tests' wrapped.
- `/code-check branch`: 8 rounds (findings 4, 5, 6, 2, 5, 2, 1, 0), every one a prose or label claim short of its code
  or source, none a code bug; round 3 found one inside round 2's fix, so the loop ended on enumeration (round 6, 590
  added lines, 160 claims; round 7, 14 copies; round 8, clean). `review-verdict.md` names 8480b9b6.
- Full `devtools::test()` at 8480b9b6: 3,404 pass, 0 fail, 3 skip.
