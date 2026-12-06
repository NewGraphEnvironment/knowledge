# Class Fish Data Submission workbook records against bcfishobs

A workbook site's catch reaches bcfishobs, if it is loaded, as
presence-only records keyed by the FDIS collection the submission was
loaded under, which the workbook does not carry (issue \#333). So a
workbook unit (one site × species, on the site's date) is matched to the
bcfishobs records of its own EcoCat report (`acat_report_url`'s
`reportId`) with the same species code, a date within `days` and a UTM
in the same zone within `distance_m`, and classed by the collection of
the records it matches:

## Usage

``` r
knw_bcfishobs_match_workbook(
  conn,
  units,
  export_collections,
  distance_m = 100,
  days = 0,
  table = "bcfishobs.observations"
)
```

## Arguments

- conn:

  a `DBI` connection to a database holding the bcfishobs table.

- units:

  `data.frame`, `data/fiss_site_species.csv` as `0250` writes it: one
  row per site × species × method with `site_key`, `report_id`, `wsg`,
  `step1`, `date`, `utm_zone`, `utm_easting`, `utm_northing`,
  `placeable`, `species_code`, `species`, `method`, `n_caught`,
  `in_fdis`.

- export_collections:

  `integer`, the FDIS collection ids the export holds, its dropped
  repeat copies included.

- distance_m:

  `numeric(1)`, the largest distance between the site's and the record's
  UTM, in metres.

- days:

  `numeric(1)`, the largest difference between their dates, in days.

- table:

  `character(1)`, the bcfishobs table read, `schema.table`: the
  database's `bcfishobs.observations` by default, or a snapshot loaded
  beside it.

## Value

A list: `classes`, a `tibble` with one row per unit and matched record
(one row with no record for a unit that matches none): the unit
(`site_key`, `species_code`, `report_id`, `wsg`, `date`, `methods`,
`n_caught`, `in_fdis`, `class`, `reason`) and the record
(`observation_key`, `fish_observation_point_id`, `source`,
`fshclctn_id`, `record_in_export`, `distance_m`, `record_units`);
`summary`, units and fish caught per class.

## Details

- `in_export`: a matched record's collection is in the FDIS export (its
  kept or repeat copies), which already carries its electrofishing
  catch;

- `bcfishobs_only`: matched, but no matched record's collection is in
  the export, so the workbook adds its count to presence-only records;

- `not_in_bcfishobs`: no record matches, a new observation (on the
  bcfishobs table read);

- `unmatchable`: the unit cannot be matched, with its `reason`:
  `no Step 1 site`, `no date`, `no placeable UTM`, or
  `species not in bcfishobs` (a label the codes table does not read and
  bcfishobs does not use as a code).

A unit's rows of several methods are one unit (`methods` lists them, and
its catch sums them). A record that matches two units is kept with each,
and `record_units` counts them, as
[`knw_bcfishobs_match()`](https://newgraphenvironment.github.io/knowledge/reference/knw_bcfishobs_match.md)
flags `many`.

## Examples

``` r
if (FALSE) { # \dontrun{
conn <- DBI::dbConnect(RPostgres::Postgres())
units <- utils::read.csv("data/fiss_site_species.csv", na.strings = c("", "NA"),
                         colClasses = c(site_key = "character", report_id = "character", date = "Date"))
coll <- as.integer(sub("_.*", "", readRDS("data/fdis/build/sites.rds")$site_visit))
knw_bcfishobs_match_workbook(conn, units, coll)$summary
} # }
```
