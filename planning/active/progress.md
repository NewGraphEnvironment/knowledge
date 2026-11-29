# Progress — Backlog move 12: Article wording and one method-bundle rebuild (#231)

## Session 2026-11-28

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `231-backlog-move-12-article-wording-and-one` off origin/main
- Scaffolded PWF baseline from issue #231 with the drafted phases
- Next: parked 2026-11-28; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#231 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `231-backlog-move-12-article-wording-and-one`,
parked 2026-11-28 by `/planning-init knowledge#231 park review`, branched from origin/main at 9eadc74.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[231-backlog-move-12-article-wording-and-one]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-231 231-backlog-move-12-article-wording-and-one and cd there
git checkout 231-backlog-move-12-article-wording-and-one   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- data-raw/vignette_method.R vignettes/tuning-method.Rmd vignettes/tuning-chinook-rearing.Rmd   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- vignettes/tuning-stream-splits.Rmd vignettes/tuning-bayesian-practice.Rmd inst/method/pipeline.csv inst/method/settings.csv   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- inst/vignette-data/method.rds scripts/0240-fdis-evidence.R scripts/0230-fdis-load.R scripts/0299-fdis-publish.R   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- scripts/0330-compare.R scripts/0336-archive.R R/archive.R R/fdis_span.R data-raw/fdis_downstream_end_check.R   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- data-raw/segment_flow_resolution_check.R research/fdis_export.md data/archive_index.csv tests/testthat/test-vignette-data.R   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- tests/testthat/test-settings-register.R CLAUDE.md NEWS.md   # plan files that moved on main since the park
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

## Resume, 2026-11-28 (m4)

- Main had moved (#271, #272 merged); `git merge origin/main` clean; only `CLAUDE.md` and `NEWS.md` of the plan's files
  moved, in passages the plan does not touch, so the plan stood.
- Owner answered the three open decisions: rebuild now; `tuned_as` note as proposed; a new evidence id (written into
  `task_plan.md` and #231's body).

## Phase 1, 2026-11-28
- Batch 19 members all `FREE`. Restored the published run with its grade tables (`0336 PULL=TRUE GRADES=TRUE`, 9.6 GB
  of `data/tune`), then `PLACE=FALSE 0230` (wrote `catch.rds` and the passes, kept `fish.rds`, left `sites.rds`).
- `test-vignette-data.R` on the baseline registers with the restored evidence: 263 pass, 0 fail (the md5_local checks
  ran; the grade-table check is opt-in, `KNW_CHECK_GRADES`).
- "Before" render and text in the session scratchpad; the blind pass's reply is `readability-before.md` (64 term
  findings, 28 naming, 4 precision, 10 counting).

## Phases 2-3, 2026-11-28
- Vocabulary in `findings.md`. The method, chinook and stream-splits articles reworded; the Bayesian-practice article
  uses none of the renamed terms (grep for "standard settings", "dial", `default` as a name), so it is unchanged.
- `settings.csv`: the five "rule" labels, the jargon labels (MAD, smoke gate, region, exception, nuisance, gradient as
  slope), package names in backticks, the `structures` row, the `tuned_as` note, the dated `flow_parent_edges` note.
  `pipeline.csv`: steps 6 and 10 and every `does` text. Diagrams: HTML-like labels, package names in monospace
  (DiagrammeRsvg keeps `font-family="monospace"`). `test-settings-register.R`: 274 pass.
- Commit: local, held until the bundle is rebuilt.

## Phase 4, 2026-11-28
- `0240` writes `upstream_route_measure` and `flag_span_capped` (columns 6 and 7). Full rerun on m4's database
  (`PGSERVICE=fresh_local`): `git diff --stat -- data/` empty; `fdis_sites.csv` 51,587 rows, every old column equal
  value for value; 5,240 visits with no span, 1,249 capped. The two checks keep computing the span (comment says why).

## Phases 5-6, 2026-11-28
- `vignette_method.R` on m4's database: every bundle element equal to the old one but the registers, the diagrams, the
  snap examples' site rows (the two span columns only; the FWA lookups identical), and the provenance. Bundle tests
  263 and 274 pass; full suite 2,674 pass, 0 fail, 3 skip. Lint: three new long lines, wrapped.
- After render: numbers move only as listed (69 to 70 settings; slopes at three significant figures; the bundle's
  date and commit, which the Bayesian-practice article prints). "rule" gone from the method article but for "rule of
  thumb" and a cited title; plain package names printed from the bundle 52 to 0. The new anchor `#use` would have
  broken links to the stream-splits heading, so the heading keeps its id. Words: method 6,112 to 6,595, chinook 2,326
  to 2,501, stream splits 2,601 to 2,720 (the definitions added; no cut was forecast).
- The bundle is rebuilt once more after code review, so its commit names the script that ran.

## Phase 7, 2026-11-28/29
- `/code-check branch`: five rounds, ended on an enumeration. Round 1: a stream-splits sentence claimed for every
  threshold what holds for chinook rearing; a term count. Round 2: NEWS's precision sentence. Round 3: inside round 2's
  fix (the chinook formatter at four significant figures; now three, no printed value moves) and the sentinel label.
  Round 4 (enumeration, 136 rows): the alignment check's settings table lacked `structures`; the parent-flow count was
  an earlier build's (26 in the published ledger, not 11); two best-scorer sentences gained guards; a research header.
  Round 5 (enumeration): one stale code citation round 4 missed; then all 32 code citations in
  `research/bayesian_alignment.md` resolved by script (`review-enumeration.md`). The three `R/tune_run.R` citations
  stale on main since #271 were fixed on the way (pre-existing).
- The bundle was rebuilt after round 3's label change, before round 4, so the reviewed tree holds it.
- Archive: batch `20261129T005822Z-df34a038`, evidence id `cf4f0020…`, 8 new objects (about 210 MB); the 28 tune
  objects kept their stored versions (recompression check beforehand: all seven grade tables recompress to the stored
  md5). A restore of HEAD in a fresh worktree gave a byte-identical `fdis_sites.csv`, and `test-vignette-data.R` passed
  there (263). A mistaken run of `0336` without `PULL=TRUE` in that empty worktree refused at its first check (no
  evidence present) and sent nothing.
- Round 6 covers the index commit, so the verdict names a reviewed tree.
