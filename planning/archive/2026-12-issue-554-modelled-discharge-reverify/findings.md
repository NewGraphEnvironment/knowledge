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
- Liard 10A–10C (19 gauges), January to March, held-out balance: median per-gauge error −2.0, −0.7, −2.2 %; summed runoff
  depth −11, −13, −13 %; summed flow −3.6, −2.7, −4.9 % (the plan and the issue first called the depth sum flow).
- `station_departure_report.txt`, `ch_spawning_example` 2023–2026: window means −58.5 to −81.5 %, 7-day minima −51.6 to
  −86.4 %; `prov` 1.00 in 2025 and 2026.
- `wb_validation_20260717.txt`: lake outlets MAE 22.4 % (19 gauges) against 27.8 %.
- `segment_output_20260717.txt`: routed rows on the segments measured further down are not adjusted.
- link's `default` method table is `cw` for all 188 groups; `default_mad`, `default_minimal_mad`, `default_tuned` are
  `mad` for all 246.

## Phase 1 measurements (2026-12-30)

Pinned: wet `v0.17.3` (21bdc39e), link `v0.127.0` (9004d316; no change under `inst/extdata/configs` or `R` up to
`origin/main` 7d8559f2), fresh `v0.68.0`, fwapg `smnorris` `main` 88b5536. Live manifest read 2026-12-30: built
`2026-12-27T06:10:50Z`, wet_version 0.15.1, wet_commit `79ce4296`, 512 parts; `monthly_values.rds` and
`segment_values.rds` at `v0.17.3` carry the same `built` and commit. The claim table is still to be written from these.

**Changed against the file** (wet@v0.17.3 unless said):
- `research/discharge_publish.md` lines 9-15: 512 parts (43 `segment_monthly`, 24 `watershed_monthly`, 445
  `segment_daily`), not 67. Lines 137-147: 53,833 segments measured further down; routed rows there are not adjusted.
- `data/checks/segment_output_20260717.txt`: pick routed 3,219,925 / balance 1,312,918, of which 157,112 under the cut
  (file says 222,906).
- `data/checks/pcic_routed_compare_20260717.txt`, 290 gauges with routed: routed 23.1 % mean (13.1 median), balance
  27.6 (17.9, file says 18.0), pick 23.0 (13.1); at 315: pick 23.2, balance 27.5 (18.0). 25 without routed flow.
- `data/checks/gauge_monthly_compare_20260717.txt`: routed March-April −12.4 %, July-August +17.3 %; balance April
  +8.1 %, May +6.1 % (283 shared gauges), other months within 5 %.
- `data/checks/wb_validation_20260717.txt`: lake outlets are not weak on annual error (22.4 % against 27.8 %), only on
  monthly NSE (0.64 against 0.82) and share NSE (0.87 against 0.94). Under 100 km2 40.4 %.
- Windows against the daily record (below): "within 5 % except fry migration, up to 27 % off" holds (26.8 and 24.3 %);
  "even there both sources miss by more" does not (08EE013 balance from months +9.8 %; from days routed −7.2 %).
- Dry years, `data/checks/station_departure_report.txt` lines 46-49 and 131-134, `ch_spawning_example` (08-01 to
  09-15, `scripts/station_departure.R`): means 58.5 to 81.5 % below, 7-day minima 51.6 to 86.4 % (file says 51-88);
  2025 and 2026 wholly provisional; baseline 29 years at 08EE013, 18 at 08EE003.
- Liard winter (below): median per-gauge error about −1 to −2 %, median absolute 38-39 %, so "reads low in winter"
  does not hold at the median.
- Buck Creek 08EE013 held out: balance peak 49.8 mm in June against the gauge's 104.1 mm in May (0.48): holds.

