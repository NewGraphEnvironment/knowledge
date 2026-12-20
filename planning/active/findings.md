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

## Errors Encountered

| Error | Resolution |
|-------|------------|
