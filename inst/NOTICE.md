# NOTICE

knowledge's code is under the MIT licence (see `LICENSE`). The repository and the package also carry data from
other sources, each under its own terms. Paths are the repository's.

## Open Government Licence - British Columbia

Contains information licensed under the
[Open Government Licence - British Columbia](https://www2.gov.bc.ca/gov/content/data/policy-standards/open-data/open-government-licence-bc):
the **BC Freshwater Atlas** lakes, rivers and stream network in `inst/vignette-data/bulk_water.rds`,
`inst/vignette-data/bulk_segments.rds`, `inst/vignette-data/cut_points.rds`, the stream names and named
streams in `inst/vignette-data/cut_points_places.rds`, and the watershed group outline, the province drawn from the
watershed groups and the river names in `inst/vignette-data/bulk_context.rds` (all installed with the package), and the
Atlas's streams, lakes, rivers and watershed groups drawn in `man/figures/readme-bulk.png`, the map in
`research/fig/` and the maps in `planning/archive/2026-10-issue-54-chinook-rearing-tuned/fig/`; the watershed group outlines in `data/nfc_coverage.gpkg`; and the fields of the Province's
[Known BC Fish Observations](https://catalogue.data.gov.bc.ca/dataset/known-bc-fish-observations-and-bc-fish-distributions)
(`WHSE_FISH.FISS_FISH_OBSRVTN_PNT_SP`, read as bcfishobs places it) in `scripts/logs/coho/*_upper_fraser_records.csv`,
which `data-raw/coho_upper_fraser_records.R` writes (#284), and in `data/fiss_bcfishobs_class.csv` and
`data/fiss_bcfishobs_class_20261208.csv` (each matched record's key, point id and source; the second read from
bcfishobs's processed file of 2026-12-08, #384), which `data-raw/workbook_bcfishobs_class.R` writes (#333; their
workbook fields are under the EcoCat terms below); and the aggregates of the Province's
[Stream Inventory Sample Sites](https://catalogue.data.gov.bc.ca/dataset/e616864b-8991-42d1-a2f9-4d4402c32be8)
(`WHSE_FISH.FISS_STREAM_SAMPLE_SITES_SP`) in `scripts/logs/habitat/*_sample_site_gradient_check.txt`, which
`data-raw/sample_site_gradient_check.R` writes (#317); and counts of the Known BC Fish Observations on the Bulkley,
Morice, Elk and Pine main stems in `scripts/logs/habitat/*_large_river_records.txt`, which `data-raw/large_river_records.R`
writes, and in `research/large_rivers.md` (#549, #564).

## Canadian Geographical Names (Open Government Licence - Canada)

The towns named on the Bulkley maps, their names and locations in `inst/vignette-data/bulk_context.rds` and drawn in
`man/figures/readme-bulk.png`, come from Natural Resources Canada's
[Canadian Geographical Names](https://open.canada.ca/data/en/dataset/e27c6eba-3c5d-4051-9db2-082dc6411c2c), read through
its geonames service by `data-raw/vignette_context.R`. Contains information licensed under the
[Open Government Licence - Canada](https://open.canada.ca/en/open-government-licence-canada).

## NuSEDS (Open Government Licence - Canada)

The NuSEDS escapement records that `scripts/0340-nuseds-build.R` publishes to
[`knowledge/nuseds/v1/`](https://fresh-bc.s3.us-west-2.amazonaws.com/knowledge/nuseds/v1/README.md) are Fisheries and
Oceans Canada's [NuSEDS](https://open.canada.ca/data/en/dataset/c48669a3-045b-400d-b730-48aafe8c5ee6) All Areas file,
read through crate with one column added; `data/nuseds_release.csv` records each release built, and
`data/nuseds_README.md` is the published set's README. `data-raw/timing_nuseds.R` writes spawning windows computed from
those records to `scripts/logs/timing/` (`*_timing_nuseds.txt`, `*_timing_nuseds_windows.csv`), and
`data/nuseds_reach_groups.csv` names NuSEDS reaches by DFO's `gfe_id` and reach name. `data-raw/coho_upper_fraser_records.R`
writes the upper Fraser coho populations' estimates to `scripts/logs/coho/` (#284), and
`data-raw/nuseds_psf_compare.R` the records in `data/nuseds_psf_changes.csv` and `scripts/logs/nuseds/` (#285). Contains
information licensed under the
[Open Government Licence - Canada](https://open.canada.ca/en/open-government-licence-canada).

## Pacific Salmon Foundation

`data/nuseds_psf_changes.csv`, the log `scripts/logs/nuseds/*_nuseds_psf_compare.txt` and the figures in
`research/nuseds_psf.md` and `research/coho_upper_fraser.md` compare NuSEDS with Bruno Carturan and Stephanie Peacock's
*Cleaned spawner survey data* (Pacific Salmon Foundation, 2026-02-20,
[10.5281/zenodo.19959144](https://doi.org/10.5281/zenodo.19959144)), licensed under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). From it they carry the population, place,
unit and estimate of the records that differ, and the estimate and quality rating of the upper Fraser coho records; the
classes and the reasons, in our words, are ours (#285).

`data/cu_du_decoder.csv` is `tables/all_regions_cu_du_smu_decoder.csv` of the Foundation's
[decoders](https://github.com/salmonwatersheds/decoders/tree/0aa68d83dbede5cceaf1bdf037223149fb7d9ab9), unmodified, under
the Apache License 2.0, whose text is beside it in `data/cu_du_decoder_LICENSE.txt`.

## HYDAT (Open Government Licence - Canada)

The daily flows behind `data/window_low_flow_gauge_years.csv` and `data/window_low_flow_gauges.csv` (each window-year
and each gauge's summary, with the station's name, location and drainage area), the log
`scripts/logs/flow_window/*_window_low_flow.txt` and the figures in `research/window_low_flow.md` are Environment and
Climate Change Canada's National Water Data Archive (HYDAT, the release named in `data/window_low_flow_run.csv`), read
by `data-raw/window_low_flow.R` (#227); and the September figures in `data/segment_low_flow_gauges.csv`, the log
`scripts/logs/flow_window/*_segment_low_flow_flag.txt` and the gauge figures in `research/segment_low_flow.md`, read
by `data-raw/segment_low_flow_flag.R` (#448). The archive's historical station data are the Water Survey of Canada's, whose
[catalogue record](https://open.canada.ca/data/en/dataset/ef2161a8-b01d-4dfb-ad00-1a70f7c4073b) covers its historical
data at over 7,600 stations. Contains information licensed under the
[Open Government Licence - Canada](https://open.canada.ca/en/open-government-licence-canada). Where each gauge sits in
`data/window_low_flow_gauges.csv` (`gauge_wsg` and `in_group`, from the watershed groups; `snap_accepted` and `lake`,
from the stream network, watersheds and lakes, by `wet::wet_station_snap()`) is derived from the BC Freshwater Atlas,
under the Open Government Licence - British Columbia (above), as are `on_reach` in `data/segment_low_flow_gauges.csv`
and the upper Bulkley reach `data/segment_low_flow_reach.csv` measures (the Bulkley's and the Morice's blue lines), and
the upstream areas of single reach segments that the `segment_low_flow_flag` log prints (wet's catchment traits and
fwapg's main-flow tree, both computed from the Atlas).

## BC Geographical Names

`inst/vignette-data/cut_points_places.rds` names, for each place the cut-points article describes, the nearest
incorporated city, town, village or district municipality in the Province's
[BC Geographical Names](https://catalogue.data.gov.bc.ca/dataset/bc-geographical-names), with the distance and
direction measured to it. The layer's BC Data Catalogue licence is "Access Only"; the file keeps each town's name and
nothing else from it, and `data-raw/vignette_cut_points_places.R` reads the layer from the catalogue. The streams it
names come from the Freshwater Atlas (above).

## Floodplains (CC BY 4.0)

The floodplain areas in `data/compare/floodplain.csv` are drawn from the floodplains of [stac_floodplains_bc](https://www.newgraphenvironment.com/stac_floodplains_bc/), published under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Its floodplain delineation contains information
licensed under the Open Government Licence – Canada (MRDEM-30, Natural Resources Canada) and the Open Government
Licence – British Columbia (Freshwater Atlas stream network). The areas modify them: each floodplain cell
is assigned the grade of the stream segment that owns it.

## Fisheries Data Information System (FDIS) extract

The Province of British Columbia supplied FDIS electrofishing extracts (exported 2020-11-16 and 2022-03-22)
and agreed on 2026-10-16 to their publication with a note of when and from where they were received:
[`fdis/README.md`](https://fresh-bc.s3.us-west-2.amazonaws.com/fdis/README.md), whose source is
`data/fdis_README.md`. The tables built from those visits (`data/fdis_*.csv`, the use, tuning and comparison
tables, `data/thresholds*.csv`, the site visits in `inst/vignette-data/cut_points.rds`, and the coho visit in
`scripts/logs/coho/*_upper_fraser_records.csv`) are New Graph Environment's
work under this repository's licence.

## Our eDNA samples

The eDNA rows of `scripts/logs/coho/*_upper_fraser_records.csv` and the table made from them in
`research/coho_upper_fraser.md` are New Graph Environment's own 2025 water samples, analysed by the University of
Northern British Columbia, under this repository's licence (#289).

## Quotes from published sources

`data/literature_evidence.csv` and `data/ip_model_registry.csv` quote short passages from the papers and reports
each row cites, and the bull trout, grayling and coho life history files of `research/` (`research/README.md` lists them),
`research/coho_upper_fraser.md`, `research/kokanee_sockeye.md`, `research/large_rivers.md`, `research/segment_low_flow.md` and
`research/thermal_requirements.md` the passages they quote, so that every value and statement can be checked against its source. The quoted
text remains its authors'.

## Provincial Stream Crossing Information System (PSCIS)

`data/<wsg>/pscis_<wsg>.gpkg` and the tables built from them (`data/<wsg>/crossings.csv`, `reports.csv` and
`gnis_seed.csv`) are working copies of the Province's
[PSCIS](https://catalogue.data.gov.bc.ca/dataset/pscis-assessments) layers, clipped to a watershed group when the
report-corpus scripts ran (`scripts/0100`). They are incidental, not a distribution of PSCIS: its BC Data Catalogue
licence is "Access Only", and the current layers come from the catalogue. The package does not ship them, and
`knw_pscis_pull()` reads PSCIS from the user's own database. `data-raw/pscis_gradient_check.R` reads the assessments
from the same database and tracks aggregates only (`scripts/logs/habitat/*_pscis_gradient_check.txt`,
`research/field_gradient.md`); its per-crossing table stays in the ignored `data/pscis_gradient/`. The planning-method
article's bundle, `inst/vignette-data/planning_method.rds`, carries counts of rows matched to PSCIS crossings and how
far they lie from the positions their reports printed, never a crossing's id or position.

## Fish Data Submission template labels

The test workbooks in `inst/testdata/fiss/`, written by `data-raw/fiss_fixtures.R`, copy only the column labels and
the edition banner line of the Province's Fish Data Submission spreadsheet template, so that the `knw_fiss_*` parser is
tested on the label rows it reads. Every value in them is made up, and nothing else of the template (instructions,
pick lists, formatting) is copied. The template itself is downloaded from the Province's
[fish data submission](https://www2.gov.bc.ca/gov/content/environment/plants-animals-ecosystems/fish/fish-and-fish-habitat-data-information/fish-data-submission/submit-fish-data)
page, which carries no licence of its own; whether its labels need one is open in [#361](https://github.com/NewGraphEnvironment/knowledge/issues/361).

## Terms not yet settled

The terms for redistributing these files are open in
[#361](https://github.com/NewGraphEnvironment/knowledge/issues/361), and this notice does not cover them:

- **EcoCat fish data submissions**: `data/<wsg>/fiss_*` and the tables built from them, `data/fiss_*.csv`,
  `data/gr_use_workbook.csv`, `data/nfc.gpkg` and the counts in `data/nfc_coverage.gpkg`; and the trap catch of two
  submissions (EcoCat 57613 and 59215) described in `research/coho_upper_fraser.md` (#289).
- **EcoCat report text**: the `priority_*` files, `data/priority_farmed_all.csv`, `data/rag_priorities.*`,
  `data/corpus_tags.csv`, the `context_*.md` files and `data/pine/reports_found.md`; and the counts of the first two
  in `inst/vignette-data/planning_method.rds`, which name no crossing, stream or position.
- **bcfishpass**: `data/pine/gnis_seed_ambiguity.csv` and `data/pine/priority_pine_enriched.csv`; and the example
  parameter sets' chinook thresholds and per-group methods in `data/tune/parameter_sets/`, which
  `data-raw/parameter_sets_read.R` copies from bcfishpass's `parameters/` and the tables scored from them (#276).
  bcfishpass's `LICENSE` puts its software under Apache 2.0 and its database under the ODbL, and does not say which
  covers the parameter files. And the aggregates of bcfishpass's known-habitat file
  (`data/user_habitat_classification.csv`) in `data/tune/parameter_sets/ch_spawn_*.csv`: chinook spawning km and
  counts by group and source, never the reaches, beside each group's chinook presence from bcfishpass's
  `data/wsg_species_presence.csv` (#323). The file is bcfishpass database content, and most of its
  chinook length is the Pacific Salmon Foundation's spawning lines, whose own terms were not found.
- **Modelled flows** (PCIC's, through wet) carried on the segments in `inst/vignette-data/bulk_segments.rds`; and
  wet's two September flows on the upper Bulkley's Atlas segments behind the km by class in
  `data/segment_low_flow_reach.csv`, the log `scripts/logs/flow_window/*_segment_low_flow_flag.txt` and
  `research/segment_low_flow.md`, which also give the ratio of each modelled flow to the gauge's at one segment, and
  the figures from them that `research/window_low_flow.md` and `NEWS.md` repeat (#448).
  The same holds for the range of modelled flow along the Bulkley, Morice, Elk and Pine main stems in
  `scripts/logs/habitat/*_large_river_records.txt`, and for the flows by river in `*_large_river_use.txt` there and in
  `research/large_rivers.md` (#549, #564).
- **EcoCat spatial data**: Hagen et al. 2026's Arctic grayling critical-habitat segments (EcoCat report 65150), read by
  `data-raw/grayling_segments.R` into the aggregates in `scripts/logs/habitat/*_grayling_segments.txt` and
  `research/grayling_habitat.md`; the layer itself is not tracked.
