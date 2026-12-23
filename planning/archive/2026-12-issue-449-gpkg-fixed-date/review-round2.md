# Code check of #449's branch, round 2

## Checklist read

- code-check-python.md: in full.
- code-check-r.md: headings "Under `R CMD check`, tests run from a temp dir against the INSTALLED package",
  "`dbConnect(SQLite(), path)` CREATES the file", "A `pkg::` call in a test", "Regenerated binaries churn git",
  "Tests that silently do not run", "A `skip_if_not()` skips only its own block", "testthat counts an uncaught error",
  "`vapply(..., USE.NAMES = FALSE)`", "`expect_gt()` and friends take no `info`", "`expect_false(identical(x, y))`",
  "`sort()` and `order()` collate by `LC_COLLATE`", "`identical()` on two reader results": 12 read; the other headings
  of 136 were not read in full.
- code-check-shell.md: headings "Git plumbing calls whose default answers a different question", "git pathspec
  excludes", "`git diff a..b` compares TIPS": 3 read; the other 74 were not.
- code-check-spatial.md: headings "A GeoPackage is a SQLite database", "The same leak reaches R and OGR SQL",
  "Restoring a GeoPackage from a copy", "Ask the file about its field names": 4 read; the other 97 were not.
- code-check.md: the prose of every H3 under "## Mechanisms" (table rows skipped). The other headings were not read
  in full.

index, diff and changed files read from file

## Checked

- `test-fiss_stamp.R` in a clone of `6b47f6bc`: passes (5 expectations, none skipped); another date in the literal
  fails it, and so does a variable in the literal's place.
- The five committed site GeoPackages carry the literal, and are in rollback journal mode, so the test's read-only
  connection leaves no sidecar files.
- Every package the tests reach with `::` is declared (`tools:::.check_packages_used_in_tests` printed nothing).
- Nothing left in `scripts/0220-fiss-xls-parse-nfc.R` refers to the removed `stamp`, `stamp_date` or `stamp_paths`.
- `data-raw/public_sweep.py`, `tree` and `commits` modes: no hits from this branch.
- The three round-1 rewordings (the test header, NEWS's first sentence, the resume block's paths) hold.

## Clean

No issues found.
