# Findings — Backlog move 15: PSCIS stream slope against link's gradient (#236)

## Issue context

#236 (the move umbrella), as filed: batch 24 of `planning/backlog.md`, one member, #235. Decide at the gate: what
`STREAM_SLOPE` measures on the assessment form; whether the comparison extends `site_gradient_check.R` or gets a
script of its own. Touches: `data-raw/site_gradient_check.R`, `R/pscis.R`, and a new research file for the gradient
track.

#235's body (references to other repos' issues restated in words):

> **If we do it:** we know how closely link's segment gradient matches the stream slope crews measured at every
> assessed road crossing that records one (counted province-wide first), by gradient class and stream size, beside
> #121's result for the FDIS site gradients. **If we never do:** the only field check of the gradient every rule reads
> stays the FDIS one, on electrofishing sites alone.
>
> Where it starts: #121 compared FDIS site gradients with link's segment gradient (`data-raw/site_gradient_check.R`,
> `research/` and `scripts/logs/habitat/20261030_site_gradient_check.txt`). The Province's PSCIS assessment layer
> (`WHSE_FISH.PSCIS_ASSESSMENT_SVW`) carries `STREAM_SLOPE`; its habitat-confirmation layer carries no gradient field
> (checked 2026-11-18). `R/pscis.R` (`knw_pscis_pull()`) reads the four PSCIS layers per group; the tracked
> `data/<wsg>/pscis_<wsg>.gpkg` snapshots hold the assessment layer only.
>
> Plan: read every assessment with a `STREAM_SLOPE` and place it on link's segments, in the tuning's groups; settle
> what `STREAM_SLOPE` measures before comparing; compare as #121 did (rank correlation, ratio spread, by gradient
> class, stream order and distance above a large river, flips at each tuned limit), the road fill said beside every
> number; read the minimal network's parent gradient (link's parent-gradient table) beside the segment's, since the
> full network cuts at each crossing; keep any per-crossing table untracked or raise it under #76; write a new
> research file for the gradient track linking #121's result.
>
> Not here: FISS workbook gradients (after #34), fixed-window and mouth-reach gradients and the lidar pilot (fresh's
> window and lidar work), each a later member of the gradient track.

## Exploration, 2026-11-28 (m4, `PGSERVICE=fresh_local`)

- `whse_fish.pscis_assessment_svw`: 19,905 rows, one per `stream_crossing_id`; 13,097 carry `stream_slope` (12,092
  above 0), median 5, range −40 to 100; assessment dates 1998-06-08 to 2025-11-12.
- The tracked `data/<wsg>/pscis_<wsg>.gpkg` snapshots (11 groups) carry `stream_slope`, `culvert_slope` and
  `downstream_channel_width`, in WGS84, with no FWA position.
- link places PSCIS in its per-group working schema (`.lnk_pipeline_pscis_build()`: 150 m multi-stream snap, name and
  width/order scores, bcfishpass's pick) and keeps no `pscis` table in its output schemas: `fresh_default` and
  `fresh_default_minimal` hold `barriers_pscis_unified` (10,121 rows, barriers only, with `blue_line_key` and measure).
  126 `working_<wsg>.pscis` tables (16,183 rows) remain on the database from an unrecorded run.
- `fresh.crossings_vw_bcfp`: bcfishpass's crossings, 525,535 rows, 16,888 with a `stream_crossing_id`, 236 groups,
  with blue line, measure and bcfishpass's `gradient`.
- `fresh_default.streams` carries `gradient`, `downstream_route_measure`, `upstream_route_measure`, `length_metre`,
  `stream_order`, `edge_type`, `waterbody_key`.
- fresh 0.57.0 (`frs_point_snap(conn, points, tolerance, num_features, col_blk, ...)`), link 0.78.1 installed.
- `R/site_gradient.R` holds the shared statistics (`knw_gradient_agree()`, `knw_gradient_flips()`) that
  `site_gradient_check.R` and the methodology bundle use.

## What `STREAM_SLOPE` measures

Not yet settled. Web search (2026-11-28) found FPInnovations' *fish passage culvert assessment pamphlet*
(gov.bc.ca), which points to the Ministry of Environment's *Field Assessment for Determining Fish Passage Status of
Closed Bottom Structures* (4th ed., 2011) and its field card, and the *PSCIS user guide* (v2, 2017); it says a slope
under 4 % (or where a clinometer cannot be used) is read with an auto level to the nearest 0.1 %. It does not say
where along the stream the slope is taken. Phase 1's first task reads the guide.

## Errors Encountered

| Error | Resolution |
|-------|------------|
