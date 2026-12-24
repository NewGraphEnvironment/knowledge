# Task: Backlog sweep 2026-12-22 (#507)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be
started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work: this plan is the sweep's report (`/backlog-sweep` steps 0 to 4). The owner's yes,
or the coordinator's plan gate where the report counts no closure, is the go; the build then writes
`planning/backlog.md`, files the umbrella issues and opens one pull request that closes this issue.

Sweep: 6 moves, 7 batches, 0 closures, 83/83 placed

## Decided at the gate

Drafted with no plan gate in this pane (parked for the coordinator's plan gate, 2026-12-22). Mechanism decided in the
plan, each with its reason:

- **No new issue joins a move open before this pass.** Moves 54, 55, 60, 62, 63 and 64 each had an open pull
  request (move 60's, PR #480, merged while this plan was reviewed), move 49 waits on the retune, and moves 11, 44 and 65 are waiting.
- **An issue found or split off by a move goes to another move:** #486 (from 60), #492 and #493 (55), #498 (61),
  #487 (58), #499 (62), #496 (63), #506 (54).
- **The evidence gate's changes and the evidence rows share one move (66).** One full `0280` run checks both. #487's two
  documentation items ride with its third, which edits two evidence notes.
- **The Zotero issues share one move (67) in two batches.** Batch 86 (#482, duplicate records) comes second because its
  size is not known until its list is read, so the plan can split it without holding up the wrong document (#477).
- **#277 leaves the singles for move 69.** Every move it was ordered after has merged, and like #499 it changes what the
  evidence build reads, so one build carries both.
- **Move 69 waits on #219's `knowledge/fdis/v3` upload** (Plan review's blocker). The owner put that upload first, from the
  published build (2026-12-22), and #301's parked build runs it. A changed load merged before it would publish the old
  site effort beside new pass tables, and no check compares the two. #301's build also corrects the three places in the
  backlog file, and #491's body, that still hold the upload's route open, so this pass leaves them to it.
- **Move 65 (the retune, waiting) now also waits on moves 68 and 69:** its scoring runs on the workers #496 fixes, and
  its evidence build carries what #499 and #277 change.
- **A person is present for move 67's live library writes and store pushes,** as for batches 58 and 73 (Plan review).
- **#505 is a single:** nothing can start until the lab's 2026 results are in.
- **#64 and #90 stay open, read ask by ask** as the last pass asked: what is left of each is the four pages of #426 to
  #429, the figures (#398) and the per-key bundle (#414), all open.
- **One-issue moves 68, 70 and 71 are their own umbrellas;** umbrellas are filed for moves 66, 67 and 69.
- **The pass's edits are a script**, `planning/active/backlog_pass.py`, which wrote the draft the lanes check read and
  refuses if any text it edits has moved.

- **At the go (2026-12-23):** moves 54 and 60 had merged (PRs #508 and #480), so #285, #289, #453, #454, #455 and #466
  are written as closed, moves 70 and 71 are free, and the sentences below that say either move is open hold for the
  report's date only. `knowledge/fdis/v3` was not up yet, so move 69 stays waiting. #509 is left for the next pass.

## The report

### Proposed closures

None. Every unplaced issue has an open ask on `origin/main` (`findings.md`, "What the pass measured").

### Moves and batches

| move | umbrella | batch | members | gate | model, and why |
|---|---|---|---|---|---|
| 66 | new | 84: the evidence gate's number words, replaced PDFs and CI tests, with the evidence rows and notes one run checks | #486, #498, #492, #493, #487 | — | opus: code every evidence row passes through, and rows judged against their sources |
| 67 | new | 85: the central Zotero library's wrong document, unfiled items, lower-case title and profile lookup | #477, #483, #484, #495 | a person present for the live writes and pushes | opus: writes to the shared library and two store pushes |
| 67 | new | 86: duplicate central records merged | #482 | which duplicates are merged; a person present | opus, as batch 85 |
| 68 | #496 | 87: the scorer's parallel workers run the checkout's code | #496 | if a published run's installed version cannot be shown: rescore it, or leave it to move 65 | opus: how R resolves a function on a worker, and which past checks relied on it |
| 69 | new | 88: FDIS hauls entered once per species, and unidentified-fish codes | #499, #277 | whether such a haul's effort is counted once, and its rows become one pass; #277's three questions | opus: a change to what the evidence build reads |
| 70 | #500 | 89: short habitat definitions in the article tables, through chef | #500 | — | opus: a table design read at two widths, on a package not yet used in an article here |
| 71 | #506 | 90: the rule for adding a watershed group to link's coho range | #506 | which of its three options, the rule's scope, and whether the Willow waits for the 2026 eDNA | opus: a rule another package applies |

Why each is here:

- **Batch 84:** one full `0280` run, its logs committed, serves the gate's changes and every row read against its PDF.
  It waits on move 55, whose pull request adds the research-only mode #493 runs.
- **Batch 85:** #477 is the one that matters most: a central record, and the `peace` store, hold the wrong document
  under a report's name. One sitting of library writes, one triage rerun, one push per store. Open now.
- **Batch 86:** 22 DOIs and 82 title-and-year pairs sit on more than one central record (counted 2026-12-22; the lists
  overlap and some pairs are different works).
- **Batch 87:** met again while proving #474, whose move had to install its branch to test it. The published run was
  scored on 14 workers, so the plan accounts for it too. Open now.
- **Batch 88:** #499 is 67 visits, 0.2 % of the summed fishing time and about 0.1 % of the fished area, which the tuning
  reads; #277 stops a catch of "fish" counting as an absence of brook trout or mountain whitefish. **Waiting** on the
  `knowledge/fdis/v3` upload.
- **Batch 89:** the outcomes article's main table, short enough to compare species down the page. It waits on move 60,
  whose pull request merged on 2026-12-22, so it is free once that move is ticked.
- **Batch 90:** the owner's decision on records move 54 judges, so it waits on move 54.

The `## Order` table's `headless` cell reads `likely` for batches 84 and 89, `—` for the others.

**Tracks:** the paragraph records #462 done (PR #469), so #464 no longer waits on it. No issue joins or leaves a track.

### Ranked top three

1. **Move 68 (#496):** a recurrence. A parallel run from a branch can test the wrong code and report no difference, and
   the retune scores that way.
2. **Move 67:** its first batch corrects a record that returns the wrong document (#477).
3. **Move 70 (#500):** the outcomes article's main table is the one readers meet first, and it is free as soon as move
   60 is ticked.

### Lanes the pass makes

Eleven new `CLASH` pairs, each a shared file. Ordered by a real dependency: 54–71 (71 needs the records 54 judges),
55–66 (66 needs 55's research-only mode), 60–70 (70 rebuilds the table 60 edits) and 65–68 (65's scoring needs 68's
fix). `UNORDERED`, so whichever merges second brings `main` in: 54–66 (`scripts/README.md`), 60–66
(`data/literature_evidence.csv`), 62–69 (`research/fdis_export.md`, `scripts/0230-fdis-load.R`), 63–65
(`research/bayesian_alignment.md` and its article), 63–68 (`R/tune_score.R`, its test, `research/bayesian_alignment.md`),
64–66 (`data-raw/public_sweep.py`) and 65–70 (two articles). The pairs with move 60 end when it is ticked. One existing
row changes its `waits on`: move 65, to 68 and 69 (69's changes alter what the evidence build
reads; from code-check round 2 the two also share the methodology bundle, a twelfth pair, ordered). Two older Touches lines are widened to what their open pull requests edit: batches 81 and 82. Lanes: 66 AD,
67 W, 68 AF, 69 Y, 70 R, 71 P.

### Research issues

None: the research-file check flagged three files, each carried by an open issue (#329, #467, #427).

### Umbrella drafts

Filed at step 7 with these titles and bodies, through `--body-file`.

#### Move 66

Title: `Backlog move 66: the evidence gate's number words, replaced PDFs and CI tests, with the rows one run checks`

```markdown
**If we do it:** the evidence gate says when it reads an out-of-date PDF, verifies a range written from "zero", and runs
its PDF tests in CI, and the coho and chinook temperature rows that rest on reviews are read against the originals now
held, one of them as its abstract. **If we never do:** a quote can pass against a file since replaced, those rows stand
on restatements nobody checked, and `research/coho_spawning.md` keeps a review's return dates where the study gives
others.

Move 66 of `planning/backlog.md`, after move 55 (#465), whose pull request adds the research-only mode #493 runs. Start
it with `/planning-init <this issue>`: one phase per batch, one pull request. When the plan finds that a batch, or one
of its members, is more than one pull request's work, it carries the first piece and files each other piece as its own
issue naming move 66, and places it nowhere in the backlog file.

## Batch 84: The evidence gate's number words, replaced PDFs and CI tests, with the rows one run checks

**Why here:** one full `0280` run, its logs committed, serves the gate's changes and every row read against its PDF.
Move 64 edits the public sweep: whichever merges second brings `main` in.

**Touches:** `scripts/0280-literature-verify.R`, `R/literature_verify.R`, `tests/testthat/test-literature_verify.R`,
`data/literature_evidence.csv`, `research/coho_spawning.md`, `research/thermal_requirements.md`,
`data-raw/public_sweep.py`, `scripts/README.md`, `.github/workflows/R-CMD-check.yaml`, and the instructions file's lines
on the public sweep.

**To decide at the plan gate:** nothing for the owner. The shared check workflow sends a package that needs a system
library to a workflow of its own, so the change for `pdftotext` is here. None of the 13 rows whose quote holds "zero"
has a 0 for its value, so the logs before and after #486's change are its proof.

| issue | title |
|---|---|
| #486 | 0280 reads no 'zero' among its number words |
| #498 | 0280 reads a replaced PDF's old copy without saying so, and its PDF tests skip in CI |
| #492 | Coho temperature rows relaying Brett 1952 and Konecki et al. 1995: read against the originals |
| #493 | coho_spawning.md: the Big Qualicum return timing against Fraser et al. 1983 |
| #487 | Public sweep's modes, window_low_flow.R in the run order, and the 9-of-13 count in two evidence notes |
```

#### Move 67

Title: `Backlog move 67: the central Zotero library's wrong document, unfiled items and duplicate records`

```markdown
**If we do it:** the Missinka River inventory's record holds that report, the fish passage methods items sit in the
collections their subject belongs to, and the duplicate records the owner agrees to are merged. **If we never do:** a search of the `peace`
store returns a lake inventory under the river report's name, and a citation key can name the copy without the PDF.

Move 67 of `planning/backlog.md`. Start it with `/planning-init <this issue>`: one phase per batch, one pull request.
When the plan finds that a batch, or one of its members, is more than one pull request's work, it carries the first
piece and files each other piece as its own issue naming move 67, and places it nowhere in the backlog file.

## Batch 85: The central Zotero library: a wrong document, items to file, a title and a profile lookup

**Why here:** one sitting of writes to the group library: both batches' writes first, then one sync, one rerun of the
library triage and one push per store. If batch 86 is split off, `peace` and `habitat_modelling` are pushed alone.

**Touches:** `data/zotero_attachment_verdicts.csv`, `data/zotero_library_merges.csv`, `data/zotero_library_triage.csv`,
`data/peace_members.csv`, `scripts/0270-habitat-collection-build.py`, `vignettes/planning-method.bib`,
`research/zotero_libraries.md`.

**To decide at the plan gate:** nothing of the work's own; a person is present for the live library writes and each store
push.

| issue | title |
|---|---|
| #477 | Put the Missinka River inventory report on its central record (backlog move 28) |
| #483 | File the personal library's fish passage methods items and one chinook document in their subject collections |
| #484 | base_attachment_path() reads whichever Zotero profile a glob returns first |
| #495 | Hooft (2015) title prints in lower case in the planning-method article's references |

## Batch 86: Duplicate central Zotero records merged

**Why here:** one triage rerun and one push per store serve it and batch 85. On 2026-12-22, 22 DOIs and
82 title-and-year pairs sat on more than one central record; the lists overlap and some pairs are different works.

**Touches:** `data/zotero_attachment_verdicts.csv`, `data/zotero_library_triage.csv`, `data/zotero_key_map.csv`,
`research/zotero_libraries.md`, and the members list of each store that held a trashed key.

**To decide at the plan gate:** which duplicates are merged: only those a cited key, a store or the triage meets, or
every pair the reviewed list confirms. A person is present, as for batch 85.

| issue | title |
|---|---|
| #482 | Merge duplicate central Zotero records of one work |
```

#### Move 69

Title: `Backlog move 69: FDIS hauls entered once per species, and unidentified-fish codes (waiting)`

```markdown
**If we do it:** a site visit's fishing effort counts each haul once, and a catch of unidentified fish no longer counts
as an absence of brook trout or mountain whitefish. **If we never do:** up to 67 visits may carry too much effort, and
anyone reading those two species from the code table counts absences nobody recorded.

Move 69 of `planning/backlog.md`, **waiting** on #219's `knowledge/fdis/v3` upload, which goes up first from the published
build (decided 2026-12-22): a change to the load merged before it would publish old effort beside new passes. Move 65
(#491), the retune, waits on this move, since its evidence build carries both changes. Start it with
`/planning-init <this issue>` once the upload is up: one phase per batch, one pull request. When the plan finds that a
batch, or one of its members, is more than one pull request's work, it carries the first piece and files each other
piece as its own issue naming move 69, and places it nowhere in the backlog file.

## Batch 88: FDIS hauls entered once per species, and unidentified-fish codes

**Why here:** both change what the evidence build reads, and both are stated in `research/fdis_export.md`. The tuning
reads fished area, which repeats on the same rows in 59 of the 67 visits (about 0.1 % of all area fished). A visit's
effort and the species it blocks sit in the placed site table, which a full rerun of the load does not reproduce (#246),
so the plan says how a change reaches that table without moving a placement, and where the corrected table is kept for
move 65. The methodology bundle pins the species-code table's md5, and its script refuses any
site table but the published build's, so the bundle is rebuilt with the published site table in place, before a corrected one takes
that path. The gradient track's #322 adds to that research file: whichever merges second brings `main` in.

**Touches:** `scripts/0230-fdis-load.R`, `R/fdis_passes.R`, `tests/testthat/test-fdis_passes.R`,
`data/fdis_species_codes.csv`, `R/fdis_species.R`, `tests/testthat/test-fdis_species.R`, `research/fdis_export.md`,
`inst/vignette-data/method.rds`, and, if brook trout joins `char`, `data/fdis_evidence.csv`, `data/fdis_maturity_check.csv`, `data/fdis_summary_ch_bt.csv` and
`data/fiss_evidence.csv`.

**To decide at the plan gate:** whether a haul entered once per species has its effort counted once, after the 67 visits
are read, and whether its rows become one pass; whether "could be anything" blocks every fish species or a list; whether brook trout joins group `char`, which
would hide bull trout absences and count brook trout as char in the evidence tables; whether the bull trout rule holds
for Dolly Varden too.

| issue | title |
|---|---|
| #499 | FDIS: some visits' rows look like one haul entered once per species, so their summed effort may be too high |
| #277 | Code table: let an unidentified-fish code block brook trout and mountain whitefish absences |
```

### Placed count

83 frozen, 83 placed: 13 singles (#505 new, #277 gone to move 69), 27 on tracks (25 with a track's label, and #241 and
#242, named in the timing track's text), 40 in moves (34 members and 6 umbrellas that are not members), 2 (#64, #90)
placed through open batches 63 and 68, which carry part of what is left of them, and #507, this pass's own issue, which
its pull request closes. No issue was left open in a ticked batch.

public repo: the file and the umbrella bodies will be scanned before writing.

## Phase 1: Write the pass and file the umbrellas

- [x] Merge `origin/main` into the branch first: each move that merges ticks `planning/backlog.md` there, and the script
  edits the file as it stands
- [x] `/backlog-sweep` step 0 again (`NWO`, `VIS`, `T`); write `findings.md`'s `## Frozen set` to
  `$GD/backlog_frozen.txt` every time, replacing whatever file is there, and refuse when that section is missing or
  empty
- [x] `/backlog-sweep` step 5: its re-list and go stamp, then
  `python3 planning/active/backlog_pass.py planning/backlog.md planning/backlog.md`; a `GO-CLOSED` or `GO-MERGED` line is
  applied by hand as step 5 says, a `GO-NEW` issue (#509 is one already) is left for the next pass and named in
  the report, and an edit the script refuses is made by hand to the same text; then its coverage block with
  `SWEEP_ISSUE=507`. Where one of the moves' pull requests has merged since the park, or the `knowledge/fdis/v3` upload has
  gone up (move 69 is then `open`), correct the sentences that say otherwise
- [x] `/backlog-sweep` step 6 with `UMBRELLAS=3`: the three bodies above drafted to `$GD/umbrella_66.md`,
  `umbrella_67.md` and `umbrella_69.md` after the go stamp, then the scan over the file and the drafts
- [x] Step 7: file the three umbrellas; replace the stand-ins `#9066`, `#9067` and `#9069` in the Moves table, the
  `## Order` table and the carry lines with the filed numbers; the tick check on a copy, the lanes check, the model
  check. No closure is commented: the pass has none
- [x] Bring the placed issues' bodies in line, each edit drafted to a file and scanned as the umbrellas are: #491 says
  move 65 also waits on moves 68 and 69; #492, #493, #505 and #506, whose bodies say they are placed in no move, name
  where they now sit; #506 no longer says none of our 2025 samples lies in the groups it lists (three lie in the Willow);
  #277's order paragraph names move 69
- [x] Step 8 on this branch, never the default branch: `prwaits` and `unwait`, then commit `planning/backlog.md`
  ("Backlog pass: 6 moves, 7 batches, 0 closures"); the push is the branch's, through `/gh-pr-push`
- [x] `/code-check` after the last edit to `planning/backlog.md`
- [x] `/planning-archive`, then `/gh-pr-push`, the PR body carrying `Closes #507`, outside any code span

## Validation

- [x] Tests pass (no code changes; the coverage, tick, lanes and model checks of steps 5 and 7 are the tests)
- [x] `/code-check` clean (once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [x] `/planning-archive` on completion

Verification: step 5's coverage block prints `COVERAGE: all 83 frozen issues placed` (#507 exempt); step 7's tick check
prints `TICK: every open move ticks cleanly on a copy`; `lanes` prints no `UNKNOWN` and no `CLASH` that is neither in
today's file nor named above; the scan prints `SCAN: clean`; the move-order parser's `next` names a free move.
