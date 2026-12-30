# Progress — Say what six watershed groups do and do not show for westslope cutthroat rearing (#557)

## Session 2026-12-29

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `557-say-what-six-watershed-groups-do-and-do` off origin/main
- Scaffolded PWF baseline from issue #557 with the drafted phases
- Next: parked 2026-12-29; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#557 from its parked PWF baseline. In your checkout of knowledge (its origin names knowledge), branch `557-say-what-six-watershed-groups-do-and-do`,
parked 2026-12-29 by `/planning-init knowledge#557 park review`, branched from origin/main at e6b4859.
Run these in order, and stop at the first that fails; each failure means what it says:

git fetch -q origin
git worktree list | grep -F '[557-say-what-six-watershed-groups-do-and-do]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-557 557-say-what-six-watershed-groups-do-and-do and cd there
git checkout 557-say-what-six-watershed-groups-do-and-do   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only e6b48595c4392267a30d6a3a72de3784d497184d origin/main -- vignettes/tuning-outcomes.Rmd vignettes/tuning-method.Rmd vignettes/tuning-bayesian-practice.Rmd data-raw/vignette_method.R   # plan files that moved on main since the park
git diff --name-only e6b48595c4392267a30d6a3a72de3784d497184d origin/main -- inst/vignette-data/method.rds tests/testthat/test-vignette-data.R R/tune_run.R inst/method/settings.csv   # plan files that moved on main since the park
git diff --name-only e6b48595c4392267a30d6a3a72de3784d497184d origin/main -- inst/method/checks.csv data/tune/WCT_rear_summary.csv data/tune/WCT_rear_tune.csv data/tune/WCT_rear_groups.csv   # plan files that moved on main since the park
git diff --name-only e6b48595c4392267a30d6a3a72de3784d497184d origin/main -- data/tune/access_gate/slope.csv scripts/0336-archive.R   # plan files that moved on main since the park
git diff --name-only e6b48595c4392267a30d6a3a72de3784d497184d origin/main -- scripts/logs/habitat/20261103_evidence_build_ledger-derived_minimal.csv   # plan files that moved on main since the park
git diff --name-only e6b48595c4392267a30d6a3a72de3784d497184d origin/main -- scripts/logs/habitat/20261220_tune_score_nested_check-after.csv research/westslope_cutthroat_rearing_tuned.md CLAUDE.md   # plan files that moved on main since the park
git diff --name-only e6b48595c4392267a30d6a3a72de3784d497184d origin/main -- NEWS.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-557.md if present.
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
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/557 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-29 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words, a
colon and my answer, which is an option letter, with that option's words after it in
brackets, or my own words. Record each under the
decisions, move it out of "## Open decisions" (when the last item moves out, delete the
heading) and do not ask it. One whose words do not match its numbered decision is not an
answer: ask that one. No such subsection: nothing answered. A line under "## Decisions"
outside that subsection, dated 2026-12-29 or later and naming a decision, may be my answer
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
hand. After /gh-pr-push, check the PR body says Closes #557 outside a code span. This line
writes the body to PR_BODY_EDIT.md in the git dir and prints it:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:557-say-what-six-watershed-groups-do-and-do&state=open' --jq '.[0].number')" --jq '.body // ""' > "$F.new" && mv "$F.new" "$F" && cat "$F"
If that failed, run it again. If the body lacks it, add the line to that file, then send it back:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && [ ! -e "$F.new" ] && [ -s "$F" ] && gh api -X PATCH "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:557-say-what-six-watershed-groups-do-and-do&state=open' --jq '.[0].number')" -F body=@"$F" --jq .html_url
About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:557-say-what-six-watershed-groups-do-and-do&state=open' --jq '.[0].number')" --jq .mergeable_state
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

## Session 2026-12-30 (UTC)

- Resumed from the park. `main` had merged #131, so its result went into the article, as the issue asks; decision 1 was answered
  (a), the published result with its caveat
- Phase 1: `wct_slope` in the methodology bundle (8047a2ac), every other element identical to the old bundle's
- Phase 2: the three passages, their guards and the bundle test (b21b9023)
- Phase 3: both articles built with pkgdown from the branch and from `main`, and only the passages meant to change differ; the
  table read at desktop and phone width; 732 tests, none failed; the sweep clean
- `/code-check branch`: five rounds, all findings in the wording or its guards. Round 1's fix for the visits at a barrier's foot
  was itself wrong and was cut in round 3; rounds 3 to 5 enumerated every sentence, and round 5 was clean
- Merged `main` at 0.24.2 (e4de38ce): one conflict, `NEWS.md`, reviewed in round 5
