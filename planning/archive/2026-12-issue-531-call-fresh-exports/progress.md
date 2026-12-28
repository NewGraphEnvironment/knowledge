# Progress — Call fresh::frs_near_river_specs() instead of the internal .frs_near_river_specs() (#531)

## Session 2026-12-27

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `531-call-fresh-frs-near-river-specs-instead` off origin/main
- Scaffolded PWF baseline from issue #531 with the drafted phases
- Next: parked 2026-12-27; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#531 from its parked PWF baseline. In your checkout of knowledge (its origin names knowledge), branch `531-call-fresh-frs-near-river-specs-instead`,
parked 2026-12-27 by `/planning-init knowledge#531 park review`, branched from origin/main at cd5d903.
Run these in order, and stop at the first that fails; each failure means what it says:

git fetch -q origin
git worktree list | grep -F '[531-call-fresh-frs-near-river-specs-instead]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-531 531-call-fresh-frs-near-river-specs-instead and cd there
git checkout 531-call-fresh-frs-near-river-specs-instead   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only cd5d903267a6ca907cad77b0e657bda10515dd00 origin/main -- R/compare_rules.R tests/testthat/test-compare_rules.R DESCRIPTION data-raw/compare_fresh_check.R   # plan files that moved on main since the park
git diff --name-only cd5d903267a6ca907cad77b0e657bda10515dd00 origin/main -- data-raw/near_river_fixture.R inst/testdata/near_river/parameters_habitat_thresholds.csv   # plan files that moved on main since the park
git diff --name-only cd5d903267a6ca907cad77b0e657bda10515dd00 origin/main -- inst/testdata/near_river/rules.yaml man/knw_compare_rules.Rd CLAUDE.md research/database_builds.md NEWS.md   # plan files that moved on main since the park
git diff --name-only cd5d903267a6ca907cad77b0e657bda10515dd00 origin/main -- inst/method/settings.csv scripts/0298-ch-rule-compare.R data-raw/walk_bank_check.R data/tune/CH_rear_grades_record.csv   # plan files that moved on main since the park
git diff --name-only cd5d903267a6ca907cad77b0e657bda10515dd00 origin/main -- data/compare/CH_rear_compare.csv   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-531.md if present.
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
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/531 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-27 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words, a
colon and my answer, which is an option letter, with that option's words after it in
brackets, or my own words. Record each under the
decisions, move it out of "## Open decisions" (when the last item moves out, delete the
heading) and do not ask it. One whose words do not match its numbered decision is not an
answer: ask that one. No such subsection: nothing answered. A line under "## Decisions"
outside that subsection, dated 2026-12-27 or later and naming a decision, may be my answer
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
hand. After /gh-pr-push, check the PR body says Closes #531 outside a code span. This line
writes the body to PR_BODY_EDIT.md in the git dir and prints it:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:531-call-fresh-frs-near-river-specs-instead&state=open' --jq '.[0].number')" --jq '.body // ""' > "$F.new" && mv "$F.new" "$F" && cat "$F"
If that failed, run it again. If the body lacks it, add the line to that file, then send it back:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && [ ! -e "$F.new" ] && [ -s "$F" ] && gh api -X PATCH "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:531-call-fresh-frs-near-river-specs-instead&state=open' --jq '.[0].number')" -F body=@"$F" --jq .html_url
About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:531-call-fresh-frs-near-river-specs-instead&state=open' --jq '.[0].number')" --jq .mergeable_state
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

## Session 2026-12-27, the build

- Resumed: `origin/main` merged in (#537 only); no plan file had moved; the issue held no new answer
- Phase 1: fresh 0.67.0 and 0.62.0 installed from their release tags into two libraries of their own (`git archive`
  of the tag, then `R CMD INSTALL -l`); the shared library read fresh 0.61.2 and link 0.78.1 after. The helper, the
  version refusal, the two exported calls, the fixture and its script, and the floor landed. The test file passes on
  both versions with no skip, and on the shared 0.61.2 with the helper test skipped. Swapping the two models turns
  four expectations red; removing the refusal turns its test red
- The fixture copies link's own `default` files (MIT, ours), so `inst/NOTICE.md`, which lists other sources, gets no row
- Phase 2: the help text, `CLAUDE.md`, `research/database_builds.md` and `NEWS.md`. `git grep` outside `planning/`
  leaves the frozen `scripts/0298` and `data-raw/walk_bank_check.R`'s walk SQL, which has no export. fresh 0.67.0's
  NEWS bounds its break to link 0.56.0 to 0.115.0, and the NEWS bullet says that, not "0.115.1 or later only"
- Phase 3, on the database holding the published build (run `20261102_203300-60ab009d`), idle at the start. `VICT` and
  `LKEL` gave the tracked `default` and tuned km on fresh 0.62.0 and on 0.67.0 (`scripts/logs/habitat/20261228_compare_fresh_check*.txt`,
  the UTC date); the connectivity pass dropped 38.2 km under `default` and 15.1 km under the tuned rule on both. No km
  differed, so `origin/main`'s code was not run. Coverage of the `"cw"` pair: a throwaway run whose `cw` entry walked
  the discharge pair moved `LKEL`'s `default` km by -0.77 (200.2542 to 199.4828), `VICT` and the tuned km unmoved; code
  and log restored. Input symlinks removed
- Whole suite on fresh 0.67.0: 4,095 expectations, 0 failed, 4 skipped (grade-table md5s, the older schema, the FDIS
  build and the cut-points stage, none here). Lint per file against `origin/main`: two new, one long comment in the
  check script (shortened after the runs, a comment only) and the fixture script's filename header, which the
  `data-raw/` scripts carry
- `/code-check branch`: round 1 clean. Round 2 found that `scripts/0330-compare.R` removes a candidate run's earlier
  tables before `knw_compare_rules()` can refuse an old fresh. The check is now `.knw_fresh_check()`, which `0330`
  calls before removing anything on a full comparison. Run on the shared 0.61.2: a full comparison stops on the fresh
  floor, `STAGE=floodplain` gets past it; on 0.62.0 a full comparison gets past it. `0322` also calls the comparison
  and was left: it removes nothing first, and what it writes before is tracked or, for its ignored `_grades.rds`
  files, rebuilt by a rerun
- Round 3 clean; no round found a defect inside a fix
- Phase 4: #101's body carries the line. The sentence on what a shared library needs goes in the PR body as written in
  the plan; the pull request follows this archive
