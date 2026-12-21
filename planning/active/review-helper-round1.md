# Code check, round 1: `.knw_report_outcomes()`'s `checks` list column (#455)

## Checklist read

- code-check-python.md: in full (nothing in it applies; the diff has no Python).
- code-check-r.md: by heading. Read "`data.frame()` recycles a scalar against a zero-length column", "`bind_rows()` of
  all-`NULL` is a 0 x 0 tibble, and a typed template must take its types from the rows' source", "`identical()` on two
  reader results tests the reader, not the file", "`$` on a list partial-matches, so a longer sibling key answers for a
  missing one", "`paste()` with a zero-length argument returns length ONE, not zero", "`expect_false(identical(x, y))`
  cannot fail when the two are different types", "Tests that silently do not run", "testthat counts an uncaught error
  under `error`, not `failed`" (8 read); the rest not read, as they name tools the diff does not use.
- code-check-shell.md: no heading read (the diff has no shell).
- code-check-spatial.md: no heading read (the diff has no spatial code).
- code-check.md: the prose of every H3 under `## Mechanisms`, table rows skipped; no heading under the other sections.

## Clean

No issues found.

What was probed, on this checkout (R from the repo root, `pkgload::load_all()`):

- **rbind of the AsIs list column.** A reduced copy of the helper's row builder (an untuned row with
  `checks = I(list(NULL))`, a tuned row whose `checks` is replaced by `I(list(<data frame with AsIs list columns>))`)
  bound with `do.call(rbind, ...)` for every mix: tuned/untuned, untuned/tuned (untuned first), untuned/untuned (all
  untuned), tuned/tuned, untuned/tuned/untuned, and a single row of each. Every mix bound, kept one row per key, kept
  class `AsIs`, kept `NULL` in the untuned cells and the data frame in the tuned ones, and round-tripped through
  `saveRDS(compress = "xz")`/`readRDS()` `identical()`.
- **The real helper.** `.knw_report_outcomes(".")` returns 22 rows; the 7 tuned keys each carry a 9-row checks frame
  (named numeric `value`/`limit` cells kept), the 15 untuned keys `NULL`. The result round-trips through
  `saveRDS(compress = "xz")` `identical()`, and two fresh runs are `identical()`.
- **Other readers.** `.knw_report_readme()` reads `o[i, ]` field by field and never the new column; the outcomes and
  methodology articles take `as.data.frame(x$outcomes)` (a no-op on a data frame) and row-subset it (`o[o$tuned, ]`,
  `t7[k, field]`), which keeps the list column; nothing writes `outcomes` to CSV or enumerates its columns.
- **Tests.** `test-tuning-report.R` run with `testthat::test_file()`: 29 blocks, the new one passes; the only two
  failing (failures, no errors) are the expected page-equality and page-pin blocks.

Note, not a finding: the committed `inst/vignette-data/method.rds` still holds `outcomes` without `checks` (it is
`identical()` to the fresh helper output minus that column), so `test-vignette-data.R`'s "are the helper's" block fails
wherever `data/` exists until `Rscript data-raw/vignette_method.R` is rerun, as the bundle's own message says.

index, diff and changed files read from file
