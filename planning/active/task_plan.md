# Task: Backlog sweep 2026-12-07 (#404)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be
started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the
sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then
writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request
that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its
comment, and the next sweep reads them.

Sweep: 3 moves, 3 batches, 0 closures, 86/86 placed

(86 frozen open issues, this sweep's own #404 among them: named on its `**Verified:**` line and exempt by number. The
three batches are new; a fourth issue, #397, joins an existing batch, 58.)

## Decided at the gate

- Parked for the coordinator's plan gate: a running coordinator dispatched this session after the owner's yes, so
  nobody could approve a plan in this pane. That gate never passes a sweep plan: the owner's yes to this report is the go.
- Mechanism, decided here: one new umbrella issue is filed (move 43, which carries two issues); moves 42 (#399) and 44
  (#398) are each their own umbrella (one issue, no umbrella filed), as moves 36, 40 and 41 are.
- Mechanism, decided here: #402 and #403 go into a new move after move 38 rather than into move 38's batch 56, which
  shares their files. Both came out of move 38's plan (#402's body says it was found there; the plan names #403's site
  as an issue of its own), and the backlog header puts such a piece in a move other than its source. Move 38 is also claimed and parked with a reviewed plan. Whether #402
  should instead run before move 38's build is open decision 4.
- Mechanism, decided here: #399 is a move of its own rather than a batch of move 36 or 28, the open moves whose files it
  shares: both wait on other moves while this fix needs nothing, so they wait on it, as move 36 waited on move 40.
- Mechanism, decided here: #398 goes into a new move, not into move 13, which it was split from (the backlog header's
  rule for split pieces); it waits on move 13.
- Mechanism, decided here: #397 is folded into batch 58 rather than starting a batch of its own, because both edit
  `data/zotero_attachment_verdicts.csv` and two batches never edit one file. It follows the same recipe as #385, in the
  same sitting. Move 39 (#395) is unclaimed. Whether it should stay a move of its own is open decision 2.

## The report

### What was read

- Steps 0 to 4 of `/backlog-sweep` against `origin/main` 0fffcb4c, 2026-12-07. The repo is public, so the file and the
  umbrella body are scanned before writing (step 6).
- 86 open issues, unchanged at the re-list. The file left 5 unplaced (besides #404): #397, #398, #399, #402 and #403, all
  filed 2026-12-07 during moves 13, 35, 38 and 40. I read every body and every comment (none of the five has a comment).
- Research-file check: five files flagged, all already carried. `research/bull_trout_tuned.md`,
  `research/chinook_rearing_tuned.md` and `research/grayling_rearing_tuned.md` (length) by #211 in batch 20;
  `research/field_gradient.md` (length) by #329, a single; `research/stream_temperature.md` (age) by #383, batch 60
  (move 41, whose PR is open). No new research issue.
- Premises checked. Each one holds:
  - `scripts/0153-reports-to-zotero.py:78`: `DOC_RE` lists `xls|xlsx|doc|docx` in that order and has no terminator after
    the group (#399).
  - `scripts/0220-fiss-xls-parse-nfc.R:362`: `st_write(..., delete_dsn = TRUE)` with no `OGR_CURRENT_DATE`;
    `scripts/0225-fiss-nfc-rollup.R:173` pins it to the stamped commit's date (#402).
  - `data/upce/fiss_step2_fishcoll_upce.csv`: site 51767:8 has one row, a total of 7 rainbow trout, commented "Not
    captured or measured". `data/fiss_site_species.csv` carries it twice, `n_caught` 7 each: the Step 2 row by
    electrofishing and 7 Step 3 fish recorded as "visual observation above water" (#403). Seen fish reach the catch three
    ways:
    - Step 2 comments: a read of every one in the five groups' forms finds 24 rows that mention not being caught. 19 of
      them, at 10 sites in COTR, PINE and UPCE, say fish were observed and not caught; five of those are "No Fish Caught"
      rows that count nothing, and only five clearly count fish that were only seen. The other 5 (report 48977) say
      other species were not targeted. More are worded otherwise: site 58778:3's grayling row reads "1 fish observed, 1
      caught" under a total of 2 and is in `data/fiss_evidence.csv` with `n_caught` 2; the review found more in a fourth
      group (UNTH). So 19 is a floor.
    - Step 3 fish recorded by an observation method, such as 51767:8's seven.
    - Rows whose method is an observation: `data/fiss_evidence.csv` holds 21 (13 snorkel, 6 visual observation above
      water, 2 `VO`) and `data/fiss_site_species.csv` 66.
    So the evidence table moves under almost any consistent rule.
  - Move 35's branch, `scripts/logs/rag/20261207_0150_382_peace_build.log`: "117 documents before, 98 after" and
    "Skipped 17 PDF(s)", each with no text (#397). The cred-built `peace` reaches `main` only when move 35 merges.
  - Move 13's branch: the generator is `R/tuning_report.R` with `data-raw/tuning_reports.R`, and the page is
    `research/tuning/chinook_rearing.md`. None of these is on `main` yet (#398).
- Peer repos' open work on the new batches' subjects: cred has nothing open on OCR or text extraction. gq's open map
  issues concern its own vignette maps and casing, not the context arguments #398 uses. fresh's open bcfishobs-loader
  issue bears on move 38's batch 57, not on the new batches.
- Claims at the time of the read: move 13 (#232), move 35 (#382), move 38 (#394) and move 41 (#383) are claimed.
  Moves 39, 36, 28 and 8 are unclaimed.

### Proposed closures

None. No issue's premise is disproved, none is superseded, and each new issue's "if we never do" line names a cost.

### The moves and their batches

**Batch 58 grows** (move 39, #395, unclaimed), model stays `sonnet`. It becomes "`habitat_modelling` and `peace` scans
OCRed, the catalogue captures merged: #385, #318, #397".

- **#397**, 17 `peace` scans that move 35's rebuild skipped as no text. Why here: the recipe of #352 and #385, which #397
  names as its own. Each item's live PDFs are read first, each scan is OCRed into the ignored `data/rag/pdf/`, and each
  gets a `replace` row in the attachment verdicts table. One `0275` run (dry run, live, no-op dry run) covers all three
  issues' rows, then one sync, then `0150 ACTION=update` with `peace`'s whole build list beside `habitat_modelling`'s
  and `coho`'s, each one checked and pushed. Move 39 already waits on move 35, which makes `peace` cred-built. The gate is
  unchanged (which catalogue item and key are kept), so `headless` stays `—`. Touches gains `data/peace_members.csv`,
  which move 35 writes with each document's attachment and whose note for each replaced scan names its new attachment.

**Move 42** (#399, its own umbrella), model `sonnet` (rubric: small fixes with tests in place). Lane W, waits on nothing.

- **Batch 61, `0153` reads `.xlsx` and `.docx` hrefs whole: #399.** Why here: a regex and one failing-then-passing case in
  `data-raw/zotero_upload_check.py`. Moves 36 and 28 also edit `0153`, so this lands first, as move 40 did. Gate: none
  (`headless likely`). Touches: `scripts/0153-reports-to-zotero.py`, `data-raw/zotero_upload_check.py`.

**Move 43** (a new umbrella), model `opus` (rubric: multi-file code with real design choices, namely how a row of fish seen
but not caught is held). Lane Y, waits on move 38.

- **Batch 62, workbook outputs after move 38: #402, #403.** Why here: both need a rerun of move 38's chain on the
  machine holding the workbooks, after move 38's own: `0220`, a commit, `0225`, a commit, `0250`, then
  `data-raw/workbook_bcfishobs_class.R` (a database with bcfishobs, read as move 38 settles) and
  `data-raw/grayling_workbook_use.R` (the published build's database). #402 pins `OGR_CURRENT_DATE` around `0220`'s
  writes; `0225` pins it to the date of the last commit touching its inputs, and `0220` reads ignored workbooks with no
  such stamp, so which date it pins is a gate item. #403 decides how seen fish are held, over the three routes above.
  Move 38 adds a column for withheld estimates, which the rule may reuse. Its rule changes `data/fiss_evidence.csv`, so
  move 8's evidence rebuild carries it. `research/fdis_export.md` also gains lines from move 38, the gradient track's #322
  and the single #277, so this batch runs after move 38 and one after the other with the other two.
  Gate (`headless —`): whether a seen fish is a presence (species seen, `n_caught` blank) or leaves the catch tables;
  whether observation methods and Step 3 seen fish are in scope; how such rows are found, by a list of the rows read or a
  rule on the comment's words, and whether a total holds the seen fish; whether a site where fish were only seen enters
  `data/nfc.gpkg`, the no-fish layer (a presence rule keeps it out); which date `0220` pins.
  Touches: `scripts/0220-fiss-xls-parse-nfc.R`, `scripts/0250-fiss-evidence.R`, `R/fiss_nfc.R`, `man/knw_fiss_nfc.Rd`,
  `tests/testthat/test-fiss_nfc.R`, `data/fiss_site_species.csv`, `data/fiss_evidence.csv`,
  `data/fiss_evidence_reconcile.csv`, `data/fiss_stage_vs_class.csv`, `data/fiss_bcfishobs_class.csv`, `data/nfc.gpkg`,
  `data/nfc_coverage.gpkg`, `data/gr_use_workbook.csv`, `research/grayling_habitat.md`, `research/fdis_export.md`, and in
  words each group's site GeoPackage and workbook site tables, the new run logs, and any function move 38 adds for its
  estimate rule.

**Move 44** (#398, its own umbrella), model `opus` (rubric: multi-file code with real design choices; the page design
is move 13's, the figures are new code). Lane E, waits on moves 13 and 27.

- **Batch 63, figures on the generated research pages: #398.** Split from move 13 (#232) at its plan. Why here: the
  generator move 13 builds draws every page's figures from the same tables: detection curves from
  `data/tune/<key>_curves.csv`, the chinook article's profile chunk as a function the article and the generator share
  (the article rendered before and after and compared by text and attributes), one map panel per key through
  `knw_compare_map()`, and a figure-age test. It edits the chinook article, which move 27's batches 38 and 39 also edit.
  A promotion (move 8) rescores the curve tables the figures read, so the figure-age test fails until the figures are
  redrawn; wherever this move lands first, move 8's promotion reruns the figures with the pages (said in its section,
  since no edge orders moves 8 and 44). An exported profile function adds a `NAMESPACE` line, a reference page and an
  entry in the site's reference index (`_pkgdown.yml`, which move 27 also edits, already an edge). A move of its own
  rather than a batch of move 27, which also edits the chinook article: its shared cost is move 13's generator, not
  move 27's site build (open decision 3).
  Gate (`headless —`): where the curve and profile functions live; what a key with no bundled segments shows in place of
  its map; whether `0335` redraws the figures on a promotion.
  Touches: move 13's `R/tuning_report.R`, `data-raw/tuning_reports.R`, `tests/testthat/test-tuning-report.R` and
  `research/tuning/` (on its branch until it merges), `vignettes/tuning-chinook-rearing.Rmd`, `scripts/0335-promote.R`,
  a new `R/tuning_figures.R`, a new `tests/testthat/test-tuning_figures.R`.

`## Order` rows: batch 58's row gains #397 and `peace` (3 issues); batch 61 `headless likely`; batches 62 and 63
`headless —`.

### Changes to rows the owner already has

- **Move 8** waits on move 43 as well (12, 13, 19, 27, 32, 38, 43): #403's rule changes `data/fiss_evidence.csv` (21
  observation-method rows, and site 58778:3's grayling row), which move 8's evidence rebuild carries, as it carries move
  38. Open decision 1. #177's body, which lists the moves it waits on, gains move 43.
- **Move 28** waits on move 42 as well: both edit `scripts/0153-reports-to-zotero.py`. #313's body, which names the
  moves the last pass added, gains move 42.
- **Move 36** waits on move 42 as well (35, 40, 42): the same file, and move 36 rewrites it. #374's "Blocked by"
  checklist gains #399.
- **Move 39**'s row and batch 58's section and Order row widen to carry #397 (above); its umbrella #395's body gains a
  member row and a paragraph for #397 (shown below).
- **The single #277 and the gradient track's #322**, which the file orders one after the other with move 38 because all
  add to `research/fdis_export.md`, are ordered with move 43 too (two prose lines of the file).
- **Move 38's umbrella #394**: its plan files site 51767:8's issue in its build, and #403 is that issue. A line saying so
  was added to #394's body on 2026-12-07, during this plan, so move 38's build does not file it twice.

### The lanes this pass makes

`backlog_moves.sh lanes` on the draft printed five new clashes, each one settled by a `waits on` edge:

| clash | files | settled by |
|---|---|---|
| 13 and 44 | `research/tuning`, `data-raw/tuning_reports.R` | 44 waits on 13 |
| 27 and 44 | `vignettes/tuning-chinook-rearing.Rmd` | 44 waits on 27 (open decision 3) |
| 28 and 42 | `scripts/0153-reports-to-zotero.py` | 28 waits on 42 |
| 36 and 42 | `scripts/0153-reports-to-zotero.py` | 36 waits on 42 |
| 38 and 43 | the workbook files of batch 56 | 43 waits on 38 |

For 28 and 36, the new move goes first because the top three ranks it above them. No older Touches line needed
narrowing, and no move reads `UNKNOWN`. `backlog_moves.sh free` on the draft reads move 42 free in lane W beside the
claimed moves 13, 35, 38 and 41.

### Ranked top three

1. **Move 42.** It is small, has no gate and can likely run headless. It clears `0153` before moves 36 and 28 rewrite it,
   and every re-file until then requests `.xlsx` and `.docx` documents under the wrong name.
2. **Move 39** (with #397). One Zotero sitting OCRs 20 scans into three stores, once move 35 merges, and move 25 waits on
   it.
3. **Move 43.** It is the only open item besides move 38 that holds move 8's evidence rebuild, and seen fish counted as
   caught reach the evidence the retune reads. (#402's churn would argue for running it before move 38: open decision 4.)

No recurrence among the new issues. #403 is a new kind of row the workbook reads count as catch, beside #391's
estimates, not #391 recurring.

### Umbrella draft (filed by the build as shown, changed only where the go changes it)

**Move 43: title** `Backlog move 43: workbook outputs after move 38: site GeoPackages that reproduce, fish seen and not caught`

```markdown
**If we do it:** a rerun of `0220` on unchanged workbooks leaves the five site GeoPackages byte-identical, and fish that
were only seen stop counting as fish caught. **If we never do:** every rerun rewrites all five GeoPackages, so each diff
has to be checked by content, and rows like site 51767:8's, 7 rainbow trout "not captured or measured", stay counted as
caught, in the evidence the tuning reads among other tables.

A backlog move: `planning/backlog.md` orders it (move 43), after move 38, which reruns the same chain over the same files.
Start it with `/planning-init <this issue>`, one phase per batch, one pull request. When the plan finds that a batch, or
one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue
naming move 43, and places it nowhere in the backlog file.

## Batch 62: workbook outputs after move 38

Why here: a rerun of move 38's chain after move 38's own: `0220`, a commit, `0225`, a commit, `0250`, the class script
on a database with bcfishobs and the grayling script on the published build's database. #402 pins `OGR_CURRENT_DATE`
around `0220`'s writes, as `0225` does. Seen fish reach the catch three ways: a Step 2 total whose comment says some
were only seen (19 rows at 10 sites in three groups say fish were observed and not caught, five of them "No Fish Caught"
rows, and more are worded otherwise), Step 3 fish recorded by an observation method, and rows whose method is an
observation (21 in `data/fiss_evidence.csv`). So the evidence moves, and move 8's evidence rebuild carries it.

Touches: `scripts/0220-fiss-xls-parse-nfc.R`, `scripts/0250-fiss-evidence.R`, `R/fiss_nfc.R`, `man/knw_fiss_nfc.Rd`,
`tests/testthat/test-fiss_nfc.R`, `data/fiss_site_species.csv`, `data/fiss_evidence.csv`,
`data/fiss_evidence_reconcile.csv`, `data/fiss_stage_vs_class.csv`, `data/fiss_bcfishobs_class.csv`, `data/nfc.gpkg`,
`data/nfc_coverage.gpkg`, `data/gr_use_workbook.csv`, `research/grayling_habitat.md`, `research/fdis_export.md`, and
each group's site GeoPackage and workbook site tables.

Decided at the gate: (to be set at this move's plan gate) whether a seen fish is a presence (`n_caught` blank) or leaves
the catch tables; whether observation methods and Step 3 seen fish are in scope; how such rows are found and whether a
total holds the seen fish; whether a site where fish were only seen enters `data/nfc.gpkg`; which date `0220` pins.

| issue | title |
|---|---|
| #402 | 0220: pin OGR_CURRENT_DATE so reruns leave the site GeoPackages byte-identical |
| #403 | 0250: workbook site 51767:8 counts 7 fish observed, not captured, as caught |
```

**Move 39's umbrella (#395): the body edit.** The first line becomes "**If we do it:** three scanned reports join
`habitat_modelling` (and two of them `coho`), and 17 join `peace`, as text, and the Stream Inventory Sample Sites
catalogue page is one reference with one key. **If we never do:** every build of those stores skips the 20 scans as "no
text", and the catalogue page keeps three items and three keys." The batch heading becomes `## Batch 58:
habitat_modelling and peace scans OCRed, the catalogue captures merged`. Its "Why here" gains: "#397 adds the 17 `peace`
scans move 35's rebuild skipped, by the same recipe and in the same sitting: one `0275` run over every `replace` row,
then `peace`'s whole build list updated and pushed beside the other two." Its Touches line gains `data/peace_members.csv`.
The member table gains, directly under the #318 row with no blank line:

```markdown
| #397 | OCR the 17 peace scans the cred rebuild skips as no text |
```

### The placed count

86 frozen open issues:

- 40 work issues in moves' batches. The 5 new ones are among them: #397 in batch 58, #399 in 61, #402 and #403 in 62,
  #398 in 63.
- 10 move umbrellas.
- 13 singles.
- 22 on tracks.
- None closed or transferred.
- #404, this pass's own issue.

None was left open in a ticked batch this pass.

public repo: the file and the umbrella body will be scanned before writing.

## Phase 1: Sweep build: re-list, write and scan

- [ ] `/backlog-sweep` step 0 again (`NWO`, `VIS`, `T`); write `findings.md`'s `## Frozen set` to
  `$GD/backlog_frozen.txt` every time, replacing whatever file is there, and refuse when that section is missing or empty
- [ ] `/backlog-sweep` step 5 (the re-list against the frozen set; each `GO-CLOSED`, `GO-NEW` and `GO-MERGED` applied as
  the step says), then write `planning/backlog.md` as the draft above (`planning/active/backlog_draft.diff`, the draft's
  edits against 0fffcb4c, applied to `main` as it stands, with a stand-in umbrella `#90043` for move 43), and run the coverage check with `SWEEP_ISSUE=404`
- [ ] `/backlog-sweep` step 6: draft move 43's umbrella body to `$GD/umbrella_43.md` after the go stamp, `UMBRELLAS=1`,
  then the public scan over `planning/backlog.md` and the draft

## Phase 2: Sweep build: file, tick and commit

- [ ] Step 7: file move 43's umbrella (title and body above), write its number into the Moves table, the Order table
  and batch 62's section in place of the stand-in. Edit #395's body as shown above, through `--body-file`. Run the
  tick check on a copy, the lanes and the model read. There are no closures to comment.
- [ ] The other bodies, each read first and edited through `--body-file`: #177's waits-on line gains move 43; #313's line
  on the moves the last pass added gains move 42 (`0153`); #374's "Blocked by" checklist gains #399 (move 42).
- [ ] Step 8 on this branch, never the default branch: open any move whose PR has merged (`prwaits`/`unwait`), commit
  `planning/backlog.md`
- [ ] `/code-check` after the last edit to `planning/backlog.md`
- [ ] `/planning-archive`, then `/gh-pr-push`, the PR body carrying `Closes #404` outside any code span (no agreed
  closures to add)

## Validation

- [ ] Tests pass (no code changes; `planning/backlog.md` only)
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved:

- Step 5's coverage check: every frozen issue placed, #404 exempt.
- Step 6's public scan comes back clean.
- Step 7's tick check: every open move ticks cleanly on a copy.
- `lanes`: each clash is settled by a `waits on` edge.
- The model read: every open move names a rubric word.
- `members_check.sh --list` on #395's edited body lists #397 under batch 58.

The draft was built from `main` at 0fffcb4c. If moves 13, 35, 38 or 41 merge before the go, their ticks and splits land
on `main`'s file first. The build applies this report's edits to that file, not to the draft.

## Plan review (folded)

`planning/active/review-plan.md`. One Blocker, folded: the move 43 umbrella's "if we never do" line claimed all 19
comment rows count seen fish, which five "No Fish Caught" rows and one row about other species disprove; it now names
51767:8. Gaps folded: the two other routes by which seen fish reach the catch (Step 3 observation fish, observation
methods; 21 rows of the evidence table) and their gate item; batch 62's full run chain, its database needs and missing
paths (`man/knw_fiss_nfc.Rd`, `data/fiss_evidence_reconcile.csv`, `data/fiss_stage_vs_class.csv`,
`research/grayling_habitat.md`); `data/peace_members.csv` in batch 58; `scripts/0335-promote.R` and move 13's paths
marked in batch 63; the gate items on `0220`'s date and on seen-only sites in `data/nfc.gpkg`; the #277 and gradient-track
lines and the #177, #313 and #374 bodies; the placed count (13 singles, not 16); the grounds for #402, #403 and #399's
placements. #394's body gained a line naming #403 so move 38's build does not file it twice. Two placement questions
became open decisions 3(c) and 4.

## Open decisions

1. Move 8 waits on move 43 (recommended). #403's rule changes `data/fiss_evidence.csv` under almost any consistent rule
   (21 observation-method rows, site 58778:3's grayling row), the evidence move 8 rebuilds. If move 8 should not wait on
   move 43, say so: the edge is left out, and the retune's evidence build reads the workbook tables as they then stand.
2. #397 joins move 39's batch 58 (recommended). It is the same OCR recipe and Zotero sitting, and it widens that move from
   3 scans to 20. The alternative is a move of its own after move 39, since both write the attachment verdicts table.
3. Where the figures (#398) go: (a, recommended) move 44 of its own, waiting on moves 13 and 27, by the default that an
   open move keeps its place, though move 27 waits on eight other moves; (b) move 44 waiting on move 13 only, with move
   27 waiting on move 44, so the figures land once move 13 merges and move 27's article pass reads the profile chunk
   already refactored; (c) a batch of move 27, which edits the same article and already waits on move 13, one move fewer
   and a larger move 27.
4. Where #402 (the GeoPackage date pin) goes: (a, recommended) in move 43 with #403, after move 38; (b) a move of its own,
   `sonnet`, that move 38's build waits on, so move 38's rerun already leaves the GeoPackages byte-identical. (b) changes
   the row of move 38, which is claimed and parked; its plan compares the GeoPackages by content and needs no change.
