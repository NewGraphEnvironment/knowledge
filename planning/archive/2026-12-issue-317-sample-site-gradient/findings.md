# Findings — Stream inventory sample-site and FISS workbook gradients against link's segment gradient (#317)

## Issue context

Member 2 of the gradient track (#70, `track:gradient`), after #235's PSCIS crossings and #121's FDIS sites.

## Problem

Every published gradient limit is a limit on link's segment gradient, a Freshwater Atlas slope averaged over a stretch
of stream. #121 checked it against FDIS electrofishing sites and #235 against PSCIS crossings. The track's next field
check was to be the FISS submission workbooks, unblocked since #34. They are thin, though: 5 harvested groups (COTR,
LNTH, PINE, UNTH, UPCE), 353 sites with a gradient, from 25 reports.

The BC Data Catalogue's **Stream Inventory Sample Sites** layer (`WHSE_FISH.FISS_STREAM_SAMPLE_SITES_SP`, Open
Government Licence – British Columbia) is far bigger (read 2026-12-01):

- 53,550 sites carry `GRADIENT` (−1 to 130). 43,955 also carry `SURVEYED_LENGTH`. They come from 811 reports, mostly
  surveyed 1995–2005.
- 17,385 are the same surveys as FDIS visits (same date, within 100 m), and their gradients match FDIS's (rank 0.97).
  #121 already covered them.
- **36,165 are not FDIS visits**, twice #121's population.
- FDIS's measured gradients stop around 2005. The 353 workbook sites (2006–2021) are the only recent slice, and FDIS
  holds no gradient even at the 165 of them that are FDIS surveys.

## Decided at the gate (2026-12-01)

