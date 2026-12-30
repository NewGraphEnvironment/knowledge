# Progress — Bull trout rearing: read seven more sources on gradient, width and flow limits (#547)

## Session 2026-12-29

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `547-bull-trout-rearing-read-seven-more-sourc` off origin/main
- Scaffolded PWF baseline from issue #547 with the drafted phases

### Resume

```
Continue knowledge#547 from its parked PWF baseline. In your checkout of knowledge (its origin names knowledge), branch `547-bull-trout-rearing-read-seven-more-sourc`,
parked 2026-12-30 by `/planning-init knowledge#547 park review`, branched from origin/main at f94b6cc.
Run these in order, and stop at the first that fails; each failure means what it says:

git fetch -q origin
git worktree list | grep -F '[547-bull-trout-rearing-read-seven-more-sourc]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-547 547-bull-trout-rearing-read-seven-more-sourc and cd there
git checkout 547-bull-trout-rearing-read-seven-more-sourc   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only f94b6cc4570c9daed13fe3ed553f2a53acaf3489 origin/main -- data/literature_evidence.csv data/habitat_modelling_additions.csv data/habitat_modelling_members.csv   # plan files that moved on main since the park
git diff --name-only f94b6cc4570c9daed13fe3ed553f2a53acaf3489 origin/main -- data/temperature_additions.csv inst/method/baselines.csv R/literature.R R/literature_verify.R R/baselines_register.R   # plan files that moved on main since the park
git diff --name-only f94b6cc4570c9daed13fe3ed553f2a53acaf3489 origin/main -- R/tuning_report.R scripts/0150-store.R scripts/0153-reports-to-zotero.py scripts/0270-habitat-collection-build.py   # plan files that moved on main since the park
git diff --name-only f94b6cc4570c9daed13fe3ed553f2a53acaf3489 origin/main -- scripts/0280-literature-verify.R scripts/README.md data-raw/tuning_reports.R tests/testthat/test-baselines-register.R   # plan files that moved on main since the park
git diff --name-only f94b6cc4570c9daed13fe3ed553f2a53acaf3489 origin/main -- tests/testthat/test-tuning-report.R research/habitat_literature.md research/habitat_weights.md   # plan files that moved on main since the park
git diff --name-only f94b6cc4570c9daed13fe3ed553f2a53acaf3489 origin/main -- research/flow_requirements.md research/thermal_requirements.md research/baseline_anchoring.md   # plan files that moved on main since the park
git diff --name-only f94b6cc4570c9daed13fe3ed553f2a53acaf3489 origin/main -- research/bull_trout_migration.md research/README.md research/tuning/bull_trout_rearing.md   # plan files that moved on main since the park
git diff --name-only f94b6cc4570c9daed13fe3ed553f2a53acaf3489 origin/main -- research/tuning/blocks/bull_trout_rearing.yml NEWS.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-547.md if present.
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
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/547 --jq '.author_association, .body'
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
hand. After /gh-pr-push, check the PR body says Closes #547 outside a code span. This line
writes the body to PR_BODY_EDIT.md in the git dir and prints it:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:547-bull-trout-rearing-read-seven-more-sourc&state=open' --jq '.[0].number')" --jq '.body // ""' > "$F.new" && mv "$F.new" "$F" && cat "$F"
If that failed, run it again. If the body lacks it, add the line to that file, then send it back:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && [ ! -e "$F.new" ] && [ -s "$F" ] && gh api -X PATCH "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:547-bull-trout-rearing-read-seven-more-sourc&state=open' --jq '.[0].number')" -F body=@"$F" --jq .html_url
About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:547-bull-trout-rearing-read-seven-more-sourc&state=open' --jq '.[0].number')" --jq .mergeable_state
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

built on 2026-12-30 by the plan session: PLAN-GATE pass 547-bull-trout-rearing-read-seven-more-sourc base=main sha=f94b6cc4570c9daed13fe3ed553f2a53acaf3489 n=547

## Phases 1 and 2, 2026-12-29

- Phase 1: four sources had whole (Parkinson and Haas 1996, Ziller 1992, Isaak et al. 2022 with Appendix S3, Al-Chokhachy et al. 2010),
  two from abstracts (Ripley et al. 2005, Rodtka et al. 2015), one not had (Watson and Hillman 1997). Nothing for the owner
- Phase 2: five filed to Zotero, synced; 14 rows appended (1333 to 1346); notes of rows 99, 116, 482, 486 and 547 revised;
  `scripts/0280` passes on the whole table (`scripts/logs/habitat/20261229_literature_verify*`)
- Left in Phase 2: the second reading of each new or changed row against its PDF, with a verdict table in findings.md
- Next, Phase 3: the edits are drafted and not applied, in the ignored `data/rag/issue547/`: run `python3 ph3.py` once from the repo
  root (it stops if a passage has moved), then `Rscript blk.R` (sets the page block's row md5s), then `KEYS=BT_rear Rscript
  data-raw/tuning_reports.R`, all in one commit; then `scripts/0280` again. The gate takes about 5 minutes

## Phase 3, 2026-12-29

- The register's notes, `research/habitat_literature.md` and the bull trout rearing page say what the new sources say; no value,
  source or standing in the register moved
- Every new or changed row read again (verdicts in findings.md); `scripts/0280` passes on the whole table after the edits
- The secrets hook read the citation key `ziller1992DistributionRelative` in the page's block as a key; that one line carries
  the hook's own allow comment
- Next: the store update, then `main`, the suite, lintr and the branch review

## Phase 4, 2026-12-29

- `habitat_modelling` updated from its whole build list and pushed: 4 documents added, none dropped, 523 to 527 (91,449 chunks);
  the bucket's checksum matches the local file. Each of the four PDFs is found by a query on its subject (Ripley et al. has none)
- The suite passes in 86 jobs: 4,743 expectations, 0 failed, 5 skipped. No code file changed, so there is nothing for lintr to add.
  The public-text sweep is clean on the tree and the commits
- Next: `/code-check branch`, then `main`, the archive and the pull request
- `/code-check branch`: five rounds. Findings 6, 4, 4, 2, 0; from round 2 on most sat inside an earlier fix, so rounds 3 to 5 walked
  every claim in turn (163 claims, 109 sentence-to-row pairs, 52 items). No value, source or standing in the register moved
- `main` had not moved, so there was nothing to bring in. #139's member row says what the seven sources gave
- Next: the archive, the pull request, its checks
