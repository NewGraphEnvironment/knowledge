# Progress — Backlog move 66 (#510)

## Session 2026-12-23

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `510-backlog-move-66-the-evidence-gate-s-numb` off origin/main
- Scaffolded PWF baseline from issue #510 with the drafted phases
- Plan review folded before the baseline (`review-plan.md`): 16 findings, no blocker, nothing for the owner
- Next: the plan gate passed; the build goes on in this session

### Resume

```
Continue knowledge#510 from its parked PWF baseline. In your checkout of knowledge (its origin names knowledge), branch `510-backlog-move-66-the-evidence-gate-s-numb`,
parked 2026-12-24 by `/planning-init knowledge#510 park review`, branched from origin/main at 2c21308.
Run these in order, and stop at the first that fails; each failure means what it says:

git fetch -q origin
git worktree list | grep -F '[510-backlog-move-66-the-evidence-gate-s-numb]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-510 510-backlog-move-66-the-evidence-gate-s-numb and cd there
git checkout 510-backlog-move-66-the-evidence-gate-s-numb   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 2c213089d5b065ddf1f58e863ca96d9f2b80a12a origin/main -- scripts/0280-literature-verify.R R/literature_verify.R R/zot_check_files.R R/literature.R   # plan files that moved on main since the park
git diff --name-only 2c213089d5b065ddf1f58e863ca96d9f2b80a12a origin/main -- tests/testthat/test-literature_verify.R .github/workflows/R-CMD-check.yaml data/literature_evidence.csv   # plan files that moved on main since the park
git diff --name-only 2c213089d5b065ddf1f58e863ca96d9f2b80a12a origin/main -- inst/method/baselines.csv research/coho_spawning.md research/thermal_requirements.md research/segment_low_flow.md   # plan files that moved on main since the park
git diff --name-only 2c213089d5b065ddf1f58e863ca96d9f2b80a12a origin/main -- research/coho_rearing.md research/flow_requirements.md data-raw/public_sweep.py data-raw/window_low_flow.R   # plan files that moved on main since the park
git diff --name-only 2c213089d5b065ddf1f58e863ca96d9f2b80a12a origin/main -- scripts/README.md CLAUDE.md NEWS.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-510.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1 (item 3 of "The Workflow" in the shared
conventions/planning.md, which a CLAUDE.md carries only as an index). Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/510 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-24 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words, a
colon and my answer, which is an option letter or my own words. Record each under the
decisions, move it out of "## Open decisions" (when the last item moves out, delete the
heading) and do not ask it. One whose words do not match its numbered decision is not an
answer: ask that one. No such subsection: nothing answered. A line under "## Decisions"
outside that subsection, dated 2026-12-24 or later and naming a decision, may be my answer
written another way: show it to me beside its decision and ask, never record it unasked.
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
hand. After /gh-pr-push, check the PR body says Closes #510 outside a code span (add it with
gh pr edit if not). About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:510-backlog-move-66-the-evidence-gate-s-numb&state=open' --jq '.[0].number')" --jq .mergeable_state
Re-read it while it says unknown; dirty is a conflict, which starts no run: merge the base
in and push, never wait. Then count the head's Actions runs, check runs and statuses:
gh api "repos/NewGraphEnvironment/knowledge/actions/runs?head_sha=$(git rev-parse HEAD)" --jq .total_count
gh api "repos/NewGraphEnvironment/knowledge/commits/$(git rev-parse HEAD)/check-runs" --jq .total_count
gh api "repos/NewGraphEnvironment/knowledge/commits/$(git rev-parse HEAD)/status" --jq ".statuses | length"
All three 0 about 3 minutes after the push: say in your last message that no check had
started by then, and do not wait; the merge reads the checks again. Otherwise wait for
the checks in foreground Bash calls whose timeout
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

built on 2026-12-24 by the plan session: PLAN-GATE pass 510-backlog-move-66-the-evidence-gate-s-numb base=main sha=2c213089d5b065ddf1f58e863ca96d9f2b80a12a n=510

## Phase 1, 2026-12-23
- The gate names the attachment state behind an unread PDF and reads "zero" as 0.
- Full run of the unchanged script and of the new one: both exit 0, and the three logs are equal byte for byte.
- Forced states (`ONLY=research`, a scratch copy): old file `pdf_out_of_date`, hidden `pdf_not_downloaded`, gone
  `pdf_not_on_disk`, two old copies `pdf_out_of_date`, each exit 1; a second, current PDF holding the quote passes.
