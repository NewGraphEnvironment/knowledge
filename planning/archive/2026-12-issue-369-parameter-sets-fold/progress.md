# Progress — research/parameter_sets.md: fold into one topic statement under the research-file check's limits (#369)

## Session 2026-12-06

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `369-research-parameter-sets-md-fold-into-one` off origin/main
- Scaffolded PWF baseline from issue #369 with the drafted phases
- Plan review (Plan agent, run before the park): no blockers; its findings are folded into the plan, recorded in `review-plan.md`
- Next: parked 2026-12-06; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#369 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `369-research-parameter-sets-md-fold-into-one`,
parked 2026-12-06 by `/planning-init knowledge#369 park review`, branched from origin/main at c8fd3ec.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[369-research-parameter-sets-md-fold-into-one]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-369 369-research-parameter-sets-md-fold-into-one and cd there
git checkout 369-research-parameter-sets-md-fold-into-one   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only c8fd3ec6737234217164a64c9305edac9f254979 origin/main -- research/parameter_sets.md research/README.md research/habitat_literature.md NEWS.md CLAUDE.md scripts/README.md   # plan files that moved on main since the park
git diff --name-only c8fd3ec6737234217164a64c9305edac9f254979 origin/main -- data-raw/parameter_sets_score.R data-raw/parameter_sets_spawn_score.R data-raw/parameter_sets_read.R   # plan files that moved on main since the park
git diff --name-only c8fd3ec6737234217164a64c9305edac9f254979 origin/main -- data/tune/parameter_sets/ch_rear_scores.csv data/tune/parameter_sets/ch_rear_by_group.csv   # plan files that moved on main since the park
git diff --name-only c8fd3ec6737234217164a64c9305edac9f254979 origin/main -- data/tune/parameter_sets/ch_rear_agree.csv data/tune/parameter_sets/ch_rear_cw_mad.csv   # plan files that moved on main since the park
git diff --name-only c8fd3ec6737234217164a64c9305edac9f254979 origin/main -- data/tune/parameter_sets/ch_rear_run.csv data/tune/parameter_sets/ch_sets.csv data/tune/parameter_sets/ch_set_methods.csv   # plan files that moved on main since the park
git diff --name-only c8fd3ec6737234217164a64c9305edac9f254979 origin/main -- data/tune/parameter_sets/ch_spawn_scores.csv data/tune/parameter_sets/ch_spawn_by_group.csv   # plan files that moved on main since the park
git diff --name-only c8fd3ec6737234217164a64c9305edac9f254979 origin/main -- data/tune/parameter_sets/ch_spawn_known.csv data/tune/parameter_sets/ch_spawn_nested.csv   # plan files that moved on main since the park
git diff --name-only c8fd3ec6737234217164a64c9305edac9f254979 origin/main -- data/tune/parameter_sets/ch_spawn_presence.csv data/tune/parameter_sets/ch_spawn_run.csv data/tune/CH_rear_summary.csv   # plan files that moved on main since the park
git diff --name-only c8fd3ec6737234217164a64c9305edac9f254979 origin/main -- data/tune/CH_rear_tune.csv data/tune/CH_rear_honest.csv   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/369 --jq '.author_association, .body'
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

## Session 2026-12-06 (resume), Phases 1 to 3

- Merged origin/main (0.11.1; NEWS, CLAUDE.md and scripts/README.md moved, none of the folded files' content); no plan correction needed. The issue has no "Answered at the plan gate" subsection and the plan lists no open decisions.
- Rewrote `research/parameter_sets.md` by splicing the three frozen blocks from their first commits: 5,125 to 2,992 prose words, `research_check.sh` OK. Pointers: `research/README.md` row, `NEWS.md` development heading.
- Verified: blocks identical by the scripts' own functions (and a flipped byte detected), every number against its table, quantifiers in `findings.md`. The agree sentence's 8.4 % and 12.9 % were first written as shares of visits and corrected against `ch_rear_agree.csv`.
- Next: `/code-check branch`, `/planning-archive`, `/gh-pr-push`.

## Code-check, 2026-12-06

- Six rounds (`review-round1.md` to `review-round6.md`), one reviewer agent per round, six in all, one past the bound of about five: each round found lost or drifted qualifiers (a branch, population, source, base or direction a sentence refers to), several inside the previous round's fix, so the loop ended on enumeration (round 5 walked every sentence, table row and README/NEWS clause; round 6 re-derived round 5's delta) and `review-verdict.md` records it. Findings per round: 5, 6, 4, 5, 4, 1; all fixed. No wrong number was found in any round; the frozen blocks stayed byte-identical in each.
- Fixes cost words: the file went from 2,985 to 3,000 and back under by moving file lists and figures into tables.
- Commits: 066b75dd, 837c62d0, 3753765a, 7e273ef3, 2185c3d2 and the round-6 fix.
