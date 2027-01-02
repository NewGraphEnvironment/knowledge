# Progress — Backlog sweep 2027-01-02 (#580)

## Session 2027-01-02

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `580-backlog-sweep-2027-01-02` off origin/main
- Scaffolded PWF baseline from issue #580 with the drafted phases
- Plan review: no blocker; its findings folded into the plan and the draft (`review-plan.md`)
- Next: parked 2027-01-02; paste the block under ### Resume into a fresh session

## Build, 2027-01-02 (UTC)

- Resumed the parked plan: nothing had moved on `main` since the park, and the issue held no answers and the plan no open decisions
- The go (05:15 UTC): 54 open against 54 frozen, no new claim, closure, edit or merge. The dated facts read again and unchanged: #429, #162,
  `link`'s builds, faults and flow reload, the schema names, the upper flow limits, Zotero 10.0.11, cred 0.17.0. `link` has since started its
  parent-slope build (18 rows logged), which the file does not speak of and #303 still waits for
- Phase 1: the draft is the file. Coverage, tick, lanes, model and the public scan pass; the bodies of #491, #573, #574 and #575 written from it
- Phase 2, `/code-check branch`: round 1 found three defects, round 2 two (one inside round 1's fix), and round 3, an enumeration of the 110
  sentences and rows the pass adds by two reviewers, three (two on sentences reworded once). All fixed; the two sentences found short twice were cut, not reworded
- Round 4, over those fixes and every count and list the pass states: one, a wrong verb inside round 3's fix (the Zotero check reads the header and does not show it). Fixed
- Round 5, over the last fix and its copies: clean. The verdict is recorded

### Resume

```
Continue knowledge#580 from its parked PWF baseline. In your checkout of knowledge (its origin names knowledge), branch `580-backlog-sweep-2027-01-02`,
parked 2027-01-02 by `/planning-init knowledge#580 park review`, branched from origin/main at a7c1f74.
Run these in order, and stop at the first that fails; each failure means what it says:

git fetch -q origin
git worktree list | grep -F '[580-backlog-sweep-2027-01-02]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-580 580-backlog-sweep-2027-01-02 and cd there
git checkout 580-backlog-sweep-2027-01-02   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only a7c1f747bf51b7e0a65ff1c18144bf24fc605036 origin/main -- planning/backlog.md research/large_rivers.md research/run_archive.md research/zotero_database.md research/README.md   # plan files that moved on main since the park
git diff --name-only a7c1f747bf51b7e0a65ff1c18144bf24fc605036 origin/main -- CLAUDE.md data-raw/large_river_use.R data-raw/large_river_records.R data-raw/zotero_copy_check.R   # plan files that moved on main since the park
git diff --name-only a7c1f747bf51b7e0a65ff1c18144bf24fc605036 origin/main -- data-raw/minimal_network_check.R data-raw/chinook_window_tune.R data/archive_index.csv R/archive.R R/grade_receipt.R   # plan files that moved on main since the park
git diff --name-only a7c1f747bf51b7e0a65ff1c18144bf24fc605036 origin/main -- R/evidence_receipt.R R/parent_read.R R/zot_check_files.R R/literature_verify.R scripts/0150-store.R   # plan files that moved on main since the park
git diff --name-only a7c1f747bf51b7e0a65ff1c18144bf24fc605036 origin/main -- scripts/0270-habitat-collection-build.py scripts/0280-literature-verify.R scripts/0298-ch-rule-compare.R   # plan files that moved on main since the park
git diff --name-only a7c1f747bf51b7e0a65ff1c18144bf24fc605036 origin/main -- scripts/0336-archive.R   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-580.md if present.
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
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/580 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2027-01-02 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words, a
colon and my answer, which is an option letter, with that option's words after it in
brackets, or my own words. Record each under the
decisions, move it out of "## Open decisions" (when the last item moves out, delete the
heading) and do not ask it. One whose words do not match its numbered decision is not an
answer: ask that one. No such subsection: nothing answered. A line under "## Decisions"
outside that subsection, dated 2027-01-02 or later and naming a decision, may be my answer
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
hand. After /gh-pr-push, check the PR body says Closes #580 outside a code span. This line
writes the body to PR_BODY_EDIT.md in the git dir and prints it:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:580-backlog-sweep-2027-01-02&state=open' --jq '.[0].number')" --jq '.body // ""' > "$F.new" && mv "$F.new" "$F" && cat "$F"
If that failed, run it again. If the body lacks it, add the line to that file, then send it back:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && [ ! -e "$F.new" ] && [ -s "$F" ] && gh api -X PATCH "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:580-backlog-sweep-2027-01-02&state=open' --jq '.[0].number')" -F body=@"$F" --jq .html_url
About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:580-backlog-sweep-2027-01-02&state=open' --jq '.[0].number')" --jq .mergeable_state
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
