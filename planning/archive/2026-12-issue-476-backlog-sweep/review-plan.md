Plan review of the backlog sweep plan for #476 (Plan agent, 2026-12-21, run before the baseline commit)
Blockers raised: 1
Owner forks: 0

Each finding probed before folding; verdicts below.

## Confirmed and checked by the reviewer

`backlog_pass.py`'s anchors all match; every new or edited Moves and Order row has seven cells; the four new sections
and batch 46 each carry a carry line and a Touches line; moves 61 to 65 tick cleanly on a copy; `lanes` prints the
six named clash pairs; `unplaced` against the frozen set prints only #476; none of the eleven placed issues is done on
`origin/main`; the added text names no private identifier and no other repo's issue by number. The public sweep's
GitHub mode timed out at 300 s, so #463's 2026-12-18 count stays unchecked.

## Findings

1. **Blocker (ordering): move 49 lost its wait on the retune's promotion.** Confirmed: batch 68 says it inherits move
   8's waits, `scripts/0335-promote.R` reruns `data-raw/vignette_chinook.R` (its lines 7 and 164), and move 8 is
   ticked. Folded: move 49's `waits on` gains 65, and batch 68's sentence names move 65.
2. **Ordering: #162 carried by nothing.** Confirmed. Folded: move 65's state names the provenance track's #162.
3. **Ordering: moves 55 and 61 both run `0280` in full.** Confirmed from move 55's parked plan. Folded as a sentence in
   batch 80 and its umbrella (whichever lands second compares with the logs on `main` then), not a wait.
4. **Ordering: #464 among the other users of `R/tuning_report.R`.** Confirmed, and #462's PR changes the chinook page
   only. Folded: the tracks sentence orders #464 with the page members and names moves 44, 49 and 60.
5. **Gap: stale sentences in batch 46.** Confirmed (batches 13 and 23 riding, the move opening after 13 and 27, wet's
   blended build not yet uploaded) and the hand-edit note's "the move that will carry #348 and #349". Folded: four
   rewrites in the script.
6. **Gap: batch 46's Touches.** Confirmed each path exists. Folded: `tests/testthat/test-thresholds_table.R`, the four
   other tuning articles, `README.md`, `research/habitat_thresholds_tuned.md`, `research/rainbow_rearing_tuned.md`;
   lanes adds no new pair.
7. **Gap: batch 81 and the word limit.** Confirmed (`research_check.sh`: 2,980 words). Folded: the added sentence is
   paid for by a cut.
8. **Assumption: batch 80's test cannot reach a script's function.** Confirmed. Folded: a new `R/literature_verify.R`
   on the Touches line, the test page in words.
9. **Gap: recreating an open issue renumbers a placed one.** Folded into batch 83's gate.
10. **Assumption: #474's premise wording.** Confirmed: the exact-zero test reads unprojected columns; the keep happens
    in `.lm.fit()`'s pivoting (`R/tune_score.R` line 373). Folded into the Verified line, batch 82 and findings.
11. **Assumption: move 65's wait on move 63 is a preference.** Agreed (#474 expects no score to move). Folded: the wait
    is dropped and written as an order of preference.
12. **Acceptance: the placed count, #64 and #90.** The arithmetic was right in total and wrong in its breakdown;
    corrected (32 in moves, #64 and #90 apart). The reviewer offered their closure as an owner fork; declined here:
    `unplaced` reads both as placed through open batches 63 and 68, which carry their remainders, so nothing is lost,
    and a closure needs every ask read against the code first, which this pass did not do. Left for the next pass.
13. **Acceptance: wording.** Folded: "the eleven moves open before this pass"; move 62's umbrella Touches matches the
    file's; the row-79 regex refuses cleanly on a miss.

## Files the plan names

planning/backlog.md
planning/active/backlog_pass.py
planning/active/task_plan.md
planning/active/findings.md
scripts/0280-literature-verify.R
scripts/0335-promote.R
R/tune_score.R
R/tuning_report.R
R/thresholds_table.R
research/flow_requirements.md
research/fdis_export.md
data-raw/public_sweep.py
inst/method/baselines.csv
inst/receipt/thresholds.yaml
