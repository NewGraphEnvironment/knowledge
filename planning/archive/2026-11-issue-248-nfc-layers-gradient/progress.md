# Progress — Backlog move 17: layers for report repos (the no-fish layer, a snapshot pull, a planning-method vignette) (#248)

## Session 2026-11-28

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `248-backlog-move-17-layers-for-report-repos` off origin/main
- Scaffolded PWF baseline from issue #248 with the drafted phases
- Next: parked 2026-11-28; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#248 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `248-backlog-move-17-layers-for-report-repos`,
parked 2026-11-28 by `/planning-init knowledge#248 park review`, branched from origin/main at 9eadc74.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[248-backlog-move-17-layers-for-report-repos]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-248 248-backlog-move-17-layers-for-report-repos and cd there
git checkout 248-backlog-move-17-layers-for-report-repos   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- scripts/0220-fiss-xls-parse-nfc.R scripts/0250-fiss-evidence.R scripts/0210-fiss-xls-fetch.R R/fiss_parse.R   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- tests/testthat/test-fiss_parse.R scripts/README.md CLAUDE.md research/bt_spawning.md inst/NOTICE.md   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- scripts/0225-fiss-nfc-rollup.R data/nfc.gpkg data/nfc_coverage.gpkg data/cotr/fiss_xls_reconcile.csv   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- data/lnth/fiss_xls_reconcile.csv data/unth/fiss_xls_reconcile.csv data/upce/fiss_xls_reconcile.csv   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- data/pine/fiss_xls_reconcile.csv data/fiss_evidence.csv   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
One exception: anything task_plan.md lists under its "## Open decisions" heading is not
settled. Ask me each before the phase that needs it, move it to the decisions once I
answer (when the last item moves out, delete the heading), and write a fork you meet
yourself under that same heading.
Start Phase 1 and run every phase to the PR (/code-check branch, /planning-archive,
/gh-pr-push). This message is the resume instruction that starts the run-to-PR
mandate; the merge stays with me.
```

## Phase 1, 2026-11-28 (m4)

- Resumed: main merged in (only CLAUDE.md's score-cache passages moved; the plan stood). Al answered the three open
  decisions, all recommended (close #2; #1 out, body updated; no upload, raw URL); written into the plan and #248's body.
- Members check (`--skip 1`): FREE #17, FREE #2. Workbooks copied from m1's checkout (347 files, md5s equal to m1's).
- Baseline: unchanged `0220` on m4's local fwapg (`PGSERVICE=fresh_local`) reproduced every tracked CSV byte for byte
  but the two database-naming reconcile rows, and each GeoPackage by attributes and geometry.
- `.knw_fiss_gradient_pct()` and its tests (red against the old behaviour); `0220` converts each site's value and
  gates `site_gradient_raw_outside_0_1` in stage A; `0250` reads percent and refuses a group without a passing
  reconcile (both refusals proved by planting a FALSE row and removing the file).
- Rerun: in `0220`'s 15 site tables only `average_gradient_percent` moved, all 469 non-NA site values exactly x100;
  reconciles gain one row (database rows restored to the committed values); `fiss_evidence.csv` and `0250`'s other
  tables byte-identical, its reconcile minus the moved row, ratio 0.925 unchanged.

## Phases 2-4, 2026-11-28 (m4)

- `0225` committed (73f696c), its sprintf warnings fixed (fcbd048), run twice at fcbd048: same md5s
  (`nfc.gpkg` 7980651e…, `nfc_coverage.gpkg` 32247f6a…), `last_change` = the stamp's commit date. 660 placeable
  no-fish points over COTR, LNTH, PINE, UNTH, UPCE; coverage 1,144 KB, kept unsimplified. Outputs in 1972aca.
- Docs and NOTICE (9544a59). Pushed; both files fetched from the raw URL at 9544a59 have the local md5s, the stamp is
  an ancestor, and GDAL reads the coverage over `/vsicurl/`.
- Filed NewGraphEnvironment/gq#126 (styles) and the report-side package's companion issue (lookup rows; named in
  words here). #1 retitled and rewritten, left open for the next sweep; "Owed from #176" ticked in #248's body.
  #2 is closed by the PR body.

## Validation, 2026-11-29 (m4)

- `devtools::test()`: 469 tests, 0 failed, 3 skipped. `R CMD check`: 0 errors, 0 warnings, 1 note (Rd example line
  widths in five files the branch does not touch). lintr per file, linter and line against origin/main: the new lints
  in 0225 and 0220's gate fixed (b55f3de); what remains is the scripts' existing style.
- `/code-check branch`: 4 rounds. Round 1: 3 (stamp blind to deleted inputs; polygons outside the stamp, documented;
  pre-#248 tables passing the gates), fixed. Round 2: clean. Round 3: 3 (unchecked "same database"
  claim, empty-layer crash, header wording), fixed. Round 4: 1, inside round 1's fix (inherited literal-pathspec
  variables), fixed with `--glob-pathspecs`. Ended by enumeration (`review-enumeration.md`): every refusal the branch
  adds, planted in a scratch worktree, fired or inspected. 0225 rerun at 60d0327 (same md5s twice) and committed.
