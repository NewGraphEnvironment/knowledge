# Code-check round 2, branch 405 (#402, #403), against fd3ece4f

## Checklist read

- code-check-python.md: in full (no Python in the diff).
- code-check.md: the prose of every H3 under `## Mechanisms` (`|` rows and evidence blocks skipped); of the rest, the
  index only.
- code-check-r.md: read "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent",
  "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never
  fires", "Regenerated binaries churn git even when nothing changed", "A library call that dispatches on a global
  option is not a pure function"; the other headings (about 150) from the index only.
- code-check-shell.md: read "Git plumbing calls whose default answers a different question"; the rest (about 110)
  from the index only.
- code-check-spatial.md: read "A GeoPackage is a SQLite database, and that leaks in three ways" and "The same leak
  reaches R and OGR SQL, and a GeoPackage's bytes are not its content"; the rest (about 120) from the index only.

Probes ran read-only in the checkout (git log, git ls-files, reading tracked CSVs and GeoPackages) and in a detached
worktree of HEAD, now removed. No database was used. The two changed test files pass in the worktree
(test-fiss_nfc.R 66, test-fiss_seen.R 30; no failures or errors).

## What the stamp covers, against what 0220 reads

The stamp is the last commit touching `stamp_paths`, and the dirty check is `git status --porcelain
--untracked-files=all` on the same paths: the script, `R` (the whole directory), `data/fdis_species_codes.csv`,
`data/fiss_seen_rows.csv` and the group's fetch log, manifest and reports file.

| What 0220 reads | In the stamp | Can it change the GeoPackage's content? |
|---|---|---|
| The script | yes | — |
| Everything `pkgload::load_all()` sources from `R/`, tracked or untracked | yes. Probed: an untracked `R/zz_new.R` and an untracked `R/sub/a.R` both show in the dirty check under `--glob-pathspecs`, and `git --glob-pathspecs log -1 -- R` returns the same commit as `git log -1 -- R/`. No `.gitignore` rule hides an `.R` file under `R/` | — |
| `data/fdis_species_codes.csv`, `data/fiss_seen_rows.csv` | yes | — |
| The group's fetch log, manifest and reports file | yes; all three are tracked for all five groups | — |
| `DESCRIPTION`, `NAMESPACE` (read by `load_all()`) | no | Not in practice: there is no `Collate` field, and a missing import errors rather than changing a value |
| `inst/` | no | No: none of the functions on 0220's path reads a file through `system.file()` |
| `.Rprofile` (tracked) and the user's `~/.Rprofile` | no | Session options only; context, like the toolchain |
| Collation | — | Closed by round 1: every `sort()` on 0220's path is radix now; the other `order()` in `R/fiss_visits.R` is in `knw_fiss_visits()`, which 0220 does not call. Checked that the reordered `species_list` cells are permutations only: in the five `_all` tables, 44 cells moved and none changed its set of names |
| Workbooks, the clip polygon, GDAL/PROJ/sf/readxl | no | Yes; outside the stamp by design (accepted) |

No input the stamp leaves out can change the GeoPackage's content beyond those accepted as context.

## Round 1's fixes, read for a defect inside them

- `zero_catch` and `names_fish` in `.knw_fiss_seen()`: the predicate matches `knw_fiss_nfc()`'s `caught` (no-fish
  label or zero-catch code; a named species with no total or a total above 0; or any total above 0). The three sites
  round 1 named (52452:4 in COTR, 29177:47 in LNTH and UNTH) now read `fish_seen` FALSE, `nfc_source` "submitted".
  The only observation row with a blank total in the forms is 42639:283 (accepted).
- Pathspec `R`: probed above; it covers subdirectories and untracked files.
- Radix sorts: `knw_fiss_nfc()` is called only from 0220 (and tests), on readxl's UTF-8-marked strings, so radix's
  refusal of non-ASCII strings marked `unknown` cannot arise there; the pine rerun, whose Step 2 holds non-ASCII
  text, ran.
- 0250's stale-report refusal: it compares against every group's Step 2 (`step2_all`), while the reader reads the
  owner groups' (`step2`). Measured: no report in `step2_all` is missing from the owned Step 2, and all 17 reports the
  list names are in it, so no line is skipped.
- The blank `n_seen_in_total` refusal: the reader now refuses what 0250's `seen_forms` sum could not take, so the two
  read the column under one rule.
- `fiss_seen_check.R` now lets `species_list` and `methods_used` move in any row; the moves on the branch are
  permutations only (above), so the looser hold hides no content change in these tables.
- `data/nfc.gpkg` gains 18 sites (660 to 678, none lost): 12 `nfc_source` "seen" and 6 "submitted" (a no-fish row
  beside fish only seen, formerly a conflict), each with `fish_seen` TRUE, as NEWS says.

## Clean

No issues found.

index, diff and changed files read from file
