# Progress — Tune the habitat definitions and review them on a map (#301)

## Session 2026-12-25

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `301-tune-the-habitat-definitions-and-review` off origin/main
- Scaffolded PWF baseline from issue #301 with the drafted phases
- Next: parked 2026-12-25; paste the block under "Resume", below, into a fresh session

## Phase 1, 2026-12-26

- Resumed; both open decisions were answered on the issue (a, a). Main merged; only `planning/backlog.md` had moved
- `knw_grade()` and `knw_grade_species()` take a `reference`; the five published references recovered from the archived
  grade tables (0.22834, 0.21688, 0.16048, 0.09714, 0.17657) and equal to the run's log to its four decimals
- Next: Phase 2, the key table and the script

## Phase 2, 2026-12-26

- `R/review_grade.R`, `scripts/0326-review-grade.R`, `inst/receipt/review_grade.yaml` and
  `data-raw/review_grade_check.R`; 36 guards each removed in turn, 35 caught by a test and the last given one
- Rehearsed on link's build with nothing uploaded (`findings.md`)
- Commits: `e2bb6aaf` (Phase 1), `f2eb79a3`
- `/code-check branch`, five rounds:
  - Round 1: five findings, fixed in `8d81eb32`. A curve is held to its archived md5; an upload needs recorded passes of
    this code and this very set; fresh's commit is checked; two texts.
  - Round 2: four, all at least partly inside that fix. The pass's code token was rebuilt from the list of everything the
    checks and the grading read.
  - Round 3 walked 44 inputs and 384 pieces of prose: six. The upload is gated inside `knw_publish()` on the files it
    sends, the token is asked again at a run's end, the scripts load without the tests' helpers and refuse code in
    `data/`, and three texts were corrected.
  - Round 4 walked the 44 again and found none that can put an unchecked grade in the bucket, and three small things: the
    end check refused an unrelated edit, and two texts.
  - Round 5, on that fix alone: `.Rprofile` was missing from the covered files, and one text.
  - It ended by enumeration, measured rather than read: with every tracked file's access time reset, the grading and its
    three checks opened 94 tracked files of their own, and every one is in `.knw_review_reads` or a grade record. The other
    12 opened are git's two (`.gitattributes`, `.gitignore`) and 10 notes under `planning/archive/`, which no code names.
- Every guard was removed in turn on the final code, 59 of them, and a test caught each; the full suite passes (4,087
  expectations, 3 skipped)
- Link's build was still not merged (NewGraphEnvironment/link PR #680), so Phase 3's run is owed: #302's body lists its
  steps, and the pull request closes neither #301 nor #302
- Next: archive and open the pull request

### Resume

```
Continue knowledge#301 from its parked PWF baseline. In your checkout of knowledge (its origin names knowledge), branch `301-tune-the-habitat-definitions-and-review`,
parked 2026-12-25 by `/planning-init knowledge#301 park review`, branched from origin/main at e0c57f4.
Run these in order, and stop at the first that fails; each failure means what it says:

git fetch -q origin
git worktree list | grep -F '[301-tune-the-habitat-definitions-and-review]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-301 301-tune-the-habitat-definitions-and-review and cd there
git checkout 301-tune-the-habitat-definitions-and-review   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only e0c57f4347366d8776b22ecc061a541f8b61779d origin/main -- R/grade.R R/grade_species.R R/build_record.R R/publish.R R/receipt.R R/db_latency.R R/grade_record.R   # plan files that moved on main since the park
git diff --name-only e0c57f4347366d8776b22ecc061a541f8b61779d origin/main -- inst/method/settings.csv inst/receipt/habitat_grade.yaml data/thresholds.csv data/tune scripts/0320-tune-run.R   # plan files that moved on main since the park
git diff --name-only e0c57f4347366d8776b22ecc061a541f8b61779d origin/main -- scripts/0325-publish.R scripts/0336-archive.R scripts/README.md _pkgdown.yml planning/backlog.md CLAUDE.md NEWS.md   # plan files that moved on main since the park
git diff --name-only e0c57f4347366d8776b22ecc061a541f8b61779d origin/main -- data-raw/public_sweep.py tests/testthat/test-grade_species.R tests/testthat/test-publish.R   # plan files that moved on main since the park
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
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/301 --jq '.author_association, .body'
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
hand. After /gh-pr-push, check the PR body says Closes #301 outside a code span. This line
writes the body to PR_BODY_EDIT.md in the git dir and prints it:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:301-tune-the-habitat-definitions-and-review&state=open' --jq '.[0].number')" --jq '.body // ""' > "$F.new" && mv "$F.new" "$F" && cat "$F"
If that failed, run it again. If the body lacks it, add the line to that file, then send it back:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && [ ! -e "$F.new" ] && [ -s "$F" ] && gh api -X PATCH "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:301-tune-the-habitat-definitions-and-review&state=open' --jq '.[0].number')" -F body=@"$F" --jq .html_url
About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:301-tune-the-habitat-definitions-and-review&state=open' --jq '.[0].number')" --jq .mergeable_state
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
