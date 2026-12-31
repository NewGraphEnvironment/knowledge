# Progress — research/modelled_discharge.md: re-verify against what it describes (#554)

## Session 2026-12-30

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `554-research-modelled-discharge-md-re-verify` off origin/main
- Scaffolded PWF baseline from issue #554 with the drafted phases
- Next: parked 2026-12-30; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#554 from its parked PWF baseline. In your checkout of knowledge (its origin names knowledge), branch `554-research-modelled-discharge-md-re-verify`,
parked 2026-12-30 by `/planning-init knowledge#554 park review`, branched from origin/main at 1e25750.
Run these in order, and stop at the first that fails; each failure means what it says:

git fetch -q origin
git worktree list | grep -F '[554-research-modelled-discharge-md-re-verify]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-554 554-research-modelled-discharge-md-re-verify and cd there
git checkout 554-research-modelled-discharge-md-re-verify   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 1e25750796c2407d98bafefb89e4b3d45329be51 origin/main -- research/modelled_discharge.md research/README.md planning/backlog.md research/window_low_flow.md   # plan files that moved on main since the park
git diff --name-only 1e25750796c2407d98bafefb89e4b3d45329be51 origin/main -- research/segment_low_flow.md research/flow_requirements.md research/discharge_resolution.md research/chinook_stream_size.md   # plan files that moved on main since the park
git diff --name-only 1e25750796c2407d98bafefb89e4b3d45329be51 origin/main -- research/chinook_window_flow.md research/ip_models.md research/habitat_thresholds_tuned.md   # plan files that moved on main since the park
git diff --name-only 1e25750796c2407d98bafefb89e4b3d45329be51 origin/main -- data/tune/BT_rear_grades_record.csv data/tune/BT_spawn_grades_record.csv data/tune/CH_rear_grades_record.csv   # plan files that moved on main since the park
git diff --name-only 1e25750796c2407d98bafefb89e4b3d45329be51 origin/main -- data/tune/CO_rear_grades_record.csv data/tune/GR_rear_grades_record.csv data/tune/ST_rear_grades_record.csv   # plan files that moved on main since the park
git diff --name-only 1e25750796c2407d98bafefb89e4b3d45329be51 origin/main -- data/tune/WCT_rear_grades_record.csv data-raw/segment_low_flow_flag.R data-raw/public_sweep.py R/link_flow.R   # plan files that moved on main since the park
git diff --name-only 1e25750796c2407d98bafefb89e4b3d45329be51 origin/main -- R/link_segments.R R/link_walks.R R/compare_rules.R inst/sql/ch_dist_profile.sql inst/sql/ch_dist_profile_window.sql   # plan files that moved on main since the park
git diff --name-only 1e25750796c2407d98bafefb89e4b3d45329be51 origin/main -- scripts/0310-evidence-build.R   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-554.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1 (item 3 of "The Workflow" in soul's
conventions/planning.md, which a CLAUDE.md carries only as an index). Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Where findings.md holds a "## Frozen set" the plan is a backlog sweep: its waits rest on
other moves' branches and pull requests, so the re-read at the sweep's step 5 decides
whether they stand, not the diff lines above.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/554 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-30 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words, a
colon and my answer, which is an option letter, with that option's words after it in
brackets, or my own words. Record each under the
decisions, move it out of "## Open decisions" (when the last item moves out, delete the
heading) and do not ask it. One whose words do not match its numbered decision is not an
answer: ask that one. No such subsection: nothing answered. A line under "## Decisions"
outside that subsection, dated 2026-12-30 or later and naming a decision, may be my answer
written another way: show it to me beside its decision and ask, never record it unasked.
The lines of an "### Open at park, " subsection that repeat the plan's open decisions,
or say none was left open, are the questions as I was asked them, never an answer.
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
hand. After /gh-pr-push, check the PR body says Closes #554 outside a code span. This line
writes the body to PR_BODY_EDIT.md in the git dir and prints it:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:554-research-modelled-discharge-md-re-verify&state=open' --jq '.[0].number')" --jq '.body // ""' > "$F.new" && mv "$F.new" "$F" && cat "$F"
If that failed, run it again. If the body lacks it, add the line to that file, then send it back:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && [ ! -e "$F.new" ] && [ -s "$F" ] && gh api -X PATCH "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:554-research-modelled-discharge-md-re-verify&state=open' --jq '.[0].number')" -F body=@"$F" --jq .html_url
About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:554-research-modelled-discharge-md-re-verify&state=open' --jq '.[0].number')" --jq .mergeable_state
Re-read it while it says unknown; dirty is a conflict, which starts no run: merge the base
in and push, never wait. Then count the head's Actions runs, check runs and statuses:
gh api "repos/NewGraphEnvironment/knowledge/actions/runs?head_sha=$(git rev-parse HEAD)" --jq .total_count
gh api "repos/NewGraphEnvironment/knowledge/commits/$(git rev-parse HEAD)/check-runs" --jq .total_count
gh api "repos/NewGraphEnvironment/knowledge/commits/$(git rev-parse HEAD)/status" --jq ".statuses | length"
All three 0 about 3 minutes after the push: read why. Look in the workflow files at the PR's
head for a pull_request trigger whose branches: and paths: filters reach this PR, and in the
head commit's message for a tag that skips CI. No such trigger, or such a tag: say so in your
last message and do not wait. A trigger that reaches it and no tag: the checks are late, so
wait for them. Where you cannot tell: say in your last
message that no check had started by then, and do not wait; the merge reads the checks
again. With any count above 0, or checks that are late, wait in foreground Bash calls whose timeout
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

### Resumed 2026-12-30

- Ran the resume pre-flight; merged `origin/main` (30589856, only `scripts/README.md` moved). Issue body carries no
  gate answers.
- Phase 1 in progress: measurements in `findings.md`, "Phase 1 measurements". Next: the claim table, then Phase 2.
  `research/modelled_discharge.md` is not yet edited.
- Sources all read (`findings.md`). `research/modelled_discharge.md` revised in place and its `research/README.md` row
  updated, not yet held to a claim table: **next, write the claim table into `findings.md`, check the revised file
  sentence by sentence against it, then tick Phases 1-3**, run the research-file check and `data-raw/public_sweep.py`,
  `/code-check branch`, `/planning-archive`, `/gh-pr-push`. Merge stays with the owner.
- Claim table written (`findings.md`, "Claim table") and the revised file held to it; Phases 1-3 ticked. Research-file
  check OK (2826 prose words), `public_sweep.py tree` no hits. Next: tests, `/code-check branch`, `/planning-archive`,
  `/gh-pr-push`.
- Tests: 75 files, 4,778 expectations passed, 0 failed, 4 skipped (ignored data this checkout does not hold). No code
  changed on the branch.
- `/code-check branch`: five rounds, 5, 5, 4, 2 and 1 findings, all fixed. Round 4 found one inside round 3's fix (the
  CMIP6 comparison, then cut), so the loop ended on round 5's enumeration of 177 sentence units. Round 5's one finding
  (natural flow not said in the opening) was fixed by one clause checked against its sources here, not by a further
  reviewer. Verdict in `review-verdict.md`.
