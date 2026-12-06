# Read a Fish Data Submission workbook's sampling method

The Step 2 and Step 3 forms record a site's sampling method either as a
code (`EF`, `MT`) or spelled out (`electrofishing`, `Minnow trapping`).
This reads both forms alike: the four codes whose meaning is certain
(`EF`, `MT`, `GN`, `AG`) are spelled out, a label holding a lower-case
letter is folded to lower case, and any other code (`SN`, `TN`, `RS`,
`VO`) is kept upper case as recorded. `0250` and
[`knw_fiss_visits()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_visits.md)
both read methods through it, so the evidence and the effort read agree
on which rows are electrofishing. Boat electrofishing reads as
`"boat electrofishing"`, its own method.

## Usage

``` r
knw_fiss_method(x)
```

## Arguments

- x:

  `character`, the forms' `sampling_method`.

## Value

`character`, the method as read, `NA` where `x` is `NA`.

## Examples

``` r
knw_fiss_method(c("EF", "electrofishing", " Electrofishing ", "boat electrofishing",
                  "MT", "Minnow trapping", "SN", "trap net", NA))
#> [1] "electrofishing"      "electrofishing"      "electrofishing"     
#> [4] "boat electrofishing" "minnow trapping"     "minnow trapping"    
#> [7] "SN"                  "trap net"            NA                   
```
