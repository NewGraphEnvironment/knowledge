## Checklist read

- code-check-python.md: in full.
- code-check-r.md: read "A `data-raw/` script must load the source tree, not the installed package", "`lintr` also resolves against the installed package, not the source tree", "Tests that silently do not run", "testthat counts an uncaught error under `error`, not `failed`", "A `skip_if_not()` skips only its own `test_that()` block", "Under `R CMD check`, tests run from a temp dir against the INSTALLED package", "Two repos pinning the same remote at different tags is an unsolvable install", "`package_version()` errors on a pre-release version string", "A `pkg::` call in a test passes `devtools::test()` and fails `R CMD check` if `pkg` is undeclared", "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising", "A `function(...)` mock hides arguments the real callee no longer accepts", "`load_all()` refuses an installed dependency below the `Imports:` floor". 127 headings not read.
- code-check-shell.md: read "A verification command can be shadowed by a shell function or alias". 77 headings not read.
- code-check-spatial.md: none read (no spatial code in the diff). 103 headings not read.
- code-check.md: the prose of all 14 H3 under "Mechanisms" (table rows skipped), "Documentation Staleness", "An assertion that matches an interpolated value cannot see the claim around it". 23 headings not read.

index, diff and changed files read from file

## Findings

- **[severity: fragile]** scripts/0330-compare.R:339 (also :506-507), reached through the new refusal at R/compare_rules.R:129-132. The new fresh floor is checked only inside `knw_compare_rules()`, and the script that runs it for real deletes its outputs before it gets there.
  - What happens on a library with fresh 0.54.0 to 0.61.x, which this branch turns from working into refused (the planning notes record 0.61.2 for a shared library):
    1. With `STAGE` unset, line 506 unlinks the run's `compare.csv`, `change.csv` and `checks.csv`, and line 507 drops the compared keys' floodplain rows.
    2. `run_one()` unlinks each key's `_compare.csv`, `_change.csv`, `_checks.csv`, `_segments.rds` and `.gpkg` (line 339).
    3. Only then does `knw_compare_rules()` stop. Every job fails the same way, and the script ends with "every comparison job failed".
  - Why it matters: a candidate run's earlier comparison (hours of database work) is removed by a run that could never have produced a replacement. Nothing tracked is touched.
  - The refused run also writes its log under the normal `_compare-<run>` name, not the `_compare_refused-` name the script uses for its other preflight refusals.
  - The script already checks another dependency before any work for this same reason (`gpkg_styles`, lines 102-104).
  - A fix is the same kind of preflight in 0330: check `.knw_fresh_version()` against the floor before line 506 (it loads the package from the tree). Hold the floor in one constant so the two checks cannot drift.
  - **Rule:** code-check.md "A guard that fails toward pass"

## Also checked, nothing found

- `tests/testthat/test-compare_rules.R`, run from a scratch copy on fresh 0.62.0 and on 0.67.0: no failures, errors or skips.
- `data-raw/near_river_fixture.R` against the link checkout at the pinned commit reproduces both committed fixtures byte for byte.
- At fresh v0.62.0 and v0.67.0 the internal connectivity function only passes its arguments to `frs_habitat_connect()`, and `frs_near_river_specs()` checks `models` and calls the internal.
- The overlay only adds flags (fresh's help at v0.67.0), so the km the check script reports as dropped by the connectivity pass are that pass's.
- The NEWS statement on fresh 0.67.0 and link 0.56.0 to 0.115.0 matches fresh's 0.67.0 NEWS, and the internals those link releases take that were checked are present at v0.62.0 and v0.66.0.
- `data-raw/public_sweep.py` in `tree` and `commits` modes: no hits.
