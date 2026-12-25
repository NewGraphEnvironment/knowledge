# Code check, round 1: #509 Phase 1

## Clean

No issues found.

What was checked against something other than the diff:

- The new SQL selects the same case as wet's rule at v0.14.1 (own line, watershed codes equal, polygon local code
  below the segment's, NULL codes excluded). wet takes the tree area from a different table than the script does; on
  the Bulkley's case segments (32 on the whole blue line) both tables hold every one, with identical areas, so the
  inner join drops none. Read-only probe.
- The ids the query returns are 64-bit integers and the reach's are ordinary integers. Matching them in both
  directions works with the installed `bit64` (all 32 matched).
- No `wet:::` is left in `R/`, `scripts/`, `data-raw/` or `tests/`. The version refusal comes before any use of wet
  and before the database connection.
- wet#373 and wet#374 exist, are open, and are about what the comment says.
- The added log block prints areas, km and size classes per segment, and no per-segment flow.
- Added lines searched for private text (home paths, host names, private repository names, client identifiers):
  nothing.

Not run: the whole script (the caller's run is taken as reported), and the test suite.

## Checklist read

- code-check-python.md: in full.
- code-check.md: the 14 H3s under `## Mechanisms`, table rows skipped; 25 other H3s not read.
- code-check-r.md: 21 headings read, 117 not:
  - A `data-raw/` script must load the source tree, not the installed package
  - `lintr` also resolves against the installed package, not the source tree
  - pak Behavior
  - Reproducibility
  - `$` on a list partial-matches, so a longer sibling key answers for a missing one
  - A database driver's value is not a base R type — and it fails twice
  - `paste()` with a zero-length argument returns length ONE, not zero
  - Two repos pinning the same remote at different tags is an unsolvable install
  - A scalar helper called from `glue()` or `mutate()` recycles instead of erroring
  - `match()` treats NA as a matchable VALUE, so two unknowns join to each other
  - `[[` on a named ATOMIC vector with an absent key is an error, not `NULL`
  - `data.frame()` recycles a scalar against a zero-length column
  - Long non-ASCII text makes base R extraction crawl
  - Postgres row order is never fixed unless the query fixes it, so a pick, a float sum and a presence check can each depend on it
  - `sprintf("%g", x)` writes `Inf` and `NA` into SQL as bare words, which Postgres reads as column names
  - An `information_schema` lookup by the literal table name misses what Postgres resolves
  - Rscript reads a script as it runs, so never edit a script while a run of it is in flight
  - Inside a dplyr verb, a column named like a local variable wins
  - `system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires
  - `c(name = x)` keeps `x`'s own name, so a value from a named vector becomes `name.X`
  - `load_all()` refuses an installed dependency below the `Imports:` floor, so measure old-against-new from a frozen worktree
- code-check-spatial.md: 6 headings read, 97 not:
  - A name is not a key: `GNIS_NAME` matches features all over BC
  - A Freshwater Atlas main stem's downstream end lies on the receiving river's centreline, not at the confluence
  - FWA `upstream_route_measure` misses the next segment's start
  - FWA main flow is not edge type 1000 alone
  - FWA lookup area follows watershed codes, so side channels get the river's
  - A relation between FWA watershed codes is not a place
- code-check-shell.md: 3 headings read, 74 not:
  - `gh` CLI
  - A verification command can be shadowed by a shell function or alias
  - A failed `git fetch` leaves the comparison you make next reading stale refs

index, diff and changed files read from file
