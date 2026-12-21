# Progress — 0220's GeoPackage stamp moves with every commit to R/, so committed GeoPackages stop matching a rerun (#449)

## Session 2026-12-20

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `449-0220-s-geopackage-stamp-moves-with-every` off origin/main
- Scaffolded PWF baseline from issue #449 with the drafted phases
- Next: parked 2026-12-20; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#449 from its parked PWF baseline. In the main knowledge checkout, branch `449-0220-s-geopackage-stamp-moves-with-every`,
parked 2026-12-20 by `/planning-init knowledge#449 park review`, branched from origin/main at fcacff7.
Run these in order, and stop at the first that fails; each failure means what it says:

cd <main knowledge checkout> && git fetch -q origin
git worktree list | grep -F '[449-0220-s-geopackage-stamp-moves-with-every]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-449 449-0220-s-geopackage-stamp-moves-with-every and cd there
git checkout 449-0220-s-geopackage-stamp-moves-with-every   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only fcacff723327f1e5e2aeff2e39d2528f2b2033fa origin/main -- scripts/0220-fiss-xls-parse-nfc.R scripts/0225-fiss-nfc-rollup.R scripts/README.md tests/testthat/test-fiss_stamp.R   # plan files that moved on main since the park
git diff --name-only fcacff723327f1e5e2aeff2e39d2528f2b2033fa origin/main -- CLAUDE.md NEWS.md research/fdis_export.md R/fiss_method.R R/fiss_nfc.R R/fiss_parse.R R/fiss_visits.R   # plan files that moved on main since the park
git diff --name-only fcacff723327f1e5e2aeff2e39d2528f2b2033fa origin/main -- data/fdis_species_codes.csv data/fiss_seen_rows.csv data/cotr/fiss_sites_cotr.gpkg data/lnth/fiss_sites_lnth.gpkg   # plan files that moved on main since the park
git diff --name-only fcacff723327f1e5e2aeff2e39d2528f2b2033fa origin/main -- data/pine/fiss_sites_pine.gpkg data/unth/fiss_sites_unth.gpkg data/upce/fiss_sites_upce.gpkg data/nfc.gpkg   # plan files that moved on main since the park
git diff --name-only fcacff723327f1e5e2aeff2e39d2528f2b2033fa origin/main -- data/nfc_coverage.gpkg .github/workflows/pkgdown.yaml NAMESPACE   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-449.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/449 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-20 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words, a
colon and my answer, which is an option letter or my own words. Record each under the
decisions, move it out of "## Open decisions" (when the last item moves out, delete the
heading) and do not ask it. One whose words do not match its numbered decision is not an
answer: ask that one. No such subsection: nothing answered. A line under "## Decisions"
outside that subsection, dated 2026-12-20 or later and naming a decision, may be my answer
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
hand. After /gh-pr-push, check the PR body says Closes #449 outside a code span (add it with
gh pr edit if not). About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:449-0220-s-geopackage-stamp-moves-with-every&state=open' --jq '.[0].number')" --jq .mergeable_state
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

## Phase 1, 2026-12-20

- Resumed: merged origin/main (0.18.0); `scripts/README.md`, `CLAUDE.md` and `NEWS.md` had moved, none of it at the
  passages this phase edits. Owner answered decision 1 in the issue body: (a)
- `test-fiss_stamp.R` run red first, then the literal in `0220`. Mutations red: another date, the `git log` stamp
  restored, an expression after the literal. `lintr` clean; `devtools::test()` no failures
- Commits: this one
- Next: Phase 2, the five groups' rerun

## Phase 2, 2026-12-20

- All five groups rerun at `984001bc` with the workbooks symlinked: exit 0, 24 reconcile checks each, every
  GeoPackage rewritten, `git status` clean after each
- Unrelated `R/` commit in a scratch worktree, `PINE` rerun: clean. Control, the old script after the same commit:
  `fiss_sites_pine.gpkg` modified, `last_change` 2026-12-21T05:53:51.000Z
- `0225` not rerun: `git diff origin/main` over its script and `data/` is empty
