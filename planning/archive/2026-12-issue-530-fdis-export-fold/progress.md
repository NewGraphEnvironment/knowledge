# Progress — Consolidate research/fdis_export.md under the length limit (#530)

## Session 2026-12-27

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `530-consolidate-research-fdis-export-md-unde` off origin/main
- Scaffolded PWF baseline from issue #530 with the drafted phases
- Next: parked 2026-12-27; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#530 from its parked PWF baseline. In your checkout of knowledge (its origin names knowledge), branch `530-consolidate-research-fdis-export-md-unde`,
parked 2026-12-27 by `/planning-init knowledge#530 park review`, branched from origin/main at cd5d903.
Run these in order, and stop at the first that fails; each failure means what it says:

git fetch -q origin
git worktree list | grep -F '[530-consolidate-research-fdis-export-md-unde]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-530 530-consolidate-research-fdis-export-md-unde and cd there
git checkout 530-consolidate-research-fdis-export-md-unde   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only cd5d903267a6ca907cad77b0e657bda10515dd00 origin/main -- research/fdis_export.md research/README.md CLAUDE.md data/thresholds.csv data/fdis_README.md inst/method/settings.csv   # plan files that moved on main since the park
git diff --name-only cd5d903267a6ca907cad77b0e657bda10515dd00 origin/main -- scripts/0230-fdis-load.R scripts/0240-fdis-evidence.R scripts/0250-fiss-evidence.R scripts/README.md   # plan files that moved on main since the park
git diff --name-only cd5d903267a6ca907cad77b0e657bda10515dd00 origin/main -- data-raw/site_gradient_check.R data-raw/fdis_split_hauls.R data-raw/fdis_age_codes.R R/fiss_visits.R R/fiss_nfc.R   # plan files that moved on main since the park
git diff --name-only cd5d903267a6ca907cad77b0e657bda10515dd00 origin/main -- R/tune_curve.R R/grade.R research/habitat_thresholds_tuned.md research/discharge_resolution.md research/field_gradient.md   # plan files that moved on main since the park
git diff --name-only cd5d903267a6ca907cad77b0e657bda10515dd00 origin/main -- research/minimal_network_tuning.md research/chinook_stream_size.md research/bt_spawning.md   # plan files that moved on main since the park
git diff --name-only cd5d903267a6ca907cad77b0e657bda10515dd00 origin/main -- scripts/logs/habitat/20261030_site_gradient_check.txt scripts/logs/habitat/20261103_site_gradient_check.txt   # plan files that moved on main since the park
git diff --name-only cd5d903267a6ca907cad77b0e657bda10515dd00 origin/main -- scripts/logs/fdis/20261017_05_fdis_load.log scripts/logs/fdis/20261215_workbook_bcfishobs_class-2.txt   # plan files that moved on main since the park
git diff --name-only cd5d903267a6ca907cad77b0e657bda10515dd00 origin/main -- scripts/logs/fdis/20261215_workbook_bcfishobs_class-bcfishobs_20261208-2.txt   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on
# After the merge: a NEWS.md bullet this branch added must not sit under a version main has released; move any such bullet under the development heading. /gh-pr-merge step 1 checks it.

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md or review-530.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1 (item 3 of "The Workflow" in soul's
conventions/planning.md, which a CLAUDE.md carries only as an index). Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Where findings.md holds a "## Frozen set" the plan is a backlog sweep: its waits rest on
other moves' branches and pull requests, so the re-read at the sweep's step 5 decides
whether they stand, not the diff lines above.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/530 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-27 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words, a
colon and my answer, which is an option letter, with that option's words after it in
brackets, or my own words. Record each under the
decisions, move it out of "## Open decisions" (when the last item moves out, delete the
heading) and do not ask it. One whose words do not match its numbered decision is not an
answer: ask that one. No such subsection: nothing answered. A line under "## Decisions"
outside that subsection, dated 2026-12-27 or later and naming a decision, may be my answer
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
hand. After /gh-pr-push, check the PR body says Closes #530 outside a code span. This line
writes the body to PR_BODY_EDIT.md in the git dir and prints it:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:530-consolidate-research-fdis-export-md-unde&state=open' --jq '.[0].number')" --jq '.body // ""' > "$F.new" && mv "$F.new" "$F" && cat "$F"
If that failed, run it again. If the body lacks it, add the line to that file, then send it back:
F="$(git rev-parse --absolute-git-dir)/PR_BODY_EDIT.md" && [ ! -e "$F.new" ] && [ -s "$F" ] && gh api -X PATCH "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:530-consolidate-research-fdis-export-md-unde&state=open' --jq '.[0].number')" -F body=@"$F" --jq .html_url
About 60 s after the push, read the PR's mergeable_state, which only
the single-PR read carries (the list's short form has none):
gh api "repos/NewGraphEnvironment/knowledge/pulls/$(gh api 'repos/NewGraphEnvironment/knowledge/pulls?head=NewGraphEnvironment:530-consolidate-research-fdis-export-md-unde&state=open' --jq '.[0].number')" --jq .mergeable_state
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

## Session 2026-12-27 (build)

- Resume checks passed; merged origin/main (615bfd1a)
- Phase 1 done: guard in the scratch folder (not committed); baseline 3,472 words, by section as the plan gives it; the
  citers of this file are the plan's list, plus `research/field_gradient.md`, `research/chinook_stream_size.md`,
  `data-raw/README.md`, `scripts/README.md`, `data/fdis_README.md` and `planning/backlog.md`; open issue #51 takes the
  size-class statement
- Phase 2 applied: 3,472 -> 2,993 words at 31e1393d, then read back (below)

### Statements deleted, with the home each has (for the review)

- Provenance: the supply was "for the 2021-22 channel-width and fish-density work" (`data/fdis_README.md`)
- Where it lives: what the extract prefix holds (`data/fdis_README.md`); what the manifest records (`scripts/0299`);
  which frozen scripts read `v2/` (`CLAUDE.md`)
- Contents: the 2020 files supply visits, effort and habitat (the file table); per-row tables would weight visits up to
  24x (follows from 2-24 rows); a row is a method x haul (`scripts/0230`); `0240` also writes the passes
- Counts by age: a `counts.csv` row's age code and length range are summed in the visit and pass tables
  (`scripts/0230`); the kinds of free-text code and "never guessed" (`data-raw/fdis_age_codes.R`)
- Known defects: the saved `Visit.sql` filters on fished length (`data/fdis_README.md`)
- Repeated surveys: the preference order, most measured fish then lowest id (`scripts/0230`)
- Hauls: a `visits.csv` row is meant to be one pass (said in Contents); the group definition, equal settings and clock
  times, and the reading by shape (`data-raw/fdis_split_hauls.R`)
- Placement: the two-snap call, unmapped / 999 / 6010 exclusions and why 1425 stays (`scripts/0230`); the 100 m flag
  and the two files holding it (`scripts/0240`)
- Site span: how `knw_fdis_span()` runs the length and that `fdis_sites` carries it since #231 (`scripts/0240`,
  `CLAUDE.md`); that `discharge_resolution.md` weighs this location error (that file cites the section)
