# Findings — Low flow on segments: flag window flows near a need, or ask wet for a dry-year ratio (rest of #227) (#448)

## Issue context

**If we do it:** a segment's life-stage window flow says how low it gets in a dry year, or which segments sit near a flow need. **If we never do:** segments carry only normal window flows (30-year means of mean days), which overstate a dry year's low week most on the small streams where it falls furthest.

The segment piece of #227, filed by backlog move 26 (#310), which closes #227 at the gauge table. For the next `/backlog-sweep` to place in a move.

## What the gauges showed (#227, `research/window_low_flow.md`)

At the natural HYDAT gauges in wet's four site boxes (around BULK, MORR, UFRA and COTR), against the 1981–2010 normal, the median over each box's gauges:
- a dry year (one in ten) keeps 46 to 84 % of a window's normal mean, depending on the window, and its lowest week 42 to 68 % of the normal lowest week;
- small streams fall much further: in the 15 BULK and MORR windows within June to September, a dry year's window mean is 24 to 34 % of normal under 100 km² against 62 to 76 % at 1,000 km² and more (lake outlets left out). Part of that gap is the small gauges' recent records (over 1981–2010 alone, 44 to 58 % against 63 to 77 %);
- lake outlets are damped; winter windows are mostly ice estimates.

The tables are `data/window_low_flow_gauge_years.csv` and `data/window_low_flow_gauges.csv`.

## The choice

- [ ] Decide between two ways, with the gauge table in hand:
  - **Flag segments** whose normal window flow lies near a threshold of `research/flow_requirements.md` (e.g. 1 m³/s for upper Bulkley migration, evidence data row 121), reading how far a dry year can take a stream of that size below normal from the gauge table (by basin size). knowledge's to build: `data-raw/segment_window_flow.R` must be rerun first, since `data/flow_window/segment_windows.parquet` is ignored.
  - **Ask wet for a dry-year ratio** carried to segments by region. Carrying a year's departure to an ungauged stream is wet's donor method (wet's open issue on donor departures at ungauged sites), which carries a window mean's departure well (median NSE 0.63 for the chinook migration window) and a 7-day minimum poorly (0.23); so this would be a request to wet, not a second method here.
- [ ] Either way, read wet's monthly error first: routed PCIC reads a median 17 % high in July and August (11 to 33 % by basin size class, high in every one), and wet's balance 14 to 33 % high under 100 km², so a small stream's normal late-summer window flow may already read high.

Relates to #227, #42

## Measured while planning (2026-12-20)

**Basin size carries a dry year poorly, and worst on the reach the need names.** From
`data/window_low_flow_gauges.csv`, BULK's box, chinook spawning (08-01 to 09-15), lake outlets left out, each gauge's
dry-year window mean as a percent of its normal (`mean_pct_of_normal_mean_p10`):

| area | gauges with a dry year | lowest | first quartile | median | third quartile | highest |
|---|---|---|---|---|---|---|
| under 100 km2 | 9 | 0.5 | 16.0 | 26.1 | 51.2 | 64.4 |
| 100 to 1,000 km2 | 6 | 31.6 | 51.4 | 60.8 | 76.8 | 86.7 |
| 1,000 km2 and over | 8 | 27.5 | 60.4 | 70.7 | 75.7 | 84.7 |

The lowest of the large gauges is the Bulkley near Houston (08EE003, 2,319 km2, 44 window-years, 18 of them normal):
normal window mean 2.10 m3/s, dry year 27.5 % of it, 0.58 m3/s. Its size class's median would give 1.48 m3/s. Buck
Creek at the mouth (08EE013, 569 km2) is the lowest of the middle class at 31.6 %. The medians are the three
`research/window_low_flow.md` prints (26, 61, 71).

**The reach in the Freshwater Atlas.** `gnis_name = 'Bulkley River'` is one blue line, 360873822: 582 segments in
BULK, route measures 79 to 279,105 m, watershed code `400.431358`. `Morice River` is blue line 360885316, watershed
code `400.431358.585806`, with one segment in BULK (its lowest 62 m) and 311 in MORR. A name is not a key: the script
selects by blue line.

**wet.** Installed 0.13.1; the release at wet's `main` is 0.13.6 (2026-12-19). The catalogue the installed wet reads
was built 2026-12-05T01:46:19Z; `scripts/logs/flow_window/20261118_segment_window_flow.txt` names the build of
2026-11-15T21:39:06Z, so the ignored window flows of that run, where a copy survives, are another build's. wet
exports `wet_segment_traits()` (a segment's upstream area as `log_area`, lake share as `lake_cover`, and
`trait_status`, which is `other_line` for side channels) and `wet_departure_carry()`, its donor method;
`wet_window_stats()` takes `stats = "frac_below"` with a `threshold`. wet's `research/monthly_error.md` (verified
2026-12-15) gives routed PCIC a median +17 % in July and August and -17 % in March to May, high in July and August in
every size class (+11 to +33 %), and the balance +14 to +33 % by season under 100 km2; its
`research/station_flow_departure.md` gives the donor method's median NSE as 0.63 for the migration-window mean, 0.49
for the spawning-window mean and 0.23 for the migration window's 7-day minimum.

