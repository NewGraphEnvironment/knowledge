## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of the 14 H3s under `## Mechanisms`, table rows and evidence blocks skipped; the other 25
  H3s not read.
- code-check-r.md: 20 headings read, 118 not:
  - A `data-raw/` script must load the source tree, not the installed package
  - `lintr` also resolves against the installed package, not the source tree
  - pak Behavior
  - Reproducibility
  - Two repos pinning the same remote at different tags is an unsolvable install
  - A database driver's value is not a base R type — and it fails twice
  - `match()` treats NA as a matchable VALUE, so two unknowns join to each other
  - Postgres row order is never fixed unless the query fixes it
  - Rscript reads a script as it runs
  - `load_all()` refuses an installed dependency below the `Imports:` floor
  - `paste()` with a zero-length argument returns length ONE, not zero
  - Long non-ASCII text makes base R extraction crawl
  - `data.frame()` recycles a scalar against a zero-length column
  - `$` on a list partial-matches
  - `sprintf("%g", x)` writes `Inf` and `NA` into SQL as bare words
  - An `information_schema` lookup by the literal table name misses what Postgres resolves
  - Inside a dplyr verb, a column named like a local variable wins
  - `system2(stdout = TRUE)` warns on a non-zero exit instead of raising
  - `c(name = x)` keeps `x`'s own name
  - A scalar helper called from `glue()` or `mutate()` recycles instead of erroring
- code-check-spatial.md: 6 headings read, 97 not:
  - A name is not a key: `GNIS_NAME` matches features all over BC
  - A Freshwater Atlas main stem's downstream end lies on the receiving river's centreline
  - FWA `upstream_route_measure` misses the next segment's start
  - FWA main flow is not edge type 1000 alone
  - FWA lookup area follows watershed codes, so side channels get the river's
  - A relation between FWA watershed codes is not a place
- code-check-shell.md: 3 headings read, 74 not:
  - `gh` CLI
  - A verification command can be shadowed by a shell function or alias
  - A failed `git fetch` leaves the comparison you make next reading stale refs

index, diff and changed files read from file

## Clean

No issues found.

What was checked against something other than the diff:

- **wet 0.13.7 to 0.14.1.** Between commit `593877b` and tag `v0.14.1`, the code of `wet_catalog()`,
  `wet_catalog_verify()` and `wet_catalog_digest()` changes only by the added `tree` argument and two exports; neither
  the check nor the digest changed. `wet_segment_traits()` changes only how it builds its default catalogue, which the
  script does not use, and `wet_segment_monthly()` changes in documentation only. The files holding the other wet
  functions the script calls did not change, and neither did wet's dependencies. `tree = "catchment"` resolves the
  same option and address as before, so the run record's traits address is the same string.
- **The run record.** `v0.14.1` is a lightweight tag on a commit, so the commit pak records is a commit id and not a
  tag object's.
- **The new block, read-only queries on the database.** The rule gives 24 segments on the reach. For each, the lowest
  segment carrying the polygon's local code sits below the segment, so "further down the river" holds for all of them
  here. The five segments the issue names read the tree areas the task plan quotes.
- **Id matching.** The query's ids are 64-bit and the reach's ordinary integers. `%in%` and `match()` gave correct
  results in both directions with `bit64` loaded and not attached.
- **The log.** The new block prints ids, distances, areas, size classes and km by source. It prints no per-segment
  flow.
- **Other.** The script parses. No test or other code reads it. Added lines searched for home and temporary paths,
  host names, ports, local env files and private repository names: nothing.

Not run: the whole script (the caller's run is taken as reported) and the test suite.