- Gradient: the split by segment length and stream order (2026-10-30 log); `1bd35829`'s other two hashes, the
  `knw_tune_run()` branch definition and the `<=` rule (`data-raw/site_gradient_check.R`; the two hashes are in the
  2026-10-30 log's header; the pairs-above-0 rule is back, in the table's header);
  why CH is rearing-only and spawner evidence uses maturity and month (`scripts/0240`)
- Workbooks: the form's per-row repeat and how passes are summed (`R/fiss_visits.R`); the three seen-fish routes
  (`scripts/0250`, `R/fiss_nfc.R`; the file now points at `scripts/0250`); the fresh load's record count, newest date and schema

### Changed rather than deleted

- Effort sentinel 91 -> 88 sites; repeated-surveys log `_03` -> `_05`; fresh-load class logs `20261214_` -> `20261215_`
- Gradient: new lead sentence (full network unless minimal, limits published until 2026-11-04, where the plan said 11-13);
  the caught-or-not bullet now reads the minimal network and says the cut at a catch does not produce most of the gap; negative gradients give 24 on
  the minimal network

### Tightened sentences

Every other change is wording, one sentence at a time, in all sections but "What this adds": `git show --word-diff` of
the commit that carries this entry is the list.

### Read-back against the file at cd5d903 (word diff, every paragraph that lost a sentence)

- Restored, tightening had lost or bent the meaning: the FDIS expansion; "over passes"; "first row" (which table row is
  the yardstick); `PULL=TRUE`'s CSVs differ in md5 (not: lack md5s); "some surveys" loaded twice (the flat sentence
  claimed every match is merged, though 65 and 13 groups stay apart); "upstream of it" on the fished span; what the CH
  and char counts are for; the Atlas slope averaged over the segment; which negative gradients `knw_rule_in()` fails;
  the three seen-fish routes, as the plan words the pointer
- Trimmed to pay for them: the specification paragraph (its build moved into the gradient lead; the script and log are
  cited at the block's head), "(the script says how)" after the age codes, and tighter pointers in Where it lives, Hauls
  and Known defects
- Phase 3: header 105 words; `research/README.md` row updated; citers re-read, all still match (`CLAUDE.md`,
  `research/discharge_resolution.md`, `research/habitat_thresholds_tuned.md`, `research/field_gradient.md`,
  `scripts/0230`, `scripts/0240`, `data-raw/site_gradient_check.R`, `data-raw/README.md`)

### Measurement

3,472 -> 2,998 prose words, after code-check round 4 (limit 3,000, check OK, sections=0). The 2,950 ceiling is missed by 48 and the 2,850 aim by
148, leaving 2 words of headroom for #322 and #491 (#491 frees about 30 by removing the predates sentence). What held
it up: the named deletions reach about 3,270, and nothing further goes without dropping a finding.

### `/code-check branch`, rounds so far (2026-12-27)

- Round 1: four findings (a date taken from the plan unchecked, one claim overstating two logs, two lost words),
  fixed in dcef86a1. Round 2: five (a lost name, three broken references, a stale count), fixed in 50db90b8.
- Round 3 was asked for the mechanism behind both and an enumeration of every place it reaches; findings file
  `planning/active/review-round3.md`. Then: fix, commit, verdict (step 4b), tick, archive, PR.
- The summary-table finding in `research/field_gradient.md` (predates this branch) is now in #329's body.
- Round 3: six (dependents of deleted sentences), fixed in 2aeabfe3. Round 4, an enumeration: five more, two of them
  in sentences round 3 rewrote, fixed in fc9e7f80. Round 5, an enumeration of that delta: clean. 2,998 prose words.
