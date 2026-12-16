# Roll Fish Data Submission Step 2 records up to sites, flagging no fish caught

Step 2 of the provincial workbook carries one row per method, pass or
trap and species: the effort and the number caught. The workbook has no
no-fish field of its own. The submitter records "No Fish Caught" (the
picklist from 2016) or a zero-catch code such as `NFC` (earlier
editions), which is their own call; this takes it as given and invents
no effort threshold. A site is flagged `nfc` when nothing at it was
caught and either the submitter recorded no fish
(`nfc_source = "submitted"`) or a count of 0 was entered with effort
recorded (`"derived"`). Blank counts are never read as zero: the derived
branch needs a count to have been entered. Editions record no fish per
trap or pass, so one empty trap beside a full one is not a no-fish site;
`nfc_conflict` keeps that case visible. A site with no Step 2 record
gets no row here, so joined to the site table its `nfc` is `NA`, unknown
rather than no fish.

## Usage

``` r
knw_fiss_nfc(step2, codes, seen = NULL)
```

## Arguments

- step2:

  `data.frame`, Step 2 rows as
  [`knw_fiss_parse_step()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_parse_step.md)
  returns them, bound over workbooks: `site_key`, `sampling_method`,
  `haul_pass`, `species`, `total_number`, `ef_seconds`, `ef_length_m`,
  `length_m`, `width_m`, `soak_time`, `comments`, and where present
  `method_number` and `ef_width_m`. Cells may be character, as the
  sheets give them.

- codes:

  `data.frame`, `data/fdis_species_codes.csv`: `code`, `catch_class`.
  The codes whose class is `"zero_catch"` are the no-fish entries.

- seen:

  `NULL` or `data.frame`, `data/fiss_seen_rows.csv` read as character:
  one line per form row read, keyed by `report_id`, `site_key`,
  `species`, `sampling_method`, `method_number`, `haul_pass`,
  `total_number` and `comments`, with `n_rows`, `n_seen_in_total`,
  `n_seen_beyond` and `seen_species`. Given it, `step2` also needs
  `report_id` and `method_number`, and a line of a report `step2` holds
  that matches no form row stops.

## Value

A tibble, one row per `site_key`: `methods_used`, `n_records`,
`total_ef_secs`, `total_ef_len_m`, `total_boat_ef_secs`,
`total_boat_ef_len_m`, `max_soak_time`, `total_fish`, `fish_counted`,
`species_list`, `any_no_fish`, `any_caught`, `species_caught`,
`effort_recorded`, `comments_fish`, `fish_seen`, `nfc_conflict`, `nfc`,
`nfc_source`.

## Details

A record caught something when it names a species that is not a no-fish
entry, unless its count is an explicit 0, or when its count is above 0.
`species_list` names every species entered and `species_caught` only
those caught, so an empty trap recorded as "RB, 0" lists RB without
catching it. Effort and comments ride along, so a reader can weigh a
no-fish site ("electrofished 1200 m, nothing" against a brief dip net).

Effort is read per method and per pass, by the pass reader
[`knw_fiss_visits()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_visits.md)
uses (#381): a form repeats a pass's seconds and length on each species
row, so a pass (site × `method_number` × `haul_pass`, a missing number a
value of its own) counts them once. `total_ef_secs` and `total_ef_len_m`
read the rows
[`knw_fiss_method()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_method.md)
reads as electrofishing, `total_boat_ef_secs` and `total_boat_ef_len_m`
those it reads as boat electrofishing; other methods' seconds, and those
of a row whose method is blank, are not effort here (a blank method is
never guessed, as
[`knw_fiss_visits()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_visits.md)
reads it), though they still mark `effort_recorded`. Seconds sum over
the passes and the length is the longest pass's (the electrofished
length where recorded, else the site's `length_m`); a pass whose rows
disagree on seconds, length or area leaves its site with none, and a
site that records none reads `NA`, never 0.

