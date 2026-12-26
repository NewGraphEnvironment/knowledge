# Progress — Backlog move 73: Duplicate central Zotero records, the groups no search store reads (#529)

## Session 2026-12-25

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `529-backlog-move-73-duplicate-central-zotero` off origin/main
- Scaffolded PWF baseline from issue #529 with the drafted phases
- Plan review run before the baseline: 14 findings, 0 blockers, all folded in (`review-plan.md`)
- Next: parked 2026-12-25; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#529 from its parked PWF baseline. In your checkout of knowledge (its origin names knowledge), branch `529-backlog-move-73-duplicate-central-zotero`,
parked 2026-12-26 by `/planning-init knowledge#529 park review`, branched from origin/main at 8e6195f.
Run these in order, and stop at the first that fails; each failure means what it says:

git fetch -q origin
git worktree list | grep -F '[529-backlog-move-73-duplicate-central-zotero]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-529 529-backlog-move-73-duplicate-central-zotero and cd there
git checkout 529-backlog-move-73-duplicate-central-zotero   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 8e6195fdec31acd5a2588f27c1326cb9bc9c9705 origin/main -- data-raw/zotero_duplicate_groups.py data-raw/zotero_library_triage.py data-raw/vignette_bib.R data-raw/store_key_map.R   # plan files that moved on main since the park
git diff --name-only 8e6195fdec31acd5a2588f27c1326cb9bc9c9705 origin/main -- scripts/0150-store.R scripts/0154-corpus-tag.R scripts/0275-zotero-attachments-tidy.py scripts/0280-literature-verify.R   # plan files that moved on main since the park
git diff --name-only 8e6195fdec31acd5a2588f27c1326cb9bc9c9705 origin/main -- scripts/README.md data/zotero_duplicate_groups.csv data/zotero_attachment_verdicts.csv data/zotero_library_triage.csv   # plan files that moved on main since the park
git diff --name-only 8e6195fdec31acd5a2588f27c1326cb9bc9c9705 origin/main -- data/zotero_key_map.csv data/corpus_tags.csv data/habitat_modelling_members.csv data/coho_members.csv   # plan files that moved on main since the park
git diff --name-only 8e6195fdec31acd5a2588f27c1326cb9bc9c9705 origin/main -- data/bull_trout_members.csv research/coho_rearing.md research/coho_smolts.md research/coho_overwintering.md   # plan files that moved on main since the park
git diff --name-only 8e6195fdec31acd5a2588f27c1326cb9bc9c9705 origin/main -- research/kokanee_sockeye.md research/zotero_libraries.md research/README.md vignettes/planning-method.Rmd   # plan files that moved on main since the park
git diff --name-only 8e6195fdec31acd5a2588f27c1326cb9bc9c9705 origin/main -- vignettes/planning-method.bib CLAUDE.md NEWS.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-529.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1 (item 3 of "The Workflow" in soul's
conventions/planning.md, which a CLAUDE.md carries only as an index). Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/529 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-26 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words, a
colon and my answer, which is an option letter, with that option's words after it in
brackets, or my own words. Record each under the
decisions, move it out of "## Open decisions" (when the last item moves out, delete the
heading) and do not ask it. One whose words do not match its numbered decision is not an
answer: ask that one. No such subsection: nothing answered. A line under "## Decisions"
outside that subsection, dated 2026-12-26 or later and naming a decision, may be my answer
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
hand. After /gh-pr-push, check the PR body says Closes #529 outside a code span. This line
writes the body to PR_BODY_EDIT.md in the git dir and prints it:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:529-backlog-move-73-duplicate-central-zotero&state=open' --jq '.[0].number')" --jq '.body // ""' > "$F.new" && mv "$F.new" "$F" && cat "$F"
If that failed, run it again. If the body lacks it, add the line to that file, then send it back:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && [ ! -e "$F.new" ] && [ -s "$F" ] && gh api -X PATCH "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:529-backlog-move-73-duplicate-central-zotero&state=open' --jq '.[0].number')" -F body=@"$F" --jq .html_url
About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:529-backlog-move-73-duplicate-central-zotero&state=open' --jq '.[0].number')" --jq .mergeable_state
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

## Phase 1, 2026-12-26

