## Checklist read

- code-check-python.md: in full.
- code-check-r.md: read "A `data-raw/` script must load the source tree, not the installed package", "Under `R CMD check`, tests run from a temp dir against the INSTALLED package", "A `skip_if_not()` skips only its own `test_that()` block", "Tests that silently do not run", "Two repos pinning the same remote at different tags is an unsolvable install", "`package_version()` errors on a pre-release version string", "Reproducibility", "A `pkg::` call in a test passes `devtools::test()` and fails `R CMD check` if `pkg` is undeclared", "A `function(...)` mock hides arguments the real callee no longer accepts", "`load_all()` refuses an installed dependency below the `Imports:` floor", "Cross-function consistency for label/string normalization", "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising", "`load_all()` runs every `.R` file at the top of a package's `data/`", "`R CMD build` ships every top-level directory not in `.Rbuildignore`", "`c(name = x)` keeps `x`'s own name". 124 headings not read.
- code-check-shell.md: read "`git diff a..b` compares TIPS". 77 headings not read.
- code-check-spatial.md: none read in full (no spatial code in the diff). 103 headings not read.
- code-check.md: the prose of all 14 H3 under "Mechanisms" (table rows skipped), "Documentation Staleness", "An assertion that matches an interpolated value cannot see the claim around it". 23 headings not read.

index, diff and changed files read from file

## Clean

No issues found.

What was run (from a `git archive` copy of HEAD in the scratch directory; the repository was not changed except for this file):

- `tests/testthat/test-compare_rules.R` on fresh 0.62.0 and on fresh 0.67.0: 0 failed, 0 errors, 0 skipped, 69 expectations each.
- `data-raw/near_river_fixture.R` against the link checkout reproduces both committed fixtures byte for byte.
- At fresh v0.62.0 and v0.67.0 the internal connectivity function passes its arguments straight to `frs_habitat_connect()`, and `frs_near_river_specs()` checks `models` and calls the internal, so neither swap changes what runs.
- The NEWS statement about fresh 0.67.0 and link 0.56.0 to 0.115.0 matches fresh's own 0.67.0 NEWS.
- No call to either replaced internal remains outside the frozen `scripts/0298-ch-rule-compare.R`.
- `data-raw/public_sweep.py` in `tree` and `commits` modes: no hits. No home paths, host names or database ports in the branch's added lines.
