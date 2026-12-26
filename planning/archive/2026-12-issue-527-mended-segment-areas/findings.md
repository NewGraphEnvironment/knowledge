# Findings — Rebuild the low flow flag on wet's mended Bulkley segment areas (#527)

## Issue context

The issue's body, its references to wet's own issues put in words.

wet rebuilt its published catchment traits on 2026-12-25, and the Bulkley part that `data-raw/segment_low_flow_flag.R`
reads has new values and a new digest.

Move 74 of `planning/backlog.md`, and its own umbrella. It waits on no move.

### What changed

On segments whose watershed polygon is on their own line but coded further down the river, `log_area` was the area at
that polygon's outlet. It is now the segment's own, from the Freshwater Atlas's main-flow tree, and a new column,
`area_source`, reads `mainflow_tree` there and `polygon` elsewhere. In the Bulkley watershed group that is 233 of 32,472
segments. On the upper Bulkley's line (blue line 360873822) five segments go from 1,103 km² to 1,056 km² (one) and
882 km² (four), so area no longer grows, shrinks and grows again there. Every other value in the tree is unchanged.

The published flow on those segments still rests on the polygon's area until wet mends its flow tables, so on a
`mainflow_tree` row the area and the water balance's flow describe two places.

### What to do

- Rerun `data-raw/segment_low_flow_flag.R`: it sets each segment's size class from `log_area` and records the digest of
  the part it read, so its outputs still name the earlier build.
- Check whether any segment's size class moves, and say so in `research/segment_low_flow.md`.
- It reads the traits through `wet_segment_traits()`, which needs wet 0.15.0, the release that carries `area_source`
  (2026-12-25).

## Read and probed while planning (2026-12-26 UTC)

- **Releases and trees.** wet v0.15.0 (commit 69e26bb) is out; installed here: 0.14.1. The catchment tree's manifest
  reads built 2026-12-25T08:20:51Z, the monthly flows' still 2026-12-05T01:46:19Z. wet's flow-table mend is open.
- **The live traits on the reach** (read-only probe of the published BULK part with duckdb, the reach read from the
  local fwapg): 295 segments, all matched; `area_source` is `mainflow_tree` on 24, `polygon` on 269, NA on 2. The 24
  are the same segments as the 2026-12-25 log's case rows, and each new area equals that run's main-flow-tree area to
  0.1 km². Five are in another size class than their published area: 17077857, 17077858, 17077989 and 17078112
  (1,103.4 to 881.7 km²) and 17094144 (106.7 to 99.0 km²).
- **Outcome.** The 2026-12-25 run reclassed the size readings at the tree's areas: 0 km changed, on either flow,
  published or scaled. So the reach table is expected back byte-identical.
- **Database.** The local databases probed hold the Atlas tables the script reads but not `fwapg.mainflow_tree_area`.
  Once the script reads `area_source` it needs no tree table.
- **No other consumer** of wet's catchment traits in the repo: the `log_area` in `R/`, `scripts/` and `tests/` is the
  tuning's own, from the visit tables.

## Errors Encountered

| Error | Resolution |
|-------|------------|

## Measured by the rerun (2026-12-26)

Join of the 2026-12-25 and 2026-12-26 logs on `linear_feature_id`:

- The same 24 segments, 7.66 km. Every new area equals the old main-flow-tree area as printed (0.1 km²), and every
  area moved.
- Five (2.58 km) are in another size class than their published area: 17077857, 17077858, 17077989, 17078112
  (1,103.4 to 881.7 km², across 1,000) and 17094144 (106.7 to 99.0 km², across 100).
- `data/segment_low_flow_gauges.csv` and `_reach.csv` are unchanged.