**The need.** Evidence data rows 121 (SALMON, migration, 1 m3/s, `unstated`, page 6), 865 (CO) and 866 (SK), both
migration, 1 m3/s, `monthly_mean`, September, page 7, all Gottesfeld & Rabnett, region "Upper Bulkley River, BC".
`data/life_history_timing.csv` has no September window in BULK: coho migration starts 08-15 with no end, sockeye has
spawning only (08-01 to 09-15).

**What else is open on these files.** `research/flow_requirements.md` is over the research-file length limit and
#467 consolidates it, so this plan does not edit it. `data/flow_window/` is ignored (`.gitignore`), and this checkout
holds none of it.

**Probed after the Plan review (2026-12-20).** `tidyhydat::hy_version()` at the default path gives the 2025-10-14
release, not the 2026-10-19 one `data/window_low_flow_run.csv` records; `tidyhydat:::hy_remote()` gave 20261019, so
ECCC still served the published release that day. wet's `R/` has no file that differs between the installed commit
(3600344a) and its `main` (0.13.6). 08EE003 has rows for 8 of BULK's 11 complete windows in the gauge table (no BT
incubation, CH incubation or ST spawning). In `inst/vignette-data/bulk_segments.rds` blue line 360873822 is 594
segments and 281 km: edge type 1250 is 227 km, 1000 is 39 km, 1200 is 9 km, 1050 is 6 km. Where its MAD is under
50 m3/s (above the step at the Morice) lie 117 km: 62 km of 1250, 39 of 1000, 9 of 1200, 6 of 1050, and 23 km with
MAD under 1 m3/s. The Plan review's September figures at 08EE003 (normal mean 1.65 m3/s, median year 68 % of it,
20 of 45 Septembers under 1 m3/s, 7 of the 13 in 1986 to 1998) are from the 2025-10-14 release and are recomputed
by the build on the published one.

## Phase 1 (2026-12-20)

**wet.** Installed 0.13.1 (3600344a) before; `pak::pak("NewGraphEnvironment/wet")` installed 0.13.7 (593877b3), one
release past the 0.13.6 the plan named. GitHub's compare of the two commits lists 175 files and none under `R/`,
`inst/sql/` or `NAMESPACE`, so the install moves no number. The catalogue's build is unchanged,
`2026-12-05T01:46:19Z`.

**HYDAT.** `tidyhydat:::hy_remote()` gave `20261019` on 2026-12-20, the release `data/window_low_flow_run.csv`
records, so the gauge side goes ahead. Fetched with `tidyhydat::download_hydat(dl_hydat_here = )` into
`~/.cache/knowledge/hydat/20261019/` (1.30 GB, `hy_version()` 2026-10-19 07:27:03); tidyhydat's default copy left
alone.

**The source** (`gottesfeld_rabnett2007SkeenaFish`, group item ZVQW88AW, attachment IQ89I7BK; printed pages 6 and 7
are PDF pages 24 and 25). Figure 4, "Upper Bulkley and Exchamsiks Rivers – September mean flow", plots one September
mean flow a year for "Upper Bulkley" on a 0 to 7 axis ("Upper Bulkley Mean Q") from 1980 to 1998, 19 points, beside
the Exchamsiks on its own axis. Its caption: "In the Upper Bulkley River, flows of less than 1m3/sec often prevent
upstream migration by salmon." Page 7: "The decrease in late summer and early fall flows is a particularly strong
trend in the most interior portions, the Babine River and the Bulkley River east of Houston. In the upper Bulkley, 7
of the past 13 years have had average September flows of less than 1m3/sec, and 9 out of the 13 years have had
average September flows equal to or less than 1.1m3/sec."

