# Progress — Tune on link's access with its overrides, leaving each visit out of its own, so resident populations above barriers count (#131)

## Session 2026-12-28

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `131-tune-on-link-s-access-with-its-overrides` off origin/main
- Scaffolded PWF baseline from issue #131 with the drafted phases
- Plan review ran before the baseline: 16 findings, 1 blocker, all folded (`review-plan.md`)
- Next: parked 2026-12-28; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#131 from its parked PWF baseline. In your checkout of knowledge (its origin names knowledge), branch `131-tune-on-link-s-access-with-its-overrides`,
parked 2026-12-29 by `/planning-init knowledge#131 park review`, branched from origin/main at e6b4859.
Run these in order, and stop at the first that fails; each failure means what it says:

git fetch -q origin
git worktree list | grep -F '[131-tune-on-link-s-access-with-its-overrides]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-131 131-tune-on-link-s-access-with-its-overrides and cd there
git checkout 131-tune-on-link-s-access-with-its-overrides   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only e6b48595c4392267a30d6a3a72de3784d497184d origin/main -- R/tune_run.R R/tune_score.R R/link_barrier_dnstr.R R/bcfishobs_match.R R/build_record.R scripts/0310-evidence-build.R   # plan files that moved on main since the park
git diff --name-only e6b48595c4392267a30d6a3a72de3784d497184d origin/main -- scripts/0320-tune-run.R data-raw/chinook_window_tune.R data-raw/bayesian_alignment_check.R research/bayesian_alignment.md   # plan files that moved on main since the park
git diff --name-only e6b48595c4392267a30d6a3a72de3784d497184d origin/main -- research/westslope_cutthroat_rearing_tuned.md research/README.md inst/method/settings.csv data/tune/WCT_rear_tune.csv   # plan files that moved on main since the park
git diff --name-only e6b48595c4392267a30d6a3a72de3784d497184d origin/main -- data/tune/WCT_rear_summary.csv scripts/logs/habitat/20261220_tune_score_nested_check-after.txt _pkgdown.yml NEWS.md   # plan files that moved on main since the park
git diff --name-only e6b48595c4392267a30d6a3a72de3784d497184d origin/main -- CLAUDE.md tests/testthat/test-tune_run.R   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-131.md if present.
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
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/131 --jq '.author_association, .body'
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
hand. After /gh-pr-push, check the PR body says Closes #131 outside a code span. This line
writes the body to PR_BODY_EDIT.md in the git dir and prints it:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:131-tune-on-link-s-access-with-its-overrides&state=open' --jq '.[0].number')" --jq '.body // ""' > "$F.new" && mv "$F.new" "$F" && cat "$F"
If that failed, run it again. If the body lacks it, add the line to that file, then send it back:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && [ ! -e "$F.new" ] && [ -s "$F" ] && gh api -X PATCH "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:131-tune-on-link-s-access-with-its-overrides&state=open' --jq '.[0].number')" -F body=@"$F" --jq .html_url
About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:131-tune-on-link-s-access-with-its-overrides&state=open' --jq '.[0].number')" --jq .mergeable_state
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

## Session 2026-12-29

- Resumed; nothing had moved on main. The owner's answers (1a, 2a) recorded.
- Phase 1 (5819f604, reworked in the commit after b96cea41): the gate, off by default. 22 restored defects, 21 caught, one equivalent.
  Added: a survey FDIS holds under several collection ids is one survey.
- Phase 2: every lift equals the published build's, and today's filter gives all seven published populations back.
- Phase 3: four readings; the published cutthroat definition is a close call in all four.
- Phase 4: written up; the follow-up is #558 (GitHub refused calls from 17:06 to about 17:13 UTC).
- Whole suite: 75 files, 4,706 checks, 0 failed, 5 skipped.

### Review (`/code-check branch`), where it stands at 2026-12-29 17:30 UTC

- Round 1b (the written claims): 15 findings, `review-round1b.md`. The prose ones are fixed: the main one was "the 30 % limit
  is not supported", where only the pick of 1.5 m with 30 % fails. #558's body is corrected too.
- Round 1 (the code): `review-round1.md`, five fragile findings, all fixed, with 1b's held-back comments. A visit at a barrier's foot is now
  judged where its access is read (`access_measure`). The build, smoke gates and tables were rerun: no visit's `keep` moves, one
  cutthroat visit goes from `open` to `lifted_independent`, every tuning table is unchanged, and access now agrees with the barriers
  on all but 0.04 % of visits with nothing set aside.