**Holds, read this session:** PCIC gridded portal, hosts and robots.txt as wet's `research/pcic_hydrology.md` has them
(its "Verified" line: `/data/` read 2026-12-28, services' robots.txt 2026-12-17); "Terms" 2026-11-25. fwapg's
`extras/discharge` since `fbcb0a3`: `8af59a4` changes two README links only; the method (centroid sample, order >= 8
skipped) is unchanged. bcfishpass `origin/main` reads `fwa_stream_networks_discharge` for groups on `mad`. fresh
`v0.68.0` `frs_network_segment()` joins `mad_m3s` from fwapg's table. link: `default` and `bcfishpass` are `cw` for all
188 groups; `default_mad`, `default_minimal_mad`, `default_tuned` are `mad` for all 246 and set
`discharge_source: wet`. All seven `data/tune/*_grades_record.csv` name the build of 2026-10-24T12:23:01Z, wet
`b4bbc50`; `data/segment_low_flow_run.csv` names 2026-12-27T06:10:50Z.

**Still to read:** PCIC's `chyp` public repo (coverage and FWA sentences; head `1596bf3`, 2026-12-02); the order-5+ and
order-8+ `mad` recount on a local database, or keep 2026-10-27's count with its date; `window_low_flow.md` and
`segment_low_flow.md` sentences.

### How the bundle figures were computed

Export wet's bundles from the tag (in the wet checkout):
`for f in $(git ls-tree --name-only v0.17.3 inst/vignette-data/); do git show v0.17.3:$f > <dir>/$(basename $f); done`,
and the article the same way. Then, with wet 0.17.3 installed:
`Rscript --vanilla windows.R <segment-discharge.Rmd> <dir>` and `Rscript --vanilla heldout.R <dir>`.

```r
# windows.R
# Runs the chinook timing-window chunks of wet@v0.17.3 vignettes/segment-discharge.Rmd on its bundles.
# Usage: Rscript --vanilla windows.R <segment-discharge.Rmd> <bundle dir>
a <- commandArgs(TRUE); rmd <- readLines(a[1]); bd <- a[2]
suppressMessages(library(wet))
chunk <- function(label) {
  i <- grep(paste0("^```\\{r ", label, "[,}]"), rmd); stopifnot(length(i) == 1)
  j <- i + which(rmd[-seq_len(i)] == "```")[1]
  rmd[(i + 1):(j - 1)]
}
vd <- function(f) file.path(bd, f)
vm <- readRDS(vd("monthly_values.rds")); bmap <- readRDS(vd("monthly_map.rds"))
daily <- readRDS(vd("station_daily.rds"))
lh <- utils::read.csv(vd("life_history_bulk.csv"), stringsAsFactors = FALSE, na.strings = "")
setup <- chunk("load")
for (p in c("^signed <- ", "^and_text <- ", "^to_title <- ", "^one <- ")) {
  i <- grep(p, setup); stopifnot(length(i) == 1)
  k <- i; while (inherits(try(e <- parse(text = setup[i:k]), silent = TRUE), "try-error")) k <- k + 1
  eval(e)
}
bs <- vm$segments; g <- vm$gauges
days <- c(365.25, wet_month_days()); base <- 1981:2010
stations <- c("08EE013", "08EE003", "08EE004"); min_years <- 10
pal_src <- list(values = c(observed = 1, pcic_routed = 2, wet_balance = 3))
eval(parse(text = chunk("bulkley")))
eval(parse(text = chunk("bulkley-numbers")))
eval(parse(text = chunk("windows")))   # includes the article's own stopifnot() on its prose
cat("built", vm$provenance$published$built, "wet", vm$provenance$published$wet_commit, "\n")
print(windows, row.names = FALSE)
out <- data.frame(win[c("station_number", "window", "years")], daily = round(win$daily, 2),
  months_vs_days = round(approx_err, 1), routed_m = round(err_of("routed"), 1), routed_d = round(err_of("routed_daily"), 1),
  balance_m = round(err_of("balance"), 1), balance_d = round(err_of("balance_daily"), 1))
print(out, row.names = FALSE)
```

```r
# heldout.R
# Held-out balance at gauges, from wet@v0.17.3 inst/vignette-data/monthly_values.rds ($gauges: obs_mm, wb_mm held out)
g <- readRDS(file.path(commandArgs(TRUE)[1], "monthly_values.rds"))$gauges
x <- g[g$station_number == "08EE013" & g$month > 0, c("month", "obs_mm", "wb_mm", "routed_mm")]
print(x, row.names = FALSE)
cat("peak: balance", max(x$wb_mm), "month", x$month[which.max(x$wb_mm)], "; gauge", max(x$obs_mm), "month", x$month[which.max(x$obs_mm)],
    "; ratio", max(x$wb_mm) / max(x$obs_mm), "\n")
