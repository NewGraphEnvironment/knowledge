# Which visits link's access lets in, each judged without its own records

link applies a habitat rule behind its access gate, and the gate opens
above a natural barrier where fish records upstream lift it. Those
records include the same electrofishing visits a rule is scored on, so a
gate read as it stands would let a visit's own catch decide whether it
is in the sample. Here a visit above a lifted barrier counts only when
the lift still stands with the visit's own records left out: every
lifted barrier downstream must still meet one of its rules
(`observation_threshold` distinct records), or rest on confirmed
habitat. An empty visit and one with fish then enter on the same terms.

## Usage

``` r
knw_access_gate(
  visits,
  lifts,
  species,
  independent = c("trip", "day"),
  near_m = 200,
  repeats = NULL
)
```

## Arguments

- visits:

  `data.frame` with `site_visit` (its first field the FDIS collection),
  `date`, `blue_line_key`, `downstream_route_measure` and `access_<sp>`
  per species, as the evidence's `visits_link` has them; and, where
  access is read somewhere other than the visit's own measure,
  `access_measure`, that place on the line. A visit at a barrier's foot
  sits on the segment that starts at the barrier, so its access is the
  ground's above it: judged at its own measure, that barrier would not
  lie below it, and its own record could open the segment unseen.

- lifts:

  [`knw_link_lifts()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_lifts.md)'s
  result for these species at the points where access is read
  (`access_measure`, or the visits' own measures).

- species:

  `character` species codes.

- independent:

  `"trip"` or `"day"`: how far a record must stand from the visit to be
  evidence for it.

- near_m:

  `numeric(1)` metres on one line within which a record of the same date
  is the visit's own.

- repeats:

  `NULL`, or a `data.frame` of `site_visit` and `kept_site_visit`
  (`data/fdis_repeat_surveys.csv`): surveys FDIS holds under more than
  one collection.

## Value

A `tibble`, one row per visit and species: `site_visit`, `species_code`,
`keep`, `why` and `n_lifted` (lifted barriers downstream). `why` is
`open` (no natural barrier downstream), `lifted_independent`,
`lifted_own_only` (a lift downstream rests on the visit's own records),
`blocked` (link's access is not above 0) or `no_evidence` (access says
open, but a barrier downstream is not lifted in the evidence, or the
point has no watershed codes). Only the first two are kept.

## Details

A visit's own records are found without looking at what it caught. A
record from FDIS carries its collection (`fshclctn_id`), which stands
for one survey. With `independent = "trip"` every record of the visit's
survey is its own; with `"day"`, only those of the visit's date (and
those where either date is missing). Under both, so is any record of the
same date within `near_m` on the same line, whatever its source. A
survey loaded under several collections (`repeats`) is one survey.

## Examples

``` r
visits <- data.frame(site_visit = c("1_1_1", "2_1_1"), date = as.Date("2005-08-01") + 0:1,
                     blue_line_key = 10, downstream_route_measure = c(500, 900), access_wct = 2)
# one falls downstream of both, lifted by the record the first visit became
lifts <- list(
  species = "WCT",
  points = data.frame(blue_line_key = 10, downstream_route_measure = c(500, 900), coded = TRUE),
  barred = data.frame(blue_line_key = numeric(), downstream_route_measure = numeric(), species_code = character()),
  lifted = data.frame(blue_line_key = 10, downstream_route_measure = c(500, 900), species_code = "WCT",
                      barrier_blue_line_key = 10, barrier_measure = 100.2, barrier_source = "FALLS",
                      lift_measure = 100),
  evidence = data.frame(lift_blue_line_key = 10, lift_measure = 100, species_code = "WCT", lift_rule = "own",
                        observation_threshold = 1, evidence = "observation", evidence_key = "a"),
  records = data.frame(evidence_key = "a", fshclctn_id = 1, observation_date = as.Date("2005-08-01"),
                       blue_line_key = 10, downstream_route_measure = 500)
)
knw_access_gate(visits, lifts, "WCT")
#> # A tibble: 2 × 5
#>   site_visit species_code keep  why                n_lifted
#>   <chr>      <chr>        <lgl> <chr>                 <int>
#> 1 1_1_1      WCT          FALSE lifted_own_only           1
#> 2 2_1_1      WCT          TRUE  lifted_independent        1
```
