# Progress — Backlog sweep 2026-12-25 (#528)

## Session 2026-12-25

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created the pass's branch off origin/main
- Scaffolded PWF baseline from issue #528 with the drafted phases
- Next: parked 2026-12-25; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#528 from its parked PWF baseline. In your checkout of knowledge (its origin names knowledge), branch `528-backlog-sweep-2026-12-25`,
parked 2026-12-25 by `/planning-init knowledge#528 park review`, branched from origin/main at e0c57f4.
Run these in order, and stop at the first that fails; each failure means what it says:

git fetch -q origin
git worktree list | grep -F '[528-backlog-sweep-2026-12-25]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-528 528-backlog-sweep-2026-12-25 and cd there
git checkout 528-backlog-sweep-2026-12-25   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only e0c57f4347366d8776b22ecc061a541f8b61779d origin/main -- planning/backlog.md data-raw/zotero_duplicate_groups.py data/zotero_duplicate_groups.csv   # plan files that moved on main since the park
git diff --name-only e0c57f4347366d8776b22ecc061a541f8b61779d origin/main -- data/zotero_attachment_verdicts.csv data/zotero_library_triage.csv data/zotero_library_merges.csv data/zotero_key_map.csv   # plan files that moved on main since the park
git diff --name-only e0c57f4347366d8776b22ecc061a541f8b61779d origin/main -- data/corpus_tags.csv scripts/0275-zotero-attachments-tidy.py research/zotero_libraries.md research/README.md   # plan files that moved on main since the park
git diff --name-only e0c57f4347366d8776b22ecc061a541f8b61779d origin/main -- scripts/README.md CLAUDE.md data-raw/segment_low_flow_flag.R research/segment_low_flow.md data/segment_low_flow_run.csv   # plan files that moved on main since the park
git diff --name-only e0c57f4347366d8776b22ecc061a541f8b61779d origin/main -- data/segment_low_flow_reach.csv data/segment_low_flow_gauges.csv inst/NOTICE.md research/fdis_export.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-528.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1 (item 3 of "The Workflow" in the shared
conventions/planning.md, which a CLAUDE.md carries only as an index). Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/528 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-25 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words, a
colon and my answer, which is an option letter, with that option's words after it in
brackets, or my own words. Record each under the
decisions, move it out of "## Open decisions" (when the last item moves out, delete the
heading) and do not ask it. One whose words do not match its numbered decision is not an
answer: ask that one. No such subsection: nothing answered. A line under "## Decisions"
outside that subsection, dated 2026-12-25 or later and naming a decision, may be my answer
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
hand. After /gh-pr-push, check the PR body says Closes #528 outside a code span. This line
writes the body to PR_BODY_EDIT.md in the git dir and prints it:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:528-backlog-sweep-2026-12-25&state=open' --jq '.[0].number')" --jq '.body // ""' > "$F.new" && mv "$F.new" "$F" && cat "$F"
If that failed, run it again. If the body lacks it, add the line to that file, then send it back:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && [ ! -e "$F.new" ] && [ -s "$F" ] && gh api -X PATCH "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:528-backlog-sweep-2026-12-25&state=open' --jq '.[0].number')" -F body=@"$F" --jq .html_url
About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:528-backlog-sweep-2026-12-25&state=open' --jq '.[0].number')" --jq .mergeable_state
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

## Phase 1, 2026-12-25

- Resumed the same day: nothing had moved on `origin/main`, the re-list gave 57 issues against 57 frozen, and the dated
  facts (wet 0.15.0 and link 0.116.0, wet's two manifests, #429 and #162 open, no `discharge.wet_load`, no claimed move, no
  open pull request) read the same
- Completed: the pass written to `planning/backlog.md`; move 73's umbrella filed as #529 and the research issue as #530; the
  bodies of #482, #491, #520, #521 and #527 edited
- Checks: `COVERAGE: all 57 frozen issues placed`, `TICK` clean, no `UNKNOWN`, one new `CLASH` (73 and 74, as the plan
  names), `SCAN: clean`, `free` lists moves 73 and 74
- Next: `/code-check branch`, `/planning-archive`, `/gh-pr-push`
- `/code-check branch` round 1: three findings, all confirmed and fixed: `TV74532E` cannot be merged as `0275` stands (no
  stored PDF in its group), only the water balance's flow rests on the old area, and #303's body now names #520; #529 and
  #521 edited to match
- Round 2: one finding, inside round 1's fix, confirmed and fixed: `0275`'s `patch` rows already merge a group with no PDF, so
  batch 92 no longer offers leaving those groups or changing the script, and `0275` leaves its Touches line. The loop now
  ends by an enumeration of every sentence the pass wrote
- Round 3 (two reviewers, 141 sentences enumerated): four findings, all confirmed and fixed. The wider coho range alone moves no fold
  and no pick (measured again here, five seeds); four of #482's 13 groups can be settled in this repository; #529 counted three
  records in the wrong set; batch 86 ran unattended. #520, #303, #491 and #529 corrected
- Round 4 (61 sentences enumerated): three findings, two inside round 3's fix, all confirmed; batch 92's passage on #482's groups
  cut back to what is checked, and #529 and #482 with it
- Round 5 (47 sentences enumerated): clean. Six reviewers over five rounds; the loop ended on the enumeration
- Next: `/planning-archive`, `/gh-pr-push`
