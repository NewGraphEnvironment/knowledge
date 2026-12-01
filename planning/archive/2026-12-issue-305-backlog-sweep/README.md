## Outcome

The 2026-11-29 backlog sweep, run as planned work: the plan (steps 0 to 4 of `/backlog-sweep`) was parked for the
owner on 2026-11-30, the owner answered its two open decisions at the plan gate on 2026-12-01 (close #81 as done; moves
13 and 8 gain their waits), and the build wrote `planning/backlog.md` from the committed draft. It adds moves 22 to 28
(umbrellas #306, #307, #308, #309, #310, #312 and #313) over batches 31 to 40, folds #292 into batch 29 (move 20),
moves #130 and #14 from the singles into batch 32, places #277 as a single and #76 on the publish track, records #223
and #81 as closed, and filed research issue #311 (`research/habitat_literature.md`, left for the next pass to place).
All 71 frozen issues are placed. The branch review took five rounds and ended on an enumeration: the Touches lines had
been written from the member issues' words rather than from the code and the last PR of the same kind, so rounds 1 to 4
each found a file a batch's work must change (the guard's research note, `upload()`'s callers, the `CLAUDE.md` and
`scripts/README.md` lines a library change stales, a research file repeating the method's labels, `CLAUDE.md`'s `data/`
list), three of which hid lane clashes; `waits on` grew to order them (move 22 after 24, move 28 after 13, 20, 22, 23,
25, 26 and 27, moves 27 and 28 after 26). Round 2 found a defect inside round 1's fix (the cred floor `0150` checks
covers build and update only, not the push #290 is about). Round 4 also found batch 29 still listing the four folds PR
#293 had merged and the two gates #272's plan had settled.

## Measurement

The lane check printed 21 `CLASH` pairs on the file as first written from the draft, and 31 on the final file, each
ordered by a direct `waits on`, with no cycle. The 10 added are what the missed Touches entries had hidden: 22/24 (round
1), 22/28 (round 2), 13/28, 20/28, 23/28, 25/28 and 27/28 (round 3), 22/26, 26/27 and 26/28 (round 4). Every open move
ticks cleanly on a copy, and `unplaced` over the live open list returns only #305 and #311.

Closed by: the pull request for branch 305-backlog-sweep-2026-11-29
