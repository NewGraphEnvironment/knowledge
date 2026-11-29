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

## Exploration, 2026-11-28 (the database's host, `PGSERVICE=<entry>`)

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

## What `STREAM_SLOPE` measures (settled 2026-11-28)

The field guide is already in the group library with its PDF: Ministry of Environment, *Field Assessment for
Determining Fish Passage Status of Closed Bottom Structures*, 4th ed., August 2011, Better BibTeX key
`ministryofenvironment2011Fieldassessment` (item `XEN469RH`; duplicates `moe2011Fieldassessment` and
`moe2011Fieldassessmenta` exist and are left alone). Section 3.2.3, printed page 12 (PDF page 14):

> Stream Slope (%): Measure the slope of a section of stream either upstream or downstream of the culvert using a
> clinometer. If the stream is at the confluence of a lake, wetland, or larger river, then measure the slope of an
> upstream section beyond the influence of the road right-of-way.

So: a clinometer reading, on either side of the crossing, side not recorded (the field card, Appendix 1, has one
"Stream Slope (%)" box), over a length the guide does not state. The 0.1 % level reading that the FPInnovations
pamphlet mentions is the guide's *culvert* slope (p. 12, "Culvert Slope (%)"), not the stream's. The PSCIS user guide
(v2, 2017, `provinceofbritishcolumbia2017PSCISUser`) does not define the field (no "slope" or "gradient" in its text).

Values (2026-11-28): 13,097 of 19,905 assessments carry one; 69 negative (−40 to −0.58), 936 zero, 1,849 not a
whole percent (a clinometer reads to 1 %; the rest are means or level readings), 88 at 50 % or more, maximum 100.
Filter (`slope_keep`): a slope is a magnitude, so a negative is an entry error and is dropped; a zero is kept (a
clinometer reads 0 on flat water) and `knw_gradient_agree()` counts it as a zero pair, outside the log and ratio
statistics. Nothing above 0 is called a sentinel: the guide gives no ceiling.

## Placement (owner, 2026-11-28: option (a))

link#529 filed (keep the PSCIS placement in the persist schema). Installed link 0.78.1 carries the same
`.lnk_pipeline_pscis_build()`, `lnk_points_snap()` and xref CSV (md5 `c5a46244…`) as v0.78.2, the published build's;
link main (0.83.0) changed the snap and the pick's tie keys (link#478: never a placeholder line, ties to the segment
starting at the vertex), so the script refuses any other installed link. link's per-group steps (4b-4d, 5) run
province-wide here, partitioned by group: the xref CSV is staged whole for every group (not filtered), so a deletion
of xref ids is province-wide in link too.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| `malformed array literal` on `waterbody_key = ANY($1)` with an R vector bound | Bind one array literal: `ANY($1::bigint[])` with `"{k1,k2,...}"` |
| `$ operator is invalid for atomic vectors` on `attr(walks, "cache")$hit` | `knw_link_walks()`'s cache attribute is a named numeric `c(hit =, miss =)`: read `[["hit"]]` |

## Spot check (2026-11-29)

Five stream-branch crossings at a break (seed 235), read by hand from `fresh_default.streams` on their blue line: in
each the crossing's measure is the segment break, the "up" segment starts there and the "down" segment ends there, with
the gradients the table carries (e.g. crossing 5384, blue line 356036054 at 742 m: segments 1742 [0, 742] 0.0196 and
1743 [742, 765] 0.0225).
