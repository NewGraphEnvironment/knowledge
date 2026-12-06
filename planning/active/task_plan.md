# Task: Backlog sweep 2026-12-06 (#392)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be
started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the
sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then
writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request
that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its
comment, and the next sweep reads them.

Sweep: 4 moves, 5 batches, 0 closures, 81/81 placed

(81 frozen open issues, this sweep's own #392 among them: named on its `**Verified:**` line and exempt by number.)

## Decided at the gate

- Parked for the coordinator's plan gate: this session was dispatched by a running coordinator after the owner's yes,
  so there was no plan gate in this pane. A sweep plan is never passed by that gate: the owner's yes to this report is
  the go.
- Mechanism, decided here: two new umbrella issues are filed (moves 38 and 39, each carrying more than one issue); moves
  40 and 41 are each their own umbrella (one issue, no umbrella filed), as moves 36 and 37 are.
- Mechanism, decided here: #380 stays a move of its own rather than joining move 36's batch 54 (the Plan review offered
  either): it is gate-free and can land now, where move 36 waits on move 35, which is in flight.
- Mechanism, decided here: `#380`'s line edit of the scripts README and `#383`'s row of the research README are named in
  words, not as Touches paths, by the file's standing rule that a line or row edit of those files orders no move.

## The report

### What was read

- Steps 0 to 4 of `/backlog-sweep` against `origin/main` 69c6ec71, 2026-12-06. The repo is public, so the file and the
  umbrella bodies are scanned before writing (step 6).
- 81 open issues; 9 the file did not place: #318 (left open in batch 47 when move 33 merged, PR #390), and #380, #381,
  #383, #384, #385, #386, #387, #391, filed during moves 32 to 34 today. Every body and every comment read (none of the
  nine has a comment).
- Research-file check: six files flagged, all already carried: `research/bull_trout_tuned.md`,
  `research/chinook_rearing_tuned.md` and `research/grayling_rearing_tuned.md` (length) by #211 in batch 20;
  `research/field_gradient.md` (length) by #329, a single; `research/parameter_sets.md` (length) by #369, move 37;
  `research/stream_temperature.md` (age) by #383, new batch 60. No new research issue.
