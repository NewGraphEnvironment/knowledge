# Progress — Planning-method article for reports to port as an appendix (#1)

## Session 2026-12-20

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `1-planning-method-article-for-reports-to-p` off origin/main
- Scaffolded PWF baseline from issue #1 with the drafted phases
- Next: parked 2026-12-20; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#1 from its parked PWF baseline. Repo knowledge, branch `1-planning-method-article-for-reports-to-p`,
parked 2026-12-20 by `/planning-init knowledge#1 park review`, branched from origin/main at fcacff7.
Run these in order, and stop at the first that fails; each failure means what it says:

cd <the knowledge checkout> && git fetch -q origin
git worktree list | grep -F '[1-planning-method-article-for-reports-to-p]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-1 1-planning-method-article-for-reports-to-p and cd there
git checkout 1-planning-method-article-for-reports-to-p   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only fcacff723327f1e5e2aeff2e39d2528f2b2033fa origin/main -- .Rbuildignore CLAUDE.md NEWS.md README.md _pkgdown.yml data-raw/README.md data-raw/public_sweep.py data-raw/vignette_bib.R   # plan files that moved on main since the park
git diff --name-only fcacff723327f1e5e2aeff2e39d2528f2b2033fa origin/main -- data/priority_farmed_all.csv data/rag_priorities.gpkg data/zotero_key_map.csv inst/NOTICE.md inst/vignette-data   # plan files that moved on main since the park
git diff --name-only fcacff723327f1e5e2aeff2e39d2528f2b2033fa origin/main -- scripts/0100-pscis-acat-reports.R scripts/0110-gnis-collision-check.R scripts/0153-reports-to-zotero.py   # plan files that moved on main since the park
git diff --name-only fcacff723327f1e5e2aeff2e39d2528f2b2033fa origin/main -- scripts/0161-priority-farm-reconcile.R scripts/0162-priority-spatialize.R scripts/README.md scripts/wf_bowr_mcgr_harvest.js   # plan files that moved on main since the park
git diff --name-only fcacff723327f1e5e2aeff2e39d2528f2b2033fa origin/main -- scripts/wf_farm_priority.js scripts/wf_keyword_backfill.js scripts/wf_peace_report_harvest.js scripts/wf_report_harvest.js   # plan files that moved on main since the park
git diff --name-only fcacff723327f1e5e2aeff2e39d2528f2b2033fa origin/main -- tests/testthat/test-pkgdown-navbar.R tests/testthat/test-vignette-data.R vignettes   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-1.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/1 --jq '.author_association, .body'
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
hand. After /gh-pr-push, check the PR body says Closes #1 outside a code span (add it with
gh pr edit if not). About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:1-planning-method-article-for-reports-to-p&state=open' --jq '.[0].number')" --jq .mergeable_state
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

- Merged origin/main (0.18.0; nothing the phases touch moved). Recorded decision 1 (a) from #1's plan-gate subsection.
- Completed: the bundle script, its test (27 passing; four mutations each fail one), the bundle, NOTICE and data-raw README.
- Commits: 242e265e (script, test, decision), next commit (bundle, NOTICE, README)
- Next: Phase 2, sources and the article

## Phase 2, 2026-12-20

- Completed: sources read against their PDFs (claim-by-evidence table in findings); the 2014 protocol attached in
  the group library; `vignettes/planning-method.Rmd` and its bibliography; `vignette_bib.R` gains the article.
- Commits: next commit
- Next: Phase 3, the menu, the build and the docs

## Phase 3, 2026-12-20

- Completed: the "Past reports" menu section and the navbar test (errored as predicted, fixed; a removed back link
  still fails it); stale text; the branch installed and the article built with pkgdown (five references, two tables);
  the transfer pre-flight; a blind readability pass and its fixes; CLAUDE.md, NEWS, README.
- Next: full tests, R CMD check, site build, public sweep; `/code-check branch`

## Code-check, 2026-12-20 (in progress)

- Rounds 1-5 run (`review-round1.md` to `review-round5.md`); every round found real defects; rounds 2 and 4 found
  defects inside earlier fixes (the zone regex; "well outside"), so the loop ends only by enumeration. Round 3 named
  the mechanism (a hand-written stand-in for a set the code defines); rounds 4 and 5 walked its places (31, then 40).
- Round 5's open findings, to fix next: (A) "the rest are dropped" and "the other 61 are dropped" assert what the layer
  cannot show: say "not on the map" (count from the layer); (B) guard each sentence at its own precision: the caption's
  `>=` to `>`, a bundle count that the worked case's rows print no position, a count that no zone 9 row is a high or
  moderate crossing row; (D) the test message's "keep 0161 as the table was written": say to check the change cannot
  alter `recon_row()` or `choose()`, then rerun only the bundle. Accepted, not fixed: (C) "about a kilometre" and
  "WGS 84" describe 0162's constants as read; the tables' provenance is not recorded by their producers.
- Round 5's A, B and D fixed (2026-12-21): the read, unmatched rows off the layer and the 61 zone 9 rows are "not on the
  map", counted from the layer (a new stop: every point on a crossing is a matched row, so such a row is on the layer
  only by its printed position); the bundle carries `read_other_zone_matched`, `read_other_zone_candidates` and
  `worked$coords_printed`, each guarded at 0, and the caption's guard is `>`; the test message names when a bundle
  rerun suffices. Each new article guard stops the build when its value is mutated; the bundle's other values are
  `all.equal` to before.
