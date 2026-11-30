# Task: Backlog sweep 2026-11-29 (#305)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be
started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work. This plan is the sweep's report (steps 0 to 4 of `/backlog-sweep`); the owner's
yes to it is the go. The build then writes `planning/backlog.md`, files the umbrella issues and the research issue,
comments the agreed closure's reason, and opens one pull request that closes #305 and the agreed closure when it merges.

Sweep: 7 moves, 10 batches, 1 closures, 70/70 placed

## Decided at the gate

- No plan gate in this pane: dispatched by the coordinator after the owner's yes, so the plan parks for the
  coordinator's plan gate, which holds a sweep plan for the owner (the owner's yes there is the go).
- The draft the lane check read is committed as `planning/active/backlog_draft.md`: the build writes
  `planning/backlog.md` from it (copied over, with the go's changes and step 7's umbrella numbers in place of 9022 to
  9028), so a build on any machine starts from the file this report describes.
- Mechanism, decided here: new moves are ordered by the lane check's clashes. An open move keeps its place and a
  clashing new move waits on it, except where the ranked top three puts the new move above it (moves 22 and 23 above
  move 13). Move 20 is in flight, so a new move that clashes with it waits on it; move 24 clashes with nothing and
  waits on nothing, because move 20's last folds need it.
- Mechanism, decided here: `#14` and `#130` leave the singles for batch 32, because the cred releases they waited on
  shipped on 2026-11-29 (the WAL-aware read and a guarded copy in 0.12.0; each document's item record in 0.13.0).
- Mechanism, decided here (from the Plan review): #290 stays in batch 32 as the cred floor raise, not a filter: cred
  0.9.0 (2026-11-28) already prints only the pushed store's manifest entry, and `0150` still checks only for 0.5.0.
- Mechanism, decided here: `bull_trout_tuned.md`, `chinook_rearing_tuned.md` and `grayling_rearing_tuned.md` stay
  covered by #211 (move 13), as the 2026-11-24 pass decided, and the other length flags by move 20's issues; only
  `habitat_literature.md` (flagged for age) has no issue, so one is proposed.

## Open decisions

1. **Close #81 as done?** Every task in its body is ticked and each landed in PR #212 (move 4), checked against
   `origin/main` a7a0320c and confirmed by the Plan review. Its decisions came from Al (2026-10-20, 2026-10-27), so it
   closes only on Al's word. On a no, the build writes no closure and places #81 in `## Singles` with the reason given.
2. **Two existing rows change their `waits on`:** move 13 (#232) adds 22 and 23 (it clashes with each on `CLAUDE.md`
   or `research/README.md`, and both rank above it); move 8 (#177) adds 27 (both edit `vignettes/tuning-method.Rmd`
   and `inst/method/pipeline.csv`; move 8 waits on your word for the next retune, so ready work does not wait on it).

## The report

### Proposed closures

- **#81** (Separate map making from the comparison): done. Its asks, each against `origin/main`: patch the existing
  pages (done 2026-10-20, local); the interactive map's fixes (landed in #79, closed); `0330` draws no maps
  (`STAGE=maps` stops) and writes one GeoPackage per species × stage with the gq QGIS style (PR #212); each segment's
  class, grade, size, distance, branch and waterbody (PR #212); GeoPackages opt-in (`GPKG` defaults off,
  `STAGE=gpkg`); the floodplain table its own step (`STAGE=floodplain`); a separate script for the example map
  (`data-raw/readme_figure.R`, which draws the README's Bulkley map); PNGs no research file shows removed and HTML pages
  no longer written (5 PNGs left, each cited; `0330` never calls `knw_compare_map()`). No ask open. Closes only on Al's
  word (Open decision 1).
- **#223** closed since the last pass (the singles list still named it); the file moves it to `## Closed and
  transferred`, no action.

### Moves and their batches

**Move 22, "Backlog move 22: `0270`'s uploads and entities, `0150` on cred's item record and WAL read"** (model
`opus`: multi-file code with real choices: how the held item is patched, which stores are rebuilt and how the harvest
documents survive). Waits on move 20 (`CLAUDE.md`).

- Batch 31, `0270`'s failed uploads and CrossRef entities: #286, #278. Gate: whether a re-run patches the one held
  `&amp;` item or a one-off patch does. Why here: both edit `0270`'s item and attachment writes; one dry run and one
  live run test both. Touches `scripts/0270-habitat-collection-build.py`, `scripts/0153-reports-to-zotero.py` (if its
  upload function returns the attachment key it creates; `0275` and `0276` call it too), `scripts/README.md`.
- Batch 32, `0150` on cred's item record and WAL read: #130, #290, #14. Gate: which stores are rebuilt, and whether
  the harvest documents in `fraser`, `peace` and `pine` go into Zotero first. Why here: one cred floor (0.13.0, which
  also settles #290), one change to `0150`'s build (cred's WAL-aware read and guarded copy in place of `0150`'s
  `snapshot()`, and `data-raw/zotero_copy_check.R` with it), one rebuild of each cred-built store so cred's item
  record fills, `crd_store_check()` run, and `data/zotero_key_map.csv` extended (#14's own work: cred 0.13.0 records
  the item; a document is still identified by its attachment path). Whether `0280` and `0270` follow cred's guarded
  copy is decided and filed as its own piece. Touches `scripts/0150-store.R`, `data-raw/zotero_copy_check.R`,
  `data/zotero_key_map.csv`, `scripts/README.md`, `CLAUDE.md`.

**Move 23, "Backlog move 23: two new literature stores, kokanee and sockeye, beaver and floodplain"** (model `fable
then opus`: the plan sets the scope of two literature searches and a counting rule link will adopt; the build is
`0270`, `0150` and a research file). Waits on moves 20 and 22 (`scripts/README.md`, `scripts/0150-store.R`,
`CLAUDE.md`; its stores are built on the fixed item writes and floor).

- Batch 33, two new literature stores: #304, #275. Gate: collection names and parents, one store per collection, each
  scope and build list, and whether #275's search across both stores is `/lit-search`'s or `0150 ACTION=query`'s. Why
  here: `0270`, `0150` build and push in one sitting; link's open kokanee issue is held on #304. Touches
  `scripts/0150-store.R`, new `data/kokanee_sockeye_{members,additions}.csv`, `data/beaver_{members,additions}.csv`,
  `data/floodplain_{members,additions}.csv`, a new `research/kokanee_sockeye.md`, `research/README.md`,
  `scripts/README.md`, `CLAUDE.md`.

**Move 24, "Backlog move 24: the evidence gate passes again"** (model `sonnet`: well specified, the issue sets the
rule; the gate's own check is the test). Waits on nothing.

- Batch 34: #282. Gate: none (`text` where the replacement's text layer carries the passage, else `ocr`; the note goes
  in `research/zotero_database.md`). Why here: `0280` has exited 1 on every run since 2026-11-26 (42 `quote_not_found`
  on the 2026-11-27 log); move 20's quoted folds (#264, #292) and batch 35 need it to exit 0. Touches
  `data/literature_evidence.csv`, `research/zotero_database.md`.

**Move 25, "Backlog move 25: coho life history, upper Fraser coho records"** (model `opus`: a quoted review audited for
meaning per statement, and a records script with stored-data choices at the gate). Waits on moves 13, 20, 22, 23
(`CLAUDE.md`, `research/README.md`, `scripts/README.md`) and 24 (its gate).

- Batch 35, coho life history: #287. Gate: the topics, BC first; whether the missing PDFs are filed first. Why here:
  quoted from the `coho` store and checked by `0280`, which move 24 makes pass. Touches a new
  `research/coho_life_history.md`, `scripts/0280-literature-verify.R`, `inst/NOTICE.md`, `research/README.md`,
  `data/coho_additions.csv`.
- Batch 36, upper Fraser coho records: #289, #285. Gate: the Pacific Salmon Foundation's flags as a `v2` column, a
  separate table or `research/` only; whether to track the CU-DU decoder with its NOTICE row; the eDNA verdict
  definitions. #289's rerun on the 2026 lab results waits on the lab: split it when reached. Why here: both revise
  `research/coho_upper_fraser.md` and its records; batch 35 shares their NOTICE and index lines. Touches
  `data-raw/coho_upper_fraser_records.R`, `research/coho_upper_fraser.md`, `inst/NOTICE.md`, and on a v2 set
  `R/nuseds_records.R`, `scripts/0340-nuseds-build.R`, `data/nuseds_README.md`, `data/nuseds_release.csv`,
  `tests/testthat/test-nuseds.R`, `scripts/README.md`, `CLAUDE.md`; a new `data/cu_du_decoder.csv` if the decoder is
  tracked.

**Move 26, "Backlog move 26: low flow in life-stage windows"** (model `opus`: one analysis with a design choice made on
its gauge result). Waits on moves 13, 20, 23 (`research/README.md`) and 25 (`inst/NOTICE.md`, `research/README.md`).

- Batch 37: #227. Gate: flag segments whose window flow lies near a threshold, or ask wet for a dry-year ratio, with
  the gauge table in hand. Why here: its own analysis on wet's gauges (split from move 14); wet's monthly error is
  done, its donor departures run at four streams, and an open wet issue on routed PCIC's monthly shape bears on the
  late-summer windows. Touches new `data-raw/window_low_flow.R`, `data/window_low_flow_gauges.csv` and
  `research/window_low_flow.md`, `research/README.md`, `inst/NOTICE.md`.

**Move 27, "Backlog move 27: articles as hubs and spokes, the planning-method article, the terms a readability pass
finds"** (model `fable then opus`: #291 is a trial of a layout whose result sets a general writing rule; the build is
article edits and one bundle rebuild). Waits on moves 13 (`inst/method/settings.csv`, `CLAUDE.md`) and 20, 22, 23 and
25 (`CLAUDE.md`).

- Batch 38: #291, #1. Gate: which articles are hubs, what the outcomes hub computes from, #1's section; #1 describes
  the report-priority pipeline as it stands and says what move 11 (waiting) would change. Why here: one article menu
  written by hand in `_pkgdown.yml`, one navbar test, one site build. Touches `_pkgdown.yml`,
  `tests/testthat/test-pkgdown-navbar.R`, the four tuning articles, new `vignettes/tuning-outcomes.Rmd`,
  `vignettes/planning-method.Rmd` and their `.bib` files, `data-raw/vignette_bib.R`, `CLAUDE.md`.
- Batch 39: #299. Gate: rebuild the method bundle with this move, on the database's host against the published
  build's evidence, or with move 8's promotion. Why here: after batch 38, so each term is defined where the new layout
  first uses it; one bundle rebuild and one blind pass before and after. Touches `vignettes/tuning-method.Rmd`,
  `vignettes/tuning-chinook-rearing.Rmd`, `vignettes/tuning-stream-splits.Rmd`, `inst/method/settings.csv`,
  `inst/method/pipeline.csv`, `data-raw/vignette_method.R`, `inst/vignette-data/method.rds`,
  `tests/testthat/test-vignette-data.R`.

**Move 28, "Backlog move 28: personal Zotero library triaged"** (model `opus`: a triage script extended to a library
with no group id, and about 280 verdicts). Waits on nothing.

- Batch 40: #295 (split from move 21). Gate: whether a personal item that is only reading is discarded or kept where
  it is. Why here: one sitting with Zotero and the Web API key, Al present. Touches `data-raw/zotero_library_triage.py`,
  `data/zotero_library_triage.csv`, `scripts/0276-zotero-libraries-merge.py`, `data/zotero_library_merges.csv`,
  `data/zotero_attachment_verdicts.csv`, `research/zotero_libraries.md`.

**Into an existing open move:** #292 (`research/grayling_life_history.md`) joins batch 29 (move 20, #272): #272's body
already lists it; the file's batch 29 Order row, prose and Touches line gain it, and the Moves row reads 9 issues.

**Singles:** #277 (the code table's unidentified-fish codes block brook trout and mountain whitefish absences too;
model `opus`): its three questions are the owner's (whether EB joins group `char` would hide BT absences); it comes
after #281 on the baselines track, which edits the same table, and any edit is a new evidence recipe, so before or
after #219's `fdis/v3` upload is part of its gate. #76 leaves the singles: it is named on the publish track.

**Tracks** (named on the track line, not batched): publish is now #301 (`track:publish`, which folded in #220): #219
first, then #276, #302, #303 and #76 in #301's order; #303 waits on link's province-wide parent build, #302 on link's
target-group tuned build. Baselines (#139): #280 next (its evidence, #140, merged in PR #283), then #281.

**The Order table** gains the `headless` column: `likely` on batch 34 only (its gate is `—`), `—` on every other row.

### Ranked top three

1. **Move 24** (#282): the evidence gate exits 1 on every run since 2026-11-26 and recurs each time `0280` runs; a new
   row's failure hides among 42 old ones, and move 20's quoted folds and #287 cannot show a clean check until it passes.
2. **Move 22**: the cred releases #130 and #14 waited on shipped on 2026-11-29; the floor raise also makes every push
   log commit as printed (#290, a leak hazard in this public repo that a review caught once); move 23's stores are
   built on it.
3. **Move 23**: link's kokanee issue is held on #304's counting rule.

### The lanes the pass makes

The lane check on the corrected draft (2026-11-30) prints no `UNKNOWN`; each `CLASH` pair the pass makes, and which
waits:

| pair | on | waits |
|---|---|---|
| 8, 27 | `vignettes/tuning-method.Rmd`, `inst/method/pipeline.csv` | 8 (waiting on Al's word; Open decision 2) |
| 13, 22 / 13, 23 | `CLAUDE.md`, `research/README.md` | 13 (22 and 23 are ranked) |
| 13, 25 / 13, 26 / 13, 27 | `research/README.md`, `CLAUDE.md`, `inst/method/settings.csv` | the new move |
| 20, 22 / 23 / 25 / 26 / 27 | `CLAUDE.md` or `research/README.md` | the new move (20 is in flight) |
| 22, 23 | `scripts/README.md`, `scripts/0150-store.R`, `CLAUDE.md` | 23 |
| 22, 25 / 22, 27 | `scripts/README.md`, `CLAUDE.md` | 25 / 27 |
| 23, 25 / 23, 26 / 23, 27 | `research/README.md`, `scripts/README.md`, `CLAUDE.md` | the later move |
| 25, 26 | `inst/NOTICE.md`, `research/README.md` | 26 |
| 25, 27 | `CLAUDE.md` | 27 |

Moves 24 and 28 clash with nothing. No older batch's Touches line is narrowed: no clash names a directory.

### Research issue proposed

Title: `research/habitat_literature.md: re-verify against what it describes`. Body:

> **If we do it:** `research/habitat_literature.md` states what the evidence table now holds, with a current
> `**Verified:**` date. **If we never do:** the research-file check keeps flagging it, and a reader takes a 2026-09-30
> summary of the CH and BT literature for the current one, while `data/literature_evidence.csv` has since gained the
> grayling, bull trout, coho and passage rows.
>
> The research-file check flagged it for age on 2026-11-30 (verified 2026-09-30, 756 words, under the length limit).
> Re-read it against `data/literature_evidence.csv` and the `0280` log it names, revise what has moved, and set its
> `**Verified:**` date. Its claims rest on rows `0280` checks, so it is best done once the evidence gate passes again
> (#282).

Filed by the build on the go; the next pass places it.

### Umbrella drafts, as the build files them

Each opens with its **If we do it / If we never do** line, then "Backlog move <m> in `planning/backlog.md` (batch
<n>). Run `/planning-init <this issue>`." and the split sentence "When the plan finds that a batch, or one of its
members, is more than one PR's work, it carries the first piece and files each other piece as its own issue naming
move <m>, for the next `/backlog-sweep` to place in another move." Then one section per batch, headed `## <n>. <name>`,
with its why here, touches and gate from the draft's batch section, and a members table `issue | title`.

- **Move 22.** **If we do it:** `0270` leaves one attachment per PDF after a failed upload and files journal names as
  printed; `0150` builds on cred's WAL-aware read, its stores carry cred's item record, and a push log commits as
  printed. **If we never do:** failed uploads leave empty attachments, `&amp;` reaches every bibliography, builds can
  miss what Zotero has not checkpointed, a store cannot say which item a document came from, and a push on an older
  cred still prints every repository's entry. Sections 31 (#286, #278) and 32 (#130, #290, #14).
- **Move 23.** **If we do it:** kokanee and sockeye, beaver dams and floodplain function each have a searchable store,
  and `research/kokanee_sockeye.md` offers link a sourced counting rule for kokanee presence. **If we never do:** link's
  kokanee work stays held, and each memo on beaver or floodplains re-finds its literature. Section 33 (#304, #275).
- **Move 24.** **If we do it:** `0280` exits 0 again, so every evidence row's quote is proved against the PDF the group
  library now holds. **If we never do:** every gate run fails on 42 old rows, and a new row's failure hides among them.
  Section 34 (#282).
- **Move 25.** **If we do it:** coho life history reads as one quoted research file checked against its pages; the
  upper Fraser coho records hold our eDNA beside the Province's, FDIS and NuSEDS, each record behind NAZR, FRAN and STUL
  is checked, and the NuSEDS records the Pacific Salmon Foundation corrects are flagged. **If we never do:** coho
  questions are answered from the PDFs each time, link's coho range waits for want of a check, and NuSEDS is taken at
  face value. Sections 35 (#287) and 36 (#289, #285).
- **Move 26.** **If we do it:** each life-stage window says how low flow gets in it, at gauges and then on segments.
  **If we never do:** the window flows stay 30-year means of mean days. Section 37 (#227).
- **Move 27.** **If we do it:** a reader skims a hub per question and opens a spoke only for the whole story, the
  planning method is an article reports can port, and the settings and step lists define every term they use. **If we
  never do:** the articles multiply with no map between them, reports paraphrase the planning method, and a reader
  meets undefined codes in the settings. Sections 38 (#291, #1) and 39 (#299).
- **Move 28.** **If we do it:** the personal library's items are triaged against the central library and its merges
  carried, so no group key answers from the personal library. **If we never do:** about 280 personal items stay
  untriaged and 11 several-PDF items unsettled. Section 40 (#295).

### Placed count

The frozen set is 71 open issues (2026-11-30). Placed: 32 in batches, 5 move umbrellas, 11 singles, 21 on tracks, 1
closed (#81, or a single on a no), and #305 itself, exempt on the `**Verified:**` line. Left open in a ticked batch and
placed this pass: #81 (batch 6), #1 (batch 12), #227 (batch 21). Unplaced at step 1: 23 (#305 apart), all placed.

public repo: the file and the umbrella bodies will be scanned before writing.

## Build (on the go)

- [ ] `/backlog-sweep` step 0 again (`NWO`, `VIS`, `T`); write `findings.md`'s frozen set to `$GD/backlog_frozen.txt`
  when that file is absent
- [ ] `/backlog-sweep` step 5: re-list against the frozen set; copy `planning/active/backlog_draft.md` over
  `planning/backlog.md`, then apply the go (on a no to #81: drop its two closure lines and the Verified clause, place it
  in `## Singles`) and any `GO-CLOSED`; coverage check with `SWEEP_ISSUE=305`. Then step 6: draft the seven umbrella
  bodies after the go stamp, `UMBRELLAS=7`, scan the file and the drafts
- [ ] Step 7: file the seven umbrellas and the research issue, write the umbrella numbers into the Moves table, the
  Order table and the batch sections in place of 9022 to 9028, tick-check and lanes; post #81's closure reason as a
  comment without closing it (the PR body closes it at the merge); nothing is closed before the merge
- [ ] Step 8 on this branch, never the default branch; remove `planning/active/backlog_draft.md` in the same commit
- [ ] `/code-check` after the last edit to `planning/backlog.md`
- [ ] `/planning-archive`, then `/gh-pr-push`, the PR body carrying `Closes #305` and, on the owner's yes, `Closes #81`,
  outside any code span

## Validation

- [ ] Tests pass (no code changes; the backlog parser's `list`, `next`, `unplaced` and `lanes` read the file cleanly)
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification: step 5's coverage check (every frozen issue placed), step 6's scan clean, step 7's tick check (every open
move ticks cleanly on a copy) and lanes run on the numbered file matching this report's pairs.
