# Progress — Backlog move 43: workbook outputs after move 38: site GeoPackages that reproduce, fish seen and not caught (#405)

## Session 2026-12-15

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `405-backlog-move-43-workbook-outputs-after-m` off origin/main
- Scaffolded PWF baseline from issue #405 with the drafted phases
- Next: parked 2026-12-15; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#405 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `405-backlog-move-43-workbook-outputs-after-m`,
parked 2026-12-15 by `/planning-init knowledge#405 park review`, branched from origin/main at fd3ece4.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[405-backlog-move-43-workbook-outputs-after-m]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-405 405-backlog-move-43-workbook-outputs-after-m and cd there
git checkout 405-backlog-move-43-workbook-outputs-after-m   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- planning/active/task_plan.md planning/active/findings.md planning/active/progress.md scripts/0220-fiss-xls-parse-nfc.R   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- scripts/0225-fiss-nfc-rollup.R scripts/0250-fiss-evidence.R scripts/0310-evidence-build.R scripts/README.md R/fiss_nfc.R   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- R/fiss_parse.R R/fiss_visits.R R/fiss_method.R R/bcfishobs_match_workbook.R man/knw_fiss_nfc.Rd   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- tests/testthat/test-fiss_nfc.R tests/testthat/test-fiss_seen.R data-raw/fiss_seen_check.R data-raw/fiss_effort_area_check.R   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- data-raw/workbook_bcfishobs_class.R data-raw/grayling_workbook_use.R data-raw/README.md data/fiss_seen_rows.csv   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- data/fdis_species_codes.csv data/fdis_size_breaks.csv data/fdis_evidence.csv data/thresholds.csv   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- data/cotr/fiss_xls_fetch_log.csv data/cotr/fiss_xls_manifest.csv data/cotr/fiss_xls_reports.csv   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- data/cotr/fiss_xls_reconcile.csv data/cotr/fiss_sites_cotr.gpkg data/cotr/fiss_sites_cotr.csv   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- data/cotr/fiss_sites_cotr_all.csv data/cotr/fiss_step2_fishcoll_cotr.csv data/cotr/fiss_step3_fish_cotr.csv   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- data/lnth/fiss_xls_fetch_log.csv data/lnth/fiss_xls_manifest.csv data/lnth/fiss_xls_reports.csv   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- data/lnth/fiss_xls_reconcile.csv data/lnth/fiss_sites_lnth.gpkg data/lnth/fiss_sites_lnth.csv   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- data/lnth/fiss_sites_lnth_all.csv data/lnth/fiss_step2_fishcoll_lnth.csv data/lnth/fiss_step3_fish_lnth.csv   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- data/pine/fiss_xls_fetch_log.csv data/pine/fiss_xls_manifest.csv data/pine/fiss_xls_reports.csv   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- data/pine/fiss_xls_reconcile.csv data/pine/fiss_sites_pine.gpkg data/pine/fiss_sites_pine.csv   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- data/pine/fiss_sites_pine_all.csv data/pine/fiss_step2_fishcoll_pine.csv data/pine/fiss_step3_fish_pine.csv   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- data/unth/fiss_xls_fetch_log.csv data/unth/fiss_xls_manifest.csv data/unth/fiss_xls_reports.csv   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- data/unth/fiss_xls_reconcile.csv data/unth/fiss_sites_unth.gpkg data/unth/fiss_sites_unth.csv   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- data/unth/fiss_sites_unth_all.csv data/unth/fiss_step2_fishcoll_unth.csv data/unth/fiss_step3_fish_unth.csv   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- data/upce/fiss_xls_fetch_log.csv data/upce/fiss_xls_manifest.csv data/upce/fiss_xls_reports.csv   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- data/upce/fiss_xls_reconcile.csv data/upce/fiss_sites_upce.gpkg data/upce/fiss_sites_upce.csv   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- data/upce/fiss_sites_upce_all.csv data/upce/fiss_step2_fishcoll_upce.csv data/upce/fiss_step3_fish_upce.csv data/nfc.gpkg   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- data/nfc_coverage.gpkg data/fiss_site_species.csv data/fiss_evidence.csv data/fiss_evidence_reconcile.csv   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- data/fiss_stage_vs_class.csv data/fiss_fdis_overlap.csv data/fiss_bcfishobs_class.csv   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- data/fiss_bcfishobs_class_20261208.csv data/gr_use_workbook.csv research/fdis_export.md research/grayling_habitat.md   # plan files that moved on main since the park
git diff --name-only fd3ece4f8757ad2b02450eb8b55ab9256c985bf4 origin/main -- NEWS.md CLAUDE.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/405 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-15 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words, a
colon and my answer, which is an option letter or my own words. Record each under the
decisions, move it out of "## Open decisions" (when the last item moves out, delete the
heading) and do not ask it. One whose words do not match its numbered decision is not an
answer: ask that one. No such subsection: nothing answered. A line under "## Decisions"
outside that subsection, dated 2026-12-15 or later and naming a decision, may be my answer
written another way: show it to me beside its decision and ask, never record it unasked.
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

## Phase 1, 2026-12-15 (resumed on m4)

- Completed: owner's gate answers recorded; members check FREE; `SN` confirmed a seine net; baseline reproduces;
  #402 (stamp, dirty check, `OGR_CURRENT_DATE`; one group twice, same md5); the seen list (98 lines, four readings put
  to the owner mid-phase); `.knw_fiss_seen()` with tests; `knw_fiss_nfc(seen =)`; `0250` and the class script; the
  rerun chain held by `data-raw/fiss_seen_check.R`; research, `CLAUDE.md`, `scripts/README.md`.
- Commits: 22e4148a, eca35aef, c86a8556, 51279d27, a99035f6, aa3149c7, then the rerun (0220, 0225, 0250, class and
  grayling tables, 28e8f627) and the prose.
- Next: Phase 2 (NEWS, `/code-check branch`, #402's final proof, archive, PR).

## Phase 2, 2026-12-15 (in progress)

- Completed: NEWS bullet (072d87c4); full suite 3,150 pass; `/code-check branch` rounds 1 to 4 (fixes b2e44476 and the
  0220/0225/0250 rerun after it, 0bdbc6c0, 770e2606); round 4 found a defect inside round 3's fix, so the loop ended
  on the enumeration recorded in findings.md (105 lines). Mid-phase owner answers 5 to 8 written into the issue body.
- Next: #402's final proof (rerun `0220` → commit → `0225` → commit, since R/ and the 0220/0225 headers changed after
  the last rerun; then rerun both once more and compare every GeoPackage md5, `git status` clean); then run
  `data-raw/fiss_seen_check.R` again; write the verdict (`ENDED=enumeration ROUNDS=4 INSIDE=yes`,
  ESET "the 105 added lines naming the seen list, the word search, nfc_source or fish_seen"); `/planning-archive`;
  `/gh-pr-push` (Closes #402, #403, #405; `Bump: minor`).
