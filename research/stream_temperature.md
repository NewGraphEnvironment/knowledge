# Stream temperature: what the network models do, and what New Graph holds

**Verified:** 2026-12-07 (model code, memos, Zenodo records and issue states read 2026-12-06 to 2026-12-07; wet at 0.11.0, link at 0.107.1; the Zotero collection read from a copy of the local library with its write-ahead log, the store from the bucket's manifest, the evidence rows at `770dfe4`) · **Issues:** NewGraphEnvironment/wet#36, NewGraphEnvironment/wet#40, NewGraphEnvironment/link#21, NewGraphEnvironment/knowledge#20, #383 · **Produced by:** reading `fish-passage-22` (model code at `526d02c`; its tip `072b7ba` adds only a bibliography change and a settings file), `fish-passage-22b` (model code at `1464c9d`; tip `e141e05`, the same two kinds of change) and the Skeena model's code (not public; read at its 2026-06-16 commit `fe587e5`), the two rendered memos ([hill_etal2024Spatialstream](https://www.poissonconsulting.ca/analyses/fish-passage-22b/), [hill_etal2025Spatialstream](https://www.poissonconsulting.ca/analyses/skeena-stream-temp-25/)), wet's [research files](https://github.com/NewGraphEnvironment/wet/tree/v0.11.0/research), and a read-only copy of the group library.

## The three model repos

| repo | area, years | water temperature | model | memo |
|---|---|---|---|---|
| `fish-passage-22` | Nechako, 2019–21 | UNBC loggers (Zenodo [10.5281/zenodo.6426023](https://doi.org/10.5281/zenodo.6426023), a record of 24 sites) | logistic air–water curve (Mohseni 1998), correlated site effects | none found at its address (404, 2026-12-07) |
| `fish-passage-22b` | Nechako, 2019–21 | the same record; 21 sites × 157 weeks | 4-parameter air2stream with discharge | `hill_etal2024Spatialstream` |
| the Skeena model (code not public) | Skeena, 2015–2025 | ECCC hydrometric (water-temp-bc), 17 stations × 553 weeks, about 40 % of the grid estimated | 3-parameter air2stream, no discharge; a second Stan file (2026-06-16) fits the same recursion with a nugget and no network term, for comparison | `hill_etal2025Spatialstream` |

The sites × weeks are each memo's convergence-table `n` (3,297 = 21 × 157; 9,401 = 17 × 553). The Skeena share
estimated is its `y_mis` count in the memo's sensitivity table, 3,792 of 9,401 site-weeks (40.3 %).
Zenodo's 10.5281/zenodo.6426023 is the record's concept DOI and resolves to version 6426024 (CC BY 4.0, 2019–2021).

22b and the Skeena model share one structure, fitted in Stan (`fish-passage-22` replaces the recursion with the
logistic curve of the same week's air temperature):

- **Weekly recursion per site.** The weekly change in water temperature is
  `ΔW = a1_s + a2_s·A − a3_s·W_prev` (Skeena). 22b divides it by `(Q/Q̄)^a4_s`. It starts from one shared
  initial temperature and is floored at 0. `a1`–`a3` (`a4`) are site random effects around population
  means, with no covariates.
- **Air temperature** is ERA5-Land 2 m hourly, from the cell nearest each site, averaged to the week.
- **Discharge (22b only)** is PCIC VIC-GL `ACCESS1-0_rcp85`, the area-weighted mean upstream of each site. It
  is a GCM-driven scenario run, so its 2019–21 days do not follow that period's real weather. It enters only
  normalised (`Q/Q̄`). PCIC has no Skeena output, which is why Skeena dropped the term.
- **Residual (the network files: 22, 22b and the Skeena `ssn-air2stream.stan`).** Each week the residual is
  multivariate normal across sites, with a nugget plus an exponential tail-down covariance, `exp(−3·d/range)`, on
  hydrologic distance (km). Missing site-weeks are parameters (`y_mis`).
- **Earlier forms.** `fish-passage-22`'s history has a mechanistic heat-budget model committed as "not
  converging" (2024-10-21), and 22b's report source says the full 8-parameter air2stream "did not converge";
  22b keeps four parameters.
- **GSDD** is computed from the weekly predictions with `gsdd`, using Coleman & Fausch (2007) growing-season
  rules (starts when the weekly mean exceeds and stays above 5 °C, ends below 4 °C). Each memo holds every day at
  its week's predicted mean.

**Fitted values (rendered memos)**

| | Nechako 22b | Skeena |
|---|---|---|
| tail-down range | 9,770 km | 19,300 km |
| tail-down SD | 1.37 °C | 0.835 °C |
| nugget SD | 0.420 °C | 0.806 °C |
| implied in-sample weekly SD | ≈1.43 °C | ≈1.16 °C |

The implied SDs are `sqrt(nugget² + tail-down²)`, computed here; neither memo reports them. Skeena
mean GSDD by year runs 1,815 (2020) to 2,233 (2023). By site it runs from 1,029 (08EE020) to 2,639 (08EC004).

## What the models can and cannot do

**Gap-filling at a monitored station.**
- The grid takes in every site-week inside the date window. A station with no observations for part of that
  window still gets predictions for it from its fitted parameters and ERA5-Land. About 40 % of the Skeena grid
  is estimated this way.
- **The predicted series is open-loop.** In the 22b and Skeena Stan code `eTemp` runs forward from week 1 on
  air temperature (and, in 22b, discharge) and the fitted parameters. The Skeena files also draw `ePrediction`
  around it with the residual covariance (a nugget-only draw in the comparison file without the network term). Neither uses an observation or a `y_mis`, so, given the fitted parameters, readings
  either side of a gap and other stations that week do not move the predicted series.
- **The missing weeks are estimated beside it.** In the network files (22b and the Skeena
  `ssn-air2stream.stan`) the model estimates each missing week (`y_mis`) from the stations observed that week
  through the tail-down covariance; the comparison file without it has no cross-station term. The prediction script prints the model's coefficients without those rows
  (`filter(!(str_detect(term, "y_mis")))`, in the Skeena `predict-air2stream.R`). That script draws two
  water-temperature plots, one from `eTemp` and one from the default term, which the Skeena files set from
  `ePrediction`; neither term uses an observation.
- **The "spatial" term acts as a shared weekly anomaly.** At the fitted ranges the covariance falls slowly:
  `exp(−3·300/range)` is 0.91 at 300 km for 22b and 0.95 for Skeena. In Skeena the tail-down term holds
  52 % of the residual variance (0.835² of 0.835² + 0.806²); in 22b it holds 91 %.

**Prediction at unmonitored segments.**
- The networks hold observation sites only, and the repositories hold no code that predicts at a new site.
- Site parameters have no covariates (elevation, upstream area, lakes, glacier). A new site could only take
  the population means.
- Kriging was the third step in `fish-passage-22`'s plan (issue #5, closed 2024-07-11) and is not in the code.
- The Skeena 2025 fish-passage report's methods chapter (`0300-methods.Rmd` line 193 at `5450e84`, 2026-12-04)
  says the models "predict stream temperature at fine spatial resolution across the FWA network"; the Skeena
  memo's own question is how to model temperature "to include spatial correlation through a stream network,
  and predict growing season degree days".
- wet 0.11.0 has built the inputs for a per-segment model (daily air temperature on every segment, eight
  catchment traits per segment; not yet published) and a whole-station baseline; network kriging of the
  air2stream parameters is open (wet#223).

**Validation.**
- The memos report convergence (R̂ 1.013 and 1.014, ESS 543 and 482) and prior sensitivity, with posterior
  predictive checks named in the Skeena memo's methods. They report no holdout, cross-validation, RMSE or NSE.
- wet 0.11.0's research compares a GSDD computed under the memos' rule and held at weekly means with the Skeena model's at the 17 sites: the
  site means correlate at 0.997 and all 17 lie in the memo's 95 % intervals. By year the two differ by up to
  191 °C-days (2024). The comparison was made before wet's edge screen, and its rerun waits on wet#276.
- `fish-passage-22` issue #18 (open) says the logistic model tends to overestimate water temperature in the warming phase, which could lead to
  overestimating GSDD.

**Time step: weekly.** `week = day %/% 7 + 1` with `day` counted from 1, continuous across years, so week 1 is
six days long. Anything daily needs either a daily step or an explicit weekly product.

## What wet does for the same limits

wet 0.11.0 addresses these limits for the stations it holds, and measures one more, in its own files
([fill](https://github.com/NewGraphEnvironment/wet/blob/v0.11.0/research/station_temperature_fill.md),
[archive and loggers](https://github.com/NewGraphEnvironment/wet/blob/v0.11.0/research/station_water_temperature.md),
[network model](https://github.com/NewGraphEnvironment/wet/blob/v0.11.0/research/temperature_network_model.md)):

- **Daily gap-filling.** `wet_temp_fill()` runs the three-parameter air2stream open-loop, then a Kalman
  smoother that restarts from each observed day and takes the other stations of the sub-drainage as peers
  (wet#40). From a truth set of 1,005 station-years (2026-12-03; 983 scored for the 7-day gap), a 7-day gap in July has a daily RMSE of 0.49 °C against 1.31
  for air2stream alone. For a whole missing season its GSDD is no better than air2stream's.
- **A station with no record** (the limit on unmonitored sites, tested at stations). Parameters predicted from catchment traits miss GSDD by about 295 °C-days at
  209 held-out stations (97 with a station's own parameters, 413 with the population mean; 2026-11-25, on the
  fill before its edge screen; the rerun is wet#276).
- **Growing-season degree days per station-year.** `wet_temp_gsdd()`, with the same 5 °C and 4 °C thresholds.
- **Small-stream loggers.** `wet_temp_daily()` reads the Nechako loggers and Fisheries and Oceans Canada's
  Upper Bulkley loggers (below).

## Re-running them today

- **Licence.** None of the three code bases has a licence file at its tip, and the Skeena model's code is not
  public.
- **Stan versions.** The 22/22b Stan files use pre-2.33 array syntax (`real discharge [n]`), so they need
  rstan 2.32 or a port. The Skeena files use the `array[...]` syntax of current cmdstan.
- **Packages.** The Skeena model loads `poispkgs` (the public Poisson bundle), `smbr2`, `gsdd`, `SSNbler` and
  `SSN2`, and calls `SSNbayes`; its install script is `pak::pak("poissonconsulting/poispkgs")` and `sf` from
  source. Knitting the memos also needs a reporting package that is not public.
- **Skeena data URL.** `.../data/realtime_raw_20250521.parquet` returns 404 (checked 2026-12-07);
  `stations_realtime.parquet` there returns 200. water-temp-bc's read path is now
  `data/canonical/Parameter=5/`.
- **Data paths.** They are hard-coded to two synced folders (Poisson's and New Graph's) in each repository's
  `header.R`. `output/` is gitignored,
  so no fitted objects are kept.
- **Manual steps.** The Skeena network build lists connecting segments by hand in `ssnbler.R`, and
  `zzz-run-all.R` notes the ERA5 download at "~8 hours?".
- **Cost (network files).** The covariance Cholesky is recomputed every week inside every gradient evaluation, although
  the covariance is constant. Factoring it once would remove most of that work.

**Reusable as code:**
- the Stan model;
- the site × week grid builder (`prepare-data.R`);
- the ERA5-Land and water-temp-bc readers with QA;
- the PCIC upstream-discharge step (22b);
- the FWA → SSNbler → SSN2 distance wrapper;
- GSDD from draws.

**Study-specific:** dates, bboxes, paths, dropped-site lists, hand network edits, the Nechako-only
distance script, and logger-cleaning literals.

## What New Graph holds besides the models

- **Observed data.**
  - water-temp-bc holds ECCC water temperature at 344 stations, from 2002 and mostly hourly
    (`canonical/Parameter=5/`; the store, counted 2026-12-06); `wet_temp_daily()` reads it, as it does two logger series: the Nechako loggers
    (Zenodo 10.5281/zenodo.15053907, 32 sites, 2019–2024, which hold the 24 sites of the record the models read)
    and the Upper Bulkley loggers (18 sites, 2016–2025). wet reads no Weigert Creek logger.
  - FDIS and FISS spot temperatures (`water_temp_c`, `temperature_c`) are parsed in this repo into the visit and
    site tables; no rule or score reads them (searched `R/`, `scripts/` and `data-raw/`, 2026-12-07).
  - Weigert Creek: the 2022 Elk fish-passage report's discussion chapter gives 693.5 °C-days for a 16-week
    season over which its logger was in the stream, not a growing season, against the 575–600 thermal units of WCT emergence
    (Thorley et al. 2022); `thermal_requirements.md` says how to compare them.
- **Evidence.** `data/literature_evidence.csv` holds 270 rows on temperature (217 temperature, 39 degree-day and
  14 air-temperature) of 1,304 (at `770dfe4`): BT, WCT, CH, CO, ST and RB, a standard that names no species, and CRCT and CT
  degree-days, by life stage, each value with its `metric`. What they say, and what has no source, is
  `thermal_requirements.md`. The two thresholds earlier fish-passage reports compared against are rows: WCT
  emergence at 575–600 thermal units (Thorley et al. 2022), and the 800–900 degree-day recruitment threshold, a
  cutthroat value from greenback and Colorado River cutthroat (Coleman & Fausch 2007a).
- **Zotero.** Both memos (`QYU2YFFZ`, `F4Y3AQZH`) have PDFs. They were printed from the rendered analytic
  appendices, because the `/f/` links the items carried served an empty page (the Skeena one re-checked
  2026-12-07: 200, no appendix text); both items' URLs point at the appendices. `Fisheries/temperature` holds 64 items, 55 with a PDF
  (the local library, 2026-12-07); `data/temperature_members.csv` lists the 48 the build ensured, and
  `temperature_additions.csv` 15 added. The `temperature` store, built 2026-12-04 from that collection alone,
  holds 55 documents and 12,491 chunks (the bucket's manifest, 2026-12-07).
- **External layers not obtained:** the Weller et al. thermalscape (August mean; the paper is in the library,
  its layers are not held), the DFO CSAS 2025/013 layers (#20 stored the document and its metrics as evidence
  rows and left the per-reach layers to the Province's transfer), and PCIC's channel-scale water temperature,
  which wet piloted at six outlets (wet#9, report of 2026-11-23): at Hope, the one outlet where water-temp-bc has daily means on the same days as PCIC's series, PCIC
  runs 0.50 °C warm with an RMSE of 3.06 °C over 409 days.
- **link.** No code in link 0.107.1 reads temperature; its `default` configs list temperature and thermal
  refugia as a separate follow-up. link#21 (GSDD and upper limits as IP variables) is open, last updated
  2026-04-09, and its implementation path depends on a per-segment temperature product.