- Premises checked against `origin/main`, each holds:
  - `R/fiss_nfc.R:67-68` sums `ef_seconds` and `ef_length_m` over every Step 2 row of a site (#381).
  - `R/fiss_visits.R:90-91` takes `fished_length_m` and `area_m2` from the first pass (#386).
  - `data/fiss_site_species.csv`: 120 rows carry a fractional `n_caught`, all of them report 17042's (#391); 52 rows read
    "Trout Perch" or "Peamouth" (#387).
  - `knw_bcfishobs_match()` takes a `table` argument and `data-raw/workbook_bcfishobs_class.R` reads `TABLE` (#384).
  - `scripts/0156-rag-dedup.R:29` says "deduped + reindexed + compacted" while line 120 says not compacted (#380).
  - `research/stream_temperature.md`: `**Verified:** 2026-10-06`, header names the company "NGE" (#383).
  - `scripts/0310-evidence-build.R` reads `knw_fiss_visits()` on `data/fiss_evidence.csv`, so #386's area changes the
    evidence recipe that move 8's evidence rebuild (batch 46) carries, as #346 did. #391 does not (corrected by the Plan
    review): report 17042's 120 fractional rows are all species with no size-class group (RSC, LNC, LSU, LKC, NSC),
    which `scripts/0250-fiss-evidence.R:300` leaves out of `data/fiss_evidence.csv` (0 rows of report 17042 there), so
    they reach `data/fiss_site_species.csv`, the class table and `research/fdis_export.md` only.
- Peer repos' open work on the new batches' subjects: link (nothing on the workbook reads or the class-3 load); fresh
  has an open issue on its loader's bcfishobs stage, which fails against a current bcfishobs checkout (its Makefile is
  gone upstream), so batch 57's fresh load either waits on that fix or runs bcfishobs's own scripts by hand and stops
  before they publish; cred has nothing open on store builds.
- Claims at the time of the read: move 13 (#232) and move 35 (#382) claimed by dispatched sessions; move 37 (#369) on
  its branch. So nothing is folded into moves 35 or 37: the new batches go into new moves that wait on them where files
  clash.

### Proposed closures

None. No issue's premise is disproved, none is superseded, and every new issue's "if we never do" line names a cost.

### The moves and their batches

**Move 38** (new umbrella), model `opus` (rubric: multi-file code with real design choices: how an estimate is kept, how
effort and area aggregate over passes). Lane Y, waits on nothing.

- **Batch 56, workbook catch and effort read again: #381, #386, #387, #391.** Why here: one rerun of `0250`, `0220`,
  `0225` and `data-raw/workbook_bcfishobs_class.R` on the machine holding the workbooks and a database with bcfishobs;
  all four read the Step 2 forms again where move 32 fixed one defect and left its siblings, and #381 is #346's defect
  again in a second reader (`knw_fiss_nfc()`), which the recurrence rule ranks first. The reruns go `0220`, a commit,
  `0225` (which refuses uncommitted inputs), `0250` (which reads `0220`'s tables), then the class script. #386's area
  also reaches `data-raw/grayling_workbook_use.R` (it reads `area_m2` against the tuning's area range), and through it
  `data/gr_use_workbook.csv` and `research/grayling_habitat.md`, as #346's fix did. #387's labels go through a list kept
  in `0250`, not in `data/fdis_species_codes.csv`, which the single #277 also edits. Gate: whether a fractional or
  form-marked estimate is withheld from `n_caught`, kept in its own column, or rounded, and how a whole-number estimate
  is found; whether the site tables' effort columns become per method or electrofishing only; whether `fished_length_m`
  sums over passes or takes the longest, as an FDIS visit does.
  Touches: `R/fiss_nfc.R`, `tests/testthat/test-fiss_nfc.R`, `R/fiss_visits.R`, `man/knw_fiss_visits.Rd`,
  `tests/testthat/test-fiss_visits.R`, `scripts/0250-fiss-evidence.R`, `data/fiss_evidence.csv`,
  `data/fiss_site_species.csv`, `data/fiss_bcfishobs_class.csv`, `data/nfc.gpkg`, `data/nfc_coverage.gpkg`,
  `research/fdis_export.md`, `man/knw_fiss_nfc.Rd`, `data-raw/grayling_workbook_use.R`, `data/gr_use_workbook.csv`,
  `research/grayling_habitat.md`, `data-raw/fiss_visits_effort_check.R`, and in words each group's workbook site tables,
  the new run logs, and a line of the instructions file if `data/fiss_site_species.csv` gains a column. A column of its
  own for estimates goes only into `data/fiss_site_species.csv` and the class table: `0250` refuses evidence tables whose
  columns differ from FDIS's.
- **Batch 57, the class-3 rate on a fresh bcfishobs load: #384.** Why here: the same class script and sitting, after batch
  56 settles which units the rate is read over. Decided already at move 32's gate (the owner, 2026-12-06): a fresh load
  into `bcfishobs_<yyyymmdd>`, `bcfishobs` left as link reads it. Gate: how the fresh load is made (fresh's loader once
  fixed, or bcfishobs's own scripts by hand) and into which database; whether the second reading is a table of its own.
  Touches: `research/fdis_export.md`, `data-raw/workbook_bcfishobs_class.R`, `data/fiss_bcfishobs_class.csv` (the
  script writes a fixed path, so a second reading overwrites it unless the script changes), `data-raw/README.md`, a new
  tracked log of the run (in words).

**Move 39** (new umbrella), model `sonnet` (rubric: well-specified work, move 33's recipe repeated in a Zotero sitting).
Lane W, waits on move 35.

- **Batch 58, `habitat_modelling` scans OCRed, the catalogue captures merged: #385, #318.** Why here: one sitting with
  Zotero and the Web API key, a person present, one sync, one `0150 ACTION=update` and push each of `habitat_modelling`
  and `coho`. #318 is the part of batch 47 that move 33 left open. Gate: whether the two catalogue snapshots are one
  reference, which item is kept, which key a report citing `moe2024StreamInventory` ends on (a search of every
  repository for the three keys first). Touches: `data/zotero_attachment_verdicts.csv`, and any store's members file
  holding a merged key (in words).

**Move 40** (#380, its own umbrella), model `sonnet` (rubric: small fixes with tests in place). Lane W, waits on nothing.

- **Batch 59, follow-ups from move 34's review: #380.** Why here: five small fixes to `0153`, `0156` and
  `data-raw/zotero_upload_check.py`, which move 36 rewrites next, so they land first. Gate: none.
  Touches: `scripts/0156-rag-dedup.R`, `scripts/0153-reports-to-zotero.py`, `data-raw/zotero_upload_check.py`.

**Move 41** (#383, its own umbrella), model `sonnet` (rubric: a doc edit). Lane Z, waits on nothing.

- **Batch 60, `research/stream_temperature.md` re-verified: #383.** Why here: no open move edits the file; one read of
  its sources. Gate: none. Touches: `research/stream_temperature.md`.

`## Order` rows: batches 56 to 58 `headless —` (each has a gate); 59 and 60 `headless likely`.

### Changes to rows the owner already has

- **Move 8** waits on move 38 as well (12, 13, 19, 27, 32, 38): batch 56 changes the evidence recipe again (#386's area;
  no tuning reads the workbook tables yet), so batch 46's evidence build carries it, as it carries #346. Batch 46's
  section gains that sentence. An open decision below.
- **Move 25** waits on move 39 as well: it quotes the `coho` store (batch 35) and revises the upper Fraser coho records
  (batch 36), and DFO's 1996 Fraser River coho report is one of the scans move 39 OCRs into that store. Drop this edge if
  move 25 should not wait on a Zotero sitting. An open decision below.
- **Move 28** waits on moves 39 and 40 as well: it writes the attachment verdicts table (with 39) and edits `0153` (with 40).
- **Move 36** waits on move 40 as well (35, 40): it rewrites `0153` and `0156`, which move 40 fixes first. Batch 54's
  section gains that sentence.

### The lanes this pass makes

`backlog_moves.sh lanes` on the draft printed four new clashes, each settled by a `waits on` edge above: 28 with 39
(`data/zotero_attachment_verdicts.csv`), 28 with 40 (`scripts/0153-reports-to-zotero.py`), 35 with 39
(`data/zotero_attachment_verdicts.csv`), 36 with 40 (`scripts/0156-rag-dedup.R`, `scripts/0153-reports-to-zotero.py`).
Move 38 clashes with no open move; batch 56's `research/fdis_export.md` is shared with the gradient track's #322 and the
single #277, which run one after the other with it (said in its section). No older Touches line needed narrowing, and no
move reads `UNKNOWN`.

### Ranked top three

1. **Move 38's batch 56.** #381 is a recurrence (#346's defect in a second reader); #391 overstates workbook catch by about
   23,800 fish in `data/fiss_site_species.csv` and the class table; and #386 changes the evidence recipe that move 8's
   owner-authorized retune rebuilds, so it should land before that rebuild.
2. **Move 40.** Small, gate-free, likely headless, and it clears the way for move 36.
3. **Move 41.** Gate-free, likely headless, and it stops the research-file check flagging the file at every pass.

### Umbrella drafts (filed by the build as shown, changed only where the go changes them)

**Move 38: title** `Backlog move 38: workbook catch and effort read again, the class-3 rate on a fresh bcfishobs load`

```markdown
**If we do it:** the workbook tables count fish caught, effort as fished and area over the passes the catch covers, every
species label the code table holds reads as its code, and the class-3 rate is read against a fresh bcfishobs load as well
as the database's snapshot. **If we never do:** report 17042's estimates stay counted as catch, multi-species sites keep
their effort multiplied, multi-pass sites keep one pass's area under the whole catch, and "not in bcfishobs" cannot be
told from "not yet loaded".

A backlog move: `planning/backlog.md` orders it (move 38). Start it with `/planning-init <this issue>`, one phase per
batch, one pull request. When the plan finds that a batch, or one of its members, is more than one PR's work, it carries
the first piece and files each other piece as its own issue naming move 38, and places it nowhere in the backlog file.

## Batch 56: workbook catch and effort read again

Why here: one rerun of `0220`, `0225`, `0250` and `data-raw/workbook_bcfishobs_class.R`, in that order, on the machine
holding the workbooks and a database with bcfishobs. `scripts/0310-evidence-build.R` reads `knw_fiss_visits()` on
`data/fiss_evidence.csv`, so #386's area changes the evidence, and move 8's evidence rebuild waits on this move and
carries it; #391's estimates are all in species `0250` leaves out of that table.

Touches: `R/fiss_nfc.R`, `tests/testthat/test-fiss_nfc.R`, `R/fiss_visits.R`, `man/knw_fiss_visits.Rd`,
`tests/testthat/test-fiss_visits.R`, `scripts/0250-fiss-evidence.R`, `data/fiss_evidence.csv`,
`data/fiss_site_species.csv`, `data/fiss_bcfishobs_class.csv`, `data/nfc.gpkg`, `data/nfc_coverage.gpkg`,
`research/fdis_export.md`, `man/knw_fiss_nfc.Rd`, `data-raw/grayling_workbook_use.R`, `data/gr_use_workbook.csv`,
`research/grayling_habitat.md`, `data-raw/fiss_visits_effort_check.R`, and each group's workbook site tables.

Decided at the gate: (to be set at this move's plan gate) whether a fractional or estimated total is withheld from
`n_caught`, kept in its own column, or rounded; whether the site tables' effort columns become per method or
electrofishing only; whether `fished_length_m` sums over passes or takes the longest.

| issue | title |
|---|---|
| #381 | knw_fiss_nfc(): workbook site effort summed over species rows (sibling of #346) |
| #386 | knw_fiss_visits(): workbook area from one pass while seconds sum over passes |
| #387 | 0250: workbook species labels 'Trout Perch' and 'Peamouth' miss their codes |
| #391 | 0250: report 17042's Step 2 totals are fractional estimates counted as fish caught |

## Batch 57: the class-3 rate on a fresh bcfishobs load

Why here: the same class script and sitting, after batch 56 settles the units the rate is read over. Decided at move 32's
gate (the owner, 2026-12-06): a fresh load into `bcfishobs_<yyyymmdd>`, `bcfishobs` left as link reads it. fresh's loader
cannot load bcfishobs from a current checkout until its open fix lands.

Touches: `research/fdis_export.md`, `data-raw/workbook_bcfishobs_class.R`, `data/fiss_bcfishobs_class.csv`,
`data-raw/README.md`, and a new tracked log of the run.

Decided at the gate: (to be set at this move's plan gate) how the fresh load is made and into which database; whether
the second reading is a table of its own.

| issue | title |
|---|---|
| #384 | Workbook class-3 rate against a fresh bcfishobs load (bcfishobs_<yyyymmdd>) |
```

**Move 39: title** `Backlog move 39: habitat_modelling scans OCRed, the catalogue captures merged`

```markdown
**If we do it:** three scanned reports join `habitat_modelling` (and two of them `coho`) as text, and the Stream Inventory
Sample Sites catalogue page is one reference with one key. **If we never do:** every build of those stores skips the
three scans as "no text", and the catalogue page keeps three items and three keys.

A backlog move: `planning/backlog.md` orders it (move 39), after move 35, which also writes the attachment verdicts table.
Start it with `/planning-init <this issue>`, one phase per batch, one pull request. When the plan finds that a batch, or
one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue
naming move 39, and places it nowhere in the backlog file.

## Batch 58: habitat_modelling scans OCRed, the catalogue captures merged

Why here: move 33's recipe and its kind of sitting: Zotero and the Web API key, a person present; one sync, then one
`0150 ACTION=update` with the whole build list of `habitat_modelling` and of `coho`, each pushed and its push read before
any verified connect. #318 is the part of move 33's batch 47 it left open.

Touches: `data/zotero_attachment_verdicts.csv`, and any store's members file holding a merged key.

Decided at the gate: (to be set at this move's plan gate) whether the two catalogue snapshots are one reference, which
item is kept, and which key a report citing `moe2024StreamInventory` ends on, after a search of every repository for the
three keys.

| issue | title |
|---|---|
| #385 | OCR the three habitat_modelling scans every build skips as no text |
| #318 | Merge the duplicate catalogue captures of Stream Inventory Sample Sites in the group library |
```

### The placed count

81 frozen open issues: 45 in moves' batches (the 9 new ones among them), 13 singles, 22 on tracks, none closed or
transferred, and #392, this pass's own issue. Placed this pass after being left open in a ticked batch: #318 (batch 47,
move 33).

public repo: the file and the umbrella bodies will be scanned before writing.

## Plan review (folded)

`planning/active/review-plan.md`. One Blocker, folded: #391 does not reach `data/fiss_evidence.csv`, so the evidence
claim now rests on #386 alone (premise bullet, batch 56, move 8's row, the top three, umbrella 38). Gaps folded into
batch 56's and 57's Touches (the grayling workbook consumers of #386's area, `man/knw_fiss_nfc.Rd`,
`data/nfc_coverage.gpkg`, `data-raw/fiss_visits_effort_check.R`, `data/fiss_bcfishobs_class.csv`, `data-raw/README.md`,
an instructions-file line in words), the rerun order, the estimate-column limit, #387's list kept in `0250`, and three
stale lines in the draft (batch 47's #318 line, the gradient track's and #277's order with move 32, now move 38). Two
owner forks, below.

## Open decisions

1. **Does move 8's retune wait on move 38?** The draft says yes (move 8 waits on 12, 13, 19, 27, 32, 38), by #346's
   precedent: #386 changes how a workbook site's area enters the evidence build move 8 runs. Against it: move 38 is a gated
   opus move on the workbook machine, and no tuning reads the workbook tables yet, so the benefit is a correct evidence
   recipe, not a moved pick. Recommended: wait, as for #346. The other way: drop 38 from move 8's `waits on` and batch
   46's sentence, and #386 rides the evidence build after.
2. **Does move 25 wait on move 39?** The draft says yes: move 25 quotes the `coho` store and revises the upper Fraser
   coho records, and DFO's 1996 Fraser River coho report is one of the scans move 39 OCRs into that store. Recommended:
   wait, since move 25 already waits on move 13 and others and move 39 is small. The other way: drop 39 from move 25's
   `waits on` and from batch 58's sentence.

## Phase 1: Sweep build: re-list, write and scan

- [ ] `/backlog-sweep` step 0 again (`NWO`, `VIS`, `T`); write `findings.md`'s `## Frozen set` to
  `$GD/backlog_frozen.txt` every time, replacing whatever file is there, and refuse when that section is missing or empty
- [ ] `/backlog-sweep` step 5 (the re-list against the frozen set; each `GO-CLOSED`, `GO-NEW` and `GO-MERGED` applied as
  the step says), then write `planning/backlog.md` as the draft above, with stand-in umbrellas for moves 38 and 39, and
  run the coverage check with `SWEEP_ISSUE=392`
- [ ] `/backlog-sweep` step 6: draft the two umbrella bodies to `$GD/umbrella_38.md` and `$GD/umbrella_39.md` after the go
  stamp, `UMBRELLAS=2`, then the public scan over `planning/backlog.md` and both drafts

## Phase 2: Sweep build: file, tick and commit

- [ ] Step 7: file the two umbrellas (titles and bodies above), write their numbers into the Moves table, the Order table
  and the batch sections in place of the stand-ins, run the tick check on a copy, the lanes, and the model read; there
  are no closures to comment
- [ ] Step 8 on this branch, never the default branch: open any move whose PR has merged (`prwaits`/`unwait`), commit
  `planning/backlog.md`
- [ ] `/code-check` after the last edit to `planning/backlog.md`
- [ ] `/planning-archive`, then `/gh-pr-push`, the PR body carrying `Closes #392` outside any code span (no agreed
  closures to add)

## Validation

- [ ] Tests pass (no code changes; `planning/backlog.md` only)
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: step 5's coverage check (every frozen issue placed, #392 exempt); step 6's public scan clean;
step 7's tick check (every open move ticks cleanly on a copy), `lanes` (each clash settled by a `waits on` edge) and the
model read (every open move names a rubric word).