- **Source:** the layer is the main population, with the workbook sites beside it, averages only (`0220` stays
  unchanged; it does not read the template's four separate readings).
- **Placement** reuses FDIS's (#91) as `scripts/0230-fdis-load.R` runs it: `fresh::frs_point_snap()` nearest, then
  hinted by the layer's 1:50k `NEW_WATERSHED_CODE` through `fwa_streams_20k_50k`, then `knw_fdis_place()` at 0230's
  limits (200 m, 500 m). The snap block is copied into the script, citing 0230, rather than refactored out of the
  published build's loader. Workbook sites carry no 1:50k code, so they are snapped nearest only and count as
  unconfirmed.
- **No new package function.** The script calls `knw_link_place()`, `knw_parent_read()`, `knw_link_walks()`,
  `knw_gradient_agree()`, `knw_gradient_flips()`, `knw_build_record()` and `knw_db_latency_check()`, with #235's
  both-sides reading at a segment break. It runs on the database's host, against the published builds.
- **Rules set before the run:**
  - Values: drop `GRADIENT` < 0 or > 100 (FDIS's sentinel rule); keep 0 as a zero pair.
  - One row per `STREAM_SAMPLE_SITE_ID`.
  - Same survey as an FDIS visit means the same date and within 100 m. Workbook against layer uses the same test.
  - A stratum under 30 pairs prints its count only.
  - Main comparison: the not-in-FDIS sites on the tuning's stream branch (`knw_tune_run()`'s `edge_stream`, no
    river, lake, wetland or manmade polygon).

## Plan

### Phase 1: What the layer's gradient is, and reading it
- [ ] The catalogue record and the RISC *Site Card Field Guide* on gradient, surveyed length and site location
- [ ] `inst/NOTICE.md` row for the layer
- [ ] `data-raw/sample_site_gradient_check.R`: its header, and a bcdata read held to the server's count, cached in
      ignored `data/sample_site_gradient/`

### Phase 2: Placement on link's published segments
- [ ] Funnel from every layer row; FDIS same-survey flag; workbook sites matched against the layer and FDIS
- [ ] Snap as 0230 does; `knw_link_place()` on `fresh_default`, both sides at a break, minimal parents, direct
      minimal placement and the Atlas line; builds held by `knw_build_record()`
- [ ] Distance above a 1 and 3 m³/s river (`knw_link_walks()`)

### Phase 3: Agreement and flips
- [ ] `knw_gradient_agree()` for the not-in-FDIS sites, all layer sites, the same-survey sites against FDIS, and
      the workbook slice; strata by gradient class, stream order, surveyed length, distance above a river, break
      class, placement and era
- [ ] `knw_gradient_flips()` at each published limit; log `scripts/logs/habitat/<date>_sample_site_gradient_check.txt`

### Phase 4: Write-up
- [ ] A section in `research/field_gradient.md`, a `research/README.md` row, a cross-reference in
      `research/fdis_export.md`, and #70's body

## Exploration (2026-12-01, before the gate)

- FISS workbook tables (`data/<wsg>/fiss_sites_<wsg>_all.csv`, 5 groups): 9,670 sites, 353 with
  `average_gradient_percent` (0.1 to 43 %, all above 0), from 25 reports, surveyed 2001 to 2021 (86 in 2006, 69 in
  2020). 165 are the same survey as an FDIS visit (same date, within 50 m), and FDIS holds no gradient at any of them.
- FDIS (`data/fdis/build/sites.rds`): 20,683 of 51,587 visits carry `gradient_pct`, all in data set `FDIS`, none in
  `FDS`; by year they stop around 2005 (2006 onward: 46).
- `data/fiss_evidence.csv` carries a gradient at only 16 sites: the evidence keeps sites with focal fish after the
  FDIS dedupe, so most gradient sites are not in it.
- The template's Step 4 records `Gradient #1 (%)` to `#4` beside `Average Gradient (%)`; `0220` reads only the average.
- FISS observation points with a report link, province-wide: 5,147 distinct report ids
  (`whse_fish.fiss_fish_obsrvtn_pnt_sp`); the 5 groups' manifests list 278 report pages.
- Stream Inventory Sample Sites (`WHSE_FISH.FISS_STREAM_SAMPLE_SITES_SP`, catalogue record
  `e616864b-8991-42d1-a2f9-4d4402c32be8`, Open Government Licence – British Columbia), read by bcdata: 53,550 rows with
  `GRADIENT` (−1 to 130, median 4; 52,353 above 0), 43,955 with `SURVEYED_LENGTH`, 811 report URLs. Survey years:
  before 1990 3,467; 1990–94 136; 1995–99 30,332; 2000–04 12,893; 2005–09 903; 2010–14 188; undated 5,631. Not loaded in
  either database. Against FDIS (same date, GIS UTM within 100 m of the nearest FDIS visit): 17,385 match; 16,906 of
  those carry an FDIS gradient, 12,755 within 0.5 points, rank 0.972. 36,165 do not match.
- `GRADIENT_COMMENT` sometimes holds the separate readings ("1, 2, 3"), rarely.

## The layer and its site card (Phase 1, 2026-12-01)

- `DATA_SOURCE` splits the 53,550 gradient rows into three source databases: "FDIS Database: site_survey_id N" 39,333,
  "FHIIP Database" 10,729, "RAB Database: survey_id N" 3,488.
- The layer's FDIS `site_survey_id` does not join the FDIS export's `site_visit` (whose first token is `fshclctn_id`;
  11,558 of the 39,333 ids coincide by accident), so the same-survey test stays space and time: same date, within 100 m.
- Coordinates: `GIS_UTM_*` on all 53,550 rows, `FIELD_UTM_*` on 20,841. Where both sit in one zone (20,833), field to
  GIS is p10 0 m, median 9, p75 51, p90 174, p95 345, p99 4,550; 6,179 within 1 m. The script snaps the GIS UTM.
- Every row carries a 56-character `NEW_WATERSHED_CODE` (45 digits once the dashes go); mainstem-only codes fail 0230's
  all-zero test and stay unhinted. No `STREAM_SAMPLE_SITE_ID` repeats.
- RISC 2008, *Reconnaissance (1:20,000) Fish and Fish Habitat Inventory: Site Card Field Guide* (Zotero
  `ministryofenvironment2008Reconnaissance1`): the site UTM is taken "at the downstream end of the site" (p. 8); site
  length is "The linear measure following the section of stream sampled", at least 100 m on a stream under 10 m wide
  (else 10 × width), to 1 m or ±5 % (p. 8); gradient is "The slope, or rate of vertical drop per unit of length, of
  the channel bed", measured "at a minimum of two sites along the sample site over as long a distance as possible",
  "upstream and downstream directions to maximize the distance", recorded "to the nearest 0.5%", with method codes GE,
  C, AL, MAP, S, GIS, O, NS (pp. 13-14). The layer carries no method code. So the site reads the segment its
  downstream end starts in: knw_link_place()'s segment, starting from 1 m below to 5 m above the point.
- The layer's same-survey FDIS sites agree with FDIS's gradient at rank 0.97: the two hold one record, so that pair is a
  provenance check, not a second reading. The sites that are not FDIS visits are the same card, so they add sites,
  places and years, not a different kind of measurement.
- The workbook table holds 469 rows with a gradient, 353 distinct `site_key`s (one report harvested into two groups);
  `survey_date` mixes Excel serials and d/m/yyyy text; a workbook's `watershed_group_code` is the harvest group, not
  where the site is, so the group is taken from the snapped line.
- Fixed-window or site-span gradients (the surveyed length up from the point) are #70's member 3; this check
  reads segments only.
- The first trial run (2026-12-02) found the published builds on the database it reached, both runs held by
  `knw_build_record()` and the flow load the grades name, so the run needs no other host; it walked 30,078 new
  start-and-source pairs into the cache in about five minutes.

## From the logged runs (2026-12-02)

- The layer holds the workbook surveys as FDIS Database rows with no survey date: 295 of the 353 workbook sites have a
  layer site within 100 m, nearly all undated and carrying the workbook's gradient exactly (projects such as a 2008
  highway upgrade and 2011 salvage surveys). A same-date test misses them; the first repeat comparison read them as
  second readings (rank 0.995, median difference 0). Undated layer sites are outside the main comparison, so the
  workbook slice repeats none of its sites; it gives them their dates.
