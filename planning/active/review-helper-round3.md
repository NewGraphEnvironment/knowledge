# Code-check round 3: staged diff (`checks` list column in `.knw_report_outcomes()`)

## Checklist read
- code-check-python.md: in full (no Python in the diff).
- code-check-r.md, by heading: "Read-back shape must match write-back shape"; "Under `R CMD check`, tests run from a temp dir against the INSTALLED package"; "`[[` on a named ATOMIC vector with an absent key is an error, not `NULL`" (index line; awk could not extract the section); "`identical()` on two reader results tests the reader, not the file"; "`data.frame()` recycles a scalar against a zero-length column"; "`bind_rows()` of all-`NULL` is a 0 x 0 tibble...". The remaining headings (about 170) were not read: the diff uses no tool or pattern they name.
- code-check-shell.md, code-check-spatial.md: no heading applies (no shell or spatial code in the diff). None read.
- code-check.md: the prose of all fourteen H3s under `## Mechanisms` (opening paragraphs); no stand-alone rule read.

## Mechanism examined
The shared assumption is that every reader of the helper's output picks the columns it uses by name, and none goes
over all of them (lapply over columns, comparing column sets, write.csv, kable of the whole frame, or "NA in every
column after `rule_tuned`"). I checked every place that output reaches:

- `.knw_report_readme()` (R/tuning_report.R): reads `o[i, ]`, then named fields only; builds its own frame for
  `.knw_md_table()`. The list column never reaches the table.
- `data-raw/vignette_method.R:568`: `outcomes` goes into `method.rds` whole. An xz RDS round trip of the real
  output is `identical()` (probed), so the `test-vignette-data.R:199` identity holds once the bundle is rebuilt. Not
  having the column yet is a known, expected failure.
- `test-vignette-data.R:175-200`: reads named columns and the identity above. Nothing compares column sets.
- `vignettes/tuning-method.Rmd:87`: `as.data.frame(x$outcomes)` changes nothing (probed `identical`); it reads only
  `tuned`, `key`, `status`.
- `vignettes/tuning-outcomes.Rmd` (working tree): `o[o$tuned, ]`, then `rownames<-` (the list column keeps its cells,
  without names), then named-column reads; its kable is of `tab`, built by name. `ck()` reaches cells through
  `match(k, t7$key)`, not row names. A missing half name makes atomic `[[` stop loudly. The value and limit halves it
  reads have the meaning that checks.csv's `fdis_inside` gives them (tuned against `default`), and on the real data
  its `higher_in`/`lower_out` agree with the register's direction for every rearing key (probed).
- `tuning-bayesian-practice.Rmd`: does not read `outcomes`.
- `rbind` of rows whose list cells are `NULL` and rows whose cells are data frames works in either order and when every
  cell is `NULL` (probed). The real output has 22 rows, 7 of them with 9-row check frames.

The new test passes (`test_file`, NOT_CRAN=true). The file's only failures are the known md5 pins of the committed
pages.

## Clean
No issues found.

index, diff and changed files read from file