u <- unique(g$station_number)
li <- u[substr(u, 1, 3) %in% c("10A", "10B", "10C")]
cat("Liard 10A-10C gauges:", length(li), "\n")
for (m in 1:3) {
  y <- g[g$station_number %in% li & g$month == m, ]
  e <- 100 * (y$wb_mm / y$obs_mm - 1)
  q <- function(v, a, mm) v * a * 1e6 / (c(31, 28.25, 31)[mm] * 86400 * 1000)
  cat("month", m, "median per-gauge error", round(median(e, na.rm = TRUE), 2), "; summed flow", round(100 * (sum(q(y$wb_mm, y$area_km2, m)) / sum(q(y$obs_mm, y$area_km2, m)) - 1), 1),
      "; summed depth", round(100 * (sum(y$wb_mm) / sum(y$obs_mm) - 1), 1), "; median abs", round(median(abs(e)), 1), "; n", nrow(y), "; non-finite", sum(!is.finite(e)), "\n")
}
dm <- c(31, 28.25, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31)
seas <- function(ids, months) { e <- vapply(ids, function(s) { y <- g[g$station_number == s & g$month %in% months, ]
  100 * (sum(y$wb_mm) / sum(y$obs_mm) - 1) }, 0); c(median = median(e), low = mean(e < 0), median_abs = median(abs(e)), n = length(e)) }
