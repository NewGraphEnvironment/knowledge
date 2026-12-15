# Task: research/flow_requirements.md: re-verify against its sources (#412)

`research/flow_requirements.md` (2,226 prose words, under the length limit) was last verified on 2026-10-09, and the
research-file check flags it for age. Its header names data rows 687–1070 and seven earlier rows of
`data/literature_evidence.csv`, and the gate log of 2026-10-11. The table now holds 38 more rows whose `variable` is
`instream_flow`, `depth` or `velocity` (data rows 1146 to 1304): 33 grayling depth and velocity rows from 12 sources, and
5 `instream_flow` rows coded `FISH` from two, the Province's 2022 environmental flow standard among them, which bears on
the generic floor the file takes from Ptolemy's BC standards. The grayling row's depth and velocity cells name the sources
and counts of 2026-10-09; its statement that grayling has no cited flow need still holds (grayling's only
`instream_flow` rows are `none` rows). Re-read it against those rows, the group's `Fisheries/flow` collection and the
`flow` store, and the latest `0280` log. The header gives that collection 40 items while `data/flow_members.csv` lists
26 rows: say which the collection holds now. Revise what has moved, say which rows each statement rests on, and give it
a current `**Verified:**` date; its `research/README.md` row says what it covers today.

Backlog move 47 (#412), a one-issue move that is its own umbrella (`planning/backlog.md` §66; `Touches:`
`research/flow_requirements.md`). Move 26's #227 flags segments against the thresholds this file states, so move 26
waits on this move; this issue edits no line of move 26's files.

## Decided at the gate

No plan gate in this pane: drafted by the dispatched session and parked, for the coordinator's plan gate (or the owner
at the resume). Mechanism decisions made here, none reaching upstream:

- The re-check is read-only measurement first (Phase 1), written into `findings.md`; the file is revised only from
  those measurements. The helper scripts stay in the session scratchpad (not committed): the file is prose, and the
  repo's own gate (`0280`) already holds its rows.
- The 2022 standard's rows already say what it is (sensitivity classes, not a floor), so Phase 1 confirms it against the
  PDF rather than leaving the wording open.
- The file is revised in place, with no dated section and no per-issue log (`planning.md`, "One topic file, revised in
  place"); it keeps one `**Verified:**` date, today's at the build.
- A statement is changed only where a row, the collection or a source says it moved; prose that still holds is left
  alone (surgical edits), and the 2026-10-09 audit narrative stays as the record of what was checked then.

## Phase 1: Measure what moved (read-only, into findings.md)

Counting rule, written once and used for every figure: a **cell** is a species × life stage × variable of the gate's
flow grid, filled by the gate's own predicate (`meets_flow` and `FLOW$bounds` in `scripts/0280-literature-verify.R`,
lines 722-726), split into valued rows and `none`-only, and old (data rows up to 1070) and new (1146-1304). Recount from
today's table, never from the file's figures.

- [ ] Members re-check: this is a one-issue move (`MEMBERS=none`), so none runs
- [ ] **Rows edited in place since the 2026-10-09 table** (the plan review's Blocker): diff data rows 1-1070 of
  `data/literature_evidence.csv` between `git show dbaceb05:data/literature_evidence.csv` (the last commit before
  2026-10-10 touching the table) and today, restricted to `instream_flow`, `depth` and `velocity`; read each changed row
  against the sentence it supports. Known at planning: row 698 (CH spawning depth) was `min 30 cm`, `expert`, and is now a
  `qual` row with no bound or value, so the species table's "criteria ≥24–30 cm" for CH must be re-derived; rows 497, 498 and
  876–880 had their `citation_key` respelled (`hagen_weber2019Limitingfactors`)
- [ ] Recount the species table's cell figures ("15 rows", "18 / 17 rows", "6 / 5 rows", and the rest) by the counting
  rule above, for every cell, not only those that cite row numbers; run the gate's grid (7 species × 9 cells, minus 3 SK
  skips = 60) and list which cells moved (at planning, three GR cells: spawning depth, spawning velocity, rearing
  velocity) and which are `none`-only (21 at planning)
