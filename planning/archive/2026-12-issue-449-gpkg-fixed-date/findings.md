# Findings — 0220's GeoPackage stamp moves with every commit to R/, so committed GeoPackages stop matching a rerun (#449)

## Issue context

**If we do it:** a group GeoPackage's date moves only when what builds it moves, so the committed files keep matching a rerun, which is what #402 set out to give. **If we never do it:** every commit touching any file under `R/`, merges included, moves 0220's stamp. The committed GeoPackages then carry a `gpkg_contents.last_change` that a rerun no longer writes, and nothing reports it. The cost is a byte difference in one field, with the rows unchanged.

## What happens

`scripts/0220-fiss-xls-parse-nfc.R` takes its stamp from the last commit touching the script, all of `R/` (because `pkgload::load_all()` sources all of it), the species codes, the seen list and the group's fetch log, manifest and reports file. It pins `OGR_CURRENT_DATE` to that commit's date.

- Merging main into #405's branch (`e405aec8`, 2026-12-15) brought in `R/tuning_report.R` from #413, so the merge commit became the stamp in place of `0bdbc6c0`.
- On main now (`600f73f5`), the stamp is `3906a438`, the merge of PR #446 (#430, store logs), which does not touch the workbook parser.

`scripts/0225-fiss-nfc-rollup.R` reads no `R/` path in its stamp, so it is not affected.

## Options

1. Stamp on the `R/` files the parser reaches (`R/fiss_parse.R`, `R/fiss_nfc.R` and their helpers), with a test that holds that list to what the script calls.
2. Keep all of `R/`, and say in the script header and `research/fdis_export.md` that the GeoPackages reproduce only at their stamp commit; rerun 0220 and 0225 when a byte match is needed.


## Plan exploration, 2026-12-20 (at `fcacff72`)

- Call graph from `scripts/0220-fiss-xls-parse-nfc.R` through the top-level definitions of `R/`: 23 names in four
  files, `fiss_method.R` (`knw_fiss_method`), `fiss_nfc.R`, `fiss_parse.R` and `fiss_visits.R`
  (`.knw_fiss_pass_effort`). The issue names two of them "and their helpers".
- `R/` holds only `.R` files at its top, and no top-level call outside an assignment or a string was printed.
- `git log -1` over the script, codes, seen list and each group's three fetch files:
  with all of `R/`, `c2321df8` (2026-12-19T19:23:48Z, a merge of `origin/main` into a branch) for all five groups;
  with the four files, `0bdbc6c0` (2026-12-15T15:14:46Z) for all five.
- The five committed `fiss_sites_<wsg>.gpkg` carry `last_change` 2026-12-15T15:14:46.000Z; `data/nfc.gpkg` carries
  2026-12-15T15:59:34.000Z (`774ff83b`, the commit that holds the rerun).
- The fix edits the script, which is itself dated, so all five dates move once whichever list is used: matching the
  committed files needs one rerun of `0220`, then `0225`, whose inputs are those files.
- Workbooks: in the main checkout on this machine; `.git/info/exclude` already carries `data/*/fiss_xls`.
- CI runs no testthat file from the source tree but `test-pkgdown-navbar.R`, so a source-tree guard runs under
  `devtools::test()` and skips in `R CMD check`.

## Probe for a fixed date, 2026-12-20

- In a throwaway worktree at the branch point, `0220`'s `st_write()` given `OGR_CURRENT_DATE =
  "2026-12-15T15:14:46.000Z"` (the date the five committed files carry) and committed there, then run for all five
  groups with `PGSERVICE=fresh_local`: every run passed its 24 reconcile checks and `git status` showed no tracked file
  changed. The GeoPackages, site CSVs and reconcile tables had new write times and the committed bytes. So this machine
  reproduces the committed outputs, and a fixed date needs no rewrite. The worktree was removed.
- #405 first planned the four-file list; its code review found the dirty check, on the same list, missed an untracked
  file under `R/` that redefined a parser function, and said the stamp could keep its named files
  (`planning/archive/2026-12-issue-405-seen-fish-reproducible-gpkg/review-round1.md`). Both were widened to all of `R/`.
- No code in this repo reads `gpkg_contents.last_change`.

## Acceptance on the workbooks, 2026-12-20

- With the fixed date (`984001bc`), `0220` for `COTR`, `LNTH`, `PINE`, `UNTH`, `UPCE` with `PGSERVICE=fresh_local`
  rewrote every GeoPackage and changed no tracked file.
- After a comment-only commit to `R/tuning_report.R` in a scratch worktree, `PINE`'s rerun was clean; with
  origin/main's script committed after the same change, the GeoPackage differed and took the commit's date. So the
  comparison can fail, and the new script is what keeps it clean.
- Run logs are in the ignored `scripts/logs/fiss/runs/`.
