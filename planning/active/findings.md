# Findings — research/modelled_discharge.md: re-verify against what it describes (#554)

## Issue context

**If we do it:** `research/modelled_discharge.md` says what wet's published flow is as of a current date, so a reader can rely on it when choosing a flow. **If we never do:** it keeps describing a build of October 2026 that wet has replaced several times, and the research-file check flags it at every pass.

`research/modelled_discharge.md` was last verified on 2026-10-27 (its older sections on 2026-10-07), and the research-file check flags it for age (2026-12-28). Re-read it against wet's current release and build. Since then the water balance's flow on 53,800 main-flow segments has become the flow at the segment, with an `area_source` column saying so (#541), and the file's account of which build the database holds is out of date. The database's flow is reloaded before the next retune (#348), so say which build each figure is on rather than which one a database holds, and give it a current `**Verified:**` date; its `research/README.md` row says what it covers today.

Read on 2026-12-30 at wet 0.17.3 (flow build of 2026-12-27), these statements no longer hold, among others:

- **The months.** The balance's monthly shares now come from the five most similar gauges, not from a model of climate and snow, so the sentences on Buck Creek's flattened peak and on low winters in the Liard are of the old method. Against the gauges the balance reads 8 % high in April and 6 % in May, and routed flow 12 % low in March and April and 17 % high in July and August.
- **Daily flow.** Day-of-year means are published for both sources, though a mean day gives no dry year's 7-day minimum.
- **The annual error.** Routed flow's mean absolute error at the 290 gauges is 23.1 %, not 24.2 %. The default's 23.0 % and the balance's 27.6 % stand.
- **The default.** Routed is the default on 3,219,925 segments and the balance on 1,312,918, not 3,154,131 and 1,378,712, and the Nechako Reservoir groups' outlets are placed.
- **What `link` reads.** Several of its bundles read wet's flow (`default_mad`, `default_minimal_mad`, `default_tuned`), while `default` reads fwapg's table. The research README's row says `link` does not read wet's yet.

Move 80 of `planning/backlog.md` (batch 99), its own umbrella. Start it with `/planning-init 554`.

## Read at planning (2026-12-30)

Read at wet `v0.17.3` (`origin/main` 11 commits past the tag) and the live manifest. Read them again before using them.

**The live build** (`https://fresh-bc.s3.us-west-2.amazonaws.com/discharge/fwa/v1/manifest.json`):

- built 2026-12-27T06:10:50Z, wet 0.15.1 at `79ce4296`; fit release 20260717, province run `042b51cc4a`
- 512 parts in `scenario=historical`: `segment_monthly` 43, `watershed_monthly` 24, `segment_daily` 445 (the file says 67)

**Segments** (`data/checks/segment_output_20260717.txt`): 4,907,441; 369,217 without a watershed; both sources
3,374,133, routed only 2,904, balance only 1,155,806, neither 374,598; `pick` routed 3,219,925, balance 1,312,918, of
which 157,112 are under the cut (the file says 222,906). 53,833 main-flow segments have their watershed polygon
measured further down; 53,800 have a balance row, the balance the default on 20,497. Nechako Reservoir groups (LEUT,
LNRS, UEUT, UNRS) pick routed on most segments.

**Annual error at gauges** (`pcic_routed_compare_20260717.txt`): at 290, routed 23.1 % mean (13.1 median), balance held
out 27.6 (17.9), `pick` 23.0 (13.1); at 315, `pick` 23.2, balance 27.5. Under 100 km² (80): routed 39.2, balance 41.3.
The semi-arid zones 15, 17, 23, 24 score 43.5 % (`water_balance_method.md`).

**Monthly** (`gauge_monthly_compare_20260717.txt`, 283 shared gauges, median error): routed March −11.1, April −12.2,
May −17.2, July +19.7, August +12.3 (March–April −12.4, July–August +17.3); balance April +8.1, May +6.1, the other
months within ±5. At 08EE013: routed NSE 0.78, balance 0.47, balance March–April −62.6 %, July–August +142.3 %.

**Liard winter:** `water_balance_method.md` says the donor shares brought the Liard's February and March from about
−77 % to within 4 %. Check it on the shipped series.

**Daily:** `segment_daily` holds day-of-year means for both sources, 29 February folded into 28; `wet_segment_daily()`
reads it. The monthly-flow article the file names was merged into `vignettes/segment-discharge.Rmd`, which finds the
monthly basis overstates fry migration by about a quarter and nothing else by more than 5 %.

**link** (`origin/main`, 13 commits past `v0.127.0`): `default_mad`, `default_minimal_mad` and `default_tuned` set
`discharge_source: wet` and `discharge_fill: true`; `default_tuned_parent`, `default_tuned_review` and
`default_tuned_xing` extend `default_tuned`; `default` and the bundles that extend it set no source.

**Published tables here:** `data/tune/*_grades_record.csv` name the flow build of 2026-10-24T12:23:01Z, wet `b4bbc50`
(the file describes the 2026-10-19 build, `94deeb5`, as what #73 graded on).

**fwapg:** one commit touches `extras/discharge` since `fbcb0a3`: `8af59a4` (2026-07-13, "fix PCIC links"), upstream and
fork alike.

**Terms:** wet's `pcic_hydrology.md`, "Terms" (2026-11-25): every PCIC data portal page says the data are subject to
PCIC's terms of use and provided "AS IS"; the terms page covers the website and states no data licence; it gives a
citation form. robots.txt on `services.pacificclimate.org` disallows `/data/` and `/hydromosaic` and does not list `/chyp`;
`beehive.pacificclimate.org` disallows everything.

**Elsewhere in this repo**, figures taken from this file (`discharge_resolution.md`'s 23 %, `chinook_stream_size.md`'s
"weakest on small basins", `flow_requirements.md`'s normal-year note) still hold.

**Installs:** wet 0.17.3 installed matches. link's installed 0.78.1 is behind, but the work reads link's source at its
tag, so none is needed.

## Plan review (2026-12-30), probed here

- wet's local checkout was at 0.13.1, 524 commits behind `origin/main`; link's at 0.114.1, 356 behind. Read by ref.
- Held out on the live bundle (built 2026-12-27T06:10:50Z), 08EE013: balance's highest month 49.8 mm against the gauge's
  104.1 mm (0.48). **The issue's "of the old method" is wrong for this sentence**; "under half" holds.
- Liard 10A–10C (19 gauges), January to March, held-out balance: median per-gauge error −2.0, −0.7, −2.2 %; summed flow
  −11, −13, −13 %.
- `station_departure_report.txt`, `ch_spawning_example` 2023–2026: window means −58.5 to −81.5 %, 7-day minima −51.6 to
  −86.4 %; `prov` 1.00 in 2025 and 2026.
- `wb_validation_20260717.txt`: lake outlets MAE 22.4 % (19 gauges) against 27.8 %.
- `segment_output_20260717.txt`: routed rows on the segments measured further down are not adjusted.
- link's `default` method table is `cw` for all 188 groups; `default_mad`, `default_minimal_mad`, `default_tuned` are
  `mad` for all 246.
