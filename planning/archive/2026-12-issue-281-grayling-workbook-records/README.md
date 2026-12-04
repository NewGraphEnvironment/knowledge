## Outcome

`scripts/0250` now keeps grayling from the Fish Data Submission workbooks as a presence species: its counts, with no
size class since none is defined for grayling. It names grayling itself rather than giving it a group in
`data/fdis_species_codes.csv`, which is a methodology-bundle source. `data/fiss_evidence.csv` gains 388 grayling sites
(1,100 fish) and is otherwise byte-identical. `data-raw/grayling_workbook_use.R` counts them and places them on the
published build. Of the 315 on a link segment, 300 lie in double-line rivers, 245 of them on rivers of 5 m³/s or more,
and 10 reach the small and mid-sized streams `data/gr_use.csv` describes. None of those 10 carries an effort the tuning
reads. So the workbooks add more of the large-river picture `research/grayling_habitat.md` already drew, and nothing to
#280's proposed baseline. The owner chose, at the plan gate, to keep them out of `gr_use.csv`'s model, because 0250's
evidence holds presences without absences. They are counted instead in `data/gr_use_workbook.csv`, which the research
file's new section "What the fish data submission workbooks add" reads.

The review found a defect from before this branch: `knw_fiss_visits()` reads a workbook's effort only from rows coded
`EF`, which leaves out about 1,270 sites that record seconds under the spelled-out method. It also sums a pass's seconds
once per species row. Both are filed as #346, with a task in #333's body.

## Measurement

- The baseline run of the unchanged 0250 on m4's database reproduced all four tracked tables byte for byte, in 7 s.
  After the edit, the non-grayling rows and the overlap and stage tables are byte-identical. Grayling fish are conserved:
  614 kept, 1,544 dropped as already in FDIS and 4 with no Step 1 site make the 2,162 owner-group Step 3 fish. The
  reconcile rows that moved are listed in commit 24234cf3.
- Step 2 labels: UPCE holds 1,080 grayling rows, 804 coded `GR` and 276 with the name written out. PINE holds 149, 10
  coded and 139 written out. The issue's 804 and 10 were the coded rows only.
- The capture classes moved into `data-raw/grayling_classes.R`, and `gr_use.csv` came out byte-identical.
- Placement funnel: 388 sites, 386 on an FWA stream, 315 on a link segment, 13 on a stream-branch edge type and 10
  with no natural barrier downstream. The 71 with no segment are on edge types 1350, 1450 and 1100.
- A wrong turn: the own-line lookup ran 10 min without finishing, because the temp table's double `blue_line_key` kept
  the integer index out. Cast to integer, it takes seconds.
- `/code-check branch` ran eight rounds and ended on round 5's enumeration of the 84 sentences and hand-written lists
  the branch wrote or changed. Round 6 reviewed round 5's one fix. Rounds 7 and 8 each found a new `CLAUDE.md` entry
  for `gr_use_workbook.csv` short of the code's definition of the sites it counts, so the entry was cut. Several fixes needed fixing in
  turn: round 2 found the commit stamp's glob expanded by the shell, inside round 1's fix, and rounds 3 and 4 found
  prose that stated a reader's limits as facts about the workbooks.

## Evidence

`scripts/logs/habitat/20261204_grayling_workbook*`, `data/fiss_evidence_reconcile.csv`

Closed by: the pull request for branch 281-grayling-read-the-fiss-workbook-records
