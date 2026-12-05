## Outcome

The 2026-12-04 backlog sweep, run as planned work: parked by `/planning-init park review` with the report as its plan,
resumed on the owner's answer to its one open decision (move 8 opens now, after moves 13 and 27). It placed the ten
issues filed since the 2026-12-03 pass: two new moves, 33 (#357, the kokanee and sockeye Zotero sitting: #353, #352,
#318) and 34 (#358, Zotero tooling and the store key map: #337, #334, #338); #346 joins batch 45, which opens move 32;
#348 and #349 join move 8 as batch 46; #351 goes on the access track. It filed one research issue, #359 (the fold of
`research/grayling_habitat.md`), for the next pass to place, and edited #177, #345, #348, #339 and #301 to match. One
closure was agreed after the code check: #339, whose asks had all been met (the archive's 2026-11-29 batch holds the
pinned `fdis_sites.csv`, and #219 records a restore that gave it). What was learned: the code check's six rounds kept
finding claims copied from the drafter's own summary, or read from one record while another issue settled them (the
pass first missed wet's open work on batch 46, #219's upload state and recorded restore, and that move 23's branch no
longer edits `0150`). Round 3 named that mechanism, and the loop ended on enumerations of every claim the pass wrote
(96) and every state claim (58). Left for others, outside this pass's text: #219's body still names a machine and says
the archive restores the old copy; move 23's branch writes its Touches line in a form the parser reads as `UNKNOWN`;
#132's members table has a shifted row; #355 (`knw_compare_rules()` on fresh 0.54.0), filed after the go, is unplaced,
and the next pass will want it before move 8's comparison.

## Measurement

Frozen set 88 open issues, all placed (40 in open batches, 12 move umbrellas, 12 singles, 23 on tracks, #354 exempt).
`lanes` against `main`'s file: seven `CLASH` lines `main` does not print, six of them new pairs (8 and 27 already
clashed), each ordered by a wait, and no `UNKNOWN`. Code check: six rounds, two of them finding defects inside an
earlier fix (`review-verdict.md`).

Closed by: the pull request for branch 354-backlog-sweep-2026-12-04
