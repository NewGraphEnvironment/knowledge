# Code check of #449's branch, round 1

## Checklist read

- code-check-python.md: in full.
- code-check-r.md: headings "Under `R CMD check`, tests run from a temp dir against the INSTALLED package",
  "`dbConnect(SQLite(), path)` CREATES the file", "A `pkg::` call in a test", "Regenerated binaries churn git",
  "Tests that silently do not run", "A `skip_if_not()` skips only its own block", "testthat counts an uncaught error".
  The other headings were not read in full.
- code-check-shell.md: headings "Git plumbing calls whose default answers a different question", "git pathspec
  excludes", "`git diff a..b` compares TIPS". The other headings were not read.
- code-check-spatial.md: headings "A GeoPackage is a SQLite database", "The same leak reaches R and OGR SQL". The
  other headings were not read.
- code-check.md: the prose of every H3 under "## Mechanisms" (table rows skipped), "Documentation Staleness", "An
  assertion that matches an interpolated value". The other headings were not read.

index, diff and changed files read from file

## Token against inputs

The token is the literal `2026-12-15T15:14:46.000Z` given to `OGR_CURRENT_DATE`. It is computed from nothing. The new
test reads two things: the script's parse (that the value is one string) and `gpkg_contents.last_change` of the files
matching `data/*/fiss_sites_*.gpkg`.

| Input a GeoPackage is built from | In the token or the test | Refused when uncommitted |
|---|---|---|
| `scripts/0220-fiss-xls-parse-nfc.R`, apart from the literal | no | yes |
| `R/`, sourced by `load_all()` | no | yes |
| `data/fdis_species_codes.csv`, `data/fiss_seen_rows.csv` | no | yes |
| the group's fetch log | no | yes |
| the workbooks (ignored files) | no | no |
| the watershed group polygon (database) | no | no |
| `WSG_TARGET` | no | no |
| installed packages; sf, GDAL, PROJ and SQLite builds | no | no |

The manifest and reports file feed the reconcile gate, not the GeoPackage's rows. None of these is covered by the
token. That follows from the owner's choice of a fixed date: the test guards the date field only, and the rows stay
unguarded as before. The one place the diff's prose claims more than this is finding 2.

Checked: the five committed GeoPackages carry the literal; `test-fiss_stamp.R` passes at `984001bc` in a clone (5
expectations, not skipped); no other code reads 0220's removed `stamp` message or variables.

## Findings

- **[severity: security]** planning/active/progress.md:13 and :17 — the pasted "Resume" block holds home-relative
  local paths (kind: local path). The project's `CLAUDE.md` says planning files carry no home paths from 2026-10-16,
  and the repo's own check fails on the tree: `python3 -I data-raw/public_sweep.py tree` reports two `local_path` hits,
  exactly these lines (`planning/active/` is held to that class). `/planning-archive` would move the file under
  `planning/archive/`, which the sweep skips, so the hits would disappear from the check while the paths stayed in the
  public repo. Replace them with a repo-relative form before archiving. The commit that added them (`c77b6657`) is
  already on the remote branch, so the fix cleans the tree, not the history.
  - **Rule:** none
- **[severity: fragile]** tests/testthat/test-fiss_stamp.R:1-2 — the header says the date "is the same at any commit
  and a rerun on unchanged workbooks writes the committed bytes". The second half is false: with unchanged workbooks a
  commit to the parser under `R/`, to the codes table or to the seen list changes rows and so bytes, as does another
  database or sf/GDAL/SQLite build. The script header and `scripts/README.md` state the condition correctly ("a rerun
  that builds the same rows ... on one sf/GDAL/SQLite build and one database"). The test checks only the date field, so
  a reader could take it as guarding that the committed files still reproduce.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
