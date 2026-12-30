# #541: the low-flow flag on wet's flow at the segment

## Outcome
`wet`'s build of 2026-12-27 publishes the water balance's flow at the segment on segments measured further down their
river. The upper Bulkley low-flow flag (`data-raw/segment_low_flow_flag.R`) was rerun on it with `wet` 0.17.3, and
`research/segment_low_flow.md`, its index row and `NEWS.md` say what moved. Only the flag was rerun: no database table
was dropped or loaded here, and the reload stays with link's move and the retune (#348).

## Measurement
- Reach: 295 segments, 116.598 km; 24 of them (7.66 km) carry the changed balance flow, and the balance is the default
  on none.
- Balance as published: 0 segments change class.
- Balance scaled to 08EE003: 2 segments (0.887 km, 32.1 and 32.6 km above the Morice) go from under 1 m³/s in a typical
  September to under it in a normal one. Under in a normal September 84.850 to 85.738 km, in a typical one 20.708 to
  19.821 km, class changes going upstream 10 to 6.
- Routed flow, the gauge table and the model-over-gauge ratios (1.60 routed, 5.11 balance) did not move.
- Wrong turns. The database's own flow load (`wet`'s of 2026-10-24) is not the flow the earlier run read, so it could
  not serve as the "before" side; the earlier balance flow was rebuilt from the areas the 2026-12-25 log prints and
  checked against the tracked table. The plan expected the five segments that changed size class to be clear under
  either class as published: the fifth is under the need in a normal September, and the other four are clear only when
  read by size class. The first write-up of that missed the second half, and the first round of the code check caught
  it.

## Evidence
`scripts/logs/flow_window/202612*_segment_low_flow_flag.txt`; the research quote gate (4 of 4 quotes verified) and the
test suite (4,743 expectations, 0 failed, 5 skipped) were run and not logged.

Closed by: the pull request for branch 541-reload-wet-s-published-flow-segments-par
