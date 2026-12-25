# Progress — Backlog move 69: FDIS hauls entered once per species, and unidentified-fish codes (#512)

## Session 2026-12-24

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `512-backlog-move-69-fdis-hauls-entered-once` off origin/main
- Scaffolded PWF baseline from issue #512 with the drafted phases
- Next: parked 2026-12-24; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#512 from its parked PWF baseline. In your checkout of knowledge (its origin names knowledge), branch `512-backlog-move-69-fdis-hauls-entered-once`,
parked 2026-12-24 by `/planning-init knowledge#512 park review`, branched from origin/main at 8be82a1.
Run these in order, and stop at the first that fails; each failure means what it says:

git fetch -q origin
git worktree list | grep -F '[512-backlog-move-69-fdis-hauls-entered-once]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-512 512-backlog-move-69-fdis-hauls-entered-once and cd there
git checkout 512-backlog-move-69-fdis-hauls-entered-once   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 8be82a1eaee870ab256e1286a7131fdd09435870 origin/main -- scripts/0230-fdis-load.R scripts/0240-fdis-evidence.R scripts/0250-fiss-evidence.R scripts/0299-fdis-publish.R   # plan files that moved on main since the park
git diff --name-only 8be82a1eaee870ab256e1286a7131fdd09435870 origin/main -- scripts/0310-evidence-build.R scripts/0336-archive.R scripts/README.md R/archive.R R/fdis_age_catch.R R/fdis_passes.R   # plan files that moved on main since the park
git diff --name-only 8be82a1eaee870ab256e1286a7131fdd09435870 origin/main -- R/fdis_species.R R/settings_register.R _pkgdown.yml data-raw/vignette_method.R data-raw/fdis_downstream_end_check.R   # plan files that moved on main since the park
git diff --name-only 8be82a1eaee870ab256e1286a7131fdd09435870 origin/main -- data/fdis_species_codes.csv data/fdis_repeat_surveys.csv data/fdis_evidence.csv data/fdis_summary_ch_bt.csv   # plan files that moved on main since the park
git diff --name-only 8be82a1eaee870ab256e1286a7131fdd09435870 origin/main -- data/fdis_maturity_check.csv data/fiss_evidence.csv data/fdis_README.md data/tune/CH_rear_grades_record.csv   # plan files that moved on main since the park
git diff --name-only 8be82a1eaee870ab256e1286a7131fdd09435870 origin/main -- inst/method/pipeline.csv inst/vignette-data/method.rds inst/NOTICE.md tests/testthat/test-fdis_passes.R   # plan files that moved on main since the park
git diff --name-only 8be82a1eaee870ab256e1286a7131fdd09435870 origin/main -- tests/testthat/test-fdis_species.R tests/testthat/test-vignette-data.R research/fdis_export.md CLAUDE.md NEWS.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-512.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1 (item 3 of "The Workflow" in the shared
conventions/planning.md, which a CLAUDE.md carries only as an index). Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/512 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-24 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words, a
colon and my answer, which is an option letter or my own words. Record each under the
decisions, move it out of "## Open decisions" (when the last item moves out, delete the
heading) and do not ask it. One whose words do not match its numbered decision is not an
answer: ask that one. No such subsection: nothing answered. A line under "## Decisions"
outside that subsection, dated 2026-12-24 or later and naming a decision, may be my answer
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
hand. After /gh-pr-push, check the PR body says Closes #512 outside a code span (add it with
gh pr edit if not). About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:512-backlog-move-69-fdis-hauls-entered-once&state=open' --jq '.[0].number')" --jq .mergeable_state
Re-read it while it says unknown; dirty is a conflict, which starts no run: merge the base
in and push, never wait. Then count the head's Actions runs, check runs and statuses:
gh api "repos/NewGraphEnvironment/knowledge/actions/runs?head_sha=$(git rev-parse HEAD)" --jq .total_count
gh api "repos/NewGraphEnvironment/knowledge/commits/$(git rev-parse HEAD)/check-runs" --jq .total_count
gh api "repos/NewGraphEnvironment/knowledge/commits/$(git rev-parse HEAD)/status" --jq ".statuses | length"
All three 0 about 3 minutes after the push: say in your last message that no check had
started by then, and do not wait; the merge reads the checks again. Otherwise wait for
the checks in foreground Bash calls whose timeout
parameter is 600000 and whose own wait is at most 540 s, repeated to a deadline,
and on a failing check read its --log-failed, then fix it or write its cause in the PR body
as a Blocked by line naming what must land first; say which in your last message.
A headless run that must stop short (a fork it may not decide) writes the fork under that
heading, commits, and pushes the branch before it ends: the coordinator reads origin,
never this checkout.
Start Phase 1 and run every phase to the PR (/code-check branch, /planning-archive,
/gh-pr-push). This message is the resume instruction that starts the run-to-PR
mandate; the merge stays with me.
```

## Phase 1, 2026-12-24
- Completed: main merged in, #512's answers (all "a") recorded, the published build restored, 152 groups read into
  `data/fdis_split_hauls.csv` with `data-raw/fdis_split_hauls.R` as the check
- Commits: 4251b90f

## Phase 2, 2026-12-24
- Completed: `knw_fdis_hauls()` and its tests, `0230` (`HAULS`, `PLACE=KEEP`, `BUILD_DIR`), `0240` (`BUILD_DIR`, `SITES_DIR`),
  `0310` (`BUILD_DIR`); the three ways of running the load behave as planned (`findings.md`)
- Commits: the one that adds this entry
- Next: Phase 3, the species codes (#277), tests first in `test-fdis_species.R`; then `data-raw/vignette_method.R`

## Phase 3, 2026-12-24
- Completed: the code table, the `any` token and the Dolly Varden rule in `knw_fdis_species()`, tests first; the methodology
  bundle rebuilt
- Commits: 6918fbb8, and the one that adds this entry
- Next: Phase 4, `data-raw/fdis_hauls_check.R`

## Phase 4, 2026-12-24
- Completed: the corrected build beside the published one, and `data-raw/fdis_hauls_check.R`, which stops on each of four planted
  changes; the recorded-rows load still gives the published passes
- Commits: 2f26856e, and the one that adds this entry (the ledger)

## Phase 5, 2026-12-24
- Completed: research, READMEs, `CLAUDE.md`, `NEWS.md`, the advice on a restored build, #491's body. Suite 3,853 expectations,
  0 failed, 3 skipped; `R CMD check` (no tests or vignettes) OK; pkgdown and the public sweep clean
- Commits: the one that adds this entry
- Next: `/code-check branch`, `/planning-archive`, `/gh-pr-push`

## Review, 2026-12-24
- `/code-check branch`, round 1: 7 findings, all fixed (567538c2, 7f2ff4c4). Round 2: 3 false statements, none inside a fix of
  round 1, fixed in the commit that adds this entry
- Next: round 3 (a clean one ends the loop, since no round has found a defect inside a fix), the verdict by step 4b's block, the
  whole suite once more on the final code, `/planning-archive`, `/gh-pr-push`
- For the final report: decision 3 (a no-fish row at the same time as a row with fish stays as recorded) was asked as about 20
  visits and reaches 62
- Round 3, on the branch with `main` merged (0c2553ac): 4 stale sentences, none inside an earlier fix, fixed in the commit that adds
  this line. Next: round 4, the same rule
- Round 4, an enumeration of 114 claims and copies: 6 did not hold (2 findings), one of them left by round 3's fix, all fixed in the
  commit that adds this line. The loop now ends by enumeration, not by a clean round: round 5 checks the six and their siblings
- Not pushed since 0f3bc575: the push's visibility read failed on GitHub's API limit; retry after the reset
- Round 5, the closing enumeration: the 81 places that say what a row, `KEY` or pass is, or what the FDIS scripts read, write or
  take. No code defect; 4 sentences older than the branch did not hold (`visits.csv` rows called visits, `habitat.csv`'s grain, the
  README's fished-length claim, `fish.rds` left out of the archive's list), recounted from the export and fixed in the commit that
  adds this line. The loop ends here, by enumeration
