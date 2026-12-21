# Code-check round 2: `checks` list column in `.knw_report_outcomes()` (#466)

## Checklist read

- code-check-python.md: in full (no rule applies; the diff is R only).
- code-check-r.md, by heading: "Tests that silently do not run"; "testthat counts an uncaught error under `error`, not `failed`"; "`data.frame()` recycles a scalar against a zero-length column"; "`expect_false(identical(x, y))` cannot fail when the two are different types"; "`bind_rows()` of all-`NULL` is a 0 x 0 tibble, and a typed template must take its types from the rows' source"; "`identical()` on two reader results tests the reader, not the file". The rest were not read; their index lines name tools or shapes the diff does not use.
- code-check-shell.md: no headings read; the diff holds no shell.
- code-check-spatial.md: no headings read; the diff holds no spatial code.
- code-check.md: the prose of all fourteen H3s under `## Mechanisms`, table rows skipped. No headings under "Rules that stand alone" or "Security" apply.

## Clean

No issues found.

What was checked:

- **The test catches the defect.** Each variant ran on a copy of the staged index (`git checkout-index` into the scratchpad), and the counts below come from `as.data.frame(test_file())`'s `failed` and `error` columns:
  - staged code: the new test reads 0 failed, no error;
  - `ch <- e[, ...]`, the reported rows not filtered out: 5 failed. The fixture's register has two `reported` checks (`seeds_exact`, `boot_exact`), so the `!e$reported` filter is exercised.
  - The code before the diff has no `checks` column. `is.list(NULL)` is FALSE, so `expect_true(is.list(o$checks))` fails there, and `o$checks[[2]]` errors.
- **The column's shape holds through `rbind`.** `do.call(rbind, rows)` keeps a `NULL` cell whether it comes first, last or in every row (probed on its own), and the column keeps its `AsIs` class. On the real `data/`, the 22 keys give a 9-row data frame for each of the 7 tuned keys and `NULL` for the other 15.
- **The consumers still work.** `.knw_report_readme()` runs (22 x 7) and does not touch the column. The articles' pattern, `as.data.frame(x$outcomes)` then `o[o$tuned, ]`, `rownames<-` and adding a column, runs on the new frame. A `saveRDS`/`readRDS` round trip is `identical()`, so `test-vignette-data.R`'s check that the bundle equals a fresh run holds once the bundle is rebuilt.
- **The header comment matches the code.** `.knw_checks_eval()` builds its rows by `lapply` over the register rows in order, so "in the register's order" is true. `value` and `limit` are `I(list())` cells and `direction` is logical. A key with no tune table gets `NULL`. One small point, not a defect: the sentence before it ("NA in every column after `rule_tuned`") now has `checks` as its one exception, and the new sentence states that exception (`NULL`).
- The last two assertions of the new test, on `checks_away` and `checks_not_run`, are consistency checks. Both sides come from the same `e`, so neither can fail alone. They add no false assurance beyond what the comment says.

index, diff and changed files read from file
