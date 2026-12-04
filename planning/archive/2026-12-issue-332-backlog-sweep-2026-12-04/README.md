## Outcome

The 2026-12-04 backlog pass. It places the issues filed since the 2026-12-03 pass, and the five that batch 29 left open,
in four new moves: move 29 (#343, batch 42, the second research-file fold PR), move 30 (#344, batch 43, the last fold PR),
move 31 (#342, batch 44, four research files re-verified, free now) and move 32 (#345, batch 45, the workbook second
source). The owner said yes to the new moves going first on the files they share (moves 13, 25, 26, 27 and 28 wait on
them). Move 23 (#307) was taken in flight from `main`'s table before this pass's waits reached `main`, so it runs
beside moves 29 to 31 (the owner, at code-check round 3). Moves 18 and 22 and #280 merged between the park and the
build. Their nine closed issues are recorded, and the waits the draft had put on move 18 were dropped.

What was learned: `lanes` orders only the moves' declared Touches. Work on a track, a single, or a move another
session takes from `main` mid-pass is invisible to it. Each of code-check rounds 2 to 5 found such a pair inside the
previous round's fix. The loop ended on an enumeration built per file: each substantive file of moves 29 to 32,
checked against every open issue and every in-flight plan. Each order is written into the target issue's body as
well as the backlog. Move 32 is **waiting** on #346's code fix, filed after the go.

## Measurement

- 84 issues frozen at the report; 9 of them closed before the go; 7 filed after it and left for the next pass (#334,
  #337, #338, #339, #346, #348, #349). All 84 frozen issues are placed (`backlog_moves.sh unplaced`).
- `/code-check branch`: five rounds; rounds 2 to 5 each found a defect inside the previous round's fix. It ended on
  the enumeration of 31 pairs in `review-round5.md`, each ordered (`review-verdict.md`).
- `data-raw/bayesian_alignment_check.R` fails on `main` today with 15 problems. All are `file:line` anchors that drifted
  in `R/tune_run.R` and `R/tune_score.R` (PRs #325 and #341), and batch 42 now carries that.

Closed by: the pull request for branch 332-backlog-sweep-2026-12-04