`total_fish` counts fish caught, so a total that is an estimate is left
out of it (#391): one that is not a whole number, or any total at a site
where another is not (report 17042 estimated its totals from a subsample
at its high-abundance sites). A site whose every count is an estimate
reads `NA`. The estimates are left out of `total_fish` only: `caught`,
`fish_counted` and the no-fish flags read every count as entered.

Fish seen and not caught are not fish caught (#403). Given `seen`, the
tracked list `data/fiss_seen_rows.csv` of the Step 2 rows whose comments
were read, each with the fish of its total seen and those it names
beyond it, a row is read with its seen fish left out: a row whose every
fish was seen, or whose method is an observation (a snorkel survey, a
visual observation; read by
[`knw_fiss_method()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_method.md)),
is not `caught`, and `total_fish` counts only fish in hand. `fish_seen`
marks a site where the forms say fish were seen, on a row's total or
beyond it. `nfc` keeps meaning that nothing at the site was caught, so a
site whose only fish were seen is flagged `nfc`, with
`nfc_source = "seen"` unless a no-fish entry was also made there
(`"submitted"` comes first), and a reader taking the flag as absence
drops the sites with `fish_seen` TRUE. Without `seen` nothing is read as
seen and `fish_seen` is `NA`.

Moved from `scripts/0220-fiss-xls-parse-nfc.R` (#7).

## Examples

``` r
step2 <- data.frame(
  site_key        = c("1:1", "1:1", "1:2", "1:3", "1:4"),
  sampling_method = "EF",
  haul_pass       = c("1", "2", "1", "1", "1"),
  species         = c("Rainbow Trout", "No Fish Caught", "No Fish Caught", NA, NA),
  total_number    = c("4", NA, NA, "0", NA),
  ef_seconds      = c("300", "200", "450", "600", "500"),
  ef_length_m = NA, length_m = NA, width_m = NA, soak_time = NA, comments = NA)
codes <- data.frame(code = c("RB", "NFC"), catch_class = c("fish", "zero_catch"))
# 1:1 a pass with fish beside an empty one, 1:2 submitted no fish, 1:3 a zero count with effort,
# 1:4 effort and no count at all: not a no-fish site
knw_fiss_nfc(step2, codes)[, c("site_key", "any_caught", "nfc_conflict", "nfc", "nfc_source")]
#> # A tibble: 4 × 5
#>   site_key any_caught nfc_conflict nfc   nfc_source
#>   <chr>    <lgl>      <lgl>        <lgl> <chr>     
#> 1 1:1      TRUE       TRUE         FALSE NA        
#> 2 1:2      FALSE      FALSE        TRUE  submitted 
#> 3 1:3      FALSE      FALSE        TRUE  derived   
#> 4 1:4      FALSE      FALSE        FALSE NA        
# 2:1's 7 rainbow trout were seen, not caught: a no-fish site whose fish were seen
step2_seen <- data.frame(
  report_id = "2", site_key = "2:1", sampling_method = "EF", method_number = "1", haul_pass = "1",
  species = "Rainbow Trout", total_number = "7", ef_seconds = "400", ef_length_m = NA, length_m = NA,
  width_m = NA, soak_time = NA, comments = "Observed 7 rainbow trout. Not captured.")
seen <- cbind(step2_seen[, c("report_id", "site_key", "species", "sampling_method", "method_number",
                             "haul_pass", "total_number", "comments")],
              n_rows = "1", n_seen_in_total = "7", n_seen_beyond = NA, seen_species = NA)
knw_fiss_nfc(step2_seen, codes, seen)[, c("site_key", "total_fish", "fish_seen", "nfc", "nfc_source")]
#> # A tibble: 1 × 5
#>   site_key total_fish fish_seen nfc   nfc_source
#>   <chr>         <dbl> <lgl>     <lgl> <chr>     
#> 1 2:1               0 TRUE      TRUE  seen      
```
