# Task: Backlog sweep 2026-12-18 (#458)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be
started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). This plan is the sweep's
report (steps 0 to 4); the owner's yes to it is the go, and the build writes `planning/backlog.md`, files the umbrella
and research issues, and opens one pull request that closes this issue.

Sweep: 5 moves, 6 batches, 0 closures, 79/79 placed

(79 of the frozen 80 open issues; the 80th is this sweep's own issue, #458, named only on the pass's `**Verified:**`
line and exempt from the coverage check by number.)

## Decided at the gate

No pane gate: a `park review` dispatched by the coordinator, so the plan gate is the coordinator's, at the resume.
Mechanism decided here, each with one line of why:

- **Move 53's in-flight plan is not reopened for #447.** Both edit `scripts/0150-store.R`, but move 53 parked a
  reviewed plan on 2026-12-18; #447 becomes its own move, and whichever of the two merges second brings `main` in.
- **#1 gets a move of its own (move 59), not a seat in move 55.** Move 27's gate (the owner, 2026-12-17) split it out
  as "a move of its own", bringing its own script, bundle, article and sources.
- **#454 and #455 share move 55 with #442 and #444**, rather than standing alone: #455's westslope cutthroat row and
  the two evidence fixes share one `0280` run and one read of each row against its PDF, and the owner works the
  backlog in as few moves as possible. The cost: #442's one-line fix waits for move 27's merge (its pull request,
  PR #457, is open after eight review rounds).
- **Batch 46's Touches narrowed** from the whole `inst/vignette-data/` directory to the five bundles a promotion
  rewrites (`chinook_rearing.rds`, `method.rds` and the three `bulk_*.rds`; `data-raw/vignette_chinook.R`,
  `data-raw/vignette_method.R` and `data-raw/readme_figure.R` write them, and a promotion never rebuilds `cut_points*`),
  so move 8 no longer reads as clashing with move 59's new bundle.
- **#1 stays named in batch 38 as well**, untouched: move 27's open pull request edits that section's carry line to say
  #1 was left at its gate, and an edit here would conflict with it. Batch 79's `Members` sentence places #1.

## The report

### Proposed closures

None. Every ask of the seven new issues and of #1 is still open on `origin/main` 786f5290 (findings.md, "Premises").

### Moves and batches

Five new moves, 55 to 59, six new batches, 74 to 79. Move 55's umbrella is filed by the build (a stand-in, #9001, in
the draft); moves 56 to 59 are each one issue, their own umbrella, as moves 47 and 52 were.

| move | umbrella | batches | waits on | model, and the rubric clause that picked it |
|---|---|---|---|---|
| 55 | new (filed at step 7) | 74: evidence table, row 1027's note and the coho follow-ups (#442, #444); 75: articles after move 27 (#454, #455) | 27 | opus: multi-file code (the method bundle, the bibliography script, `0280`) with real choices |
| 56 | #449 | 76: `0220`'s stamp on the parser's own files (#449) | — | sonnet: a small fix with its test, the option the gate picks |
| 57 | #447 | 77: `0150` holds the PDF reader on build and update (#447) | — | sonnet: a few lines in one script |
| 58 | #448 | 78: low flow on segments (#448) | — | fable then opus: an open design choice that may become a request to wet; a routine build once chosen |
| 59 | #1 | 79: the planning-method article (#1) | 27 | opus: its plan was drafted and reviewed at move 27; the build is a public article, a bundle and a test |