- Resumed; origin/main had not moved; both open decisions answered (a) in the issue. Members re-check: #521 and #482 FREE.
- `data-raw/zotero_duplicate_groups.py` covers every group: exit 1 on exactly the 67; `--table` added.
- Citation keys and item keys of all 178 records searched on the default branch of 228 of the organisation's 230 non-empty
  repositories (173 local checkouts fetched, 57 shallow clones; `QGIS` and `quarto-cli`, forks of others' software, left
  out). 26 files over 1 MB in the clones were not read: rendered pages, map projects, GPS tracks and data files.
- The choices hold: no document cites `4ICU2XDB`, `JQ79N33U`, `GGQI5PI7`, `TV74532E` or `ZBQX4NDZ`; the six groups with two
  cited copies are the plan's six.

## Phase 2, 2026-12-26

- 67 groups read: 60 merge rows, 4 different, 6 left (three of the 67 take a merge row and a second row). With #482's five: 65 merge rows, 69
  records to go. 96 `0275` rows and three triage rows written.
- Dry run of the whole table: 244 older rows done, 96 new rows as intended, 0 failed.
- Next: Phase 3, the live writes.

## Phase 3, 2026-12-26

- One group with a note first (`8YL29334`), then the one change of item type (`9CKC9KTU`), each read back; then the rest: 69
  records trashed, 9 children moved, 0 failed. The dry run of all 340 rows after it reads done.
- Every one of the 178 records has the citation key it had, on the server and, for the live 109, in the synced database.
- The listing script exits 0 (2,494 live records, 21 groups: 15 left, 6 different), and 1 on a copy of the table without
  one `different` row.
- Triage: 0 undecided, every row held. Four personal rows became `same document:` rows (`DRJK6SCK`, `Y94PT2WG`, `C7Z6PS28`,
  `9HNITKP6`): each had matched the bytes of a file that went. Of the three foreseen, `CTZWH3RL` still matches by bytes.

## Phase 4, 2026-12-26

- Kept keys in three research files on coho, the kokanee note, three members lists and the planning-method article, whose
  bibliography is rewritten and whose rendered reference reads right.
- `0280` in full: 1,310 evidence rows, 117 registry quotes and 703 research quotes, every quote verified.
- Six stores pulled (md5s equal the bucket's) and updated: `habitat_modelling` 521 to 520 (1 in, 2 out), `sockeye_kokanee`
  56 to 56 (1 and 1), `fraser` 320 to 319 (1 out), `coho`, `bull_trout` and `bull_trout_grayling` unchanged in documents. Each
  merged work comes back under its kept key alone.
- Key map and corpus tags: 319 rows each, the `VWNBGD34` row gone, nothing else changed but `store_md5`.
- Six stores pushed, one at a time; the bucket's md5s equal the local files'. `ACTION=check` reads only `ok` and `changed`:
  `bull_trout`'s 98 `changed` are older edits, none of them this move's.

## Phase 5, 2026-12-26

- `research/zotero_libraries.md` counts all 106 groups: 84 one record, 15 still double, 7 different works.
- Tests: 80 jobs, 3,854 expectations, 0 failed, 4 skipped for data this checkout lacks.
- Code-check round 1: 3 findings, all fixed. `5F63ZQUX`'s title was the running header, not the title page's (an image the
  text layer lacks); `SYCKI4RW` is now the book chapter it is; one triage row had a wrong reason. Two rows written live again.
- The dry run of the whole verdicts table after round 1's fixes: 340 rows, 0 not done.
- #521 and #482: plan boxes ticked and where each came out written in the bodies.
- Main moved 16 commits (#302). `git merge origin/main` conflicts in `NEWS.md` alone: both sides added a development heading, so keep
  one heading and both bullets.
- Code-check round 2: 1 finding, partly inside round 1's fix: `JXHRU58C` linked to another analysis while the copy that went
  held the right address. Fixed live and in its row; the sentence round 1 wrote is cut back to the list of what was set.
- Main merged at `d0406c75`; the tests on the merged tree: 82 jobs, 4,085 expectations, 0 failed, 4 skipped.
- Code-check round 3, an enumeration of every kept record's fields, every value set and every sentence written: 3 findings.
  Five kept records held a wrong value whose right one went with the copy; all five fixed live (three new `patch` rows, so
  99 rows are this move's and the table has 343). One outcome-table row overstated what moved, reworded.
- Code-check round 4, the set round 3 changed (14 values, 26 claims, their copies): 1 finding, inside round 3's fix. The
  outcome-table row still said too much about notes; cut to what holds, that the kept record took the collections.
