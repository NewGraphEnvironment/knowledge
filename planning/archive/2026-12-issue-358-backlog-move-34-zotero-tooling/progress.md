# Progress — Backlog move 34: Zotero tooling after move 22, every store document joined to its Zotero item (#358)

## Session 2026-12-05

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `358-backlog-move-34-zotero-tooling-after-mov` off origin/main
- Scaffolded PWF baseline from issue #358 with the drafted phases
- Next: parked 2026-12-05; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#358 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `358-backlog-move-34-zotero-tooling-after-mov`,
parked 2026-12-06 by `/planning-init knowledge#358 park review`, branched from origin/main at 366c9b8.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[358-backlog-move-34-zotero-tooling-after-mov]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-358 358-backlog-move-34-zotero-tooling-after-mov and cd there
git checkout 358-backlog-move-34-zotero-tooling-after-mov   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 366c9b8d4ce05916e9f15eb4724609da56da3918 origin/main -- scripts/0280-literature-verify.R scripts/0150-store.R data-raw/zotero_copy_check.R research/zotero_database.md   # plan files that moved on main since the park
git diff --name-only 366c9b8d4ce05916e9f15eb4724609da56da3918 origin/main -- research/README.md CLAUDE.md scripts/README.md scripts/0153-reports-to-zotero.py scripts/0270-habitat-collection-build.py   # plan files that moved on main since the park
git diff --name-only 366c9b8d4ce05916e9f15eb4724609da56da3918 origin/main -- data-raw/zotero_upload_check.py data/zotero_key_map.csv data-raw/store_key_map.R data-raw/vignette_method.R   # plan files that moved on main since the park
git diff --name-only 366c9b8d4ce05916e9f15eb4724609da56da3918 origin/main -- scripts/0154-corpus-tag.R scripts/0156-rag-dedup.R data/corpus_tags.csv data/priority_farmed_all.csv .gitignore   # plan files that moved on main since the park
git diff --name-only 366c9b8d4ce05916e9f15eb4724609da56da3918 origin/main -- scripts/logs/rag/   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/358 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-06 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words and
my option. Record each under the decisions, move it out of "## Open decisions" (when the
last item moves out, delete the heading) and do not ask it. One whose words do not match
its numbered decision is not an answer: ask that one. No such subsection: nothing answered.
Then anything task_plan.md still lists under its "## Open decisions" heading is not
settled. Ask me each before the phase that needs it, move it to the decisions once I
answer (when the last item moves out, delete the heading), and write a fork you meet
yourself under that same heading.
If echo "${CLAUDE_CODE_SESSION_ATTENDED:-}" prints 0, this run is headless and ends when a
turn ends: never end a turn to wait on a subagent, a background Bash or a Monitor. Spawn
each review (a Plan review, each /code-check round) with run_in_background: false, and go
on in the same turn once it returns. A headless run that must stop short (a fork it may
not decide) writes the fork under that heading, commits, and pushes the branch before it
ends: the coordinator reads origin, never this checkout.
Start Phase 1 and run every phase to the PR (/code-check branch, /planning-archive,
/gh-pr-push). This message is the resume instruction that starts the run-to-PR
mandate; the merge stays with me.
```

## Phase 1 (batch 48), 2026-12-06
- Completed: #337 (`0280` through `crd_zot_snapshot()`, logs byte-identical to main's), the copy check and docs; #334
  (`0153`'s collection listing, the four sets, re-file onto the existing parent, URL encoding), the upload check;
  FRAN 59949 re-filed live onto `B69BRMZQ`.
- Commits: aea71b46, d54931f4, 273c2425, (0153 URL encoding), 664b59c1.

## Phase 2 (batch 49), 2026-12-06
- Completed: `data-raw/store_key_map.R` and the 405-row map, `0154` and `0156` on it, `corpus_tags.csv` (27 predicted
  rows), docs; follow-up issues #372-#376.
- Commits: 7aec25c1 and the WIP and log commits before and after it, 2b3ad296.

## Phase 3, 2026-12-06
- `devtools::test()`: 2847 passed, 0 failed, 4 skipped. `/code-check`: 7 rounds, ended on an enumeration
  (`review-verdict.md`, reviewed d4043598).
- Next: `/planning-archive`, `/gh-pr-push`.