- The layer's 5,632 undated kept sites include the workbook surveys it holds (289 of them), so its undated rows may
  lean recent: "mostly 1995-2005" describes the dated rows, and the era strata cover dated sites only.
- Readings at one place on another date (571 pairs) rank at 0.626, but a fifth are within a week (one crew on
  consecutive days, 0.590); those over a year apart rank at 0.664. Set beside the model's 0.668 on main, that
  compared two populations (round 3); the write-up now gives the repeats in a caveat with no model comparison. #121's
  two readings on one card ranked at 0.90.
- Same-date FDIS visits 100 m to 1 km away share the gradient at 36 %, between the 100 m matches (75 %) and visits
  1 to 3 km away (17 %): some are the same survey, more are other sites that day (round 2 corrected round 1's fix).
- Owed before the PR: #317's body "Rules set before the run" still lacks the review's changes (quality drops, the
  snapped line's group, undated sites out, the starting segment instead of both sides, project counts, junk years,
  the 30-pair floor on flips, the name test, the undated workbook match).
- The report URL clusters only FDIS rows (20,711 carry one; FHIIP and RAB none). `SOURCE_REF` names the inventory
  project for FDIS and FHIIP rows (1,350 projects over 50,062 rows); RAB rows carry none.
- Six survey dates fall before 1950 or after the read (0996, 1196, 1903, 1906, 9609): keying errors, read as undated.
- The layer and FDIS at one survey: rank 0.977, one pair per FDIS visit (16,223): the same record in two cuts.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| `whse_fish.fiss_stream_sample_sites_sp` absent from the database | read the layer from the catalogue with bcdata |
| Zotero MCP server: missing `ZOTERO_LIBRARY_ID` and `ZOTERO_API_KEY` | read a guarded copy of `zotero.sqlite` |
| `knw_fdis_place()` flags far snaps rather than dropping them (plan review) | the script drops them as `knw_fdis_quality()` does |
