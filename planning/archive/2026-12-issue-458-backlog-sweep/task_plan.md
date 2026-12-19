# Task: Backlog sweep 2026-12-18 (#458)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be
started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). This plan is the sweep's
report (steps 0 to 4); the owner's yes to it is the go, and the build writes `planning/backlog.md`, files the umbrella
and research issues, and opens one pull request that closes this issue.

Sweep: 6 moves, 6 batches, 0 closures, 79/79 placed

(79 of the frozen 80 open issues; the 80th is this sweep's own issue, #458, named only on the pass's `**Verified:**`
line and exempt from the coverage check by number.)

## Decided at the gate

No pane gate: a `park review` dispatched by the coordinator, so the plan gate is the coordinator's, at the resume.
Mechanism decided here, each with one line of why:

- **Move 53's in-flight plan is not reopened for #447.** Both edit `scripts/0150-store.R`, but move 53 parked a
  reviewed plan on 2026-12-18; #447 becomes its own move, and whichever of the two merges second brings `main` in.
- **#1 gets a move of its own (move 59), not a seat in move 55.** Move 27's gate (the owner, 2026-12-17) split it out
  as "a move of its own", bringing its own script, bundle, article and sources.
- **#442 and #444 (batch 74, move 55) and #454 and #455 (batch 75, move 60) are two moves**, not one (the Plan review,
  folded): move 27's pull request touches none of batch 74's files, so sharing a move would hold #442's one-line fix
  of a public table behind move 27's merge to save one `0280` run of about nine minutes. Put to the owner as decision
  1, answered (a) below.
