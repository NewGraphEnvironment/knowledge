## Outcome

The second backlog sweep of 2026-12-06, run as planned work: parked at its plan gate, answered by the owner in #392's
body (move 8 waits on move 38; move 25 waits on move 39), then built. It places the nine open issues the file did not
(#318, left open in move 33's ticked batch 47, and #380, #381, #383 to #387 and #391, filed during moves 32 to 34) in
four new moves: 38 (#394: batch 56, the workbook catch and effort read again, and batch 57, the class-3 rate on a fresh
bcfishobs load), 39 (#395: batch 58, `habitat_modelling`'s scans OCRed and the catalogue captures merged), 40 (#380,
batch 59) and 41 (#383, batch 60). No closures. Moves 8, 25, 28 and 36 gain `waits on` edges, which the build also wrote
into the bodies of #177, #309, #313 and #374, and #277's and #322's order lines now name move 38 instead of the merged
move 32. Learned: the build step of a sweep writes a new edge into `planning/backlog.md` and the new umbrellas but not
into the existing umbrellas that gain it, so the review found them missing there (round 4); and a cross-reference that
names an open issue inside another unticked batch's prose reads as placement to `backlog_moves.sh unplaced`, which
would hide it from the next sweep once its own move merged (round 1).

## Measurement

81 open issues at the re-list, the same 81 as the frozen set: no closure, filing or merge between the report and the
go. Coverage: all 81 placed (#392 exempt by number). `lanes`: four clashes the pass makes (28–39, 28–40, 35–39, 36–40),
each settled by a `waits on` edge. `/code-check branch`: five rounds, clean, none inside a previous fix; round 1 corrected
"no row of report 17042 in `data/fiss_evidence.csv`" (it holds three GR rows of one fish each) in the plan, the plan
review and #391's body.

## Evidence

`review-round*.md` and `review-verdict.md` in this directory.

Closed by: the pull request for branch 392-backlog-sweep-2026-12-06
