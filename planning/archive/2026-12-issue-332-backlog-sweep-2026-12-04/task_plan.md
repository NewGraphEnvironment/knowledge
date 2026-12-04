# Task: Backlog sweep 2026-12-04 (#332)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be
started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the
sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then
writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request
that closes this issue and the agreed closures when it merges.

Sweep: 4 moves, 4 batches, 0 closures, 83/84 placed

(The 84th of the frozen set is this issue, the sweep's own, which the file names only on its `**Verified:**` line.)

## Decided at the gate

Parked for the coordinator's plan gate: nobody approved this draft in its pane, and that gate never passes a sweep plan:
the owner's yes to this report is the go. Each line below is mechanism, decided in the plan (a promoted class). The
ordering of the new moves against open ones was the one open decision, answered below. The Plan review (`review-plan.md`) changed
several lines; each says so.

- **The five folds left open in batch 29 are two moves, not one.** #272's plan (2026-11-28) decided three PRs for batch
  29; the first merged (PR #293). Move 29 carries the second (#263, #266, #267) and move 30 the last (#264, #292), after
  move 29, in the order #272's plan set.
- **The fold batches leave `CLAUDE.md` out of Touches and name the files a fold does edit** (changed by the review).
  Each fold keeps every heading another file pins, so `CLAUDE.md` does not change (PR #293's folds left it alone). The
  batch text names the pinned headings. Touches gains `research/README.md` for all three research-file moves (its rows
  describe each file's sections, and PR #293 edited it), and batch 42 gains `data-raw/bayesian_alignment_check.R` (its
  `n_quotes` pin moves with any quote the fold removes) and `research/minimal_network_tuning.md` (it cites the
  thresholds file's first results section, which moves once the answer comes first).
- **#311 leaves the singles for batch 44**, with the three re-verifies the 2026-12-03 pass filed (#326, #327, #328), as
  that pass said it would. Batch 44 keeps the habitat-literature heading `research/bull_trout_life_history.md` cites, so
  moves 30 and 31 are tied only through `research/README.md` (review).
- **#329 is a single, not a waiting move.** Its body says to fold `research/field_gradient.md` after the gradient
  track's #320 and #322; a single that names the order blocks nothing.
- **#331 is named on the baselines track, not in a move.** It carries `track:baselines`, is a row of #139's members table,
  and writes chinook's rows into `inst/method/baselines.csv`, which #280 starts.
- **#333 is its own move (32), not folded back into move 18**, since a split piece joins a move other than its source.
  Its Touches is corrected by the review: a new `tests/testthat/test-bcfishobs_match.R` (the matcher has no test file),
  `scripts/0310-evidence-build.R` (it calls the matcher), `data-raw/README.md`, `NAMESPACE` and `_pkgdown.yml`;
  `R/fiss_visits.R` is only read. It waits on move 18 through `research/fdis_export.md`, `_pkgdown.yml` and
  `NAMESPACE`, not `0250`, which move 18's plan does not edit.
- **Batch 27 (move 18, in flight) gets the split note and the Touches its plan edits** (review). Its prose still
  described the workbook half, now #333; its Touches named `0220` and `0250`, which the plan does not edit, and missed
  `CLAUDE.md`, `scripts/README.md`, `_pkgdown.yml`, `inst/NOTICE.md` and the age-split files. So moves 13, 23, 25, 26, 27 and
  28, which edit those files, gain `18` in `waits on`. Moves 18 and 22 are both in flight and clash on `CLAUDE.md` and
  `scripts/README.md`: whichever merges second merges `main` in.
- **The tracks paragraph is corrected:** #276 merged in PR #325; #301 carries `track:habitat-map`, not `track:publish`;
  #76 was deleted (GitHub answers 410), so the two sentences naming it are reworded and it is recorded under
  `## Closed and transferred` (review); the gradient-track sentence naming `research/fdis_export.md`'s moves now says
  moves 18, 29 and 32, and that move 29's gate settles whether #322 or #266's fold goes first (review).
- **Models:** moves 29, 30 and 31 `sonnet` (doc and research-file edits with their checks in place); move 32 `opus`
  (multi-file code with real design choices: a new match by species, date and distance).
- **No closures.** No open issue's premise was disproved and none is superseded (the review spot-checked #130, #210,
  #239 and #290: none done). No new research issue: every file the research-file check flags has an open issue, or is
  carried by #211 and the pages it files (`bull_trout_tuned.md`, `chinook_rearing_tuned.md`, `grayling_rearing_tuned.md`).

- **The new research-file moves go ahead of open moves on the files they share** (open decision 1; the owner, "a (yes,
  new moves first)", issue body "Answered at the plan gate, 2026-12-04"). Moves 13, 23, 25 and 26 wait on 29, 30 and 31,
  move 27 on 29 and 32; among the new moves the order is 31, 29, 30, then 32 after 29.
- **Moves 18 and 22 merged after the park** (PRs #336 and #340, found at the resume): the `18` the draft added to
  `waits on` (moves 13, 23, 25 to 29 and 32) is dropped, since a ticked move orders nothing; batch 27 keeps its split note
  and its corrected Touches as the record of what move 18 edited.

- **Move 23 runs beside moves 29 to 31** (the owner, 2026-12-04, asked when code-check round 3 found it): move 23
  (#307) was free on `main`'s table and taken in flight at 14:42 UTC, before this pass's waits reached `main`. Its row
  drops 29, 30 and 31; it and those moves share only `research/README.md` rows, and whichever merges second merges
  `main` in. Move 32 waits on it (`CLAUDE.md`, `scripts/README.md`, added to batch 45 by round 3).

## The sweep's report

### Proposed closures

None.

### The moves and their batches

**Move 29, batch 42: research files folded, the second PR** (#263 `research/bayesian_alignment.md`, #266
`research/fdis_export.md`, #267 `research/habitat_thresholds_tuned.md`). Why here: the second of the three PRs #272's plan
decided; one research-file check, one quote check and one citation sweep over three files. Gate: whether
`research/habitat_thresholds_tuned.md` keeps each key's numbers until #211's generated pages (move 13) carry them; whether
#266's fold goes before or after the gradient track's #322, which also adds to `research/fdis_export.md`. Waits on moves 18
and 31. Model `sonnet`: doc edits with their checks in place. Lane I. Headless: — (it has a gate).

**Move 30, batch 43: research files folded, the last PR** (#264 `research/bull_trout_life_history.md`, #292
`research/grayling_life_history.md`). Why here: the last of #272's three PRs; both are quoted literature reviews, so one
`0280` quote check covers both. Gate: —. Waits on moves 29 and 31. Model `sonnet`. Lane T. Headless: likely.

**Move 31, batch 44: research files re-verified** (#311 `research/habitat_literature.md`, #326 `research/bt_spawning.md`,
#327 `research/habitat_weights.md`, #328 `research/ip_models.md`). Why here: four files past the research-file check's age
limit, each re-read against the rows, tables and `0280` logs it cites; one `0280` run, now that the gate passes (PR #316).
Gate: —. Waits on nothing. Model `sonnet`: well-specified re-reads with their checks in place. Lane U. Headless: likely.

**Move 32, batch 45: the workbook second source** (#333). Why here: split from #245 at move 18's gate; reads the
workbooks and the database's bcfishobs snapshot in one sitting on the database's host. Gate: the date and distance
tolerances of the match; whether the classes are a tracked table or a research file only; which new bcfishobs load the
class-3 rate is read against. Peer work: the baselines track's #281 also edits `0250`; link's open work on a table of its
own fish observations (records the provincial database lacks) could take the class-3 records, so the class table names
each record's source. Waits on moves 18 and 29. Model `opus`: multi-file code with real design choices. Lane I.
Headless: —.

Placed elsewhere: #329 a single (after the gradient track's #320 and #322); #331 on the baselines track after #323 (it
needs the register #280 starts).

### Ranked top three

1. **Move 31** (re-verify four research files): free now, waits on nothing, `sonnet`, likely headless.
2. **Move 29** (the second fold PR): next once moves 18 and 31 merge, ahead of moves 13 and 27 (the open decision).
3. **Move 32** (the workbook second source): the other half of #245, after moves 18 and 29.

No recurrence promotes anything this pass: the research-file flags recur, but each already has its issue in a move.

### The lanes the pass makes

`backlog_moves.sh lanes` over the draft, with batch 27's corrected Touches, prints a clash for every pair below. Each
pair is ordered in `waits on`, except moves 18 and 22, which are both in flight.

- New against new: 29 and 30, 29 and 31, 30 and 31 (`research/README.md`); 29 and 32 (`research/fdis_export.md`). The
  order is 31, 29, 30 and 29, 32.
- New against open: 18 against 29 and 32 (move 18 first); 13, 23, 25 and 26 against 29, 30 and 31 (`research/README.md`:
  the new moves first, the open decision); 27 against 29 (`research/bayesian_alignment.md`) and against 32 (`_pkgdown.yml`):
  the new moves first, the open decision.
- From batch 27's corrected Touches: 18 against 13, 23, 25, 26, 27 and 28 (`CLAUDE.md`, `scripts/README.md`,
  `inst/NOTICE.md`, `_pkgdown.yml`). Each of those gains `18`. 18 against 22: both in flight.

Rows that change: move 13 `10, 12, 18, 20, 22, 23, 29, 30, 31`; move 23 `18, 20, 22, 29, 30, 31`; move 25
`13, 18, 20, 22, 23, 24, 29, 30, 31`; move 26 `13, 18, 20, 22, 23, 25, 29, 30, 31`; move 27
`13, 18, 20, 22, 23, 25, 26, 29, 32`; move 28 `13, 18, 20, 22, 23, 25, 26, 27`. No `UNKNOWN`. After the pass
`backlog_moves.sh free` names #270 and #306 (both in flight) and move 31.

### Research issues proposed

None (see "No closures" above).

### Noticed, not this pass's

`CLAUDE.md` still names #76, now deleted, as where the unsettled terms live ("Terms not yet settled ... are #76"). The
sentence goes stale for whoever reads it; the next PR that edits that paragraph rewords it.

### Umbrella issues, as step 7 will file them

#### Move 29

Title: `Backlog move 29: research files folded, the second PR`

```markdown
**If we do it:** `research/bayesian_alignment.md`, `research/fdis_export.md` and `research/habitat_thresholds_tuned.md` each read as one statement of what is now known, under the research-file check's limits. **If we never do:** the three stay at 4,800, 4,500 and 7,300 words, with sections stacked by the issue or run that added them, and a reader assembles the current answer from parts written at different times.

Backlog move 29 in `planning/backlog.md`. It waits on move 18 (#270), which edits `research/fdis_export.md`, and on move 31, which edits `research/README.md`. Run `/planning-init <this issue>` once both have merged: one phase per batch, one PR. When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue naming move 29.

## Batch 42: Research files folded, the second PR

**Why here:** the second of the three PRs #272's plan decided on 2026-11-28 for batch 29 (the first, PR #293, folded four files); one research-file check, one quote check and one citation sweep over three files.

**Touches:** `research/bayesian_alignment.md`, `research/fdis_export.md`, `research/habitat_thresholds_tuned.md`, `data-raw/bayesian_alignment_check.R`, `research/minimal_network_tuning.md`, `research/README.md`. Each fold keeps every heading another file pins, so the citing files (`CLAUDE.md` among them) do not change: in `research/fdis_export.md` "Placement" (`CLAUDE.md`, `scripts/0230-fdis-load.R`) and "The site span" (`research/discharge_resolution.md`); in `research/habitat_thresholds_tuned.md` "Limits" (`research/bull_trout_tuned.md`, `research/chinook_rearing_tuned.md`) and the 1.96-SE table `tests/testthat/test-tune_repick.R` names; in `research/bayesian_alignment.md` "The steps", "The settings" and "Choices with no settings key", which `data-raw/bayesian_alignment_check.R` finds by heading. `research/minimal_network_tuning.md` cites the thresholds file's first results section, which moves once the answer comes first. #263's quotes are rechecked with the check script, whose `n_quotes` pin changes with any quote the fold removes. Each `research/README.md` row says what its folded file now covers. Move 27 (#312), whose batch 39 edits `research/bayesian_alignment.md`, and move 13 (#232), whose batch 20 moves the `research/chinook_rearing_tuned.md` the thresholds file describes, wait on this move.

**Decided at the gate:** three PRs, this the second (#272's plan, 2026-11-28). To decide: whether `research/habitat_thresholds_tuned.md` keeps each key's numbers until #211's generated pages (move 13) carry them; whether #266's fold goes before or after the gradient track's #322, which also adds to `research/fdis_export.md`.

| issue | title |
|---|---|
| #263 | research/bayesian_alignment.md: fold into one topic statement under the research-file check's limits |
| #266 | research/fdis_export.md: fold into one topic statement under the research-file check's limits |
| #267 | research/habitat_thresholds_tuned.md: fold into one topic statement under the research-file check's limits |
```

#### Move 30

Title: `Backlog move 30: research files folded, the last PR`

```markdown
**If we do it:** `research/bull_trout_life_history.md` and `research/grayling_life_history.md` each read as one statement of what the literature says, under the research-file check's limits, every quote still verbatim. **If we never do:** the two stay at 8,700 and 12,700 words, which the research-file check flags as logs.

Backlog move 30 in `planning/backlog.md`. It waits on move 29, as #272's plan ordered the folds, and on move 31, which edits `research/README.md`. Run `/planning-init <this issue>` once both have merged: one phase per batch, one PR. When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue naming move 30.

## Batch 43: Research files folded, the last PR

**Why here:** the last of the three PRs #272's plan decided for batch 29. Both files are literature reviews whose quotes `scripts/0280-literature-verify.R` checks through `QUOTED`, so one quote check covers both.

**Touches:** `research/bull_trout_life_history.md`, `research/grayling_life_history.md`, `research/README.md`. Every quote that stays stays verbatim and the prose around it shortens; the quote check is rerun. `research/bull_trout_life_history.md` cites `research/habitat_literature.md` by its heading "Bull trout: what the literature does and does not give", which move 31 keeps. Each `research/README.md` row says what its folded file now covers.

**Decided at the gate:** three PRs, this the last (#272's plan, 2026-11-28). Nothing left to decide.

| issue | title |
|---|---|
| #264 | research/bull_trout_life_history.md: fold into one topic statement under the research-file check's limits |
| #292 | research/grayling_life_history.md: fold into one topic statement under the research-file check's limits |
```

#### Move 31

Title: `Backlog move 31: research files re-verified`

```markdown
**If we do it:** `research/habitat_literature.md`, `research/bt_spawning.md`, `research/habitat_weights.md` and `research/ip_models.md` each say what they rest on today, with a current `**Verified:**` date. **If we never do:** the research-file check keeps flagging all four, and a reader takes readings from 2026-09-30 to 2026-10-02 for the current ones.

Backlog move 31 in `planning/backlog.md`. It waits on nothing; moves 13, 23, 25, 26, 29 and 30, which also edit `research/README.md`, wait on it. Run `/planning-init <this issue>`: one phase per batch, one PR. When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue naming move 31.

## Batch 44: Research files re-verified

**Why here:** four files past the research-file check's age limit, each re-read against what it cites, with one `0280` run now that the evidence gate passes again (PR #316).

**Touches:** `research/habitat_literature.md`, `research/bt_spawning.md`, `research/habitat_weights.md`, `research/ip_models.md`, `research/README.md`. Each is re-read against `data/literature_evidence.csv` (rows cited by data row, file line minus one), `data/ip_model_registry.csv`, the `0290` to `0293` tables (frozen on the published v2 visit tables) and the latest `0280` log; revised where it has moved, saying which build its figures are on. `research/habitat_literature.md` keeps its heading "Bull trout: what the literature does and does not give", which `research/bull_trout_life_history.md` cites. Each `research/README.md` row says what its file covers today (the habitat literature row still says CH and BT). `access_bt = 2` stays out of any evidence claim.

**Decided at the gate:** nothing to decide.

| issue | title |
|---|---|
| #311 | research/habitat_literature.md: re-verify against what it describes |
| #326 | research/bt_spawning.md: re-verify against what it describes |
| #327 | research/habitat_weights.md: re-verify against what it describes |
| #328 | research/ip_models.md: re-verify against what it describes |
```

#### Move 32

Title: `Backlog move 32: the workbook second source`

```markdown
**If we do it:** each Fish Data Submission workbook site × species × date is classed against bcfishobs (in the FDIS export, in bcfishobs only, or new), so the workbook years and methods the export lacks bring their catch, effort and fished span. **If we never do:** those records join bcfishobs as presence only, with no count, effort or span.

Backlog move 32 in `planning/backlog.md`. It waits on move 18 (#270), which edits `research/fdis_export.md`, `_pkgdown.yml` and `NAMESPACE`, and on move 29, which folds `research/fdis_export.md`. Run `/planning-init <this issue>` once both have merged: one phase per batch, one PR. When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue naming move 32.

## Batch 45: The workbook second source

**Why here:** split from #245 at move 18's gate (2026-12-03); it reads the workbooks and the database's bcfishobs snapshot in one sitting on the database's host.

**Touches:** `R/bcfishobs_match.R`, a new `tests/testthat/test-bcfishobs_match.R`, `scripts/0250-fiss-evidence.R`, `scripts/0310-evidence-build.R`, `research/fdis_export.md`, a new `data-raw/workbook_bcfishobs_class.R`, `data-raw/README.md`, `NAMESPACE`, `_pkgdown.yml`. `knw_bcfishobs_match()` matches by the FDIS collection id a workbook record lacks, so the workbook class needs a new match by species, date and distance on `bcfishobs.observations`; `scripts/0310-evidence-build.R` calls the matcher, so a change to its signature reaches it. Counts per class by year and species, deduped against FDIS as `0250` does. The workbooks are ignored and held on one machine. The baselines track's #281 also edits `0250`; link's open work on a table of its own fish observations (records the provincial database lacks) could take class-3 records, so the class table names each record's source. Move 27 (#312), whose batch 38 edits `_pkgdown.yml`, waits on this move.

**Decided at the gate:** a PR of its own, split from #245 (the owner, 2026-12-03). To decide: the date and distance tolerances of the match; whether the classes are a tracked table or a research file only; which new bcfishobs load the class-3 rate is read against.

| issue | title |
|---|---|
| #333 | Fish Data Submission workbooks as a second source beside bcfishobs (split from #245) |
```

### The placed count

Frozen set: 84 open issues (`findings.md`, `## Frozen set`). After the pass: 37 in batches of moves not yet ticked, 13
singles, 23 on tracks, 10 move umbrellas, 0 closed, 0 transferred, and this issue (the review recounted it). Placed this
pass after being left open in a ticked batch (batch 29, move 20): #263, #264, #266, #267, #292.

public repo: the file and the umbrella bodies will be scanned before writing.

## Phase 1: Write the pass (`/backlog-sweep` steps 0, 5 and 6)

- [x] `/backlog-sweep` step 0 again (`NWO`, `VIS`, `T`); write `findings.md`'s `## Frozen set` to `$GD/backlog_frozen.txt`
  every time, replacing whatever file is there (an earlier run's set must not stand), and refuse when that section is
  missing or empty
- [x] Before step 5, read `review-plan.md` once more and confirm each confirmed correction is in `findings.md`'s
  `## Draft of the pass` and the umbrella bodies above (the review's corrections are folded in at the park; this checks
  nothing was lost), and apply the owner's answer to `## Open decisions`: under no, flip the waits it names and give
  moves 8 and 29 their own edge
- [x] `/backlog-sweep` step 5: re-list, apply each `GO-CLOSED` / `GO-NEW` / `GO-MERGED` as a fact, then write
  `planning/backlog.md` from the draft in `findings.md`; run the coverage check with `SWEEP_ISSUE=332`
- [x] `/backlog-sweep` step 6: draft the four umbrella bodies above to `$GD/umbrella_<n>.md` after the go stamp, set
  `UMBRELLAS=4`, and run the public-repo scan over `planning/backlog.md` and every draft; reword any hit and show the owner
  a rewritten body before filing it

## Phase 2: File the umbrellas (`/backlog-sweep` step 7)

- [x] File the four umbrellas through `--body-file`, each the title and body above, changed only where the go changed them
- [x] Write the umbrella numbers into the Moves table, the Order table and the batch sections in place of the stand-ins
  (#9001 to #9004), and in the bodies' "move N" cross-references where they name an umbrella; run the tick check on a
  copy, the lanes check (every `CLASH` but 18 and 22 ordered in `waits on`), and the model check
- [x] No closures were proposed, so no closure comment is posted; were the owner to agree one, post its reason as a
  comment on its issue without closing it (the PR body closes it at the merge)

## Phase 3: Commit on this branch (`/backlog-sweep` step 8)

- [x] Run step 8's `prwaits` / `unwait` block (no move waits on a PR), then `/code-check` (run as `/code-check branch`
  after this commit, per the resume instruction, so its fixes land as follow-up commits)
- [x] Commit `planning/backlog.md` on this branch (never on `main`): `Backlog pass: 4 moves, 4 batches, 0 closures`; the
  pass's scratch under the git dir goes after the commit; push the branch

## Phase 4: Archive and open the PR

- [x] `/planning-archive`
- [ ] `/gh-pr-push`, the PR body carrying `Closes #332` outside any code span (and `Closes #<N>` for any closure the owner
  agrees)

## Validation

- [x] Tests pass (no code changes: the pass edits only `planning/backlog.md`)
- [x] `/code-check` clean (run as `/code-check branch`: five rounds, ended on an enumeration, `review-verdict.md`)
- [x] PWF checkboxes match landed work
- [x] `/planning-archive` on completion

How each change is proved: step 5's coverage check places every frozen issue but this one; step 6's scan reads the file
and the four bodies clean; step 7's tick check ticks every open move cleanly on a copy, and its lanes run prints no
`UNKNOWN` and no `CLASH` without an order but 18 and 22; `backlog_moves.sh next` names the next move as `/compact-prep`
will.
