# Code check, round 2: #404's backlog pass (`git diff 7fc08aec...HEAD`, head 32fde253)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of the H3s under `## Mechanisms` ("A guard that fails toward pass", "A fixture that cannot
  reach the failure mode", "A proxy is not the property", "Verification that reads its own output", "A guard's scope,
  escape hatches, and remedies", read; the rest of the section skimmed), table rows skipped; 0 standalone headings
  read (the diff is Markdown planning text only, so no standalone rule's tool or shape applies).
- code-check-r.md: 0 headings read, none named a tool, shape or pattern this diff uses (no R code changes).
- code-check-shell.md: 0 headings read, same reason (the parser was run, not edited).
- code-check-spatial.md: 0 headings read, same reason.

## What was checked, and held

- `backlog_moves.sh list`: 44 seven-cell rows; moves 39, 42, 43 and 44 parse with batches 58, 61, 62 and 63, and each
  ticks cleanly on a scratch copy (`TICKED`, nothing on stderr). `free`: #232, #382, #394, #399. `unplaced` against
  today's open list (86): only #404.
- `lanes`: the new clashes (13-44, 27-44, 28-42, 36-42, 38-43) each have a `waits on` edge; every edge the new prose
  promises is in the table (8 on 43; 28 and 36 on 42; 43 on 38; 44 on 13 and 27; 39 on 35), and every new table edge
  has its prose. 8-44 is `FREE` and the prose makes the redraw conditional on merge order, which holds: move 8 cannot
  redraw figures before move 44's generator code exists on `main`.
- Round 1's fixes: batch 46 (:909-911) now names move 43's evidence change and move 44's figure redraw, worded as
  batch 63 (:1265-1267) and the Order row 63 gate; #177's body carries both as tasks and its waits list (12, 13, 19,
  27, 38, 43; 32 merged) matches the row; #398's body carries the matching redraw task naming #177. `0310` hashes
  `data/fiss_evidence.csv` into its recipe (`scripts/0310-evidence-build.R`:423-424), so "the evidence rebuild reads"
  it holds. `progress.md`'s resume block no longer carries a home path.
- Bodies: #374 and #313 carry the wait on #399 (move 42); #405 carries "after move 38" and batch 62's members table;
  #395 carries #397 under the batch 58 heading and "after move 35". #383 closed 2026-12-07T14:10Z, PR #401 merged
  14:10Z, so the go clause and the Closed entry hold; `origin/main` has not moved since.
- Batch 58's `data/peace_members.csv` is on move 35's branch (not `main`), with a `source` column carrying notes as
  the Touches line says; batch 62's Touches paths all exist on `main` (`0250` writes the reconcile and stage tables).
- Added lines scanned for home paths, host names, ports, credentials and private repo names: none.

## Findings

- **[severity: fragile]** #398's body (the umbrella of move 44; `planning/backlog.md`:197 and batch 63, :1261-1263) —
  move 44's waits on move 13 (#232, the generator, not yet on `main`) and move 27 (#312, which also edits the chinook
  article) are written only in the file: #398's body records where it was split from and the move-8 redraw task, but
  no "blocked by" either move. This pass wrote each other new wait into the waiting issue's body (#374 and #313 on
  #399, #177 on #405, #405 on move 38, #395 on move 35); #398 is the one waiting issue left without it, the gap round
  1 found for move 8, in the other direction. A session planning #398 from its body alone could start the figure
  functions against an article and a generator that are about to move. Add a task to #398's body naming both waits
  (moves 13 and 27, #232 and #312, added by the 2026-12-07 pass, #404).
  - **Rule:** none

index, diff and changed files read from file
