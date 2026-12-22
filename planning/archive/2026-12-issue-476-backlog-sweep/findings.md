# Findings — Backlog sweep 2026-12-21 (#476)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.

## Frozen set

The 76 issues open at step 4's re-list (2026-12-21), one a line; step 5 checks the file against them.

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
#85
#90
#101
#131
#132
#139
#148
#162
#180
#186
#199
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
#295
#301
#302
#303
#313
#320
#322
#329
#348
#349
#351
#361
#398
#413
#414
#426
#427
#428
#429
#442
#444
#447
#448
#449
#453
#454
#455
#459
#462
#463
#464
#465
#466
#467
#470
#471
#474
#475
#476

## What the pass measured (2026-12-21, `origin/main` 7f3f1c80)

- **Unplaced at step 1:** #459, #462, #463, #464, #467, #470, #471, #474, #475, and #63 and #148, whose remainders move
  8's gate left for this pass (move 8 merged in PR #473, 2026-12-20). #476 is this pass's own issue. Comments: only
  #462's claim comment.
- **Batch 46** (#348, #349) sat in no live move: its carry line named move 8, which is ticked. Its members were still
  read as placed by its section's prose, so `unplaced` did not list them; this pass gives it move 65.
- **Premises, each holding on `origin/main`:**
  - #475: `scripts/0280-literature-verify.R` calls `pdftotext` with no `-layout` or `-raw` for a `text` row (its
    `pdf_pages()`, line 246; `-layout` only for `table` rows).
  - #471: `pdf_items` (line 180) counts an item by `storageHash` alone; no `syncState` is read.
  - #459: `QUOTED_DEFAULT` (line 76) lists bull trout, grayling, coho and kokanee files, not
    `research/thermal_requirements.md`.
  - #470: `research/fdis_export.md` line 56 still reads "the rest 2–8 ... up to 8×", after move 52's fold (PR #460).
  - #474: `.tune_glm_fe()` leaves a within-group constant column to `.lm.fit(tol = 1e-11)`'s pivoting (`R/tune_score.R`
    line 373), relative to the projected column's own size; the `zero` test at line 406 reads the unprojected columns
    (Plan review's correction of the first wording).
  - #464: `R/tuning_report.R` line 541 writes "nothing on this page is applied in link."
  - #462: `inst/method/baselines.csv` holds three `proposed` rows; PR #469 is open on its branch.
  - #467: the research-file check reads `research/flow_requirements.md` at 3,026 words (FLAG words).
  - #463: the public sweep's GitHub mode was not rerun; its count is of 2026-12-18.
  - #63, #148: their open tasks need the retune's evidence build and promotion (#348, #349).
- **Research-file check:** three files flagged, all carried: `research/field_gradient.md` (#329),
  `research/flow_requirements.md` (#467, move 62), `research/grayling_rearing_tuned.md` (#427, tuning-pages track). No
  new research issue.
- **Parked plans:** moves 28, 55, 56, 57, 58, 59 and 60 carry `in-flight` claims and parked plans on their branches;
  move 55's and move 60's plans were read and neither covers #475, #471 or #459, so no new issue joins a parked move.
- **Tracks:** #462 is a member of the baselines track (#139) and #464 of the tuning-pages track (#413), each already in
  its umbrella's members table.
- **Other repos' open work:** link's backlog move for province-wide builds at its new tokens is waiting there, and the
  retune waits on it (searched `repo:NewGraphEnvironment/link is:open province-wide`); cred has no open work on PDF
  text or Zotero's download states (searched `repo:NewGraphEnvironment/cred is:open syncState` and `pdftotext`).

## Lanes the draft makes (step 4's block, on the draft)

New clashes, each a shared file and no wait (the second to merge brings `main` in):

- 44 and 65, 49 and 65, 59 and 65, 60 and 65: batch 46's promotion files (`research/tuning/`, the vignette bundles,
  `tests/testthat/test-vignette-data.R`, the bibliographies), which the previous file did not count because batch 46
  sat under ticked move 8. Move 60 was already best landed before the promotion (an order of preference).
- 55 and 61: `scripts/0280-literature-verify.R` and `data/literature_evidence.csv`.
- 60 and 61: `data/literature_evidence.csv`.

Real dependency written into `waits on`: move 49 waits on move 65 (batch 68 inherited move 8's promotion wait). Move
65 does not wait on move 63 (#474 expects no score to move; an order of preference). Moves 62, 63 and 64 clash with
nothing.

## Placed count

76 frozen: 13 singles, 28 on tracks (26 with a `track:` label, and #241 and #242, named in the timing track's text),
32 in moves (27 members, 5 umbrellas that are not members), #64 and #90 (named first in ticked batches 7 and 20, read as
placed through open batches 63 and 68), and #476, this pass's own issue, which its pull request closes.

## The build (2026-12-21, after merging `origin/main` 41428abe)

- Since the park `main` ticked moves 57 and 58 (PR #479, PR #481) and added `research/segment_low_flow.md` to `0280`'s
  `QUOTED_DEFAULT`; neither touches an anchor of `backlog_pass.py`, which applied unchanged. The merged write-up,
  `research/segment_low_flow.md`, made one sentence of the pass stale (batch 81's pointer to move 58's plan), which
  code-check round 1 found and round 2 carried into #490's body and its draft.
- A second merge of `origin/main` during the review brought move 59's tick (PR #488), closing #1, one of the 76
  frozen; written to `## Closed and transferred` like #447 and #448.
- Step 5's re-list against the 76 frozen: `GO-CLOSED` #447 and #448 (their moves merged), written to `## Closed and
  transferred`; `GO-NEW` #477, #482, #483, #484, #486 and #487, filed since the report, left for the next pass; no
  `GO-MERGED`.
- Coverage: all 76 frozen placed (#476 exempt). Scan clean over the file and three drafts. Umbrellas filed: move 61
  #489, move 62 #490, move 65 #491. Tick check clean; `lanes` prints the six planned new clash pairs and no `UNKNOWN`;
  every model cell in the rubric; no `prwaits` row; `next` names a free move.

## Errors Encountered

| Error | Resolution |
|-------|------------|
