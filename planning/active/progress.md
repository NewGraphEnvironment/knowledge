# Progress — Backlog move 67: the central Zotero library's wrong document, unfiled items and duplicate records (#511)

## Session 2026-12-23

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `511-backlog-move-67-the-central-zotero-libra` off origin/main
- Scaffolded PWF baseline from issue #511 with the drafted phases
- Next: parked 2026-12-23; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#511 from its parked PWF baseline. In your checkout of knowledge (its origin names knowledge), branch `511-backlog-move-67-the-central-zotero-libra`,
parked 2026-12-24 by `/planning-init knowledge#511 park review`, branched from origin/main at 2c21308.
Run these in order, and stop at the first that fails; each failure means what it says:

git fetch -q origin
git worktree list | grep -F '[511-backlog-move-67-the-central-zotero-libra]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-511 511-backlog-move-67-the-central-zotero-libra and cd there
git checkout 511-backlog-move-67-the-central-zotero-libra   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 2c213089d5b065ddf1f58e863ca96d9f2b80a12a origin/main -- scripts/0270-habitat-collection-build.py scripts/0275-zotero-attachments-tidy.py scripts/0276-zotero-libraries-merge.py   # plan files that moved on main since the park
git diff --name-only 2c213089d5b065ddf1f58e863ca96d9f2b80a12a origin/main -- scripts/0153-reports-to-zotero.py scripts/0150-store.R scripts/0154-corpus-tag.R scripts/0280-literature-verify.R   # plan files that moved on main since the park
git diff --name-only 2c213089d5b065ddf1f58e863ca96d9f2b80a12a origin/main -- scripts/README.md data-raw/zotero_upload_check.py data-raw/zotero_library_triage.py data-raw/vignette_bib.R   # plan files that moved on main since the park
git diff --name-only 2c213089d5b065ddf1f58e863ca96d9f2b80a12a origin/main -- data-raw/store_key_map.R data/zotero_attachment_verdicts.csv data/zotero_library_merges.csv data/zotero_library_triage.csv   # plan files that moved on main since the park
git diff --name-only 2c213089d5b065ddf1f58e863ca96d9f2b80a12a origin/main -- data/zotero_key_map.csv data/peace_members.csv vignettes/planning-method.bib research/zotero_libraries.md CLAUDE.md NEWS.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-511.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1 (item 3 of "The Workflow" in soul's
conventions/planning.md, which a CLAUDE.md carries only as an index). Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/511 --jq '.author_association, .body'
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
hand. After /gh-pr-push, check the PR body says Closes #511 outside a code span (add it with
gh pr edit if not). About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:511-backlog-move-67-the-central-zotero-libra&state=open' --jq '.[0].number')" --jq .mergeable_state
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

## Phase 1, 2026-12-24

- Resumed; origin/main merged (NEWS.md and scripts/README.md had moved, neither on this work); the owner's answers
  recorded: 39 groups, both-cited groups left, unattended.
- #484: eight cases, five failing on the old lookup; the triage's `--check` output is byte for byte the same after.
- Batch 85's rows written and dry-run: a split, two patches, a `file`; the `RZ4AH385` upload refuses until the split is
  live, as planned.
- Next: Phase 2, the 39 groups.

## Phase 2, 2026-12-24

- `data-raw/zotero_duplicate_groups.py` gives the plan's 106 groups, 225 records, 39 in scope.
- Citation keys searched in shallow copies of the organisation's 229 non-empty repositories and in the local checkouts.
- The 39 groups read: 23 merge (24 records go), 13 left (10 whose copies are both cited, 2 with different EcoCat report
  ids, 1 whose other record holds a note), 3 different works. `data/zotero_duplicate_groups.csv`.
- 32 `0275` rows written and dry-run; three triage rows and one members row repointed.
- Stores whose documents change: `fraser` and `habitat_modelling` (batch 86), `peace` and `habitat_modelling` (batch 85).
- The other 67 groups are #521.
- Next: Phase 3, the live writes.

## Phase 3, 2026-12-24

- Both member re-checks read FREE; the one other branch that changed these tables is merged (#298).
- Batch 85: `9U26CVS5` split to `J3VG32IZ`, the 70-page report uploaded to `AQQGPKSX`, two fields set, `9X2YUIGR` filed.
- Batch 86: one group first, read back, then the rest: 24 records merged into 23, 0 failed.
- Both scripts rerun on the same rows: all 39 `0275` lines read done, the `0276` rows held or members. No key changed.
- Logs: `scripts/logs/zotero/20261224_0275_batch8*`, `20261224_0276_*`.

## Phase 4, 2026-12-24 

- Triage rerun: 0 undecided, `RZ4AH385` and `8D6IEC4I` present and same. `planning-method.bib` rewritten; the title's
  place names are capitalised, and the rendered article's Hooft reference reads right.
- `peace`, `habitat_modelling` and `fraser` pulled into `data/rag/`, md5s equal the bucket's.
- `0280`: every evidence, registry and research quote verified (1,307 rows, 117 and 703 quotes).
- Store updates, each drop a merged copy: `peace` 115 to 116 documents (1 added, 0 dropped), `habitat_modelling` 521 to 521
  (2 and 2), `fraser` 322 to 320 (3 and 5). The moved documents come back under their kept keys.
- Tests: 78 jobs, 3,774 expectations, 0 failed. Public sweep: no hits. `/code-check branch` round 1 is below.
- The three stores pushed; the bucket's md5s equal the local files', and no other store's entry changed. `ACTION=check`
  reads `ok` or, for a kept document whose record was edited, `changed`.
- `store_key_map.R` and `0154` rerun: 320 rows each, changed only on the merged records, whose report ids and groups came
  across. Two merged reports lost a tag for the same bytes (`XZ9L7MP5`, `BAS3CDQJ`): their text is whole, and the tags
  read only its headings and captions, which the reader now lays out differently.

## Validation, 2026-12-24 (in progress)

- `/code-check branch` round 1: 5 findings, all fixed in 4b7ecd1b (`review-round1.md`). Fixed sentences and guards, for round 2: the
  duplicate-groups script's test for a merge carried out (`kept` alone live, exit 1 otherwise); `0275`'s `replace` on a
  record since trashed; the reason on the study with two documents; the 597 and 271 in `research/zotero_libraries.md`.
- Round 2: 3 findings, one a copy round 1's fix missed, so the loop ends by an enumeration. Fixed: `GQU3NN9Y`'s note
  (six of nine documents unattached, live and in the row), "What stays (271)", and what a merge did with other copies of
  a file. Lint found a fourth: `zotero_upload_check.py` defined `refused` twice, so case `al` no longer ran its check of
  `--top-up --all-docs`. Renamed; with 0153's guard removed the old check passed 57 of 57 and the fixed one fails `al`.
- Round 3 enumerated 121 claims, 25 changed facts and every shared definition: 3 false statements, all fixed (a third
  count in the answer paragraph, one triage row's evidence columns, the reason on three groups holding a record no
  document cites; those three are on #521). Tests again: 78 jobs, 3,774 expectations, 0 failed.
- Plan boxes ticked in #482, #483 and #495; #482 says where it came out.
- Next: round 4 over the fixes, the verdict by its block, archive, PR.
