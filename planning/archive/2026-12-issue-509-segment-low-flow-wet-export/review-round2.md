# Code check, round 2: #509 Phase 1

## Checklist read

- code-check-python.md: in full.
- code-check.md: the 14 H3s under `## Mechanisms` (prose, table rows skipped) and Documentation Staleness; 24 other H3s
  not read.
- code-check-r.md: 10 headings read, 128 not:
  - A database driver's value is not a base R type — and it fails twice
  - `match()` treats NA as a matchable VALUE, so two unknowns join to each other
  - Postgres row order is never fixed unless the query fixes it, so a pick, a float sum and a presence check can each depend on it
  - `package_version()` errors on a pre-release version string
  - `data.frame()` recycles a scalar against a zero-length column
  - A `data-raw/` script must load the source tree, not the installed package
  - `$` on a list partial-matches, so a longer sibling key answers for a missing one
  - `load_all()` refuses an installed dependency below the `Imports:` floor, so measure old-against-new from a frozen worktree
  - `[[` on a named ATOMIC vector with an absent key is an error, not `NULL`
  - Rscript reads a script as it runs, so never edit a script while a run of it is in flight
- code-check-spatial.md: 3 headings read, 100 not:
  - FWA lookup area follows watershed codes, so side channels get the river's
  - A relation between FWA watershed codes is not a place
  - FWA main flow is not edge type 1000 alone
- code-check-shell.md: none read, 77 not (the diff holds no shell code).

index, diff and changed files read from file

## Clean

No issues found.

What was checked, against the scratch run's output and copy, and wet at v0.14.1:

- The script in the scratch run is byte-identical to the one in the worktree. Its gauge and reach tables are
  byte-identical to the tracked ones, and both digests equal the recorded ones.
- Printed labels against their numbers: the 24 rows of the block all publish more area than the tree gives, so
  "further down the river" holds for every segment counted; the 5 in another size class are the 5 rows whose two size
  columns differ; the four 0.000 km lines are the size readings, published and scaled, for both sources.
- The planted-area run moves km in two of those four lines (the published ones), as `progress.md` says.
- The new SQL matches wet's own-line and coded-below rule.
- The 64-bit ids the query returns match the reach's ordinary integers in both directions without `bit64` attached
  (probed with R 4.5.2, bit64 4.8.6).
- wet#373 and wet#374 are open and are about the area and the balance's flow on these segments.
- No `wet:::` is left in `R/`, `scripts/`, `data-raw/` or `tests/`.
- Staged added lines and the round 1 file searched for home and temporary paths: nothing.

Not run here: the script and the test suite.