cat("Liard DJF:", round(seas(li, c(12, 1, 2)), 2), "\nLiard JFM:", round(seas(li, 1:3), 2), "\n")
nort <- u[vapply(u, function(s) all(is.na(g$routed_mm[g$station_number == s])), NA)]
cat("gauges with no routed flow:", length(nort), "; JFM:", round(seas(nort, 1:3), 2), "\n")
```

## Phase 1, read after the measurements above (2026-12-30)

Closes "Still to read". `window_low_flow.md`'s 46-84 % and 42-68 % hold; no sentence of the file depends on
`segment_low_flow.md`.

- **`mad` recount** (local fwapg, read-only): all rows of `whse_basemapping.fwa_stream_networks_sp` left-joined to
  `fwa_stream_networks_discharge` on `linear_feature_id`; inside is
  `coalesce(wscode_ltree <@ '100' or wscode_ltree <@ '200' or wscode_ltree <@ '300', false)`. Outside: 0 of 99,808 lines
  of order 5 or more (0 of 6,874 of order 8 or more) carry a `mad`. Inside: 128,482 of 188,849, and 79 of 18,796.
  The file's 87,492 and 69 of 14,957 could not be reproduced under any population tried, so they are replaced.
- **PCIC's network** (wet@v0.17.3 `research/pcic_hydrology.md` lines 44-46): PCIC wrote on 2026-07-20 that it is based
  on the FWA, with differences routing needs. The file's "It is not the FWA" overstates; a segment still carries no FWA
  key.
- **`chyp` at 1596bf3:** the domain list (`docker/data-import/import_data.sh` lines 137-171), the BCGW name search
  (`FwaNameSearch.jsx`, layers 56 and 226; `app/public/fwa_index.json`) and `hydromosaic-db`'s README line 5 hold.
- **Series:** 9 CMIP6 GCMs, 8 at coast outlets (no TaiESM1), so 51 series is the Bulkley's count only. A subid's first
  digit does not name a domain (`pcic_hydrology.md` line 66).
- **Terms** (`pcic_hydrology.md`, "Terms", 2026-11-25): every data portal page says "subject to PCIC's terms of use",
  "AS IS"; the terms page states no data licence. re3data's phrase (read 2026-12-30) holds.
- **fwapg:** `discharge.sh` asks `data.pacificclimate.org` without `-L`, which now 301s (wet `pcic_hydrology.md` line 7,
  `fwapg_mad_method.md` line 7). `sql/discharge03_wsd.sql`'s comment quote holds.
- **Daily flow:** wet publishes `segment_daily` day-of-year means for both sources (`discharge_publish.md` line 54);
  routed days are made in wet from `pcic.subbasin_daily` (line 126, fwapg#25). The file's "neither source publishes"
  is out of date.
- **Gauge check section:** wet's routed score is now at 290 gauges, not 279.
- **Citing files** (`discharge_resolution.md`, `chinook_stream_size.md`, `chinook_window_flow.md`, `ip_models.md`,
  `habitat_thresholds_tuned.md`, `flow_requirements.md`): the figures each takes from the file hold; no edits.

## Claim table (2026-12-30): every factual statement of the revised file

`L` is the line in `research/modelled_discharge.md` (from line 65 on, a line or two later than written here after the Liard
bullet grew). Refs: `wet` is `@v0.17.3` (bare file names are its `research/` or
`data/checks/`), `link` `@v0.127.0`, `fresh` `@v0.68.0`, `fwapg` `smnorris@88b5536` (`ed/` is `extras/discharge/`),
`chyp` `@1596bf3`. `M` is the live manifest (built 2026-12-27T06:10:50Z, wet `79ce4296`), `here` this repo.
Verdicts: **h** holds; **c** changed (what it was); **n** new to the file; **d** not re-run, keeps its date. A fit of
20260717 is the gauge release every wet score below is on.

### Use this

| L | claim | source | build | |
|---|---|---|---|---|
| 14-15 | `pick`: 1981-2010 monthly and annual mean, routed, else balance where routed is absent or far below it | `segment_output` 9-13; `discharge_publish` 170-180 | M | c (new; round 1) |
| 15-16 | annual error 23 % mean, 14 % median at 315 | `pcic_routed_compare` 29-33 (23.2, 14.0) | M, fit | c (new) |
| 16-17 | normal years only; routed still the river's further down on some segments | `discharge_publish` 145 | M | n |
| 19-21 | section is on 2026-12-27; thresholds and grades on 2026-10-24 (`b4bbc50`) | M; here `data/tune/*_grades_record.csv` | both | c (was 2026-10-19, `94deeb5`) |
| 21 | wet has overwritten that build | M `built`; `discharge_publish` 7, 47 | M | c |
| 21-22 | low-flow flags on 2026-12-27 | here `data/segment_low_flow_run.csv` | M | n |
| 22-23 | read `wet_load` (0.4.36+) or the table comment | wet `NEWS.md` (0.4.36); `discharge_publish` 186 | - | c (added `wet_load`) |
| 25-26 | bucket: reads, no listing; start at the manifest | `discharge_publish` 85 | M | h |
| 26-27 | 512 parts, Hive by scenario, forcing, source; three datasets | `discharge_publish` 9-15, 56-80 | M | c (was 67) |
| 28-31 | columns; month 0 annual; reader and loader; old table refused | crate `v0.28.0` `segment_monthly.yaml` 35-94; `discharge_publish` 182 | M | c (`watershed_group_code`, `area_source`) |
| 34-35 | routed: VIC-GL, Raven, PCIC network, placed by fwapg#6; month 0 mean of 12 | M `sources`; `pcic_hydrology` 37-39 | fwapg 5d50cc1 | h |
| 36-38 | balance: climr P less CGIAR AET floored by Fu-Budyko, zone adjustment blended, 315 gauges | `water_balance_method` 11, 15, 19, 28 | M, fit | c (blended) |
| 38-39 | months from the five most similar gauges | M `sources`; `water_balance_method` 176-179 | M | c (was modelled from climate and snow) |
| 41-42 | routed unless under 0.2 of the balance at the outlet; off own line keeps routed | `segment_output` 9-12 | M | c (at the outlet) |
| 43-45 | 3,219,925 routed, 1,312,918 balance, 157,112 under the cut, 374,598 none, 369,217 no lut row | `segment_output` 14-21 | M | c (3,154,131; 1,378,712; 222,906) |
| 47-50 | 53,833 further down; balance scaled, routed not bar outlets; pick routed on 33,314 | `discharge_publish` 137-147; `segment_output` 23-25 | M | n |
| 50-51 | wet#387, after fwapg#68, can move routed figures | `discharge_publish` 145 | - | n |
| 53-55 | 290: routed 23.1 (13.1), balance 27.6 (17.9), pick 23.0 (13.1); 315: pick 23.2, balance 27.5 (18.0); routed may be partly in sample | `pcic_routed_compare` 11-16, 29-33, 74-76 | M, fit | c (24.2; 18.0) |
| 56-57 | under 100 km2 40.4 % (84); headwater 30.6, nested 17.8; dry interior 43.5 | `wb_validation` 106, 75-76; `water_balance_method` 215 | fit | h (figures n) |
| 57 | routed 39.2 % under 100 km2 (80) | `pcic_routed_compare` 11-16 | M | n |
| 57-58 | lake outlets 22.4 against 27.8 %, worse on monthly shape | `wb_validation` 110-111 | fit | c (was "weakest at lake outlets") |
| 59-60 | routed -12 % March-April, +17 % July-August, 283 gauges | `gauge_monthly_compare` 26-36, 115 | M | c (-11.5, +15.8) |
| 60-61 | the years explain part of the earlier shape; the rest PCIC's outflow | wet `NEWS.md` 281; `monthly_error` 50-55, 69 | - | h |
| 61-62 | balance within 5 % by month bar April +8, May +6 | `gauge_monthly_compare` 29 | fit | c (April-May 7-11) |
| 62-63 | Buck Creek held out: peak 50 mm against 104 | `monthly_values.rds` `gauges$wb_mm`, `obs_mm` | M | h |
| 63-64 | a calibration gauge's segment borrows its own shares, not flattened | `water_balance_method` 179; `monthly_values.rds` `segments` (90 against 104) | M | n |
| 65-68 | routed absent at 25; Liard Jan-Mar median -0.7 to -2.2 %, median absolute about 38 %, summed depth -11 to -13 %, flow -3 to -5 % | `monthly_values.rds` `gauges` (`heldout.R` below) | M | c (was "reads low in winter") |
| 69 | by region and season in `monthly_error.md` | `monthly_error` 16-28 | - | c (was wet#6, closed) |
| 70-71 | a window mean from daily or monthly means; from monthly, each day its month's mean | wet `R/wet_flow_window.R` 1-10 | - | c (round 1) |
| 71-72 | the article's chinook windows, from this repo's timing table | wet `data-raw/life_history_data.R` 8, 39 | - | h |
| 73-74 | within 5 % bar fry migration, up to 27 % high; late July below July | `segment-discharge.Rmd` 862-900; `windows.R` below | M | h |
| 74-75 | Buck Creek fry migration: from days -7.2 and -13.4 %, from months +39.0 and +9.8 % | `windows.R` below | M | c (was "both miss by more") |
| 75-76 | Buck Creek in the fit, Houston not; balance several times the gauge there | `segment-discharge.Rmd` 416, 875-890; `monthly_values.rds` | M | n |
| 78-79 | `segment_daily` is a day-of-year mean; not a dry year | `discharge_publish` 53-54 | M | c (was "not published") |
| 79-80 | fwapg keeps per-year days per sub-basin | `pcic_hydrology` 73 (fwapg#42); `discharge_publish` 126 | - | c |
| 82-85 | spawning 58-82 % below, 7-day 52-86 %, 2023-2026; 2025-26 provisional; 18 years | `station_departure_report` 46-49, 131-134 | HYDAT 20260717 | c (51-88) |
| 85-87 | dry year 46-84 %, lowest week 42-68 % | here `window_low_flow.md` 13-15, 86-91 | - | h |
| 90-91 | this repo's readers | here `R/link_flow.R`, `R/link_segments.R` 58, `R/compare_rules.R` 612, `R/link_walks.R`, `data-raw/segment_low_flow_flag.R` 113-133 | - | c (added walks, windows, flags) |
| 92-93 | which bundles read wet | link `default_mad/config.yaml` 27, `default_minimal_mad` 29, `default_tuned` 65; `extends` in the three | v0.127.0 | c (was `default_tuned` alone) |
| 93-94 | `default`, `bcfishpass` are `cw` in every group listed | link each bundle's method table (188 groups) | v0.127.0 | n |
| 94-95 | no source set reads fwapg's table | link `R/lnk_discharge.R` 187-192 | v0.127.0 | h |
| 96 | fresh joins fwapg's `mad_m3s` | fresh `R/frs_network_segment.R` 10-12, 157 | v0.68.0 | h |

### Where the flows come from, fwapg, hydromosaic

| L | claim | source | build | |
|---|---|---|---|---|
| 100-101 | both start from VIC-GL; differ in accumulation and network | fwapg `ed/discharge.sh` 13-14; `pcic_hydrology` 37 | - | h |
| 104-107 | gridded: 1/16 degree, depth in mm, no rivers; PCIC uses RVIC or Raven | `pcic_hydrology` 11-33 | - | h |
| 108-109 | hydromosaic: outlet by time, m3/s | read of the API | 2026-10-07 | d |
| 113-115 | `mad` per line; bcfishpass's `mad` groups read it | fwapg `ed/discharge.sql`; bcfishpass `load_habitat_linear_ch.sql` 31, 42, 80 (`3bd2824c`) | - | h |
| 117-119 | downloads, index slice, old host with no `-L` | fwapg `ed/discharge.sh` 13-14; `fwapg_mad_method` 7; `pcic_hydrology` 7-9 | 88b5536 | c (redirect) |
| 120-121 | `yearsum` then `timmean`; monthly signal dropped | `ed/discharge.sh` 17-21 | 88b5536 | h |
| 122-123 | centroid `ST_Value` | `ed/sql/discharge02_load.sql` 7, 16 | 88b5536 | h |
| 124-126 | area-weighted mean upstream, times area | `ed/sql/discharge03_wsd.sql` 54-75 | 88b5536 | h |
| 127-129 | order 8+ skipped, the comment's words | `ed/sql/discharge03_wsd.sql` 17-18, 27 | 88b5536 | h |
| 130 | copied to streams through the lut | `ed/sql/discharge.sql` 4-12 | 88b5536 | h |
| 132-134 | codes 100, 200, 300; Fraser, Peace, Columbia | `ed/discharge.sh` 8; `ed/README.md` | 88b5536 | h |
| 135-136 | 0 of 99,808 outside; 128,482 of 188,849 and 79 of 18,796 inside | the recount above | local copy | c (87,492; 69 of 14,957) |
| 138-141 | what a monthly version would change (a reading of the code) | as 117-130 | 88b5536 | h |
| 145-147 | February 2026 update's "catchment discretization" | PCIC update (host answered 403) | 2026-10-07 | d |
| 147-148 | three variables, naturalized; portal address | PCIC user guide (August 2026), "Available Data"; `pcic_hydrology` 37-40 | - | c |
| 149-150 | six domains, BC Albers, no Liard | chyp `docker/data-import/import_data.sh` 130-171 | 1596bf3 | h |
| 150-151 | Upper Bulkley present, so Skeena partly in `BC_Coast` | the 2026-10-07 gauge check | 2026-10-07 | d |
| 152-153 | about 48,000 segments, 0.5-7 km; `subid`, `dowsubid` | read of 2026-10-07; chyp `import_data.sh` 197-203 | - | d / h |
| 153-156 | based on the FWA with differences; no FWA key; name search only | `pcic_hydrology` 44-46; chyp `FwaNameSearch.jsx` 8-10, 113 | - | c (was "not the FWA") |
| 157-159 | build inputs not public; `/data` mount; the db README's words | chyp `import_data.sh` 124; `hydromosaic-db` `README.md` 5; user guide silent | bf09282 | h |
| 160-162 | runs, 9 GCMs, 8 at coast outlets, 51 series | user guide "Climate Scenarios", Table 1; `pcic_hydrology` 39, 50 | - | c (8 models everywhere) |
| 162-164 | served series began 1950; guide says 1945-2012; day-1 artefact | read of 2026-10-07; user guide | - | c (guide's years) |
| 167-192 | the Houston gauge check, its table and three bullets (drought ratios recomputed, gauge values re-read in HYDAT 2026-10-19: round 1) | the 2026-10-07 read; row 121 is line 122 of `data/literature_evidence.csv`; timing `life_history_timing.csv` BULK CH | 2026-10-07 | d |
| 194-197 | wet's routed score at 290; CMIP6 close to PNWNAmet bar the Fraser | `pcic_routed_compare` 9; `pcic_hydrology` 50; `pcic_channel_scale` 48-55 | - | c (279; "not checked") |

### Terms, use with habitat, probe record

| L | claim | source | build | |
|---|---|---|---|---|
| 201-203 | portal pages' terms and "AS IS"; no data licence; citation form | `pcic_hydrology` 100 | 2026-11-25 | c (was "no data terms") |
| 204-205 | re3data's licence line | re3data `r3d100014001`, read 2026-12-30 | - | h |
| 206 | GPL-3.0 | `LICENSE` of the three repos | - | h |
| 207-208 | fwapg redistributes a PCIC derivative and names PCIC | fwapg `load.sh` 154; `ed/README.md` | 88b5536 | h |
| 209 | nothing read restricts publishing derived values | `pcic_hydrology` 100 | - | h |
| 213-215 | crosswalk built, published by PR #22, loaded by `load.sh`; wet republishes; fwapg#68 open | fwapg (fork) PR #22; M `sources`; `discharge_publish` 145 | - | h |
| 215-216 | fwapg's table unchanged; fresh and unset bundles read it | fresh and link rows above | - | c (was "link and fresh") |
| 220-223 | robots rules (all paths named: round 1); read wet's section first | `pcic_hydrology` 53-63 | 2026-12-17 | c (beehive disallows all) |
| 224-239 | the commands and what they returned | run 2026-10-07; prefix 5 from `pcic_hydrology` 66 | 2026-10-07 | d (prefix c) |

### Rows added or changed in review round 2

| L | claim | source | build | |
|---|---|---|---|---|
| 54-56 | off-line side channels and connectors not adjusted; balance another line's flow, `pick` only without routed; 72,242 routed rows without `runoff_mm` | `discharge_publish` 143; `segment_output` 20 | M | n |
| 86-87 | no single dry year can be read from a day-of-year mean | `discharge_publish` 54 | M | c (round 2) |
| 99-101 | this repo also reads fwapg's table: FDIS sites and parameter-set scoring | here `scripts/0230-fdis-load.R` 735-738, `scripts/0240-fdis-evidence.R` 256, `data-raw/parameter_sets_score.R` 24-25, `parameter_sets_spawn_score.R` 173 | - | n |
| 110-112 | fwapg's MAD is not an input to wet's flow; routed is `pcic_routed` | M `sources` | M | c (round 2) |
| 149-151 | a monthly version changes step 2 and step 4's per-year conversion | fwapg `ed/sql/discharge03_wsd.sql` 73 | 88b5536 | c (round 2) |


### Rows added or changed in review round 3 (line numbers as of its fix)

| L | claim | source | build | |
|---|---|---|---|---|
| 16-18 | `pick`'s 23 % may be partly in sample | `pcic_routed_compare` 74-76 | M | c (round 3) |
| 37-38 | zones with fewer than 8 dominant gauges get no adjustment | `water_balance_method` 38 | M, fit | n |
| 69-70 | balance monthly figures are medians; 34-50 % of the 283 gauges within ±20 % in a month | `gauge_monthly_compare` 26-32 | fit | c (round 3) |
| CMIP6 | 9 models' annual flow against PNWNAmet's: coast 2.0, Columbia 3.3, Peace 1.5 above, Fraser 7.3 % below, of observed flow | `pcic_channel_scale` 17 (not 48-55, as first written) | - | c (round 3) |

### Rows added or changed in review round 4

| L | claim | source | build | |
|---|---|---|---|---|
| 88-91 | per-year routed days per segment from `wet_routed_years()`; PCIC's departures (NSE 0.48) worse than donors' (0.67, 0.72) | wet `R/wet_routed_years.R` 1-26; `NEWS.md` 236 | - | n |
| 208-210 | wet read PCIC's CMIP6 flow | `pcic_channel_scale` 17 | - | c |

Cut for the owner: the Houston section's closing comparison of the CMIP6 runs' historical annual flow with PNWNAmet's
was found short of its source twice (round 3: annual and medians only; round 4: the medians are signed and the spread,
a tenth of Fraser gauges over 36 %, was missing), so it is cut rather than reworded again. wet's
`pcic_channel_scale.md` holds the figures.

### Added after the enumeration (round 5)

| L | claim | source | build | |
|---|---|---|---|---|
| 17-19 | `pick` is natural flow: no dam or water use is modelled | wet `water_balance_method` 26, 335 (calibration gauges all unregulated in HYDAT); `pcic_hydrology` 40 (routed naturalized) | - | n |
