# Backlog sweep of 2026-12-31 (#572)

## Outcome

The pass placed the two open issues `planning/backlog.md` did not hold: #571, bull trout rearing's gradient as `link` adopted it
(move 82, batch 101), and #568, the published files read at their new address (move 83, batch 102). It closed nothing. Three
research files flagged by the research-file check got issues of their own, #573 to #575, which the next pass places. The bodies of
#571, #568, #491 and #464 were edited to match. What was learned: a sentence about the state of something this repo does not own
is out of date as soon as that thing moves. One wait named a merge in `link` that landed four minutes after the commit, so such a
sentence is written with the time it was read, or says only what holds either way.

## Measurement

Read 2026-12-31:

- 53 open issues frozen, 53 placed: 13 in moves, 13 singles, 24 on tracks, 2 through open batches, and the pass's own.
- Bull trout rearing tuned from a start of 13.49 % picks MAD ≥ 0.35 m³/s and 13.49 % on the published network, 56.5 behind the best
  (SE 75.5), and the same rule on #92's tables, 69.3 behind (SE 73.7). #571's body carries it.
- Six public files gave the same bytes and ETag at both addresses, and two private ones were refused at both.
- Three review rounds: two stale statements found in the first, none in the second or third.

`backlog_edits.py` made the file's edits; it refuses a second run.

Closed by: the pull request for branch 572-backlog-sweep-2026-12-31
