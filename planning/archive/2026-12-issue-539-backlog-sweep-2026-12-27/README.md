# Backlog sweep 2026-12-27 (#539)

## Outcome

`planning/backlog.md` places every open issue again. The pass adds three one-issue moves, all free to start at once: 75 (#537, the
public sweep's tree mode fails on three lines that are not leaks), 76 (#531, the comparison calls fresh's exported functions) and
77 (#530, `research/fdis_export.md` consolidated again). #520, closed on the owner's word, leaves move 65 (#491), whose Touches line
gains eleven files its own steps edit. Nothing was closed. Seven issue bodies were edited to match the file: #491, #537, #531,
#530, #322, #70 and #303.

What the review taught: a batch's instruction has to be checked against the tree it produces, not only the one it is written
on, and its proof has to be asked what would make it fail. Four of the six findings were of those two kinds, among them a proof
that compared a function with itself and an allowance tested on a path it does not cover.

## Measurement

- 55 open issues, 55 placed; 3 moves, 3 batches, 0 closures; one new clash (moves 65 and 77, on `research/fdis_export.md`).
- `data-raw/public_sweep.py tree`: exit 1 on three lines of `.gitleaks.toml`, one run of 137 characters on each. In a scratch
  clone with that run allowed it exits 0, and a made-up reference on another line of the file makes it exit 1.
- fresh 0.67.0 on the published build's LKEL group: `default` chinook rearing comes to 200.2542 km, the tracked value, and to
  199.4828 km without the near-river walk (review round 5), so move 76's check can fail.
- `research/fdis_export.md`: 3,472 prose words against a limit of 3,000.
- Review: five rounds, finding 1, 2, 2, 1 and 0; the last gave a verdict on each of 205 sentences.

Closed by: the pull request for branch 539-backlog-sweep-2026-12-27
