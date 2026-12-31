# Modelled discharge in BC: wet's published flow per FWA segment, and the products beside it

**Verified:** 2026-12-30: the statements about wet, link, fresh, fwapg and PCIC's published pages, against wet `v0.17.3`
and its live build, link `v0.127.0`, fresh `v0.68.0` and fwapg `88b5536`; not re-run: the reads of PCIC's API, the
Houston gauge check and the quoted PCIC update (all 2026-10-07; the update's host refused the fetch) · **Issues:** #554
(this reading), #42, #227, #89, #541, NewGraphEnvironment/fwapg#5, NewGraphEnvironment/fwapg#6,
NewGraphEnvironment/link#331 · **Produced by:** wet's `research/discharge_publish.md`, `monthly_error.md`,
`water_balance_method.md`, `pcic_hydrology.md`, `pcic_channel_scale.md` and `fwapg_mad_method.md`, its `data/checks/`
reports and vignette bundles, all at `v0.17.3`; the live manifest (built 2026-12-27); link's bundles at `v0.127.0`;
fwapg's `extras/discharge/` and a count on a local fwapg; PCIC's public repos (`chyp`, `hydromosaic-db`,
`hydromosaic-service`), its portal page and user guide for the channel-scale product (August 2026).

## Use this: wet's published flow per FWA segment

For flow on an FWA segment, take wet's `pick`: a 1981–2010 mean, monthly and annual, from PCIC's routed flow, or from
wet's water balance where there is no routed flow or it is far below the balance's (rule below). At wet's 315
calibration gauges its annual flow is off by 23 % on average (14 % at the median), though routed scores may be partly in
sample. It is natural flow (no dam or water use is modelled) in normal years, and on some segments routed flow is still
the river's further down.

**Which build.** This section describes the build of 2026-12-27T06:10:50Z (wet `79ce4296`), read 2026-12-30. The
habitat thresholds and grades published here were made on the build of 2026-10-24T12:23:01Z (wet `b4bbc50`,
`data/tune/*_grades_record.csv`), which wet has since overwritten; the upper Bulkley low-flow flags are on the
2026-12-27 build (`segment_low_flow.md`). Before comparing two runs, read which build each read: `discharge.wet_load`
(wet 0.4.36 and later) or `obj_description('discharge.fwa_v1_segment_monthly'::regclass)`.

**What is published,** at `s3://fresh-bc/discharge/fwa/v1/`. The bucket allows reads but no listing, so start from
`manifest.json` (`wet_catalog()`). The historical scenario is in 512 parquet parts, Hive-partitioned by `scenario`,
`forcing` and `source`, in three datasets: `segment_monthly`, `watershed_monthly` and `segment_daily`.
`segment_monthly` holds `linear_feature_id, watershed_group_code, month, runoff_mm, q_m3s, coverage, area_source,
period, pick`: month 0 is the annual mean, 1–12 the calendar months. Read it with `wet_segment_monthly()`, or load it
to Postgres as `discharge.fwa_v1_segment_monthly` with `wet_db_load()`. A table loaded from an earlier build has no
`area_source` column and is refused until dropped.

**Two sources, each kept where it exists:**
- `pcic_routed`: PCIC's VIC-GL runoff routed by Raven on PCIC's own network (the hydromosaic section below), placed on
  FWA segments by NewGraphEnvironment/fwapg#6. Month 0 is the plain mean of the 12 months.
- `wet_balance`: wet's open water balance, province-wide, Liard included. Annual flow is climr precipitation less CGIAR
  evapotranspiration (floored by Fu–Budyko) with an adjustment by hydrologic zone (none where a zone has fewer than 8
  dominant gauges), blended across zone lines, fitted at the 315 gauges. Each month's share of the year is the weighted
  mean of the observed shares at the five most similar calibration gauges (elevation, location, snowmelt timing and
  snowpack).

**`pick` is the default, chosen once per segment on annual flow.** Routed PCIC, unless its annual flow is under 0.2 of
the balance's at the outlet of the segment's watershed polygon; otherwise whichever exists. A segment off its
watershed's own line (a side channel, say) keeps routed. It is routed on 3,219,925 segments and the balance on
1,312,918 (157,112 of them where routed is under the cut). No value exists on 374,598 segments, 369,217 of them with
no row in `fwa_streams_watersheds_lut`.

**Routed flow is not yet at the segment everywhere.** On 53,833 main-flow segments, the watershed polygon the Atlas
gives the segment is coded further down the river. The balance is scaled to the segment there (`area_source` reads
`mainflow_tree`); routed rows are not, except where the segment holds one of PCIC's outlets, so they read the river
further down, and `pick` is routed on 33,314 of those segments. wet's open work (NewGraphEnvironment/wet#387, after
fwapg#68) can move routed figures on these segments again.

**Off the main line it can be another line's flow.** A side channel or connector off its watershed polygon's line is not
adjusted. Its balance is another line's flow (`pick` only where routed has none), and on 72,242 such segments the routed
rows rest on another line's area and carry no `runoff_mm`.

**How good it is,** on the fit of 20260717, the balance scored held out:
- **Annual,** mean absolute error (median). At the 290 gauges routed flow reaches: routed 23.1 % (13.1), balance 27.6 %
  (17.9), `pick` 23.0 % (13.1). At all 315: `pick` 23.2 %, balance 27.5 % (18.0). The comparison is not like for like:
  PCIC calibrated at gauges it does not publish, so routed scores may be partly in sample, while the balance's are out
  of sample.
- **Where the balance is weak.** Basins under 100 km² (40.4 %, 84 gauges), headwaters (30.6 %, against 17.8 % nested)
  and the dry interior, zones 15, 17, 23 and 24 (43.5 %). Routed is as weak under 100 km² (39.2 %, 80 gauges). Lake
  outlets are no worse on annual error (22.4 % against 27.8 %) but worse on monthly shape.
- **Months.** Routed PCIC is low in spring and high in late summer: at 283 shared gauges, median error −12 % in
  March–April and +17 % in July–August. With the years matched (wet#103), what remains is PCIC's own outflow (wet#67).
  The balance's median monthly error over those gauges is within 5 % except in April (+8 %) and May (+6 %), but in any
  month only 34 to 50 % of them are within ±20 %. It flattens some freshets badly: held out at Buck Creek (08EE013), its
  highest month is 50 mm against the gauge's 104. A segment at a calibration gauge borrows that gauge's own shares and
  does not show this.
- **Winter where routed does not reach.** Routed flow is absent at 25 of the 315 gauges. At the 19 of them in the Liard
  (10A–10C), held out, the balance's January to March median error is −0.7 to −2.2 % by month. Single gauges are often
  far off (median absolute error about 38 %), and summed over the 19 the runoff depth is 11 to 13 % low (summed flow 3
  to 5 % low).
- By region and season: wet's `monthly_error.md`.

**Flow in a life-stage window.** `wet_flow_window()` gives a window's mean from daily or monthly means; from monthly
means, each day takes its month's mean. wet's article `segment-discharge` does this for upper Bulkley chinook windows
(from `life_history_timing.csv`) at Buck Creek (08EE013) and the Bulkley near Houston (08EE003). Against the gauges' own
daily records the shortcut is within 5 % except in fry migration (15 Jul – 7 Sep), where it reads up to 27 % high,
because late July runs well below July's mean. In that window at Buck Creek the published values (not held-out scores)
are 7 % (routed) and 13 % (balance) under the gauge read from daily flow, and 39 % and 10 % over it read from monthly.
Buck Creek was used in the fit and Houston was not; at Houston the balance reads several times the gauge in late summer.

**Daily flow.** `segment_daily` holds a day-of-year mean for both sources (`wet_segment_daily()`). It is an average
year, so its lowest week is not a normal year's lowest week, and no single dry year can be read from it. fwapg builds
routed days year by year for PCIC's sub-basins (fwapg#42), and `wet_routed_years()` routes them to segments, given
fwapg's `pcic.segment_weights`. PCIC's own year-to-year departures did much worse at gauges than departures carried from
donor gauges (median held-out NSE 0.48 against 0.67 or more, wet#122).

**These are normal-year flows.** How far a dry year falls is better read from gauges. At 08EE013 and 08EE003 the chinook
spawning window (1 Aug – 15 Sep) was 58 to 82 % below its 1981–2010 mean in every year 2023–2026, and its 7-day minimum
52 to 86 % below (wet's `station_departure_report.txt`; 2025 and 2026 are provisional, and Houston's normal has 18
years). `window_low_flow.md` (#227) reads every window of the timing table at the natural gauges around BULK, MORR, UFRA
and COTR: in a dry year (one in ten) a window keeps 46 to 84 % of its normal mean, and its lowest week 42 to 68 % of the
normal lowest week (the median over the gauges in each group's box), with small streams falling much further.

**Who reads it.**
- **This repo:** `knw_link_flow()`, `knw_link_segments()`, `knw_compare_rules()` and the walks read `pick` from
  `discharge.fwa_v1_segment_monthly`; the window functions and the low-flow flags read a window's mean. It also reads
  fwapg's annual table: `mad_m3s` in the FDIS site table (`fdis_sites`, published in `knowledge/fdis/v3`) and in the
  parameter-set scoring (`data-raw/parameter_sets_score.R`, `parameter_sets_spawn_score.R`) is fwapg's.
- **link** (`v0.127.0`): `default_mad`, `default_minimal_mad` and `default_tuned`, with the three bundles that extend
  `default_tuned`, set `discharge_source: wet` and size streams by mean annual discharge (`mad`). `default` and
  `bcfishpass` size every group they list by channel width, so flow decides none of their habitat flags. A bundle that
  sets no source reads fwapg's annual table.
- **fresh** (`v0.68.0`): `frs_network_segment()` joins `mad_m3s` from fwapg's annual table.

## fwapg's annual MAD and PCIC's routed flows

Two older modelled-flow products start from PCIC's VIC-GL runoff. fwapg's annual MAD is not an input to wet's published
flow; PCIC's routed flow is what wet publishes as `pcic_routed`. They differ in how runoff becomes flow, and
in whether the stream is the FWA.

**What the .nc files hold.**
- **Gridded VIC-GL** (`allwsbc.*.RUNOFF.nc`, `BASEFLOW.nc`): time × lat × lon, 1/16° cells (~28 km² at 54° N).
  Each value is runoff **depth in mm** leaving that cell's land surface that day. VIC has no rivers, so a cell's value
  is not the flow of the river crossing it. Someone has to gather it from everything upstream: fwapg does that on the
  FWA; PCIC uses RVIC on the grid, or Raven on sub-basins.
- **Hydromosaic** (served by the API): outlet (`nbasins`) × time, with no lat/lon. Each value is already **flow in
  m³/s** at a sub-basin outlet, routed by Raven. Where each outlet sits is kept in the separate network files.

## fwapg: VIC-GL runoff accumulated on the FWA

`fwa_stream_networks_discharge` (`mad_mm`, `mad_m3s` per `linear_feature_id`) is the mean annual discharge (MAD) that
bcfishpass thresholds chinook on in the groups its method table sets to `mad`. `extras/discharge/discharge.sh` builds
it:

1. It downloads PCIC's gridded VIC-GL `BASEFLOW` and `RUNOFF` (`allwsbc.TPS_gridded_obs_init.1945to2099`, about
   1/16°), daily, for index slice `[13149:24105]`: 1981-01-01 to 2010-12-31. As written it asks PCIC's old host without
   following the redirect, so today it would save the redirect page.
2. `cdo yearsum` then `timmean`: mean annual mm per grid cell, baseflow plus runoff. **The monthly signal is discarded
   here.**
3. It samples that raster at the **centroid** of each FWA fundamental watershed (`ST_Value`), a point sample rather
   than an area overlay.
4. For each fundamental watershed, it takes the area-weighted mean mm over every FWA watershed upstream
   (`FWA_Upstream` on the watershed codes), times the upstream area, giving m³/s. This is accumulation, not routing: no
   travel time, no lake storage. That costs nothing for an annual mean.
5. It skips watersheds along rivers of stream order 8 or more, so the largest mainstems have no MAD. The code comment:
   "we do not generally care about the discharge of these large rivers", and modelling them is slow.
6. It copies each value to streams through `fwa_streams_watersheds_lut`.

It covers the watershed groups whose FWA watershed codes fall under `100`, `200` or `300` (the Fraser, Mackenzie and
Columbia), for the basins the gridded product covers: the Fraser, Peace and Columbia. So **fwapg's MAD is fully tied to
the FWA**, and its method is public. PCIC supplies only a gridded runoff field. Counted on a local fwapg's copy of the
table (2026-12-30), over every FWA stream line: none of the 99,808 lines of order 5 or more outside those three codes
carries a MAD; inside them 128,482 of 188,849 do, and 79 of 18,796 of order 8 or more.

A monthly version would change step 2, to a monthly climatology (`cdo ymonmean` over monthly sums), and step 4's
conversion from mm to m³/s, which divides by the seconds in a year. The basins, the sampling and the lack of routing
would stay, and lakes delay and flatten a monthly hydrograph.

## PCIC hydromosaic: VIC-GL runoff routed by Raven on its own network

PCIC's newer chain feeds VIC-GL runoff to Raven's routing; its February 2026 update described a "catchment
discretization where the river network is represented as individual sub-basins with discrete stream channels" (quoted
2026-10-07). It produces streamflow, water temperature and dissolved-oxygen saturation, naturalized where flow is
regulated. The portal is `chyp` (<https://services.pacificclimate.org/chyp>).

- **Coverage.** `chyp`'s import loads river and lake GeoPackages for `Fraser`, `BC_Coast`, `Peace`, `Columbia`,
  `Kettle` and `Okanagan`, in BC Albers. That is most of BC, with no Liard. The upper Bulkley is present, so the
  Skeena is at least partly inside `BC_Coast`.
- **Network.** About 48,000 river segments, 0.5–7 km long near Houston (2026-10-07). They are keyed on `subid` and
  `dowsubid`, BasinMaker's routing-product field names, so it is probably a BasinMaker network. PCIC wrote (2026-07-20,
  recorded in wet's `pcic_hydrology.md`) that it is based on the FWA, with differences that routing needs. A segment
  carried no FWA key, name or drainage area (2026-10-07), so it is not the FWA's segmentation: fwapg's crosswalk places
  its outlets on FWA segments. `chyp` itself uses the FWA only for its name search.
- **What is not public.** How the network was built (DEM and hydrography inputs), the Raven configuration, and how
  runoff cells map to sub-basins. The GeoPackages come from a `/data` mount outside the repo, and `hydromosaic-db` says
  "geography and mapping are handled by a separate database".
- **Series.** Streamflow, water temperature and dissolved-oxygen saturation, each for a PNWNAmet run driven by observed
  weather and CMIP6 runs under SSP2-4.5 and SSP5-8.5 (daily, 1950–2100): 9 climate models, 8 at coast outlets, which
  lack TaiESM1. So a Bulkley segment lists 51 series. The PNWNAmet series the API served began in 1950 (2026-10-07);
  PCIC's user guide gives the run as 1945–2012.
- Day 1 of the served series is a start-up artefact (18.6 m³/s, then 5.8 on day 2 at segment 8007139, 2026-10-07). Drop
  at least 1950.

### Check against a gauge: Bulkley River near Houston (08EE003)

Read 2026-10-07 and not re-run. The gauge (2,319 km² gross drainage) is 18 m from segment `8015011`. That segment's
upstream network has 136 sub-basins against 134 at `8007139` above Houston, so it does not include the Morice, which is
consistent with the gauge's area. The table compares the PNWNAmet run with WSC monthly means, over 156 shared months
(1971–2012). Most gauge years are open-water only, so winter months have n = 3–5.

| month | gauge m³/s | model m³/s | model / gauge | n |
|---|---|---|---|---|
| Apr | 15.2 | 11.9 | 0.78 | 10 |
| May | 78.7 | 69.2 | 0.88 | 22 |
| Jun | 33.2 | 43.7 | 1.32 | 22 |
| Jul | 10.5 | 10.7 | 1.01 | 22 |
| Aug | 2.7 | 2.8 | 1.04 | 22 |
| Sep | 1.9 | 2.4 | 1.23 | 23 |
| Oct | 4.1 | 5.4 | 1.34 | 17 |

- Monthly r = 0.88; mean 19.8 (gauge) vs 20.0 (model) over the shared months.
- **The model does not reproduce drought low flows.** In the 23 shared Septembers, the gauge mean was below 1 m³/s in 9
  and the model in 3. In two of the driest the model ran far high: 1991 gauge 0.37 vs model 1.31 (3.5×); 1992 gauge
  0.46 vs model 4.32 (9×).
- Gottesfeld & Rabnett 2007 (evidence data row 121) give 1 m³/s as the flow below which salmon migration is often
  blocked in the upper Bulkley. Below that line, the model overstates the flow that matters.
- The cited flow needs by species and stage (#44) are in `flow_requirements.md`, with how each kind of row compares
  with these monthly flows.
- Upper Bulkley chinook (`life_history_timing.csv`, `BULK`) spawn 08-01 to 09-15, which holds the lowest month in this
  table. This source's dry years should not be trusted without a gauge.

One segment against one gauge, on monthly means only; daily timing was not checked. wet has since scored routed flow at
290 calibration gauges (above) and read PCIC's water temperature and CMIP6 flow (`pcic_channel_scale.md`). So this check
now stands only for what it says about dry years.

## Terms

- Every PCIC data portal page says the data are "subject to PCIC's terms of use" and provided "AS IS". That terms page
  covers the website and states no data licence; the portal pages give a citation form (wet's `pcic_hydrology.md`,
  "Terms", read 2026-11-25).
- re3data lists PCIC's data portal under a Public Domain data license: "publicly available with an open license"
  (<https://www.re3data.org/repository/r3d100014001>, read 2026-12-30).
- The software (`chyp`, `hydromosaic-*`) is GPL-3.0.
- Precedent: fwapg already redistributes a PCIC derivative. Its `fwa_stream_networks_discharge.csv.gz` on the BC object
  store is built from PCIC's gridded runoff and names PCIC as the source.
- Cite PCIC as the source of anything derived. Nothing read here restricts publishing derived values.

## Using either one with FWA-based habitat

The crosswalk is built: NewGraphEnvironment/fwapg#6 placed the hydromosaic outlets on FWA segments, and
NewGraphEnvironment/fwapg PR #22 publishes the result to fresh-bc and loads it in `load.sh`. wet republishes it beside
its own balance (first section). How fwapg shares flow along a river between outlets is still open (fwapg#68). fwapg's
annual table is unchanged, and fresh and any link bundle without `discharge_source: wet` still read it.

## Probe record

What was run on 2026-10-07, kept as the record and not as a way to pull data. `beehive.pacificclimate.org` disallows
everything in its `robots.txt`, and `services.pacificclimate.org` disallows `/data/`, `/bbox-server`, `/hydromosaic` and
other map, tile and API paths. Read wet's `pcic_hydrology.md`, "Access and robots.txt", before any request to PCIC.

```bash
B=https://beehive.pacificclimate.org
# rivers in a bbox: BC Albers coordinates, no bbox-crs (lon/lat and bbox-crs both return nothing)
curl -s "$B/bbox-server/collections/rivers/items.json?bbox=951900,1038400,963900,1050400&limit=50"
curl -s "$B/bbox-server/collections/upstreams/items/8015011.json"     # .properties.upstream_subids
curl -s "$B/hydromosaic/outlets/8015011/timeseries"                   # series list; outlet id = subid
curl -s "$B/hydromosaic/outlets/8015011/timeseries/2098588/data"      # PNWNAmet streamflow CSV
curl -s "https://api.weather.gc.ca/collections/hydrometric-monthly-mean/items?STATION_NUMBER=08EE003&limit=2000&f=json"
```

- A bulk endpoint, `POST $B/hydromosaic/bulk-downloads`, returned one netCDF for the subids asked (1,000 outlets:
  29 s, 159 MB). All the subids in a request must come from one of PCIC's data files, or it returns 422; a subid's
  first digit does not name one (prefix 5 holds both the Columbia and Kettle domains).
- `GET $B/hydromosaic/outlets` listed 68,716 outlets, more than `chyp`'s river segments, so the list includes lakes.
- The CSV has a short `Attribute, Value` header, then `Time, streamflow (m**3 s**-1)`. Monthly means were the mean of
  daily values per calendar month, from 1952 on.