- Draft rows on Cope 2007 p. 43 ("zero to two percent"): 0 to 2 verifies (`verified_text`, PDF page 50), a minimum of 1
  fails `value_not_in_quote`. 32 rows hold a 0 value, 13 quotes say "zero", no row does both.
- Tests: 12 in `test-literature_verify.R`, 0 failed or skipped.

## Phase 2, 2026-12-23
- The `pdf-tests` job is written. Its R step passes here with `pdftotext` and exits 1 with it off the path.
- Next: push, run the workflow on the branch and read the job's log.

## Phase 3, 2026-12-23
- Notes of the relay rows edited, and three Brett rows appended: data rows 1308 (CH upper 25.1), 1309 and 1310 (CO lower 6.4 and 0.2).
- Next: the audit of meaning over every row added or changed, and the full run, both before Phase 4.

## Phase 5 started, 2026-12-23
- The sweep's modes, the `window_low_flow.R` bullet and `CLAUDE.md`'s two passages are written. `tree` took 18 s and `commits` 0.1 s,
  both with no hits.
- Next: Phase 4's research files, then Phase 5's closing run and `NEWS.md`. An open pull request (#514) also edits `CLAUDE.md`,
  `NEWS.md` and `scripts/README.md`; whichever merges second brings `main` in.

## Phases 2 and 3 closed, 2026-12-23
- The workflow run 51494765377 on the branch: the `pdf-tests` job passed, and its step fails on a skip, so both PDF tests ran.
- Every added or changed row read again against its page. One note reworded: Brett's Figure 26 plots times near 1,000 minutes, so
  row 630 says he tabulates no limit for that time.
- Full run on the changed table: exit 0, 1,310 rows, the three Brett rows verified (two by OCR, one by text).

## Phase 4, 2026-12-23
- `coho_spawning.md`: Fraser et al.'s Big Qualicum dates replace Sandercock's sentence; 2,999 words. OCR garbles the plus-minus signs
  and October's figures, so the quote carries the start and the duration and the prose the other two dates, read on the page.
- `thermal_requirements.md`: the coho rearing lower cell, the garbled-cells bullet and the header (300 of 1,310 rows).
- No other sentence in `research/` rests on the changed rows. `ONLY=research` passes on both files.

## Phase 5 closed, 2026-12-23
- The closing full run: exit 0, 1,310 rows, 703 research quotes (31 by OCR), its logs committed.
- The whole suite, split over 6 processes: 78 jobs, 3,769 expectations, 0 failed, 4 skipped (data this machine lacks), 91 s.
- Next: `/code-check branch` (round 1 writes `review-round1.md` here), the verdict, the sweep's `tree` and `commits`,
  `/planning-archive`, `/gh-pr-push` with `Closes #510`, then the checks to the end. Remove the detached scratch worktree
  made for the baseline run. Report Fraser p. 60's facts that were not drafted as rows (`findings.md`).

## Code-check round 1, 2026-12-23
- Five findings, all real, all fixed: the conflict state in the gate, a count in `NEWS.md`, the `window_low_flow.R` bullet, the
  header of `flow_requirements.md`, and when to run the sweep. The fixes and the review file are in one commit.

## Code-check round 2, 2026-12-23
- Two findings, both real and fixed, neither inside a round 1 fix: the time `history` takes, and the timing windows
  `window_low_flow.R` skips (one end blank: one of 42).
- Next: round 3 writes `review-round3.md`. A clean round 3 ends the loop (no finding inside a fix so far); then the verdict
  (`/code-check` step 4b), `/planning-archive`, `/gh-pr-push` with `Closes #510`, and the checks to the end.

## Code-check round 3 and verdict, 2026-12-23
- Round 3 is clean, and no round found a defect inside an earlier fix, so the loop ended there: `review-verdict.md`.
- Next: the suite and the full gate again on this head, `/planning-archive`, `/gh-pr-push`, the checks to the end.

## Closing checks, 2026-12-23
- On the reviewed head: the suite 78 jobs, 3,769 expectations, 0 failed, 4 skipped; the full gate exit 0, its three logs
  byte-identical to the committed ones; the sweep's `tree` and `commits` find nothing. Archived.
