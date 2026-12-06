# Progress — Backlog move 33: kokanee and sockeye items, duplicates merged and scans OCRed (#357)

## Session 2026-12-05

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `357-backlog-move-33-kokanee-and-sockeye-item` off origin/main
- Scaffolded PWF baseline from issue #357 with the drafted phases
- Next: parked 2026-12-05; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#357 from its parked PWF baseline. Repo: the knowledge checkout, branch `357-backlog-move-33-kokanee-and-sockeye-item`,
parked 2026-12-06 by `/planning-init knowledge#357 park review`, branched from origin/main at 366c9b8.
Run these in order, and stop at the first that fails; each failure means what it says:

cd <the knowledge checkout> && git fetch -q origin
git worktree list | grep -F '[357-backlog-move-33-kokanee-and-sockeye-item]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-357 357-backlog-move-33-kokanee-and-sockeye-item and cd there
git checkout 357-backlog-move-33-kokanee-and-sockeye-item   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 366c9b8d4ce05916e9f15eb4724609da56da3918 origin/main -- planning/backlog.md scripts/0275-zotero-attachments-tidy.py scripts/0150-store.R scripts/0270-habitat-collection-build.py   # plan files that moved on main since the park
git diff --name-only 366c9b8d4ce05916e9f15eb4724609da56da3918 origin/main -- scripts/0280-literature-verify.R scripts/README.md data/zotero_attachment_verdicts.csv data/sockeye_kokanee_members.csv   # plan files that moved on main since the park
git diff --name-only 366c9b8d4ce05916e9f15eb4724609da56da3918 origin/main -- data/habitat_modelling_members.csv data/flow_members.csv data/literature_evidence.csv data/life_history_timing.csv   # plan files that moved on main since the park
git diff --name-only 366c9b8d4ce05916e9f15eb4724609da56da3918 origin/main -- data/ip_model_registry.csv research/kokanee_sockeye.md CLAUDE.md NEWS.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/357 --jq '.author_association, .body'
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

## Session 2026-12-06 (resume to PR)

- Phases 1 to 6 done: ten duplicate items merged into eight, seven scans replaced by OCR, `sockeye_kokanee` (49 to 56 documents) and `habitat_modelling` (505 to 511) updated and pushed, NEWS, README and CLAUDE.md updated; `devtools::test()` 2847 passes, 0 failures.
- Owner answer in the pane: Gottesfeld and Pearce pairs merged on the newer key; six swap issues filed in citing repositories; #385 filed for three more scans; #318's body rewritten to its remainder.
- `/code-check branch`: five rounds, ended by enumeration (97 claims); round 2 and round 4 each found defects inside the previous round's fix. Verdict in `review-verdict.md`.
- Commits: c6c8933f, f5e58790, the Phase 5 and 6 commit, review-round fixes; see `git log`.
- Next: `/planning-archive`, `/gh-pr-push`; the backlog tick after the merge.
