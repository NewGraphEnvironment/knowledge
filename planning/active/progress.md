# Progress — Backlog move 21: the dormant Zotero libraries merged and retired (#273)

## Session 2026-11-28

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `273-backlog-move-21-the-dormant-zotero-libra` off origin/main
- Scaffolded PWF baseline from issue #273 with the drafted phases
- Next: parked 2026-11-28; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#273 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `273-backlog-move-21-the-dormant-zotero-libra`,
parked 2026-11-28 by `/planning-init knowledge#273 park review`, branched from origin/main at 9eadc74.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[273-backlog-move-21-the-dormant-zotero-libra]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-273 273-backlog-move-21-the-dormant-zotero-libra and cd there
git checkout 273-backlog-move-21-the-dormant-zotero-libra   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- data/zotero_library_triage.csv data-raw/zotero_library_triage.py data/zotero_library_merges.csv   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- data/zotero_attachment_verdicts.csv data/detection_members.csv data/temperature_members.csv data/detection_additions.csv   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- scripts/0270-habitat-collection-build.py scripts/0153-reports-to-zotero.py scripts/0275-zotero-attachments-tidy.py   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- scripts/0276-zotero-libraries-merge.py scripts/README.md research/zotero_libraries.md CLAUDE.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
One exception: anything task_plan.md lists under its "## Open decisions" heading is not
settled. Ask me each before the phase that needs it, move it to the decisions once I
answer (when the last item moves out, delete the heading), and write a fork you meet
yourself under that same heading.
Start Phase 1 and run every phase to the PR (/code-check branch, /planning-archive,
/gh-pr-push). This message is the resume instruction that starts the run-to-PR
mandate; the merge stays with me.
```
