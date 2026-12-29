# Progress — Tune the habitat definitions and review them on a map (#301)

## Session 2026-12-27

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `301-large-river-flow-limits` off origin/main
- Scaffolded PWF baseline from issue #301 with the drafted phases
- Next: parked 2026-12-27; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#301 from its parked PWF baseline. In your checkout of knowledge (its origin names knowledge), branch `301-large-river-flow-limits`,
parked 2026-12-28 by `/planning-init knowledge#301 park review`, branched from origin/main at b6ae15f.
Run these in order, and stop at the first that fails; each failure means what it says:

git fetch -q origin
git worktree list | grep -F '[301-large-river-flow-limits]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-301 301-large-river-flow-limits and cd there
git checkout 301-large-river-flow-limits   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only b6ae15f11fb016aaec7a3d8dcc8e76cdd08738f0 origin/main -- data-raw/grayling_use.R data-raw/grayling_classes.R data-raw/README.md data-raw/public_sweep.py R/tune_run.R R/tune_grid.R   # plan files that moved on main since the park
git diff --name-only b6ae15f11fb016aaec7a3d8dcc8e76cdd08738f0 origin/main -- scripts/0291-bt-use-curve.R data/literature_evidence.csv data/thresholds.csv data/fiss_site_species.csv   # plan files that moved on main since the park
git diff --name-only b6ae15f11fb016aaec7a3d8dcc8e76cdd08738f0 origin/main -- research/chinook_stream_size.md research/README.md inst/NOTICE.md planning/backlog.md CLAUDE.md NEWS.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-301.md if present.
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
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/301 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-28 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words, a
colon and my answer, which is an option letter, with that option's words after it in
brackets, or my own words. Record each under the
decisions, move it out of "## Open decisions" (when the last item moves out, delete the
heading) and do not ask it. One whose words do not match its numbered decision is not an
answer: ask that one. No such subsection: nothing answered. A line under "## Decisions"
outside that subsection, dated 2026-12-28 or later and naming a decision, may be my answer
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
hand. After /gh-pr-push, check the PR body says Closes #301 outside a code span. This line
writes the body to PR_BODY_EDIT.md in the git dir and prints it:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:301-large-river-flow-limits&state=open' --jq '.[0].number')" --jq '.body // ""' > "$F.new" && mv "$F.new" "$F" && cat "$F"
If that failed, run it again. If the body lacks it, add the line to that file, then send it back:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && [ ! -e "$F.new" ] && [ -s "$F" ] && gh api -X PATCH "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:301-large-river-flow-limits&state=open' --jq '.[0].number')" -F body=@"$F" --jq .html_url
About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:301-large-river-flow-limits&state=open' --jq '.[0].number')" --jq .mergeable_state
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

## Session 2026-12-28 (resume)

- Branch checks passed and `origin/main` merged (d6e84f15). The gate answer to the open decision, (a), is recorded; the plan is
  corrected for the owner's decision in `link`'s issue to clear the limits
- Phase 1: #549 filed and added to #301's members table
- Phase 2: the specification written and committed before any fit
- Phases 2 and 3: `data-raw/large_river_use.R` (15bd6731), its table and log (f913bda8), counted again independently
- Phase 4: `data-raw/large_river_records.R` (15bd6731) and its log (f913bda8); report stores searched
- Phase 5: `research/large_rivers.md`, index rows, notice, NEWS, `planning/backlog.md` (6d59fe23)
- `/code-check branch` round 1, two reviewers (code, claims): 15 findings, all fixed; the fit rebuilt (50470d51 and the commit
  after it) and the table and log rerun (128bf545)
- Round 2: one finding (coho's rivers named by chinook's range), fixed; the fit held over 2,397 fresh resamples (db538766)
- Round 3: seven findings, all fixed; releases and creek records left out, both scripts rerun (1e321e9b, ecc432dd)
- b2d003fe: `link` cleared the limits in 0.120.0; the text says so
- Round 4 (enumeration): six findings, fixed; both scripts rerun (34d34f1a)
- Round 5 (the 33 statements and lines round 4's fixes changed): three findings, wording on the research page, fixed after the
  survey's records were read again on the database. Left: the verdict, the archive, the
  issue bodies (`link`'s flow-limit issue, #301, #491) and the pull request, which closes #549 and only relates to #301