- Round 6 (`review-round6.md`, 50 places walked): three findings, one inside round 5's fix (the mechanism of (A): the
  layer held to the code but not to this table, so a table count less a layer count was unguarded). Fixed: a stop unless
  the layer's rows, keyed on the 20 columns they share with the table, are rows of the table (proved by a scratch
  mutation that drops 20 rows from the table: it stops; the same rewrite with nothing dropped passes); "What does the
  map miss?" gives the unplaced count without assigning reasons (the drop's reason found twice, so cut); the
  priority set described by the table's label, guarded by `other_table_ranked` (295) > 0; the test's bundle-only
  shortcut keyed to the table 0161 writes and the rules the article states of it. Accepted, not fixed: a layer
  stale against an edited 0162 for rows it never placed is visible only to a 0162 rerun with a database (0162's
  last commit is newer than the layer's, so no commit-order check can stand in for one); the test message says to rerun 0162.
- Round 7 (`review-round7.md`, 60 places walked): two findings, both inside round 6's fixes. (1) The layer-in-table
  stop sees rows the layer holds, not rows the table gained: a stop now refuses a table whose last commit is not an
  ancestor of the layer's (0162 rewrites the layer on every run), proved by appending 20 rows in a scratch worktree.
  (2) "a crossing table's row stays on it whatever work it recommends" contradicted `rank_priority()`'s
  "(deactivation)" arm: cut; and line 76's "recorded as high or moderate" is guarded by `crossing_rank_by_note` == 0,
  crossing-table rows whose rank a parenthetical note sets (26 such rows exist, none in a crossing table; an appended
  crossing row noted "(deactivation)" moves it to 1).
- Round 8 (`review-round8.md`): enumerated both mechanisms whole (mechanism 1, counts about rows off the layer;
  mechanism 2, sentences naming a set the code defines) and found four members short, one inside round 7's fix 3.
  Fixed: `crossing_rank_by_note` replaced by `crossing_rank_not_recorded`, keyed to the outcome (a crossing-table row
  whose high/moderate rank is not the level its wording leads with, either way; a "high (deactivation)" row and a
  "no follow-up required" row each move it to 1, a control stays 0); the opening says "placed a row ... ; most rows
  have no point"; "the two agree for most rows" guarded by `k$near > k$compared / 2`; the Francois Lake line says
  "none on the priority map", the set its guard counts. Accepted by name, not fixed: a priority point deleted by hand
  from both layers and committed, and a GeoPackage rewritten and committed without a 0162 run after a table change
  (the commit-order stop's proxy limit); neither can be told from a 0162 clip without the database.
- Round 9 (`review-round9.md`): round 8's fixes hold, but the rank-against-wording guard (inside round 8's fix)
  skipped a crossing-table wording that leads with neither level its regexes read ("h"). Rebuilt from its population
  (code-check step 3b): every crossing-table priority wording that leads with neither level is one of seven read by
  hand (blank, low, no-fix, none, not-assessed and two "removed" wordings), and `crossing_wording_unread` counts any
  other, guarded == 0; a row reworded "h" moves it to 1, a control stays 0.
- Round 10 (`review-round10.md`): enumerated the guard's whole population, the ten distinct crossing-table priority
  wordings (879 rows), each read by hand; found the side leading with a level still a regex (a suffixed wording passed)
  and the normalization not 0162's (a non-breaking space). Fixed by making the guard the enumeration: `recorded_level`
  maps each of the ten wordings to the level it records, normalized by `str_trim(str_to_lower())` as
  `rank_priority()` does; `crossing_wording_unread` counts any crossing-table wording not in it, and
  `crossing_rank_not_recorded` any read row whose rank disagrees. Mutations, each appended to the table in a scratch
  worktree beside a control: `high-habitat-low-priority` and `h` stop (unread 1), a non-breaking-space or upper-case
  `low` passes (0162 reads it as low), the control passes.
- The loop ends by enumeration: the ten wordings (the guard is their list), the mechanism-1 and mechanism-2 members
  round 8 enumerated (all hold after rounds 8-9), and the 60 places rounds 6-7 walked. Ten reviewer rounds, plus the
  plan review and a blind reader: twelve agents, past the bound of about five per task.
- Merged origin/main (v0.18.1, v0.19.0; `c4daf3bf`): `NEWS.md` conflicted only on the headings, resolved with the
  development heading above 0.19.0; the merge touches none of the bundle's sources.
- Validation on the merged tree, 2026-12-21, run together with no edits meanwhile: `devtools::test()` 3,653 passed,
  0 failed, 0 errors, 4 skipped; R CMD check 0 errors, 0 warnings, 2 notes (future file timestamps, the machine's
  clock check; Rd line widths in `knw_archive_setup.Rd`, which the branch does not touch); `pkgdown::build_site()`
  built the site with the article in the menu, 5 references and 2 tables, no unresolved citation;
  `data-raw/public_sweep.py tree` no hits. then the full tests, R CMD check, site build, sweep; the
  verdict (`/code-check` step 4b), `/planning-archive`, `/gh-pr-push`.
