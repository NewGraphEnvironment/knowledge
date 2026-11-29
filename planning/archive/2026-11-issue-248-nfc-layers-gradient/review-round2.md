# Code-check round 2 (#248)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (all fourteen; table rows skipped). No standalone
  rules read beyond those (none matched a tool or shape this diff uses).
- code-check-r.md: read 7 headings: "Rscript reads a script as it runs, so never edit a script while a run of it is
  in flight"; "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around
  it never fires"; "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent"; "Inside
  a dplyr verb, a column named like a local variable wins"; "`summarise()` and `mutate()` evaluate in order, so a
  later argument sees the summarised column"; "Regenerated binaries churn git even when nothing changed"; "Postgres
  row order is never fixed unless the query fixes it, so a pick, a float sum and a presence check can each depend on
  it". The rest (about 130) not read.
- code-check-shell.md: read 4 headings: "git pathspec excludes: use the long form"; "Git plumbing calls whose
  default answers a different question"; "Quoting"; "`git check-ignore -v` prints the matching pattern, and its exit
  status is not a per-file verdict". The rest (about 95) not read.
- code-check-spatial.md: read 4 headings: "A GeoPackage is a SQLite database, and that leaks in three ways"; "The
  same leak reaches R and OGR SQL, and a GeoPackage's bytes are not its content"; "`sf::st_read()` promotes a mixed
  POLYGON/MULTIPOLYGON layer to all-MULTIPOLYGON"; "`summarise()` on a grouped `sf` returns an `sf`, and the geometry
  rides into your CSV". The rest (about 120) not read.

## The token against what 0225 reads

`knowledge_commit` = `git log -1 --format=%H -- scripts/0225-fiss-nfc-rollup.R data/*/fiss_xls_manifest.csv
data/*/fiss_xls_reconcile.csv data/*/fiss_xls_fetch_log.csv 'data/*/fiss_sites_*'`, after `git status --porcelain
--untracked-files=all` over the same pathspecs is empty.

| what 0225 reads | where | covered by the token |
|---|---|---|
| its own code | `scripts/0225-fiss-nfc-rollup.R` | yes, if that file is what Rscript runs (below) |
| which groups exist | `Sys.glob("data/*/fiss_xls_manifest.csv")` | yes (`data/*/fiss_xls_manifest.csv`; an added, untracked or deleted manifest shows in status and log, probed) |
| reconcile rows, gradient-row gate | `data/<wsg>/fiss_xls_reconcile.csv` | yes |
| `n_workbooks` | `data/<wsg>/fiss_xls_fetch_log.csv` | yes |
| site counts, no-Step-2 count | `data/<wsg>/fiss_sites_<wsg>_all.csv` | yes (`fiss_sites_*`) |
| clipped no-fish count | `data/<wsg>/fiss_sites_<wsg>.csv` | yes |
| the no-fish rows written to `nfc.gpkg` | `data/<wsg>/fiss_sites_<wsg>.gpkg` | yes, deletion included |
| watershed-group polygons, `polygon_source` | the database PG* names | no; accepted and documented (round 1 finding 2) |
| sf, GDAL, PROJ, SQLite, dplyr, readr, glue, withr builds | the R library | no; documented ("on one sf/GDAL/SQLite build") |
| project `.Rprofile` (sourced at startup) | repo root | no; sets options that do not reach 0225's output |
| `R/` package code | none: 0225 does not `load_all()` | n/a |

Checked beyond the table:
- None of the pathspecs is gitignored (`git check-ignore` on each input, none matched), so status and log see them.
- Git pathspec `*` matches across `/`, so the patterns over-cover deeper paths; that only moves the stamp, never
  hides an input.
- Merge history: built a scratch repo with a script change on a branch and an input change on main, merged with
  `--no-ff`; `git log -1 -- <paths>` returned the merge commit, so the stamp's tree holds both changes. Where a merge is
  TREESAME to one parent, git follows that parent and every skipped commit is TREESAME for those paths, so the stamp's
  tree for the paths equals HEAD's.
- The one gap: the code executed is not checked to be `scripts/0225-fiss-nfc-rollup.R`. Run as a frozen copy
  (`Rscript $TMPDIR/x_frozen.R`, as code-check-r.md recommends for long runs), the stamp names the repo file's commit
  whatever the copy holds. Reaching a mismatch needs a copy taken, then a committed change to the script, then the
  stale copy run. Not reported as a finding.

## Round 1 fixes

1. Pathspecs through `shQuote()`: the shell no longer expands the globs; a new group directory's untracked manifest
   and `fiss_sites_*` both list as `??` (probed). git's stderr is merged into stdout, but every way that goes wrong
   stops the run (a stamp of more than one line fails the `stopifnot`, a warning in status reads as dirty). It never
   passes.
2. Polygons outside the stamp: the header and `scripts/README.md` now say "one database"; matches the code.
3. Gradient-row gate in 0250 and 0225: 0220 unlinks the reconcile at start and writes it last (stage A failure:
   reconcile_a with the failing row; success: full reconcile after every table and the GeoPackage, or the
   GeoPackage unlinked). So a reconcile holding the row and passing every check means tables written by that #248
   run. A crash between the table writes and the reconcile leaves no reconcile, which is refused. An NA in `pass`
   makes `if` error, which stops the run.

Other checks: 0220's stage A gate takes each site's first non-NA numeric value per `site_key`, the same value the
Step 4 summarise later converts (both apply `num()` before `first(na.omit())`), so no site passes the gate and then
turns NA in `.knw_fiss_gradient_pct()`. No reader of `gradient_raw` or `n_gradient_above_1` is left. The tests in
`tests/testthat/test-fiss_parse.R` pass in a detached worktree (14 tests: 0 failed, 0 errors, 0 skipped).

## Clean

No issues found.

index, diff and changed files read from file
