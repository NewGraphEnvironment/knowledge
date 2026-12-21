# Progress — Low flow on segments: flag window flows near a need, or ask wet for a dry-year ratio (rest of #227) (#448)

## Session 2026-12-20

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `448-low-flow-on-segments-flag-window-flows-n` off origin/main
- Scaffolded PWF baseline from issue #448 with the drafted phases
- Next: parked 2026-12-20; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#448 from its parked PWF baseline. Repo knowledge (the main checkout), branch `448-low-flow-on-segments-flag-window-flows-n`,
parked 2026-12-20 by `/planning-init knowledge#448 park review`, branched from origin/main at a6c6086.
Run these in order, and stop at the first that fails; each failure means what it says:

cd <the main knowledge checkout> && git fetch -q origin
git worktree list | grep -F '[448-low-flow-on-segments-flag-window-flows-n]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-448 448-low-flow-on-segments-flag-window-flows-n and cd there
git checkout 448-low-flow-on-segments-flag-window-flows-n   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only a6c60863976fe145df40bfe0d0f0ee78f52a04cf origin/main -- data-raw/segment_low_flow_flag.R data-raw/window_low_flow.R data-raw/segment_window_flow.R data/window_low_flow_gauges.csv   # plan files that moved on main since the park
git diff --name-only a6c60863976fe145df40bfe0d0f0ee78f52a04cf origin/main -- data/window_low_flow_run.csv data/literature_evidence.csv data/life_history_timing.csv data/flow_members.csv   # plan files that moved on main since the park
git diff --name-only a6c60863976fe145df40bfe0d0f0ee78f52a04cf origin/main -- data/segment_low_flow_gauges.csv data/segment_low_flow_reach.csv data/segment_low_flow_run.csv   # plan files that moved on main since the park
git diff --name-only a6c60863976fe145df40bfe0d0f0ee78f52a04cf origin/main -- inst/vignette-data/bulk_segments.rds research/segment_low_flow.md research/window_low_flow.md research/flow_requirements.md   # plan files that moved on main since the park
git diff --name-only a6c60863976fe145df40bfe0d0f0ee78f52a04cf origin/main -- research/README.md scripts/README.md CLAUDE.md inst/NOTICE.md NEWS.md .gitignore   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-448.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/448 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-20 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words, a
colon and my answer, which is an option letter or my own words. Record each under the
decisions, move it out of "## Open decisions" (when the last item moves out, delete the
heading) and do not ask it. One whose words do not match its numbered decision is not an
answer: ask that one. No such subsection: nothing answered. A line under "## Decisions"
outside that subsection, dated 2026-12-20 or later and naming a decision, may be my answer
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
hand. After /gh-pr-push, check the PR body says Closes #448 outside a code span (add it with
gh pr edit if not). About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:448-low-flow-on-segments-flag-window-flows-n&state=open' --jq '.[0].number')" --jq .mergeable_state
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

## Session 2026-12-21

- Resumed from the park: merged origin/main (v0.18.0, a CLAUDE.md sync; no plan file moved that a phase edits);
  recorded Al's plan-gate answers from #448's body (decision 1 (c), decision 2 (a)) and the owed wet issue
- Phase 1: wet 0.13.7 installed (no `R/` change from 0.13.1); HYDAT 2026-10-19 fetched outside the repo; the source's
  Figure 4 read: the 1 m3/s is a gauge reading and its 13 years are 1986 to 1998; Davidson Creek outside the four
  groups (16043292)
- Phases 2 and 3: `data-raw/segment_low_flow_flag.R` (efabf89e) and its run: known answer equal, the planted
  percentile fires, the snap reproduces the tracked placement, two runs byte-identical; the area stop corrected
  (`findings.md`)
- Next: Phase 4, the write-up and its index files
- Phase 4: `research/segment_low_flow.md` (quotes on `0280`'s checked list, all four verified), `research/window_low_flow.md`
  revised, the indexes, NOTICE and NEWS; #448's body edited (94d918cb)
- Validation: `NOT_CRAN=true devtools::test()` 636 test blocks, 0 failed, 0 errors, 4 skipped (machine-local inputs);
  public sweep (tree) clean; lintr only the file-name header line, as on `data-raw/window_low_flow.R`
- `/code-check branch`: four rounds (5, 5, 5, 0 findings); rounds 2 and 3 found defects inside earlier fixes (the run
  record's inputs, prose quantifiers), so it ended on round 4's enumeration of the run's 18 inputs and the diff's 52
  claims; each round's fixes rerun the script, the data tables byte-identical every time (verdict at 9fe5105a)
