# Progress — Grayling: read the FISS workbook records into the evidence (0250 keeps no grayling) (#281)

## Session 2026-12-04

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `281-grayling-read-the-fiss-workbook-records` off origin/main
- Scaffolded PWF baseline from issue #281 with the drafted phases
- Next: parked 2026-12-04; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#281 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `281-grayling-read-the-fiss-workbook-records`,
parked 2026-12-04 by `/planning-init knowledge#281 park review`, branched from origin/main at 15a08d5.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[281-grayling-read-the-fiss-workbook-records]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-281 281-grayling-read-the-fiss-workbook-records and cd there
git checkout 281-grayling-read-the-fiss-workbook-records   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 15a08d587911e0206e8f5df5d961ec02ae6f0f5c origin/main -- scripts/0250-fiss-evidence.R scripts/README.md data/fiss_evidence.csv data/fiss_fdis_overlap.csv   # plan files that moved on main since the park
git diff --name-only 15a08d587911e0206e8f5df5d961ec02ae6f0f5c origin/main -- data/fiss_stage_vs_class.csv data/fiss_evidence_reconcile.csv data/fdis_species_codes.csv data/fdis_size_breaks.csv   # plan files that moved on main since the park
git diff --name-only 15a08d587911e0206e8f5df5d961ec02ae6f0f5c origin/main -- R/size_class.R R/fiss_visits.R R/link_place.R R/link_flow.R R/link_width.R R/link_barrier_dnstr.R R/tune_run.R   # plan files that moved on main since the park
git diff --name-only 15a08d587911e0206e8f5df5d961ec02ae6f0f5c origin/main -- data-raw/grayling_use.R data-raw/grayling_classes.R data-raw/grayling_workbook_use.R data-raw/vignette_method.R   # plan files that moved on main since the park
git diff --name-only 15a08d587911e0206e8f5df5d961ec02ae6f0f5c origin/main -- data/gr_use.csv data/gr_use_workbook.csv data/thresholds.csv inst/method/baselines.csv inst/NOTICE.md   # plan files that moved on main since the park
git diff --name-only 15a08d587911e0206e8f5df5d961ec02ae6f0f5c origin/main -- research/grayling_habitat.md tests/testthat/test-vignette-data.R tests/testthat/test-baselines-register.R NEWS.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/281 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-04 or later (UTC) holds my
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

## Phase 1, 2026-12-04

- Resumed on m4 from the parked baseline; nothing in the plan's files moved on main. The owner answered both open
  decisions (a) in the issue body; recorded under "Decided at the gate".
- Inputs: `data/fdis/build/{fish,sites}.rds` copied from the main checkout, md5s equal to the published ledger's
  (`20261103_evidence_build_ledger-derived_minimal.csv`). Baseline 0250 on unchanged code with `PGSERVICE=fresh_local`
  reproduced all four tracked tables byte for byte (14:57 UTC, 7 s).
- 0250 keeps GR as a presence species: 388 rows over 388 sites, 1,100 fish caught, all `unmeasured`, `n` = `n_caught`
  on every row, 346 with Step 3 lengths. Non-GR rows of `fiss_evidence.csv`, `fiss_fdis_overlap.csv` and
  `fiss_stage_vs_class.csv` byte-identical to the baseline. GR conserved: 614 `presence_only` + 1,544 in FDIS
  (1,542 electrofishing, 2 boat) + 4 with no owner-group Step 1 site (48996:586) = 2,162 owner-group Step 3 GR fish.
- `test-vignette-data.R` and `test-settings-register.R`: 532 pass, 2 skips (grade tables and the cut-points stage are
  not in this worktree).

## Phase 2, 2026-12-04

- `data-raw/grayling_workbook_use.R` (commit b8c2528) counts the workbook grayling: 388 sites, 1,100 fish, 23 reports,
  7 placed groups (UPCE 308 sites); boat electrofishing 236 sites, 375 fish, none scores; backpack electrofishing 25
  sites, 113 fish, 5 score; 1,544 electrofished GR fish dropped as already in FDIS. Step 2 labels: UPCE 1,080 rows =
  804 `GR` + 240 `Arctic Grayling` + 34 `Arctic grayling` + 2 `arctic grayling`; PINE 149 = 10 + 139. FDIS visits that
  caught GR in the same groups: UPCE 553, LPCE 107, LHAF 84, UHAF 27, MURR 17, PINE 10. The log is written by the
  script's final run, after Phase 3 extends it.

## Phase 3, 2026-12-04

- Class definitions moved to `data-raw/grayling_classes.R`; `grayling_use.R` rerun (10 s): `data/gr_use.csv`
  byte-identical, and its log differs from the published 20261126 one only in its first line (commit stamp); the rerun
  log is not kept.
- `data-raw/grayling_workbook_use.R` extended (one script, one log, for Phases 2 and 3): placed on
  `fresh_default_minimal` (run 20261102_203300-60ab009d, flow load 2026-10-24) in m4's database, 2 min. Funnel: 388
  sites, 386 on an FWA stream, 315 on a link segment (71 without: own edge types 1350 45, 1450 19, 1100 7), 315 in
  range, 13 on a stream-branch edge type, 10 with no natural barrier downstream; none of the 10 has electrofishing
  effort. 300 in-range sites lie on river-polygon lines, 245 of them on 5 m3/s or more. The own-line lookup first ran
  10 min unfinished: the temp table's double `blue_line_key` kept the integer index out; cast, it takes seconds.

## Phase 4, 2026-12-04

- `/code-check branch`: six rounds, ended on round 5's enumeration of the 84 sentences and hand-written lists the
  branch wrote or changed (round 6 reviewed round 5's one fix). Round 2 found a defect inside round 1's fix (the
  stamp's glob expanded by the shell), and rounds 3-4 inside the prose fixes. Round 3 found that `knw_fiss_visits()`
  reads workbook effort only from rows coded `EF` and sums a pass's seconds once per species row: filed as #346
  (pre-existing, outside this branch), with a task in #333's body.
- Full `devtools::test()`: 505 tests, 1 failure, `test-vignette-data.R` "every ignored source of the methodology
  article, where present, is unchanged", only while `data/fdis/derived` was symlinked to m4's main checkout, whose
  `fdis_sites.csv` is the older archived copy (2de46c60) rather than the one the bundle pins. With the symlink removed
  the file passes (0 failed, 2 skipped). The branch reads no `fdis_sites.csv`.
