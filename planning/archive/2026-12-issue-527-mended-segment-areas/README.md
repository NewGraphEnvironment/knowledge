## Outcome

wet 0.15.0 rebuilt its catchment traits so that a segment whose watershed polygon is coded further down the river takes
its own upstream area from the Freshwater Atlas main-flow tree. `data-raw/segment_low_flow_flag.R` now reads wet's
`area_source` column in place of its own query of the tree, and was rerun. Neither data table moved.
`research/segment_low_flow.md` says what did: the area of 24 reach segments, and the size class of 5 of them. The
balance's flow on those segments still stands on the polygon's area until wet mends its flow tables. The code check's
two findings were both phrases the rewrite had left pointing at the wrong thing or at nothing ("this area", "every other
segment").

## Measurement

- 24 of the reach's 295 segments (7.66 km) carry the main-flow tree's area; each equals the area the run of 2026-12-25
  read from the tree, to the 0.1 km² printed.
- 5 of them (2.58 km) change size class: four from 1,103 to 882 km², one from 107 to 99 km².
- 0 km change low-flow class: `data/segment_low_flow_reach.csv` and `data/segment_low_flow_gauges.csv` are
  byte-identical to the previous run's.
- Test suite: 685 tests, no failure or error, 4 skipped.

## Evidence

`scripts/logs/flow_window/202612*_segment_low_flow_flag.txt`; the verdict is in
[`research/segment_low_flow.md`](../../../research/segment_low_flow.md).

Closed by: the pull request for branch 527-rebuild-the-low-flow-flag-on-wet-s-mende
