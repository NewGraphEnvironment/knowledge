# Progress — Backlog move 54: upper Fraser coho records (#453)

## Session 2026-12-22

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `453-backlog-move-54-upper-fraser-coho-record` off origin/main
- Scaffolded PWF baseline from issue #453 with the drafted phases
- Next: parked 2026-12-22; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#453 from its parked PWF baseline. In your checkout of knowledge (its origin names knowledge), branch `453-backlog-move-54-upper-fraser-coho-record`,
parked 2026-12-22 by `/planning-init knowledge#453 park review`, branched from origin/main at 6bffe6f.
Run these in order, and stop at the first that fails; each failure means what it says:

git fetch -q origin
git worktree list | grep -F '[453-backlog-move-54-upper-fraser-coho-record]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-453 453-backlog-move-54-upper-fraser-coho-record and cd there
git checkout 453-backlog-move-54-upper-fraser-coho-record   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 6bffe6fd292c95a5eed1166e470c454f086e5a5d origin/main -- data-raw/coho_upper_fraser_records.R data-raw/nuseds_dates_read.R data-raw/nuseds_psf_compare.R data-raw/public_sweep.py   # plan files that moved on main since the park
git diff --name-only 6bffe6fd292c95a5eed1166e470c454f086e5a5d origin/main -- data-raw/README.md data/cu_du_decoder.csv data/nuseds_psf_changes.csv data/nuseds_README.md data/nuseds_release.csv   # plan files that moved on main since the park
git diff --name-only 6bffe6fd292c95a5eed1166e470c454f086e5a5d origin/main -- R/nuseds_records.R scripts/0280-literature-verify.R scripts/0340-nuseds-build.R scripts/README.md scripts/logs/coho   # plan files that moved on main since the park
git diff --name-only 6bffe6fd292c95a5eed1166e470c454f086e5a5d origin/main -- scripts/logs/nuseds research/coho_upper_fraser.md research/nuseds_psf.md research/README.md inst/NOTICE.md   # plan files that moved on main since the park
git diff --name-only 6bffe6fd292c95a5eed1166e470c454f086e5a5d origin/main -- tests/testthat/test-nuseds.R tests/testthat/test-nuseds-psf.R CLAUDE.md NEWS.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-453.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1 (item 3 of "The Workflow" in our shared
conventions/planning.md, which a CLAUDE.md carries only as an index). Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/453 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-22 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words, a
colon and my answer, which is an option letter or my own words. Record each under the
decisions, move it out of "## Open decisions" (when the last item moves out, delete the
heading) and do not ask it. One whose words do not match its numbered decision is not an
answer: ask that one. No such subsection: nothing answered. A line under "## Decisions"
outside that subsection, dated 2026-12-22 or later and naming a decision, may be my answer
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
hand. After /gh-pr-push, check the PR body says Closes #453 outside a code span (add it with
gh pr edit if not). About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:453-backlog-move-54-upper-fraser-coho-record&state=open' --jq '.[0].number')" --jq .mergeable_state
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

## Resumed 2026-12-22

- Merged `main` (0.20.2: `NEWS.md` and `research/README.md` moved, neither against the plan). The owner answered the three open
  decisions on the issue: (a) for each.

## Phase 1, 2026-12-22

- Completed: our eDNA as the fourth record set. 21 samples at 19 places: 0 detections, 2 negatives, 19 untested; 14 above the
  Nechako's mouth, 5 in NECR, 2 below. No Fraser-coded point lacks a local code (0 of 5,488 observations, 45,529 visits, 40
  samples), and one arriving now stops the script.
- The 31 earlier records equal the 2026-11-27 log but for the Province's renumbered point ids (20 rows)
- Log: `scripts/logs/coho/20261222_coho_upper_fraser_records.*`
- Next: Phase 2

## Phase 2, 2026-12-22

- Members re-check for batch 36: #289 and #285 free
- Completed: the FRAN, NAZR and Stuart records read against their sources. The Ocock Lake record becomes doubtful, because its
  own report lists no coho: 14 surveys, 13 compilations, 3 doubtful, 1 no observation. FRAN and NAZR stay surveys, their
  limits stated. No source found behind DFO's Kuzkwa and Kazchek note, nor the inspection records behind NuSEDS' Nazko entries
- Filed in `species/coho`: EcoCat 21147, 15926 and 7459 (`data/coho_additions.csv`), and the `coho` and `habitat_modelling`
  stores updated and pushed (logs `scripts/logs/rag/20261222_*_453.log`)
- Next: Phase 3

## Phase 3, 2026-12-22

- Members re-check for batch 36: #289 and #285 free
- Completed: `data-raw/nuseds_psf_compare.R` classes all 421,001 records: 310,511 the same, 4,245 moved, 656 under another unit for no stated reason, 56 changed, 24 updated by
  DFO since, 397 removed, 567 absent for no stated reason, 102,123 never with a number, 1,442 created since, 980 other species
  (as corrected by the review). `data/nuseds_psf_changes.csv` holds the 5,921 that differ, 1,223 with the reason unknown. The crosswalk is `data/cu_du_decoder.csv`
- The upper Fraser's 12 records at Ahbau, Nazko and West Road are the same in both; the Nechako's and the Swift's are absent because
  neither has a number
- Log: `scripts/logs/nuseds/20261222_nuseds_psf_compare.txt`
- Next: Phase 4

## Phase 4, 2026-12-22

- Members re-check for batch 36: #289 and #285 free
- Completed: `research/coho_upper_fraser.md` revised, `research/nuseds_psf.md` new, notices (the crosswalk's licence text beside
  it), indexes and NEWS. Filed #505 (the 2026 eDNA rerun) and #506 (the rule for link's coho range); #289 and #285 say what was found
- The Foundation's second script gives no reason for the unit differences either, so they stay "unknown"
- `main` had not moved when the shared files were edited
- Next: validation, `/code-check branch`

## Review, 2026-12-22

- `/code-check branch`, four rounds, `review-round1.md` to `review-round4.md`. Rounds 1 to 3 found 5, 6 and 10 defects, most of them in what
  the Foundation comparison's counts were said to mean; rounds 2 and 3 each found some inside the round before's fixes, so the loop ended on
  an enumeration, round 4, which found none
- Commits: `5877fafe`, `cc854671`, `121a4249`; whole suite after round 3's fixes: 3,721 expectations, none failed, 4 skipped for data absent here
- Next: `/planning-archive`, then the PR
