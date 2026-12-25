# Join the FDIS rows that are one haul typed in once per species

One row of the FDIS export's `visits.csv` is meant to be one
electrofishing pass. Some crews entered a haul once per species caught,
so its fishing time and fished area repeat on every row, a visit's sum
counts them several times, and its rows read as repeat passes that never
happened (#499). This joins the rows a tracked list names
(`data/fdis_split_hauls.csv`, read group by group;
`data-raw/fdis_split_hauls.R` finds the groups) into one pass each.

## Usage

``` r
knw_fdis_hauls(passes, hauls, fish_keys)
```

## Arguments

- passes:

  `data.frame`, one row per export row: `KEY`, `site_visit`,
  `method_number`, `date`, `fishing_time_s`, `fished_length_m`,
  `fished_width_m`; any other column is carried from the row `haul`
  names.

- hauls:

  `data.frame`, the list: `KEY` and `haul`, the `KEY` of the row it
  joins (`NA` where left as recorded).

- fish_keys:

  `character`, every `KEY` with a fish code recorded on it.

## Value

A `list` of two: `passes`, the rows given with each haul's rows joined,
in the order given, and `n_rows`, the export rows each pass holds; and
`keys`, one row per row given, its `KEY` and the `pass_KEY` it went to,
to carry the catch to the joined pass.

## Details

A joined pass is the row the list's `haul` names, with its time and area
counted once. The rows of a haul must be one visit's and agree on
method, date, fishing time and fished length and width: equal, or
missing on every row. A row that caught nothing is never part of a haul,
since it may be a pass of its own. Rows the list reads otherwise (`haul`
blank) and rows it does not name are left as they are.

## See also

[`knw_fdis_passes()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fdis_passes.md),
which takes the joined passes.

## Examples

``` r
# one haul of 300 s, typed in once for each of two species, then a second pass
passes <- data.frame(KEY = c("1_1_1_1_1", "1_1_1_1_2", "1_1_1_1_3"), site_visit = "1_1_1", method_number = 1L,
                     haul_or_pass = 1:3, date = as.Date("2013-07-02"), fishing_time_s = c(300, 300, 210),
                     fished_length_m = 50, fished_width_m = 2)
hauls <- data.frame(KEY = c("1_1_1_1_1", "1_1_1_1_2"), haul = "1_1_1_1_1")
h <- knw_fdis_hauls(passes, hauls, fish_keys = passes$KEY)
sum(passes$fishing_time_s)
#> [1] 810
sum(h$passes$fishing_time_s)
#> [1] 510
h$keys
#> # A tibble: 3 × 2
#>   KEY       pass_KEY 
#>   <chr>     <chr>    
#> 1 1_1_1_1_1 1_1_1_1_1
#> 2 1_1_1_1_2 1_1_1_1_1
#> 3 1_1_1_1_3 1_1_1_1_3
```
