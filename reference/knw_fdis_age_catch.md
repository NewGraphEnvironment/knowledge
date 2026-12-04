# FDIS electrofishing catch by age code, per pass and per visit

The FDIS load (`scripts/0230-fdis-load.R`) sums the export's counts over
their age rows into one count per visit (or pass) and species. This
keeps the age split (#245): one row per pass, species and age code, and
one per visit, species and age code, for the counts the export records
by age.

## Usage

``` r
knw_fdis_age_catch(counts, passes, keep, codes, ages)
```

## Arguments

- counts:

  `data.frame`, the export's counts as `0230` reads them: `KEY`,
  `site_visit`, `species_code`, `age_code`, `n` (`NA` for a sentinel),
  `flag_count_sentinel`, `min_length_mm`, `max_length_mm`.

- passes:

  `data.frame`, one row per pass: `KEY`, `site_visit`.

- keep:

  `character`, the site visits kept (the load drops repeat copies of one
  survey, \#35).

- codes:

  `data.frame`, `data/fdis_species_codes.csv`: `code`, `catch_class`
  (`"fish"`, `"zero_catch"` or `"not_fish"`). Every species code in
  `counts` must be in it.

- ages:

  `data.frame`, `data/fdis_age_codes.csv`: `age_code`, with one `NA` row
  for no code. Every age code in `counts` must be in it.

## Value

A list of two tibbles. `pass_age`: `KEY`, `site_visit`, `species_code`,
`age_code`, `n_counted`, `flag_count_sentinel`, `min_length_mm`,
`max_length_mm`, for the passes of kept visits, in the order of
`passes`. `visit_age`: the same without `KEY`, for the kept visits.

## Details

A row of the export's `counts.csv` is a count of one species on one
pass, by age and often by length range too, so one age can come in
several rows (length bins); an age row here sums them and keeps the
envelope of their bounds (the smallest minimum and the largest maximum).
The count is the counted number only: the visit table's `n_caught` takes
the larger of the counted and measured numbers, which no age split
reproduces, and the measured fish keep their own age in the load's fish
table. The rest follows the visit table's rule, applied per age: codes
outside the `"fish"` catch class (no fish caught, not fish) are left
out; a sentinel count is missing (`NA`) and flags its row; an age is
`NA` only where every count in it is missing, else the counts present
summed; an age summing to 0 is not a row.

Each table is built from `counts` at its own grain, as its sibling is:
`visit_age` takes every count of a kept visit, as the visit table does,
and `pass_age` only the counts on a kept pass, as
[`knw_fdis_passes()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fdis_passes.md)
does. A count on a `KEY` with no row in `passes` is therefore in
`visit_age` and not in `pass_age`, so the visit table is not the passes
summed.

The age code is kept as recorded (no code is its own row, `NA`); its
reading (whole years, a range, a life stage) is the code table
`data/fdis_age_codes.csv`, which this takes only to refuse a code it
lacks, so revising a reading never changes these tables.

## Examples

``` r
passes <- data.frame(KEY = c("1_1_1_1_1", "1_1_1_1_2"), site_visit = "1_1_1")
counts <- data.frame(KEY = c("1_1_1_1_1", "1_1_1_1_1", "1_1_1_1_2"), site_visit = "1_1_1",
                     species_code = "CO", age_code = c("0+", "1+", "0+"), n = c(12, 3, 4),
                     flag_count_sentinel = FALSE, min_length_mm = c(35, 70, 38),
                     max_length_mm = c(55, 95, 52))
codes <- data.frame(code = c("CO", "NFC"), catch_class = c("fish", "zero_catch"))
ages <- data.frame(age_code = c(NA, "0+", "1+"))
# fry and parr apart on each pass, and over the visit
knw_fdis_age_catch(counts, passes, keep = "1_1_1", codes, ages)
#> $pass_age
#> # A tibble: 3 × 8
#>   KEY       site_visit species_code age_code n_counted flag_count_sentinel
#>   <chr>     <chr>      <chr>        <chr>        <dbl> <lgl>              
#> 1 1_1_1_1_1 1_1_1      CO           0+              12 FALSE              
#> 2 1_1_1_1_1 1_1_1      CO           1+               3 FALSE              
#> 3 1_1_1_1_2 1_1_1      CO           0+               4 FALSE              
#> # ℹ 2 more variables: min_length_mm <dbl>, max_length_mm <dbl>
#> 
#> $visit_age
#> # A tibble: 2 × 7
#>   site_visit species_code age_code n_counted flag_count_sentinel min_length_mm
#>   <chr>      <chr>        <chr>        <dbl> <lgl>                       <dbl>
#> 1 1_1_1      CO           0+              16 FALSE                          35
#> 2 1_1_1      CO           1+               3 FALSE                          70
#> # ℹ 1 more variable: max_length_mm <dbl>
#> 
```