- [ ] Check every data row number the file cites (a scratchpad script that extracts each number or range and prints the
  row's species, stage, variable, bound, value and source beside the sentence it supports); a cited row whose species,
  variable or value no longer matches its sentence is a finding. For the cells that cite no rows (CH, CO, SK, WCT depth and
  velocity), list the rows each figure counts, so each statement says which rows it rests on
- [ ] Re-derive the table-level counts: every row with `variable` `instream_flow`, `depth` or `velocity` (429 at
  planning: 7 earlier, 384 in 687–1070, 38 in 1146–1304, none in 1071–1145), by the counting rule; note the 15 GR
  `discharge` rows and the GR `swim_speed` and `leap_height` rows of 1146–1304 against "How to read the rows" and "Left out"
- [ ] Audit meaning, per row, for every one of the 38 new rows the revision cites by number or counts as filling a cell,
  against its PDF page (the `0280` log shows the quote verifies only: `scripts/logs/habitat/20261206_literature_verify.csv`
  had 0 failures, 23 `verified_text`, 13 `verified_table`, 2 `verified_ocr`, rows 1241 and 1246); report the rest as
  gate-verified, not meaning-read
- [ ] Read the generic-floor question from the rows: the 2022 standard's rows 1146–1149 are `FISH`, `expert`, 20 and 10
  percent MAD, `monthly_mean`, with no `bound`, and their notes call them sensitivity classes that protect flow needs
  rather than state one; row 1150 (Iacarella) is a `qual` with no threshold. Confirm against the PDFs, then decide the
  wording: neither a second floor nor a restatement of Ptolemy's, so the sentence "These are the provincial instream-flow
  standards" and the `metric`, `bound` and "Comparable after scaling" bullets may need a clause
- [ ] Provenance of the 38 new rows: at planning only 4 of the 14 sources (Ministry of Forests 2022, Iacarella 2025,
  Stewart et al. 2007, Stuart & Chislett 1979) are in `Fisheries/flow`; the other 10 (29 GR rows) come from the grayling
  collection (`data/grayling_members.csv`, `data/grayling_additions.csv`) and their PDFs through `0280`'s `group_pdfs`, not
  the `flow` store. Re-verify the split from a cred snapshot of the local Zotero database (NewGraphEnvironment group only,
  library 4733734), and write it into the header's "Produced by"
- [ ] Count the `Fisheries/flow` collection (`FWTJDD8Z`) through the cred snapshot (a single-shot snapshot may refuse; retry
  as `0280` does) and compare it with `data/flow_members.csv` (26 data rows) and `data/flow_additions.csv` (17 data rows;
  at planning an immutable read, which ignores the WAL, gave 43 top-level items, all with a PDF, all 26 members in the
  collection); say which the collection holds and how many carry a PDF
- [ ] Read the `flow` store's entry without touching the local store: from the repo root,
  `Rscript -e 'cred:::.crd_manifest_read("s3://fresh-bc/rag/")'` and read `$stores$flow` (documents, chunks, date, head);
  it needs the AWS keys of `~/.Renviron`. Never `crd_store_connect()`, which can replace a local store with the bucket's.
  Record the date of reading beside what it says
- [ ] Read the file's statements about the gate log and `data/life_history_timing.csv` against today's files (at planning
  the timing table covers BULK, MORR, UFRA and COTR, CH only for the last two, with no `rearing` rows and no GR; the file's
  "covers only BULK and MORR" is stale)

## Phase 2: Revise `research/flow_requirements.md`

- [ ] Header: today's `**Verified:**` date for the file, with **read dates** where a claim is about a live source (the
  collection's item count and PDFs, the store's entry, the table's last change and row count, the gate log), since one date
  over the whole file overstates what was re-read; the data-row ranges now including 1146–1304; the gate log
  `20261206_literature_verify.csv`; and "Produced by" saying which sources come from `Fisheries/flow` and which from the
  grayling collection
- [ ] The species table and Status paragraph: recounted figures by the counting rule, CH spawning depth after row 698's
  change, GR's depth and velocity cells (sources, row counts, what the rows are, which fill no cell), WCT and BT where a row
  moves them, and each statement saying which rows it rests on (or, for the unchanged CH, ST, CO and SK cells, the rows
  its figure counts)
- [ ] "The generic floor": the 2022 standard's place from Phase 1's reading, and the narrowed sentence about the provincial
  standards
- [ ] "Left out, and why", "How to read the rows" and "Comparing a need with #42's monthly flows": change a line only where a
  row or file now disagrees (the stale timing-table sentence, percent-MAD `monthly_mean` rows with no bound, rearing depths)
- [ ] Keep every number in the prose derived from a Phase 1 measurement; stay under the research-file limit (3,000 words,
  2,226 now); each `code:`-style phrase whole on one line

## Phase 3: README row and neighbours

- [ ] `research/README.md`'s `flow_requirements.md` row says what the file covers today, kept to one line edit (other moves
  list `research/README.md` among their `Touches`)
- [ ] Neighbours, by disposition: `research/modelled_discharge.md` (line 166) and `research/habitat_literature.md`
  (line 16) are pointers, leave them unless they restate a figure that moved; `CLAUDE.md` line 160 stays valid. Read, and
  do not edit, `research/grayling_rearing_tuned.md` (move 46 rewrites it), `research/westslope_cutthroat_rearing_tuned.md`
  and `research/rainbow_rearing_tuned.md`: check only that the rows they cite (998, 1003, 1039, 1040, 961) still say what
  they cite them for, and report a mismatch in the PR. `planning/backlog.md` is the sweep's file

## Phase 4: Checks and close

- [ ] `bash /Users/airvine/Projects/repo/soul/skills/_shared/research_check.sh` (soul's, outside this repo) no longer flags
  the file for age (at planning: `words=2226 sections=1 verified=2026-10-09 FLAG age`); adding `#N` to headings or splitting
  sections must not trip its `sections` reason
- [ ] Not a check of this change, so not run as one: `0280`'s research-file quote gate does not list this file in
  `QUOTED_DEFAULT`, and `tests/testthat/test-literature.R` never reads it. Run `0280`'s evidence gate only if a data file
  changes (none should)
- [ ] Public-repo scan: no private repo name, host or home path in the file, `findings.md` or the PR text
- [ ] `/code-check branch` (at least three rounds; a prose file, so each round reads each changed sentence against its row
  and each number against the Phase 1 measurement)
- [ ] `/planning-archive`, then `/gh-pr-push`; the PR body carries `Closes #412`

## Owed at the end (reported, done after merge)

- [ ] Move 47's row in `planning/backlog.md` is ticked by the next `/backlog-sweep` once the PR merges; move 26's
  wait on this file is read by that pass, not edited here

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (once over the branch, `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion
- [ ] Every number and row citation in the revised file traces to a Phase 1 measurement in `findings.md`; the
  research-file check does not flag the file; row 698's consequence for the CH depth figure is resolved; the header says
  which sources are from the flow collection and which from the grayling collection; the collection count and store entry
  carry their read dates
