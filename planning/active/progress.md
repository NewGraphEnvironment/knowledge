# Progress — Read the published fresh-bc files at their new address, fresh-bc.data.a11s.one (#568)

## Session 2026-12-31

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `568-read-the-published-fresh-bc-files-at-the` off origin/main
- Scaffolded PWF baseline from issue #568 with the drafted phases
- Plan review run before the baseline; its findings folded into `task_plan.md`
- Next: the plan gate passed; the build goes on in this session

### Resume

```
Continue knowledge#568 from its parked PWF baseline. In your checkout of knowledge (its origin names knowledge), branch `568-read-the-published-fresh-bc-files-at-the`,
parked 2027-01-01 by `/planning-init knowledge#568 park review`, branched from origin/main at b4997a0.
Run these in order, and stop at the first that fails; each failure means what it says:

git fetch -q origin
git worktree list | grep -F '[568-read-the-published-fresh-bc-files-at-the]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-568 568-read-the-published-fresh-bc-files-at-the and cd there
git checkout 568-read-the-published-fresh-bc-files-at-the   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only b4997a01c5ddc920983cc0295492cb1688bb6925 origin/main -- data-raw/nuseds_dates_read.R data-raw/nuseds_dates_check.R data-raw/timing_nuseds.R data-raw/vignette_method.R   # plan files that moved on main since the park
git diff --name-only b4997a01c5ddc920983cc0295492cb1688bb6925 origin/main -- data-raw/review_grade_check.R data-raw/vignette_bib.R scripts/0336-archive.R R/archive.R README.md inst/NOTICE.md   # plan files that moved on main since the park
git diff --name-only b4997a01c5ddc920983cc0295492cb1688bb6925 origin/main -- data/fdis_README.md NEWS.md inst/vignette-data/method.rds inst/vignette-data/chinook_rearing.rds   # plan files that moved on main since the park
git diff --name-only b4997a01c5ddc920983cc0295492cb1688bb6925 origin/main -- vignettes/tuning-chinook-rearing.bib vignettes/tuning-method.bib vignettes/tuning-stream-splits.bib   # plan files that moved on main since the park
git diff --name-only b4997a01c5ddc920983cc0295492cb1688bb6925 origin/main -- vignettes/tuning-chinook-rearing.Rmd vignettes/tuning-method.Rmd vignettes/tuning-stream-splits.Rmd   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-568.md if present.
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
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/568 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2027-01-01 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words, a
colon and my answer, which is an option letter, with that option's words after it in
brackets, or my own words. Record each under the
decisions, move it out of "## Open decisions" (when the last item moves out, delete the
heading) and do not ask it. One whose words do not match its numbered decision is not an
answer: ask that one. No such subsection: nothing answered. A line under "## Decisions"
outside that subsection, dated 2027-01-01 or later and naming a decision, may be my answer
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
hand. After /gh-pr-push, check the PR body says Closes #568 outside a code span. This line
writes the body to PR_BODY_EDIT.md in the git dir and prints it:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:568-read-the-published-fresh-bc-files-at-the&state=open' --jq '.[0].number')" --jq '.body // ""' > "$F.new" && mv "$F.new" "$F" && cat "$F"
If that failed, run it again. If the body lacks it, add the line to that file, then send it back:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && [ ! -e "$F.new" ] && [ -s "$F" ] && gh api -X PATCH "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:568-read-the-published-fresh-bc-files-at-the&state=open' --jq '.[0].number')" -F body=@"$F" --jq .html_url
About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:568-read-the-published-fresh-bc-files-at-the&state=open' --jq '.[0].number')" --jq .mergeable_state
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

built on 2027-01-01 by the plan session: PLAN-GATE pass 568-read-the-published-fresh-bc-files-at-the base=main sha=b4997a01c5ddc920983cc0295492cb1688bb6925 n=568

## Phase 1 (2026-12-31)

- Readers and links point at the new address; the refused-file check asks at both addresses.
- NuSEDS reader at both addresses: same sha256 of the records file (`ecc4716f…`, 421001 rows), each run showing its own
  base address.
- Every new link taken from the diff answers as the old one does (same status and ETag).
- The refusal lines pass as written (403 and 403) and fail with the new-address line on a public object.
- `test-review_grade.R`: 180 passed, none failed or skipped.

## Phase 2 (2026-12-31)

- Restored the inputs with `PULL=TRUE Rscript scripts/0336-archive.R`; the six pinned md5s and the ledger's
  `md5_sites` match.
- Rebuilt `method.rds` at `75a425b5`. Every element is `identical()` to the old bundle but `svg$flow`, which equals the
  old one with the URL replaced, and `meta$written` and `meta$commit`.

## Phase 3 (2026-12-31)

- The one-key export answered before the write. Set the `url` of item `243TD7QM` in the group library (version 14152 to
  14902), that field only; it synced within a minute.
- `vignette_bib.R` changed one line in each of the three named files and reproduced the other three byte for byte.
  Nothing to restore.

## Phase 4 (2026-12-31)

- The three articles rendered from the source tree carry the new address in their reference lists, and the methodology
  article's flow figure links it; none carries an old form.
- Tracked text naming an old form, outside `planning/` and `scripts/logs/`: the run records under `data/`, three
  `research/tuning/` pages' provenance line and the refused-file check's S3 line. Of the eight tracked `.rds` files, only
  `method.rds`'s `meta$flow_load` does.

## Validation (2026-12-31)

- `devtools::test()`: 4776 passed, none failed, 4 skipped (a link schema the database no longer holds, one that holds no
  streams table, the opt-in grade-table md5s and the cut-points stage).
- `/code-check branch`: three rounds, all clean.

