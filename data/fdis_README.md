# FDIS electrofishing extract (Fisheries Data Information System, British Columbia)

## Provenance

These files are extracts of the Province of British Columbia's Fisheries Data Information System (FDIS),
exported on 2020-11-16 and 2022-03-22 and supplied by the Province to New Graph Environment Ltd. for the
2021–22 channel-width and fish-density analyses with Poisson Consulting. They are published here as
received, with the Province's agreement (2026-10-16), to advance knowledge of fish–habitat relationships in
BC. No other use terms came with them.

`MANIFEST.md5` holds the checksums recorded when the files were moved to this bucket on 2026-09-26, for
every file published here. (The record made then also listed a 2021 working database that is not part of
the extract; it and that record are kept privately.)

## Contents

- `2020-11-16/`: export of 2020-11-16, produced by `queries/*.sql`. **Electrofishing only**
  (`col_meth_code = 'EF'`). The saved query asks for a recorded fishing-area length, but 4,770 rows of
  `visits.csv` have none. Joined on `KEY` =
  `fshclctn_id_site_number_sequence_number_method_number_haul_or_pass`.
  - `visits.csv`: 62,892 rows, each meant as one pass (UTM, method, pass, in/out date and time, fishing time, fished area
    length and width, EF settings, agency)
  - `details.csv`: 326,388 individual fish (species, length, weight, age, sex, egg count, maturity, comments)
  - `counts.csv`: 114,217 species × age tallies with min/max length
  - `habitat.csv`: 26,565 site habitat rows (water temperature, conductivity, turbidity, bed material,
    gradient, channel and wetted widths)
- `2022-03-22-ef-export/`: `Details*.csv`, individual fish from electrofishing with UTM, watershed code and
  gazetted name. The 2022 files contain every 2020 fish row and add 15,219. The extraction query is not
  documented.
- `queries/`: the SQL (and PDF prints) behind the 2020 export.
- `fiss-database-structure/`: the FDIS data model (tables, columns, entity reports, relational diagrams).

## Built from it

Visit-level tables (passes rolled to site visits, placed on the FWA stream network, joined to modelled
segments) are published as Parquet under `knowledge/fdis/<version>/`, each with a `manifest.json`. The bucket does
not list, so start from a version's manifest, for example
`https://fresh-bc.s3.us-west-2.amazonaws.com/knowledge/fdis/v2/manifest.json`.

- `v3`, from its first upload, places the visits on the province-wide stream network and carries the evidence the habitat tuning reads.
  It also keeps the passes the visit tables sum: `fdis_passes`, one row per electrofishing pass (one row of the
  export: a method number and haul) of a kept visit, and `fdis_pass_catch`, one row per pass and species code caught, for a
  removal estimate or a model that treats passes as repeat surveys. Some crews entered one haul on several rows, one per
  species, so on those visits the passes are fewer than the rows and the summed time and area too high; the rows are listed in
  [`data/fdis_split_hauls.csv`](https://github.com/NewGraphEnvironment/knowledge/blob/main/data/fdis_split_hauls.csv).
  Which passes form one closed population is the caller's choice. And it keeps the age codes the counts are recorded by: `fdis_catch_age` and
  `fdis_pass_catch_age`, the counted number per visit (or pass), species and age code as recorded, and
  `fdis_age_codes`, how each code reads (whole years, a range, a life stage, unreadable or unknown). A missing age code
  is a null in all three, and most counted fish carry none, so a join that does not match nulls (SQL, duckdb, polars by
  default) leaves them with no reading.
- `v2` is the release before it, and `v1` the one before surveys loaded under several collection ids were kept
  once.

How the extract was read, its defects and what it adds over the public layers:
<https://github.com/NewGraphEnvironment/knowledge/blob/main/research/fdis_export.md>.
