# The lifted natural barriers downstream of each point, and the records behind each lift

link lifts a natural barrier to a species (`GRADIENT`, `FALLS` or
`SUBSURFACE_FLOW`, never `USER_DEFINITE`) where enough fish records, or
confirmed habitat, lie upstream of it, and publishes what each lift
rests on as `<schema>.barrier_override_evidence` (link 0.84.0; with the
rule's name, `lift_rule`, from 0.93.0). This reads, for each point and
species, the natural barriers downstream, the lift each one meets and
the records behind it, which is what
[`knw_access_gate()`](https://newgraphenvironment.github.io/knowledge/reference/knw_access_gate.md)
recounts without a visit's own.

## Usage

``` r
knw_link_lifts(
  conn,
  pts,
  species,
  schema,
  evidence = paste0(schema, ".barrier_override_evidence"),
  observations = "bcfishobs.observations",
  natural = c("GRADIENT", "FALLS", "SUBSURFACE_FLOW", "USER_DEFINITE")
)
```

## Arguments

- conn:

  a `DBI` connection to a database holding `schema`.

- pts:

  `data.frame` with `blue_line_key`, `downstream_route_measure`,
  `wscode` and `localcode` (ltree text). A point with no codes is not
  looked up and comes back with `coded` `FALSE`.

- species:

  `character` species codes.

- schema:

  `character(1)` link persist schema, whose `barriers` are read.

- evidence:

  `character(1)` the lift evidence, `schema.table`: the schema's own by
  default, or one made beside a build that predates it.

- observations:

  `character(1)` the bcfishobs table the evidence's record keys are
  looked up in, `schema.table`.

- natural:

  `character` the barrier sources that count as natural.

## Value

A list: `species`, those asked for; and five tibbles: `points`, the
distinct points with `coded`; `barred`, one row per point and species
with a natural barrier downstream that is not lifted, and how many
(`n_unlifted`); `lifted`, one row per point, species, lifted barrier
downstream (`barrier_blue_line_key`, `barrier_measure`,
`barrier_source`) and lifted position it meets (`lift_measure`);
`evidence`, one row per lifted position, species, rule and record
(`lift_blue_line_key`, `lift_measure`, `species_code`, `lift_rule`,
`observation_threshold`, `evidence`, `evidence_key`); and `records`, one
row per fish record in `evidence` (`evidence_key`, `fshclctn_id`,
`observation_date`, `blue_line_key`, `downstream_route_measure`,
`source`).

## Details

The lift table holds measures rounded to the metre and `barriers` does
not, so a lift is joined to a barrier as link's own access view joins
it: the same species and `blue_line_key`, less than 1 m apart. One
barrier can meet two lifted positions that way; each is returned.

## Examples

``` r
if (FALSE) { # \dontrun{
conn <- DBI::dbConnect(RPostgres::Postgres())
pts <- data.frame(blue_line_key = 356570348, downstream_route_measure = 1520,
                  wscode = "300.625474.584724", localcode = "300.625474.584724.100000")
knw_link_lifts(conn, pts, "WCT", "fresh_default")$lifted
} # }
```
