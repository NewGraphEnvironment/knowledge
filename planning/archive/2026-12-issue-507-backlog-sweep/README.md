## Outcome

The 2026-12-22 backlog sweep placed every one of the 83 issues open at its report: six moves (66 to 71) in seven
batches (84 to 90), and no closures. Move 66 (#510) is the evidence gate's number words, replaced PDFs and CI tests;
move 67 (#511) the central Zotero library's wrong document, unfiled items and duplicate records; move 69 (#512) the FDIS
hauls entered once per species and the unidentified-fish codes, waiting on the next evidence build's upload; moves 68
(#496), 70 (#500) and 71 (#506) are their own umbrellas. The pass's edits were a script (`backlog_pass.py`) that writes
the file from `origin/main`'s copy, and rerunning it after each merge is what caught a sentence gone stale: move 62
merged while the first review round was reading, and four copies of one sentence still called it open.

What was learned: a batch's text restates its issue, and nothing checks that text against the files that read, generate
or pin what the batch edits. That one cause gave all three review findings, the sharpest being batch 88, whose species-code
table is pinned by the methodology article's bundle, and whose rebuild has to come before the batch's own corrected
site table takes the published one's path.

## Measurement

- 83 frozen issues, all placed (#507 exempt); six closed after the report (#285, #289, #453, #454, #455, #466) and were
  recorded under `## Closed and transferred`; #509, filed after it, is left for the next pass, as is recording #467, #470
  and #490, which move 62 closed.
- Shared files: ten pairs of open moves, none with a missing `Touches` line. The new pair 65 and 69 is already ordered.
- Bundle pins: of every path the seven new batches name, compared with the 146 names the bundles pin, one is pinned
  (`data/fdis_species_codes.csv`, batch 88).
- Code-check: three rounds (two findings, one, none), none inside an earlier fix.

Closed by: the pull request for branch 507-backlog-sweep-2026-12-22