- **Batch 74** (#442, #444). Why here: one `0280` run once every row of `data/literature_evidence.csv` has changed,
  each row read against its PDF first; batch 75's new row rides the same run. #442: data row 1027's note gives Q50's
  coefficient of variation as about 36 %, where the page prints 3 to 6 % across a line break. #444: the three coho works
  not read (searched for, filed through `0270 --collection coho` where found), Sandercock's relayed degree-day total as
  a `degree_days` row once the original is read, a research-only mode of `0280`, and its drafting notes. Gate: whether
  the works found are filed and the `coho` store updated and pushed in this move, with a person present, or left to a
  later store sitting. Headless: —.
- **Batch 75** (#454, #455). Why here: both were filed from move 27 and need its merged articles (`vignettes/tuning-outcomes.Rmd`
  exists only on its branch); one bibliography rerun and one method-bundle rebuild serve both. Split from move 27, they
  join another move. Gate: which `link` version the Bayesian-practice article cites (the tuning run's 0.78.1 or the full
  build's 0.78.2); the westslope cutthroat row's source. Headless: —.
- **Batch 76** (#449). Why here: it recurred since it was filed (the stamp on `main` moved again, to the merge of #365's
  branch, which touches no parser file). Gate: the issue's option 1 or option 2; option 2 edits
  `research/fdis_export.md`, so it would follow move 52. Headless: —.
- **Batch 77** (#447). Why here: one edit to `0150`'s build and update path, which no other open move but move 53
  edits. Gate: `0150` sets the constraint itself until cred holds the reader's version, or the command line keeps it.
  Headless: —.
- **Batch 78** (#448). Why here: the gauge table move 26 landed is the input either way. Gate: flag segments near a
  need here, or ask wet for a dry-year ratio by region; wet's monthly error is read first either way. Headless: —.
- **Batch 79** (#1). Why here: split from move 27 at its gate as a move of its own; it waits on move 27, which
  restructures the articles menu it joins. Gate: —. Headless: likely.

Other repos' open work on these subjects, in words: cred's open issue on the PDF reader's version (#447 is the local
half until it is done); wet's open issue on donor departures at ungauged sites and its open move on the departure
scripts (#448's second route would ask of them). No other repo's open work bears on batches 74 to 76 or 79.

### Ranked top three

1. Move 56 (#449): a recurrence. Its failure has happened again since it was filed, so it goes first.
2. Move 57 (#447): a build or update that omits one variable garbles two-column text and nothing reports it; the next
   store sitting (move 53's `fraser` update sets the variable by hand) is where it bites.
3. Move 55 (#442 first): a wrong number stands in a public table's note; it starts as soon as move 27 merges.

### Lanes the pass makes

From `backlog_moves.sh lanes` over the draft (findings.md, "Lanes"):

- Move 55 against move 27 and move 59 against move 27: ordered, each waits on move 27 (a real dependency: they need its
  merged articles and menu). Each row's `waits on` is `27`.
- Move 55 against move 8 (`inst/vignette-data/method.rds`), against move 49 (`tests/testthat/test-vignette-data.R`)
  and against move 59 (`data-raw/vignette_bib.R`); move 57 against move 53 (`scripts/0150-store.R`); move 59 against
  move 54 (`inst/NOTICE.md`): UNORDERED, a shared file and no wait; whichever merges second brings `main` in (for
  `method.rds`, a binary bundle, the second rebuilds it rather than merging bytes).
- Move 8 against moves 27 and 49: reprinted only because batch 46's Touches line now names the five bundles instead of
  the directory; the same pairs and order as before.
- No existing row's `waits on` changes. Lanes: 55 and 59 in lane R (after move 27), 56 in Y, 57 in W, 58 in Q.

Narrowed Touches line, batch 46 (move 8), its last two lines:

```
`data/tune/`, `data/compare/`, `inst/vignette-data/chinook_rearing.rds`, `inst/vignette-data/method.rds`,
`inst/vignette-data/bulk_context.rds`, `inst/vignette-data/bulk_segments.rds`, `inst/vignette-data/bulk_water.rds`,
`inst/method/settings.csv`
```

### Research issue to file (step 7), left for the next pass to place

Title: `research/flow_requirements.md: consolidate under the length limit`

Body:

```markdown
**If we do it:** `research/flow_requirements.md` is back under the research-file length limit, so a reader finds what
the flow needs are without reading a log of every move that touched it. **If we never do:** the research-file check
flags it at every pass, and each move that adds a finding to it makes it longer.

`research/flow_requirements.md` holds 3,026 prose words, over the 3,000-word limit, and the research-file check flags
it for length (`research_check.sh`, 2026-12-18). #412 re-verified it (PR #443, 2026-12-15); move 26's write-up of the
gauge table (#227, PR #450) added the pointers that took it over. Consolidate it: revise each statement in place,
delete what a later finding superseded, and keep each measurement's date and the issues it came from on its header
line. Its `research/README.md` row says what it covers today. The next `/backlog-sweep` places it.
```

### Umbrella to file (step 7): move 55

Title: `Backlog move 55: evidence rows and the coho follow-ups; the articles after move 27`

Body (step 6's scan reads it before it is filed):

```markdown
**If we do it:** data row 1027's note states what its page prints, the coho files gain the works and the degree-day
row they list as missing, the Bayesian-practice article's bibliography stops changing on every rerun, and the outcomes
article can say which half of a check failed and give westslope cutthroat rearing a cited sentence. **If we never do:**
a public table keeps a wrong coefficient of variation, each bibliography rerun is reverted by hand, and the outcomes
article keeps its coarser wording.

Move 55 of `planning/backlog.md`. Start it with `/planning-init <this issue>`: one phase per batch, one pull request.
When the plan finds that a batch, or one of its members, is more than one pull request's work, it carries the first
piece and files each other piece as its own issue naming move 55, and places it nowhere in the backlog file.

## Batch 74: Evidence table: row 1027's note, the coho follow-ups

**Why here:** one `0280` run once every row of `data/literature_evidence.csv` has changed, each new or edited row read
against its PDF first; batch 75's westslope cutthroat row rides the same run.

**Touches:** `data/literature_evidence.csv`, `data/coho_additions.csv`, `data/coho_members.csv`,
`scripts/0280-literature-verify.R`, `research/coho_rearing.md`; the instructions file's lines on `0280` and on drafting
rows.

**To decide at the plan gate:** whether the coho works found are filed and the `coho` store updated and pushed in this
move, with a person present, or left to a later store sitting.

| issue | title |
|---|---|
| #442 | literature_evidence.csv row 1027: the note's coefficient of variation reads 36 %, the page prints 3-6 % |
| #444 | Coho life history follow-ups: missing works, a degree-day row, and drafting notes |

## Batch 75: Articles after move 27

**Why here:** both were filed from move 27 and need its merged articles, so this move waits on move 27; one
bibliography rerun and one method-bundle rebuild serve both.

**Touches:** `data-raw/vignette_bib.R`, `vignettes/tuning-bayesian-practice.bib`, `vignettes/tuning-outcomes.Rmd`,
`data-raw/vignette_method.R`, `inst/vignette-data/method.rds`, `tests/testthat/test-vignette-data.R`,
`data/literature_evidence.csv`.

**To decide at the plan gate:** which `link` version the Bayesian-practice article cites (the tuning run's 0.78.1, or
the full build's 0.78.2, which its full-network discussion names); the westslope cutthroat row's source.

| issue | title |
|---|---|
| #454 | vignette_bib.R rewrites the Bayesian-practice bib's link version |
| #455 | Outcomes article: carry check values, and a WCT rearing literature row |
```

### Placed count

Frozen set: 80 open issues (re-listed 2026-12-18; the same 80 as step 1's list). Of them: #458, this sweep's own, exempt;
the eight this pass reads are placed in batches 74 to 79 (#1 also stays named in batch 38 until move 27's pull request
records it as left there); the other 71 are placed as before (open moves 8, 11, 27, 28, 44, 49 and 51 to 54 with their
members, the tracks, the singles). None is closed, transferred or left over. #1 is the one left open in a batch whose
move is about to tick (move 27's PR #457): placed this pass.

public repo: the file and the umbrella bodies will be scanned before writing.

### Where the pass writes in `planning/backlog.md`

The draft (findings.md, "Draft") adds: the 2026-12-18 `**Verified:**` block before "How to use this file"; Moves rows
55 to 59 after move 54's; Order rows 74 to 79 after row 73; batch sections 74 to 79 before `## Singles`; and batch 46's
narrowed Touches line. Nothing else changes.

## Phase 1: Rebuild the pass's inputs

- [ ] `/backlog-sweep` step 0 again (`NWO`, `VIS`, `T`); write `findings.md`'s `## Frozen set` to `$GD/backlog_frozen.txt`
  every time, replacing whatever file is there, and refuse when that section is missing or empty
- [ ] Rewrite `$GD/backlog_draft.md` from `findings.md`'s "Draft" section onto `origin/main` as it stands then (main may
  have moved: move 27's PR #457 edits row 27 and batch 38's carry line), after `git merge origin/main`

## Phase 2: Write the pass

- [ ] `/backlog-sweep` step 5 (re-list against the frozen set; apply each `GO-CLOSED`, `GO-NEW` and `GO-MERGED` as the
  step says; append the draft's additions to `planning/backlog.md`; the coverage check with `SWEEP_ISSUE=458`), then
  step 6 (draft `umbrella_55.md` from this plan's umbrella body after the go stamp, `UMBRELLAS=1`, and scan the file and
  the draft)

## Phase 3: File and comment

- [ ] Step 7: file move 55's umbrella and the research issue (the titles and bodies above, through `--body-file`); write
  the umbrella's number in place of #9001 in the Moves row, Order rows 74 and 75 and batch sections 74 and 75; run the
  tick check on a copy, the lanes and the model check. No closure to comment

## Phase 4: Commit on this branch

- [ ] Step 8 on this branch, never the default branch: `prwaits`/`unwait` for any move whose PR merged meanwhile, then
  commit `planning/backlog.md` ("Backlog pass: 5 moves, 6 batches, 0 closures") and push the branch
- [ ] `/code-check` after the last edit to `planning/backlog.md`

## Phase 5: Pull request

- [ ] `/planning-archive`, then `/gh-pr-push`, the PR body carrying `Closes #458` outside any code span (no agreed
  closures)

## Owed at the end (reported, done after merge)

- [ ] Mark #458's claim released by `/gh-pr-merge` step 9c once the PR has merged

## Validation

- [ ] Tests pass (no code changes; the backlog file's own checks: coverage, tick on a copy, lanes, model)
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification: step 5's coverage check reads every frozen issue placed (`SWEEP_ISSUE=458`); step 6's scan reads the file
and the umbrella draft clean; step 7's tick check ticks every open move cleanly on a copy, and `lanes` prints no
`UNKNOWN` and no clash the report did not name; `backlog_moves.sh next` names the first free move.
