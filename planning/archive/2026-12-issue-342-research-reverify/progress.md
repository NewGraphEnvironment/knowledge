# Progress — Backlog move 31: research files re-verified (#342)

## Session 2026-12-04

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `342-backlog-move-31-research-files-re-verifi` off origin/main
- Scaffolded PWF baseline from issue #342 with the drafted phases
- Plan review ran (review-plan.md); its findings are folded into the phases
- Next: parked 2026-12-04; paste the block under ## Session 2026-12-05 (resume)

- Phase 1: `members_check` printed FREE for #311, #326, #327 and #328. Decided not to rerun `0280`: no gated column (quote, value, page, key, unit, variable) of the evidence CSV, and nothing in the registry, has changed since the passing 2026-12-01 run, so the headers cite its three logs.
- Phases 2-5: each file re-read against its rows, tables and logs; headers now name the build every figure is on. Corrections: ip_models (MAD paragraph overtaken by wet's flow; width-model count 5 to 7), habitat_literature (scope paragraph, BT access pointer, two width lines), bt_spawning (repaired the orphan Status fragment; the #57/#73 sentence now says what the tuning found; build named as link 0.55.0's 2026-10-02 build), habitat_weights (build and the evidence-build ledger named).
- Phase 6: README rows updated; `research_check.sh` OK on all four; no test reads the files; cross-citations read (`access_gradients.md:107`, `bull_trout_life_history.md:305`, `bull_trout_tuned.md:81,365`) and still hold.
- Next: /code-check branch, archive, PR.

### Resume into a fresh session

### Resume

```
Continue knowledge#342 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `342-backlog-move-31-research-files-re-verifi`,
parked 2026-12-04 by `/planning-init knowledge#342 park review`, branched from origin/main at 09fd529.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[342-backlog-move-31-research-files-re-verifi]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-342 342-backlog-move-31-research-files-re-verifi and cd there
git checkout 342-backlog-move-31-research-files-re-verifi   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 09fd52917201152ac82603d6d8bf3ce843e549c0 origin/main -- research/habitat_literature.md research/bt_spawning.md research/habitat_weights.md research/ip_models.md research/README.md   # plan files that moved on main since the park
git diff --name-only 09fd52917201152ac82603d6d8bf3ce843e549c0 origin/main -- data/literature_evidence.csv data/ip_model_registry.csv data/bt_rear_use_curve.csv data/habitat_weight_bt_rear.csv   # plan files that moved on main since the park
git diff --name-only 09fd52917201152ac82603d6d8bf3ce843e549c0 origin/main -- data/bt_spawn_evidence.csv   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/342 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-04 or later (UTC) holds my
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