- Guards patched in round 1: the match table's md5, the smoke pass's `ran_on`, the gate's md5 and evidence in `build_run.csv`, the pairing
  of rounded barriers. Next is round 2.
- Round 2b (the claims, 282 sentences listed one by one): `review-round2b.md`, five wrong, the cutthroat page's fixed. Two hit round 1's own
  fixes, so the loop ends only on an enumeration. Held until the code reviewer is done: the smoke pass hashes one file of the scorer
  (take the tree id of all of `R/` instead, then rerun `STAGE=smoke` and `STAGE=tables`); `R/access_gate.R`'s "no barrier would lie below"
  is "that barrier would not"; the input lists of both scripts (`walks.csv` and where the match table's md5 is; `build_run.csv`).
- Round 2 (the code): running, `review-round2.md`.
- Then: fix, commit as "Code-check round 1 fixes (#131)", the skill's round-file check, rounds 2 and 3 at least, the verdict
  (step 4b's block), `/planning-archive`, `/gh-pr-push` (body: `Closes #131`, `Bump: minor`), CI. The merge is the owner's.
- After any change to `R/tune_run.R`, rerun `data-raw/bayesian_alignment_check.R`: `research/bayesian_alignment.md` pins its lines.
- Sentences reworded in round 1: the 30 % bullet and the answer's line on it, the bull trout record count, the access agreement share, why a
  visit is judged without its own records, which species it matters for, two limits, "toward", the probe's note, NEWS's gate sentence.
- For the PR body: `research/bayesian_alignment.md`'s pin on `R/grade.R` was already stale on main, so `data-raw/bayesian_alignment_check.R` failed there; fixed in 5819f604.
- Round 2 (the code): `review-round2.md`, one bug and two fragile, all fixed: the barrier lookups missed barriers with no watershed codes (3,671 in the
  build), and a smoke pass or a score cache is now held to an md5 of all the code, evidence, visits and gate behind it (`ran_on`), with
  the commit each cache was scored at (`WCT_rear_scored.csv`). So any change to code under `R/` means `STAGE=smoke` and four `STAGE=score` runs again.
- `knw_link_barrier_dnstr()` has the same gap on main, so the published populations hold up to 5 empty visits above such a barrier (bull trout and
  chinook 5, coho 4, steelhead 3, grayling and cutthroat 0). It is not changed here: the published evidence would move. Written into #491's body.
- After round 2's fixes: build, smoke gates, four readings rescored (6 to 11 min side by side) and tables rewritten. Every score, seed and nested check equals
  the earlier caches'; access agrees with the barriers on every visit of the nine species, and the build now stops on one disagreement.
- Round 3 is the enumeration: every route from a visit's own record to its `keep`, every input the stamps should cover, and every sentence changed since 2b
  (c6ad7c8b).
- Round 3b (348 claims listed one by one, all 267 numbers of the page among them): `review-round3b.md`, 7 findings; the pages' are fixed. Held until the code
  reviewer is done, to rescore once: hash `thr`, `thr_tuned`, R and mgcv into `ran_on`; both `INPUT` lists (the ledger, `checks.csv`); `R/link_lifts.R:18-19`
  ("is not looked up") and its line 81, two characters too long.
- Round 3 (the code, by enumeration: 39 routes from a record to `keep`, 46 inputs, 47 checks): `review-round3.md`, no bug, three fragile, all fixed with 3b's
  held items: the gate refuses a species the lifts were not read for; the build reports the records the database no longer holds as the
  evidence does (read as lost at first; round 4 showed they are re-keyed); the clean-tree lists cover the code tables and registers. Then build, smoke, scores and tables again.
- Round 4 (round 3's fixes, and each earlier finding re-checked): `review-round4.md`, two findings inside round 3's fix, both fixed. The database lost no
  record: of the species the lifts count, 68 have a new key (a reload reorders the lists the key hashes) and are now paired by species, line, measure, date and collection. The
  build was rerun: every table but its run record is byte-identical, so the scores made on round 3's code stand.
- Round 5 (the record matching, enumerated): `review-round5.md`. All 82,511 records fall in one class each (82,317 same key and place, 126 at another
  place, 68 re-keyed and paired one to one, 0 gone); two written claims out, fixed. The review ends on this enumeration. The four readings were rescored on
  the final code under `R/`, every score equal to the first run's, and the tables rewritten.
