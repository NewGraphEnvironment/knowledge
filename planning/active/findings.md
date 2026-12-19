# Findings — Backlog sweep 2026-12-18 (#458)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.

## Step 0 and step 1 (2026-12-18)

- The repo is public; the backlog file exists, so this pass appends to it. `origin/main` at 786f5290.
- 80 open issues; `backlog_moves.sh unplaced` names #458 (this sweep), #455, #454, #449, #448, #447, #444 and #442.
  #1 is placed on `main` (batch 38, move 27), but move 27's open pull request (PR #457) edits batch 38's carry line and
  move 27's row to record #1 as left at its gate (2026-12-17), so this pass places it.
- No issue has a comment but #458's claim.
- Research-file check: six files flagged. `research/chinook_stream_size.md` and `research/thermal_requirements.md` (age;
  #432, #433, move 51), `research/fdis_export.md` (words; #431, move 52), `research/grayling_rearing_tuned.md` (words;
  #427, tuning-pages track), `research/field_gradient.md` (words; #329) are carried. `research/flow_requirements.md`
  (3,026 prose words, flagged for words; #412, which re-verified it, is closed) has no issue on its length: a title
  search finds only #412, and the open issues that name the file (#442, #444, #448) ask nothing of its length. Move 26's commit 1b0ccddd added its gauge-table pointers.
- Moves 51, 52 and 53 are claimed in flight, each with a parked baseline on its branch (2026-12-18). Move 53's plan
  edits `scripts/0150-store.R`'s build and update path (a check for absent files) and runs `fraser`'s update with
  `UV_CONSTRAINT` set by hand.

## Premises (each against `origin/main` 786f5290 unless named)

- #442: data row 1027's note ends "Q50 estimated from 10 years of gauging carries a CV of about 36 % (Caissie et al.
  2007)". Open.
- #444: the eight CO `degree_days` rows (664 to 667, 1122, 1127, 1128, 1134) hold no numeric spawning-to-emergence
  total: 664 to 667 record none found ("no coho degree-days"), the other four are qualitative.
  `research/coho_incubation.md` line 229 ("data rows 664 and 665 record none") and `research/thermal_requirements.md`
  line 70 ("No source read gives degree-days to emergence for BT, CH, CO or ST") become false once the row lands. No
  research file names Pess et al. 2002; `research/coho_rearing.md` line 248 lists Brett 1952 and Konecki et al. 1995 as
  not held (corrected 2026-12-19 by code-check round 1). `scripts/0280-literature-verify.R` takes `EVIDENCE=`, `REGISTRY=` and `QUOTED=`, so a research file checks
  alone only beside stub copies of the two tables (the instructions file's recipe); no research-only mode. Data row 1036
  (McMahon, CO rearing flow, no value) is as the issue says. All four asks open.
- #447: `scripts/0150-store.R` names no `UV_CONSTRAINT` or `uv_constraints`. cred's issue on the reader's version is
  open (searched `repo:NewGraphEnvironment/cred is:open markitdown`: one hit). Open.
- #448: a decision with the gauge tables in hand (`data/window_low_flow_gauges.csv` present). wet's donor-departure
  issue is open, and so is a wet move on the departure scripts (searched `repo:NewGraphEnvironment/wet is:open
  departure`). Open.
- #449: `stamp_paths` in `scripts/0220-fiss-xls-parse-nfc.R` holds `"R"`. The last commit touching `R/` on `main` is
  now c1701755, "Merge origin/main into #365's branch", where the issue (2026-12-16) read 3906a438: the stamp moved
  again with a commit that touches no parser file. A recurrence.
- #454: on `main` and on PR #457's head, `vignettes/tuning-bayesian-practice.bib` carries `link` 0.78.2 and
  `data-raw/vignette_bib.R` sets versions from the chinook bundle's ledger. Open.
- #455: `vignettes/tuning-outcomes.Rmd` is absent on `main` and present on PR #457's head, where the bundle's
  `outcomes` comes from `.knw_report_outcomes()` in `R/tuning_report.R` (line 795; `checks_away` built as names at line
  840), whose md5 each key's generated page pins, and which writes their README's table (corrected by code-check
  round 3, 2026-12-19). None of the 34 WCT rearing
  rows of `data/literature_evidence.csv` is a gradient, channel-width or discharge row (variables: 25 temperature, 5
  velocity, 3 degree_days, 1 instream_flow). Open.
- #1: its body carries move 27's reviewed plan; nothing of it is on `main`. Open.
- A promotion (`scripts/0335-promote.R`, lines 164 to 165) reruns `0325`, `data-raw/vignette_chinook.R`,
  `data-raw/vignette_method.R`, `data-raw/vignette_bib.R` (on `main` it writes four articles' bibliographies),
  `data-raw/vignette_context.R` (`bulk_context.rds`) and `data-raw/readme_figure.R` (`man/figures/readme-bulk.png`),
  never the cut-points bundles.
- PR #457 (move 27, open, created 2026-12-17) closes #291, #299, #312 and #315, not #1. Its backlog diff touches only
  move 27's row and batch 38's carry line.

## Lanes

`backlog_moves.sh lanes` over the draft after the Plan review's folds (the lines this pass makes):

```
LANES-NEW: CLASH 8 27: vignettes/tuning-method.Rmd, inst/method/pipeline.csv, inst/vignette-data/method.rds, vignettes/tuning-outcomes.bib, inst/method/settings.csv · ordered 8 waits on 27
LANES-NEW: CLASH 8 49: data-raw/vignette_chinook.R, inst/vignette-data/chinook_rearing.rds, inst/method/settings.csv · ordered 49 waits on 8
LANES-NEW: CLASH 8 60: inst/vignette-data/method.rds, vignettes/tuning-bayesian-practice.bib, vignettes/tuning-outcomes.bib · UNORDERED
LANES-NEW: CLASH 27 59: _pkgdown.yml, tests/testthat/test-pkgdown-navbar.R, vignettes/planning-method.Rmd, vignettes/planning-method.bib, data-raw/vignette_bib.R, tests/testthat/test-vignette-data.R · ordered 59 waits on 27
LANES-NEW: CLASH 27 60: vignettes/tuning-outcomes.Rmd, vignettes/tuning-outcomes.bib, data-raw/vignette_bib.R, data-raw/vignette_method.R, inst/vignette-data/method.rds, tests/testthat/test-vignette-data.R · ordered 60 waits on 27
LANES-NEW: CLASH 44 60: R/tuning_report.R, tests/testthat/test-tuning-report.R, research/tuning (a directory over research/tuning/README.md) · UNORDERED
LANES-NEW: CLASH 49 59: tests/testthat/test-vignette-data.R, data-raw/README.md · UNORDERED
LANES-NEW: CLASH 49 60: tests/testthat/test-vignette-data.R, R/tuning_report.R, tests/testthat/test-tuning-report.R, research/tuning (a directory over research/tuning/README.md) · UNORDERED
LANES-NEW: CLASH 51 55: research/thermal_requirements.md · UNORDERED
LANES-NEW: CLASH 53 57: scripts/0150-store.R · UNORDERED
LANES-NEW: CLASH 54 59: inst/NOTICE.md · UNORDERED
LANES-NEW: CLASH 55 60: data/literature_evidence.csv · UNORDERED
LANES-NEW: CLASH 59 60: data-raw/vignette_bib.R, tests/testthat/test-vignette-data.R · UNORDERED
```

Code-check round 1 (2026-12-19) added `research/tuning/` to batch 46's line, since a promotion regenerates the tuning
pages: `research/tuning` joins the 8/49 and 8/60 pairs above, and one new pair appears, `CLASH 8 44: research/tuning ·
UNORDERED`, which adds no wait.

Before batch 46 was narrowed, move 8 also clashed with move 59 over `inst/vignette-data (a directory over ...)`; the
8-27 and 8-49 lines above reprint existing pairs with batch 46's file names in place of the directory. Moves 44 and 49
name `research/tuning/` as a directory and do edit across it (every key's generated page), and so does move 60: each
key's generated page pins `R/tuning_report.R`'s md5 (code-check round 3, 2026-12-19, which widened batch 75's line from the
README to the directory).

## Frozen set

#1
#3
#4
#11
#15
#16
#33
#51
#63
#64
#70
#71
#72
#85
#90
#101
#131
#132
#139
#148
#162
#177
#180
#186
#199
#203
#209
#210
#219
#228
#238
#239
#241
#242
#243
#246
#275
#277
#285
#289
#291
#295
#299
#301
#302
#303
#312
#313
#315
#320
#322
#329
#348
#349
#351
#355
#361
#398
#413
#414
#426
#427
#428
#429
#431
#432
#433
#437
#440
#442
#444
#447
#448
#449
#451
#452
#453
#454
#455
#458

## Draft

The additions the build writes into `planning/backlog.md`, verbatim, at the places task_plan.md names (moves 55's and
60's umbrellas are the stand-ins #9001 and #9002 until step 7 files them). Code-check round 1 (2026-12-19) corrected
this text in place, as it did the file. At the go the build also added what the draft could not hold: the Verified
block's go clause and #467's number, #431's line under `## Closed and transferred`, and the umbrella numbers #465 and
#466.

### Verified block (before "How to use this file")

**Verified:** 2026-12-18 against 80 open issues · **Produced by:** a read of the eight open issues the file did not place
or that move 27's gate left for this pass (#442, #444, #447, #448, #449, #454, #455, and #1, which move 27's open pull
request, PR #457, records as left at its gate on 2026-12-17) and their comments (none); each premise checked against
`origin/main` 786f5290 (data row 1027's note gives Q50's coefficient of variation as about 36 %; data rows 664 and 665
record no coho degree-days; none of the 34 westslope cutthroat rearing rows is a gradient, channel-width or discharge
row; `scripts/0150-store.R` sets no `UV_CONSTRAINT`; `scripts/0220-fiss-xls-parse-nfc.R` stamps on all of `R/`, and the
stamp has moved again since #449 was filed, to the merge of #365's branch, which touches no parser file;
`scripts/0280-literature-verify.R` checks research files alone only beside stub copies of its two tables) and against
move 27's open pull request, which adds `vignettes/tuning-outcomes.Rmd` and edits `data-raw/vignette_bib.R`, the files
#455 and #454 change, and leaves the Bayesian-practice bibliography's `link` version at 0.78.2; the open work of cred
and wet on the new moves' subjects (cred's open issue on the PDF reader's version, which #447 names, searched
`repo:NewGraphEnvironment/cred is:open markitdown`; wet's open issue on donor departures at ungauged sites and its
open move on the departure scripts, which #448's second route would ask of, searched
`repo:NewGraphEnvironment/wet is:open departure`) · the research-file check, which flagged six files: five carried as
before, `research/chinook_stream_size.md` and `research/thermal_requirements.md` by #432 and #433 (move 51),
`research/fdis_export.md` by #431 (move 52), `research/grayling_rearing_tuned.md` by #427 (the tuning-pages track) and
`research/field_gradient.md` by #329, and one new issue, filed for the next pass to place: `research/flow_requirements.md`,
over the length limit at 3,026 prose words since move 26's write-up of the gauge table (PR #450) · the pass's own
issue, #458 · moves 55 to 60; moves 59 and 60 wait on move 27; batch 46's Touches names the files a promotion rewrites
in place of `inst/vignette-data/`; #449 ranked first, a recurrence; no closures

### Moves rows (after move 54)

| - [ ] 55 | #9001 | 74: evidence rows: row 1027's note and the coho follow-ups (2 issues) | open | AD | — | opus |
| - [ ] 56 | #449 | 76: `0220`'s stamp on the parser's own files (1 issue) | open | Y | — | sonnet |
| - [ ] 57 | #447 | 77: `0150` holds the PDF reader on build and update (1 issue) | open | W | — | sonnet |
| - [ ] 58 | #448 | 78: low flow on segments (1 issue) | open | Q | — | fable then opus |
| - [ ] 59 | #1 | 79: the planning-method article (1 issue) | open | R | 27 | opus |
| - [ ] 60 | #9002 | 75: the articles after move 27: the Bayesian-practice bibliography's `link` version, check values in the outcomes article (2 issues) | open | R | 27 | opus |

### Order rows (after row 73)

| 74 | #9001 | evidence table, row 1027's note and the coho follow-ups: #442, #444 | 2 | whether the coho works found are filed and the `coho` store updated and pushed in this move, with a person present, or left to a later store sitting | — | one `0280` run once every row has changed, each row read against its PDF; move 60 appends a row too, and neither waits on the other |
| 75 | #9002 | articles after move 27: #454, #455 | 2 | which `link` version the Bayesian-practice article cites, the tuning run's or the full build's; if no source states a westslope cutthroat rearing gradient or stream size, whether that section keeps no life-history sentence or cites a source from outside the region | — | one bibliography rerun, one method-bundle rebuild and one regeneration of the tuning pages, on move 27's merged articles |
| 76 | #449 | `0220`'s stamp on the parser's own files: #449 | 1 | whether the committed group GeoPackages match a rerun byte for byte (the issue's option 1) or are documented to match only at their stamp commit (option 2); whether the five groups' committed GeoPackages are rewritten at the new stamp | — | recurred since it was filed: the stamp moved again with a commit that touches no parser file |
| 77 | #447 | `0150` holds the PDF reader on build and update: #447 | 1 | a store build that forgets the setting garbles two-column PDFs with no warning: fix that here now, or leave it to the command line until cred holds the reader | — | one edit to `0150`'s build and update path; a build that omits the variable garbles two-column text and nothing reports it |
| 78 | #448 | low flow on segments: #448 | 1 | flag segments near a need here, or ask wet for a dry-year ratio by region | — | the gauge table move 26 landed is the input either way, read beside wet's monthly error |
| 79 | #1 | the planning-method article: #1 | 1 | — | likely | its plan was drafted and reviewed at move 27; it takes its place in the menu move 27 restructures |

### Batch 46, Touches line (replace its last line)

From: `data/tune/`, `data/compare/`, `inst/vignette-data/`, `inst/method/settings.csv`

To:

```
`data/tune/`, `data/compare/`, `inst/vignette-data/chinook_rearing.rds`, `inst/vignette-data/method.rds`,
`inst/vignette-data/bulk_context.rds`, `inst/vignette-data/bulk_segments.rds`, `inst/vignette-data/bulk_water.rds`,
`man/figures/readme-bulk.png`, `vignettes/tuning-chinook-rearing.bib`, `vignettes/tuning-method.bib`,
`vignettes/tuning-stream-splits.bib`, `vignettes/tuning-bayesian-practice.bib`, `vignettes/tuning-outcomes.bib`,
`inst/method/settings.csv`, `research/tuning/`
```

### Batch sections (before `## Singles`)

### 74. Evidence table: row 1027's note, the coho follow-ups

- [ ] Carried by move 55, #9001

#442 (filed 2026-12-15 by the review of #412): data row 1027's note (Bradford and Heinonen 2008) gives Q50's
coefficient of variation from ten years of gauging as about 36 %, where the page prints 3 to 6 % across a line break;
correct the note, the research file needing no edit. #444 (filed 2026-12-15 from move 25): the works it names as not
read (Brett 1952 and Konecki et al. 1995, which `research/coho_rearing.md` lists as not held, and Pess et
al. 2002, never searched for and named in no coho file's gaps section, most likely the Snohomish spawner-abundance
paper, which would bear on `research/coho_spawning.md`'s topic), searched for and filed through `0270
--collection coho` where found; Sandercock's relayed coho spawning-to-emergence total as a numeric `degree_days` row
once its original (Fraser et al. 1983) is read, by the relayed-value rule (the eight coho `degree_days` rows hold no
such total: four record none found, four are qualitative; the plan says whether data row 665's "none" row stays beside
it, since `0280` counts degree-day totals by species and stage); a research-only mode of `0280` in place of the
instructions file's stub-table recipe; and its drafting notes, which go where the instructions file keeps the drafting
conventions. Its item on data row 1036 asks for no change unless the plan finds room for it in
`research/coho_rearing.md`. The new row makes `research/coho_incubation.md`'s "data rows 664 and 665 record none" and
`research/thermal_requirements.md`'s "No source read gives degree-days to emergence for ... CO" false, so both change
with it; move 51 re-verifies `research/thermal_requirements.md`, and whichever merges second brings `main` in. The
shared cost is one `0280` run once every row has changed, each new or edited row read against its PDF first. Move 60
appends a row to the evidence table too (#455's westslope cutthroat rearing row); neither needs the other's, so this
move starts now, and whichever merges second brings `main` in and renumbers its new rows and their citations. Gate: whether the works found are filed and the `coho` store
updated and pushed in this move, with a person present, or left to a later store sitting (a store update is also
where a build that omits #447's setting would bite). The instructions file's and `scripts/README.md`'s lines on `0280`
and on drafting rows change with it, named here in words. Members: #442, #444.

**Touches:** `data/literature_evidence.csv`, `data/coho_additions.csv`, `data/coho_members.csv`,
`scripts/0280-literature-verify.R`, `research/coho_rearing.md`, `research/coho_incubation.md`, `research/coho_spawning.md`,
`research/thermal_requirements.md`

### 75. Articles after move 27: the Bayesian-practice bibliography's `link` version, check values in the outcomes article

- [ ] Carried by move 60, #9002

#454 and #455 (both filed 2026-12-17 from move 27, whose pull request adds the outcomes article and edits the
bibliography script, open at this pass). #454: `data-raw/vignette_bib.R` sets every article's software versions from the
chinook bundle's run ledger (`link` 0.78.1), while the Bayesian-practice article's bibliography has cited 0.78.2 since
#204, so each rerun rewrites it; decide which the article cites, then make the script write that and nothing else.
#455: the method bundle's `outcomes` carries the names of each key's checks pointing away, not their values; carry the
values from the check register's evaluated rows, so the outcomes article can say which half of a check failed (on
move 27's branch the bundle takes them from the report helper in `R/tuning_report.R`, whose md5 each key's
generated page pins and which writes their README's table, so an edit regenerates every page under
`research/tuning/`); and a westslope cutthroat rearing row on gradient or stream size, read against its PDF by #331's
rule, so that key's section gets a cited life-history sentence (move 55 appends rows to the evidence table too:
whichever merges second brings `main` in and renumbers its new rows and their citations). Both need move 27's merged articles, so the move waits
on move 27; split from it, they join another move. One bibliography rerun, one method-bundle rebuild and one regeneration of the tuning pages serve both;
the new row needs one `0280` run. A promotion also reruns the bibliography script, so this move is best landed before
move 8's promotion, which would otherwise rewrite the Bayesian-practice bibliography's version again (an order of
preference, not a wait). Gate: which `link` version the Bayesian-practice article cites (the tuning run's 0.78.1, or
the full build's 0.78.2, which its full-network discussion names); if no source states a westslope cutthroat rearing
gradient or stream size, whether that section keeps no life-history sentence or cites a source from outside the
region. Members: #454, #455.

**Touches:** `data-raw/vignette_bib.R`, `vignettes/tuning-bayesian-practice.bib`, `vignettes/tuning-outcomes.Rmd`,
`vignettes/tuning-outcomes.bib`, `data-raw/vignette_method.R`, `inst/vignette-data/method.rds`,
`tests/testthat/test-vignette-data.R`, `R/tuning_report.R`, `tests/testthat/test-tuning-report.R`,
`research/tuning/`, `data/literature_evidence.csv`

### 76. `0220`'s stamp on the parser's own files

- [ ] Carried by move 56, #449

#449 (filed 2026-12-16 from move 43): `0220` stamps a group's GeoPackage with the last commit touching the script, all
of `R/`, the codes table, the seen list and the group's fetch files, so any commit under `R/` moves the stamp and the
committed GeoPackages stop matching a rerun by one field (`gpkg_contents.last_change`), the rows unchanged. It has
recurred since it was filed: the stamp on `main` has moved again, to the merge of #365's branch, which touches no
parser file, so it ranks first. Gate: whether the committed group GeoPackages match a rerun byte for byte (the
issue's option 1: stamp on the `R/` files the parser reaches, with a test holding that list to what the script calls)
or are documented to match only at their stamp commit (option 2: keep all of `R/` and say so in the script header and
the FDIS research file; it edits `research/fdis_export.md`, which move 52 folds, so on option 2 it follows move 52);
and whether the five groups' committed GeoPackages are rewritten at the new stamp, by a rerun of `0220` and `0225` on
the machine holding the workbooks (stored data, named here in words). Members: #449.

**Touches:** `scripts/0220-fiss-xls-parse-nfc.R`, a new `tests/testthat/test-fiss_stamp.R`

### 77. `0150` holds the PDF reader on build and update

- [ ] Carried by move 57, #447

#447 (filed 2026-12-16 from move 50): since #430 every `0150` build and update needs `UV_CONSTRAINT` set to
`scripts/uv_constraints.txt`, and no script sets it, so a build or update that omits it can run the words of two-column
pages together and nothing reports it. Gate: fix that here now (`0150` sets it for `build` and `update` when the
caller has not, says so in its output and drops it once cred's open issue on the reader's version is done), or leave
it to the command line and wait on cred. It shares `scripts/0150-store.R` with move 53, whose branch already edits the
build and update path (a check for files not on disk): whichever merges second brings `main` in. The instructions file's and `scripts/README.md`'s lines that give the variable change with it, named
here in words. Members: #447.

**Touches:** `scripts/0150-store.R`, `research/pdf_reader.md`

### 78. Low flow on segments

- [ ] Carried by move 58, #448

#448 (filed 2026-12-16 by move 26, the segment piece of #227): segments carry only normal window flows, which overstate
a dry year's low week most on small streams (in the gauge table, a dry year's window mean in BULK and MORR's June to
September windows is 24 to 34 % of normal under 100 km², against 62 to 76 % at 1,000 km² and more). Gate: flag
segments whose normal window flow lies near a need in `research/flow_requirements.md`, reading a dry year's departure by
basin size from the gauge table (knowledge's to build, the window flows rerun first, since their output is ignored); or
ask wet for a dry-year ratio carried to segments by region, which is wet's donor method (wet's open issue on donor
departures at ungauged sites carries a window mean's departure well and a 7-day minimum poorly), a request to wet and
not a second method here. Either way wet's monthly error is read first: routed PCIC reads a median 17 % high in July
and August. Members: #448.

**Touches:** `data-raw/segment_window_flow.R`, `research/window_low_flow.md`, a new `data-raw/segment_low_flow_flag.R`

### 79. The planning-method article

- [ ] Carried by move 59, #1

#1 (filed 2026-09-03; split from move 7, left out of move 17, carried in batch 38 of move 27 until that move's gate left
it for this pass on 2026-12-17, as move 27's open pull request records): one public article,
`vignettes/planning-method.Rmd`, on how the watershed-group priorities are built, for reports to port as an appendix.
Its body carries the plan drafted and reviewed at move 27: a bundle script writing counts with each source's md5, the
article in the reader's order with one worked case before the counts, limits read from the code, references through
the bibliography script, and its own `_pkgdown.yml` section and menu entry. It shares `_pkgdown.yml`, the navbar test
and the bibliography script with move 27, which restructures the articles menu into hubs and spokes, so it waits on
move 27's merge; split from move 27, it joins another move. It shares `inst/NOTICE.md` with move 54 and the
bibliography script with batch 75 (move 60): whichever merges second brings `main` in. Members: #1.

The instructions file's paragraphs on the articles and their bundles gain the new article's, named here in words.

**Touches:** a new `vignettes/planning-method.Rmd`, a new `vignettes/planning-method.bib`, a new
`data-raw/vignette_planning.R`, a new `inst/vignette-data/planning_method.rds`, a new
`tests/testthat/test-vignette-planning.R`, `inst/NOTICE.md`, `_pkgdown.yml`, `tests/testthat/test-pkgdown-navbar.R`,
`data-raw/vignette_bib.R`, `data-raw/README.md`, `tests/testthat/test-vignette-data.R`


## Errors Encountered

| Error | Resolution |
|-------|------------|
