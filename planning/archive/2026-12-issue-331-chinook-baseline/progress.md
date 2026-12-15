# Progress — Chinook: baseline gradient, width and discharge values from the literature, then retune from them (#331)

## Session 2026-12-05

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `331-chinook-baseline-gradient-width-and-disc` off origin/main
- Scaffolded PWF baseline from issue #331 with the drafted phases
- Next: parked 2026-12-05; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#331 from its parked PWF baseline. Repo knowledge, branch `331-chinook-baseline-gradient-width-and-disc`,
parked 2026-12-05 by `/planning-init knowledge#331 park review`, branched from origin/main at 2dfe4d7.
Run these in order, and stop at the first that fails; each failure means what it says:

cd <repo root> && git fetch -q origin
git worktree list | grep -F '[331-chinook-baseline-gradient-width-and-disc]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-331 331-chinook-baseline-gradient-width-and-disc and cd there
git checkout 331-chinook-baseline-gradient-width-and-disc   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 2dfe4d751c9216cd5eea52209e0a98c21da29582 origin/main -- planning/active/task_plan.md planning/active/findings.md planning/active/progress.md R/baselines_register.R R/tune_grid.R   # plan files that moved on main since the park
git diff --name-only 2dfe4d751c9216cd5eea52209e0a98c21da29582 origin/main -- tests/testthat/test-baselines-register.R inst/method/baselines.csv scripts/0320-tune-run.R scripts/0280-literature-verify.R   # plan files that moved on main since the park
git diff --name-only 2dfe4d751c9216cd5eea52209e0a98c21da29582 origin/main -- scripts/0336-archive.R data-raw/baseline_repick.R data-raw/tune_anchor_check.R data-raw/tune_table_compare.R   # plan files that moved on main since the park
git diff --name-only 2dfe4d751c9216cd5eea52209e0a98c21da29582 origin/main -- data/thresholds.csv data/literature_evidence.csv data/ch_mad_use.csv data/tune/CH_rear_tune.csv   # plan files that moved on main since the park
git diff --name-only 2dfe4d751c9216cd5eea52209e0a98c21da29582 origin/main -- data/tune/CH_rear_summary.csv data/tune/parameter_sets/ch_spawn_scores.csv   # plan files that moved on main since the park
git diff --name-only 2dfe4d751c9216cd5eea52209e0a98c21da29582 origin/main -- scripts/logs/habitat/20261104_tune_anchor_check-minimal-20261103_0838.csv   # plan files that moved on main since the park
git diff --name-only 2dfe4d751c9216cd5eea52209e0a98c21da29582 origin/main -- scripts/logs/habitat/20261104_tune_anchor_check-published.csv research/habitat_literature.md   # plan files that moved on main since the park
git diff --name-only 2dfe4d751c9216cd5eea52209e0a98c21da29582 origin/main -- research/chinook_stream_size.md research/baseline_anchoring.md research/parameter_sets.md research/README.md CLAUDE.md   # plan files that moved on main since the park
git diff --name-only 2dfe4d751c9216cd5eea52209e0a98c21da29582 origin/main -- NEWS.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/331 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-05 or later (UTC) holds my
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

## Phase 1, 2026-12-05
- Gate answers read from #331's body (1a, 2a, 3a, 4a) and recorded
- 42 cited or named rows read against their PDFs by three reviewers (`planning/active/audit331_{A,B,C}.md`), each
  claimed error probed and fixed in place (38 rows of `data/literature_evidence.csv`, 3 of `data/ip_model_registry.csv`; 42 and 12 after round 1's fixes, 44 and 12 after round 4's);
  no confirmed value moved; `0280` passes (`scripts/logs/habitat/20261205_literature_verify*`)
- Chinook's six register rows; the test pins grayling's spawning-MAD block and adds three chinook blocks, each shown to
  fail on its restored defect
- `devtools::test()` 0 failed (LINK_REPO=../link at v0.106.0)

## Phases 2 and 3, 2026-12-05
- Evidence staged; control DEV run reproduces the published chinook table exactly; offline repick and proposed DEV run
  agree: the pick stays `mad>=0.75|g<=0.09|Q3@D1000`, the flow start's pick moves 0.28 → 0.5 (7.6 behind, SE 17.7)
- Spawning read from #323's scores: the 0.46 MAD at 4.49 % is level with `default`, the best rule better
- Logs: `scripts/logs/habitat/20261205_{baseline_repick-CH_rear,tune_table_compare-ch-*,tune_anchor_check-ch-*,tune_run-ch-dev-*}*`

## Phase 4 (write-up), 2026-12-05
- `research/habitat_literature.md` "Chinook's baselines" (walk, then the rows checked); `research/baseline_anchoring.md`
  chinook rearing's after; README rows; CLAUDE.md register sentence; NEWS bullet
- Next: `/code-check branch`, then the link issue and the #331/#139 bodies, archive, PR
- Round 1 (6 findings, all real): fixed in f58e8d3c and the next commit; filed NewGraphEnvironment/link#588; #331 and
  #139 bodies edited; `devtools::check()` 0 errors, 0 warnings, 1 note (Rd line widths in files this branch does not touch)
