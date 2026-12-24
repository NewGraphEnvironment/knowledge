## Outcome

The 2026-12-24 backlog sweep placed every one of the 73 issues open at its report: one move (72) in one batch (91), and no
closures. Move 72 is #509, its own umbrella: `data-raw/segment_low_flow_flag.R` on the catalogue functions wet 0.14.0
exports, in place of five calls into wet's internals, provable by a rerun while both published trees it reads are the ones
its last run read. Move 69 (#512) opens, since the `knowledge/fdis/v3` upload it waited on went up on 2026-12-23. The pass's edits
are a script (`backlog_pass.py`) that writes the file from `origin/main`'s copy and refuses where text it edits has moved,
so the resumed build could take move 68's merge and reapply the pass unchanged but for one closed issue.

What was learned: a date in a batch's text needs the word that says what it is the date of. The one review finding was
the day two manifests were read, written as if it were their own date, in the sentence a later session uses to tell
whether wet has republished.

## Measurement

- 73 frozen issues, all placed (#515 exempt); one closed after the report (#496, move 68) and was recorded under
  `## Closed and transferred`; nothing was filed after it.
- Lanes: move 72 is free against every open move; no new shared file and no move without a readable `Touches` line.
- wet's published trees, read 2026-12-24: built 2026-12-04T22:59:28Z (catchment) and 2026-12-05T01:46:19Z (monthly
  flows), and the two digests recomputed in review equal the ones in `data/segment_low_flow_run.csv`.
- The size class the five wrong upstream areas give moves 0 km of the low-flow script's published figures (wet's own
  issue, and a recomputation in review), so #509 now says so.
- Code-check: three rounds (one finding, none, none), none inside an earlier fix.

Closed by: the pull request for branch 515-backlog-sweep-2026-12-24