- **Batch 46's Touches narrowed** from the whole `inst/vignette-data/` directory to the files a promotion rewrites:
  `scripts/0335-promote.R` reruns `0325`, `data-raw/vignette_chinook.R` (`chinook_rearing.rds`, `bulk_segments.rds`,
  `bulk_water.rds`), `data-raw/vignette_method.R` (`method.rds`), `data-raw/vignette_bib.R` (the articles'
  bibliographies), `data-raw/vignette_context.R` (`bulk_context.rds`) and `data-raw/readme_figure.R`
  (`man/figures/readme-bulk.png`), and never rebuilds `cut_points*`. So move 8 no longer reads as clashing with move
  59's new bundle, and does read as clashing with move 60 on the Bayesian-practice bibliography, which a promotion
  rewrites (#454's defect).
- **#1 stays named in batch 38 as well**, untouched: move 27's open pull request edits that section's carry line to say
  #1 was left at its gate, and an edit here would conflict with it. Batch 79's `Members` sentence places #1.

- **Decision 1, split the evidence fixes from the articles follow-ups: (a), two moves** (the owner, 2026-12-19, issue
  body's "Answered at the plan gate, 2026-12-19"). Move 55 (#442, #444) starts now; move 60 (#454, #455) waits on move
  27. The draft below already has this shape, so nothing changes.

## The report

### Proposed closures

None. Every ask of the seven new issues and of #1 is still open on `origin/main` 786f5290 (findings.md, "Premises").
The Plan review read each "if we never do" line again and found none that is nothing today.

### Moves and batches

Six new moves, 55 to 60, six new batches, 74 to 79. Moves 55 and 60 get umbrellas the build files (stand-ins #9001
and #9002 in the draft); moves 56 to 59 are each one issue, their own umbrella, as moves 47 and 52 were.

| move | umbrella | batches | waits on | model, and the rubric clause that picked it |
|---|---|---|---|---|
| 55 | new (filed at step 7) | 74: evidence table, row 1027's note and the coho follow-ups (#442, #444) | — | opus: `0280`'s new mode, rows read against their sources, and three research files |
| 56 | #449 | 76: `0220`'s stamp on the parser's own files (#449) | — | sonnet: a small fix with its test, the option the gate picks |
| 57 | #447 | 77: `0150` holds the PDF reader on build and update (#447) | — | sonnet: a few lines in one script |
| 58 | #448 | 78: low flow on segments (#448) | — | fable then opus: an open design choice that may become a request to wet; a routine build once chosen |
| 59 | #1 | 79: the planning-method article (#1) | 27 | opus: its plan was drafted and reviewed at move 27; the build is a public article, a bundle and a test |
| 60 | new (filed at step 7) | 75: articles after move 27 (#454, #455) | 27 | opus: multi-file code (the method bundle, the report helper, the bibliography script) with real choices |

- **Batch 74** (#442, #444; move 55). Why here: one `0280` run once every row of `data/literature_evidence.csv` has
  changed, each row read against its PDF first; move 60 appends a row too, neither waiting on the other. #442: data row 1027's note gives
  Q50's coefficient of variation as about 36 %, where the page prints 3 to 6 % across a line break. #444: Brett 1952 and
  Konecki et al. 1995 (and Pess et al. 2002, which no coho file names) searched for and filed through `0270 --collection
  coho` where found; Sandercock's relayed total as a numeric `degree_days` row once the original is read, which makes a
  sentence of `research/coho_incubation.md` and one of `research/thermal_requirements.md` false, so both change; a
  research-only mode of `0280`; its drafting notes. Gate: whether the works found are filed and the `coho` store
  updated and pushed in this move, with a person present, or left to a later store sitting. Headless: —.
- **Batch 75** (#454, #455; move 60). Why here: both were filed from move 27 and need its merged articles
  (`vignettes/tuning-outcomes.Rmd` exists only on its branch, and the bundle's outcomes come from the report helper it
  edits); one bibliography rerun, one method-bundle rebuild and one regeneration of the tuning pages serve both. Split from move 27, they join another move.
  Best landed before move 8's promotion, which reruns the bibliography script (an order of preference, not a wait).
  Gate: which `link` version the Bayesian-practice article cites (the tuning run's 0.78.1 or the full build's 0.78.2);
  if no source states a westslope cutthroat rearing gradient or stream size, whether that section keeps no life-history
  sentence or cites a source from outside the region. Headless: —.
- **Batch 76** (#449; move 56). Why here: it recurred since it was filed (the stamp on `main` moved again, to the merge
  of #365's branch, which touches no parser file). Gate: whether the committed group GeoPackages match a rerun byte for
  byte (option 1) or are documented to match only at their stamp commit (option 2, which edits
  `research/fdis_export.md` and so follows move 52); whether the five groups' committed GeoPackages are rewritten at the
  new stamp (stored data). Headless: —.
- **Batch 77** (#447; move 57). Why here: one edit to `0150`'s build and update path, which no other open move but move
  53 edits. Gate: a store build that forgets the setting garbles two-column PDFs with no warning; fix that here now, or
  leave it to the command line until cred holds the reader's version. Headless: —.
- **Batch 78** (#448; move 58). Why here: the gauge table move 26 landed is the input either way. Gate: flag segments
  near a need here, or ask wet for a dry-year ratio by region; wet's monthly error is read first either way.
  Headless: —.
- **Batch 79** (#1; move 59). Why here: split from move 27 at its gate as a move of its own; it waits on move 27, which
  restructures the articles menu it joins. Gate: —. Headless: likely.

Other repos' open work on these subjects, in words: cred's open issue on the PDF reader's version (#447 is the local
half until it is done); wet's open issue on donor departures at ungauged sites and its open move on the departure
scripts (#448's second route would ask of them). No other repo's open work bears on batches 74 to 76 or 79.

### Ranked top three

1. Move 56 (#449): a recurrence. Its failure has happened again since it was filed, and move 27's merge, which edits
   `R/tuning_report.R`, will move the stamp once more.
2. Move 55 (#442 first): a wrong number stands in a public table's note, and nothing holds the move back.
3. Move 57 (#447): a build or update that omits one variable garbles two-column text and nothing reports it; the next
   store update that is not run from the documented command (move 55's possible `coho` update among them) is where it
   bites.

### Lanes the pass makes

From `backlog_moves.sh lanes` over the draft (findings.md, "Lanes"):

- Moves 59 and 60 against move 27: ordered, each waits on move 27 (a real dependency: they need its merged articles,
  menu and report helper). Each row's `waits on` is `27`.
- UNORDERED, a shared file and no wait, whichever merges second bringing `main` in: move 60 against move 8 (the method
  bundle and two bibliographies; a promotion rebuilds them, so move 60 is best landed first), against move 44 and move
  49 (`R/tuning_report.R`, its test, `research/tuning/`; both edit across the generated pages), against move 55
  (`data/literature_evidence.csv`, appended rows) and against move 59 (`data-raw/vignette_bib.R`, the bundle test);
  move 55 against move 51 (`research/thermal_requirements.md`: one sentence here, a re-verify there); move 57 against
  move 53 (`scripts/0150-store.R`); move 59 against move 49 (the bundle test, `data-raw/README.md`) and move 54
  (`inst/NOTICE.md`). For a binary bundle (`method.rds`) the second to merge rebuilds it rather than merging bytes.
- Move 8 against move 44 (`research/tuning/`, UNORDERED): new with code-check round 1, which added `research/tuning/`
  to batch 46's line, since a promotion regenerates the tuning pages; no wait.
- Move 8 against moves 27 and 49: reprinted because batch 46's Touches line now names files instead of the directory;
  the same pairs and order as before.
- No existing row's `waits on` changes. Lanes: 59 and 60 in lane R (after move 27), 55 in a new lane AD, 56 in Y, 57 in
  W, 58 in Q.

Narrowed Touches line, batch 46 (move 8), replacing its last line:

```
`data/tune/`, `data/compare/`, `inst/vignette-data/chinook_rearing.rds`, `inst/vignette-data/method.rds`,
`inst/vignette-data/bulk_context.rds`, `inst/vignette-data/bulk_segments.rds`, `inst/vignette-data/bulk_water.rds`,
`man/figures/readme-bulk.png`, `vignettes/tuning-chinook-rearing.bib`, `vignettes/tuning-method.bib`,
`vignettes/tuning-stream-splits.bib`, `vignettes/tuning-bayesian-practice.bib`, `vignettes/tuning-outcomes.bib`,
`inst/method/settings.csv`, `research/tuning/`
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

### Umbrellas to file (step 7): moves 55 and 60

Move 55's title: `Backlog move 55: evidence rows, row 1027's note and the coho follow-ups`

Body (step 6's scan reads it before it is filed):

```markdown
**If we do it:** data row 1027's note states what its page prints, and the coho files gain the works and the
degree-day row they list as missing, with `0280` able to check a research file alone. **If we never do:** a public
table keeps a wrong coefficient of variation, the coho files keep listing those works as not read, and each drafting
round checks its quotes through stub tables.

Move 55 of `planning/backlog.md`. Start it with `/planning-init <this issue>`: one phase per batch, one pull request.
When the plan finds that a batch, or one of its members, is more than one pull request's work, it carries the first
piece and files each other piece as its own issue naming move 55, and places it nowhere in the backlog file.

## Batch 74: Evidence table: row 1027's note, the coho follow-ups

**Why here:** one `0280` run once every row of `data/literature_evidence.csv` has changed, each new or edited row read
against its PDF first. Move 60 appends a row to the evidence table too; neither needs the other's, so this move waits
on none, and whichever merges second brings `main` in and renumbers its new rows and their citations.

**Touches:** `data/literature_evidence.csv`, `data/coho_additions.csv`, `data/coho_members.csv`,
`scripts/0280-literature-verify.R`, `research/coho_rearing.md`, `research/coho_incubation.md`, `research/coho_spawning.md`,
`research/thermal_requirements.md`; the instructions file's and `scripts/README.md`'s lines on `0280` and on drafting
rows. Move 51 re-verifies `research/thermal_requirements.md`: whichever merges second brings `main` in.

**To decide at the plan gate:** whether the coho works found are filed and the `coho` store updated and pushed in this
move, with a person present, or left to a later store sitting.

| issue | title |
|---|---|
| #442 | literature_evidence.csv row 1027: the note's coefficient of variation reads 36 %, the page prints 3-6 % |
| #444 | Coho life history follow-ups: missing works, a degree-day row, and drafting notes |
```

Move 60's title: `Backlog move 60: the articles after move 27`

Body:

```markdown
**If we do it:** the Bayesian-practice article's bibliography stops changing on every rerun of the bibliography
script, and the outcomes article can say which half of a check failed and give westslope cutthroat rearing a cited
sentence. **If we never do:** each bibliography rerun is reverted by hand, and the outcomes article keeps its coarser
wording.

Move 60 of `planning/backlog.md`. Start it with `/planning-init <this issue>` once move 27 has merged: one phase per
batch, one pull request. When the plan finds that a batch, or one of its members, is more than one pull request's
work, it carries the first piece and files each other piece as its own issue naming move 60, and places it nowhere in
the backlog file.

## Batch 75: Articles after move 27

**Why here:** both were filed from move 27 and need its merged articles and report helper, so this move waits on move
27; one bibliography rerun, one method-bundle rebuild and one regeneration of the tuning pages serve both. A promotion reruns the bibliography script, so
this move is best landed before move 8's promotion. Move 55 appends rows to the evidence table too: whichever merges
second brings `main` in and renumbers its new rows and their citations.

**Touches:** `data-raw/vignette_bib.R`, `vignettes/tuning-bayesian-practice.bib`, `vignettes/tuning-outcomes.Rmd`,
`vignettes/tuning-outcomes.bib`, `data-raw/vignette_method.R`, `inst/vignette-data/method.rds`,
`tests/testthat/test-vignette-data.R`, `R/tuning_report.R`, `tests/testthat/test-tuning-report.R`,
`research/tuning/`, `data/literature_evidence.csv`.

**To decide at the plan gate:** which `link` version the Bayesian-practice article cites (the tuning run's 0.78.1, or
the full build's 0.78.2, which its full-network discussion names); if no source states a westslope cutthroat rearing
gradient or stream size, whether that section keeps no life-history sentence or cites a source from outside the
region.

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
55 to 60 after move 54's; Order rows 74 to 79 after row 73; batch sections 74 to 79 before `## Singles`; and batch 46's
narrowed Touches line. Nothing else changes.

## Phase 1: Rebuild the pass's inputs

- [x] `/backlog-sweep` step 0 again (`NWO`, `VIS`, `T`); write `findings.md`'s `## Frozen set` to `$GD/backlog_frozen.txt`
  every time, replacing whatever file is there, and refuse when that section is missing or empty
- [x] Read the owner's answers first (the issue body's last `### Answered at the plan gate`), record them in this plan
  and move them out of `## Open decisions`. On (b) to decision 1, or any regrouping the owner asks for, change the
  draft, the umbrella titles and bodies and the `Sweep:` counts, and show what changed before step 7 files anything
- [x] `git merge origin/main`. If move 27's pull request (PR #457) has merged, read its final diff of
  `planning/backlog.md`, `data-raw/vignette_bib.R`, `data-raw/vignette_method.R` and `R/tuning_report.R`, and the bodies
  of #1, #454 and #455 again, and bring batches 75 and 79 to them; step 5's re-list catches state, not body edits
- [x] Rewrite `$GD/backlog_draft.md` from `findings.md`'s "Draft" section onto `planning/backlog.md` as it then stands
  (move 27's PR edits row 27 and batch 38's carry line), and run step 4's lanes block over it: a clash the report did not
  name is shown before writing

## Phase 2: Write the pass

- [x] `/backlog-sweep` step 5 (re-list against the frozen set; apply each `GO-CLOSED`, `GO-NEW` and `GO-MERGED` as the
  step says; append the draft's additions and batch 46's narrowed line to `planning/backlog.md`; the coverage check with
  `SWEEP_ISSUE=458`)
- [x] Step 6: after the go stamp, draft `umbrella_55.md` and `umbrella_60.md` from this plan's bodies (`UMBRELLAS=2`) and
  the research issue's body as `research_issue.md` beside them; scan `planning/backlog.md`, both umbrellas and the
  research body (add `research_issue.md` to the scan's file list), and rewrite any hit in words

## Phase 3: File

- [x] Step 7: file moves 55's and 60's umbrellas and the research issue (the titles and bodies above, through
  `--body-file`); write the umbrella numbers in place of #9001 and #9002 in the Moves rows, Order rows 74 and 75 and
  batch sections 74 and 75; run the tick check on a copy, the lanes and the model check (`tick` and `unwait` always
  given a copy's path). No closure to comment

## Phase 4: Review and commit on this branch

- [x] Step 8's `prwaits`/`unwait` for any move whose PR merged meanwhile
- [x] `/code-check` on the staged `planning/backlog.md`, then commit it ("Backlog pass: 6 moves, 6 batches, 0
  closures") on this branch, never the default branch, and push the branch

## Phase 5: Pull request

- [ ] `/planning-archive`, then `/gh-pr-push`, the PR body carrying `Closes #458` outside any code span (no agreed
  closures)

## Owed at the end (reported, done after merge)

- [ ] Mark #458's claim released by `/gh-pr-merge` step 9c once the PR has merged

## Validation

- [x] Tests pass (no code changes; the backlog file's own checks: coverage, tick on a copy, lanes, model)
- [x] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification: step 5's coverage check reads every frozen issue placed (`SWEEP_ISSUE=458`); step 6's scan reads the file
and the umbrella draft clean; step 7's tick check ticks every open move cleanly on a copy, and `lanes` prints no
`UNKNOWN` and no clash the report did not name; `backlog_moves.sh next` names the first free move.