- **Outcome: the 1 m3/s is a reading at a gauge.** Figure 4 is one series of annual September means, the shape a
  gauge's record gives; it names no station. The write-up therefore says the km by class apply a gauge figure as
  local flow along the reach.
- **The 13 years are 1986 to 1998, read off the figure, not inferred.** Read by eye from the rendered page, the last
  13 points are about 0.95, 0.8, 1.4, 1.1, 0.5, 0.4, 0.45, 2.8, 1.05, 0.45, 6.1, 1.65 and 0.6 m3/s: under 1 in 1986,
  1987, 1990, 1991, 1992, 1995 and 1998 (7), and at or under 1.1 in those and 1989 and 1994 (9), the text's two
  counts. Phase 2 counts 08EE003's Septembers over 1986 to 1998 and prints its 1980 to 1998 Septembers beside the
  figure's shape (lows near 0.4 in 1981, 1991, 1992 and 1995; highs near 5 in 1984 and 6.1 in 1996) as the check
  that the figure's series is that gauge.
- **The reach stands.** "The Bulkley River east of Houston" is the mainstem above the Morice confluence at Houston,
  the reach the plan names.

**Davidson Creek** (rows 989, 990). Every `Davidson Creek` in `whse_basemapping.fwa_stream_networks_sp` lies in
GRAI, HARR, LNRS or OKAN, none of BULK, MORR, UFRA or COTR, so no second need. The Bulkley's blue line 360873822
runs through BULK and KISP; the Morice's 360885316 through BULK and MORR, watershed code `400-431358-585806`.

## Phase 2 and 3, while building (2026-12-21)

- **The area stop, corrected.** The plan held the reach's lowest segment's upstream area (wet's, from the Atlas) to
  08EE003's 2,319 km2 (HYDAT's gross area). The Atlas gives 2,315 km2 there, and 2,315 at the gauge's own segment, 1.1
  km above the Morice: the two measures differ by 0.2 %, so the stop fired with no defect present. It now holds the
  lowest segment's area to the area of the gauge's snapped segment, both wet's.
- **duckdb's notice.** wet reads its parts through duckdb, whose tempdir notice prints a per-user temp path; the
  script writes its log with `LOG=` through `R/run_ledger.R` (`.knw_log_relaunch()`), as `data-raw/store_key_map.R`
  does, which drops the notice.
- **The known answer fires.** A scratch copy outside the repository with the 10th percentile changed to the 11th
  stopped with "chinook spawning does not reproduce data/window_low_flow_gauges.csv: p10".
- **The snap reproduces the tracked placement**: the script stops unless `wet::wet_station_snap()` gives every BULK
  gauge the tracked table's snap and lake flags; it did. Only 08EE003 snaps to the reach.

## Phase 4 (2026-12-21)

- **Buck Creek** (blue line 360886221, 567 km2) joins the Bulkley 10.63 km above the Morice, so the stretch every
  reading but the balance as published leaves under the need only in a dry year is the stretch below Buck Creek.
- **The quotes are checked.** `research/segment_low_flow.md` writes its four quotes as `"<passage>" (<key>, p. N)` and
  joins `0280`'s `QUOTED` list; with stub tables (`EVIDENCE=`, `REGISTRY=` cut to one row) all four read
  `verified_text` on PDF pages 24 and 25 (the last also on 35). The run exits 1 on the stubs' coverage, as expected.
- **Claims checked against the tables** before commit: two of the first draft's sentences were wrong and were fixed
  (08EE003's 27 % is above, not below, the small streams' 26 % median; the lakes are not under the need in every
  reading, 0.5 km of lake on the balance as published is dry-only), and two were narrowed (the size-class agreement
  holds for routed flow only; a spawning-window comparison is stated by its numbers, 1.48 against 0.58 m3/s, not as
  "over the need").
- **Research-file check:** `window_low_flow.md` 2,294 words, `segment_low_flow.md` 1,662, both OK.
- **Public sweep (tree):** two home-relative paths in the parked resume block of `progress.md` were redacted; then
  no hits.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| Area stop: "the reach's lowest segment drains 2315 km2, under 08EE003's 2319" | HYDAT's gross area against the Atlas's; compare wet's area at the gauge's segment |
