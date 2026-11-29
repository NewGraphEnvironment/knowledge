# Plan review of #248 (backlog move 17), 2026-11-28, before the baseline

Blockers raised: 3
Owner forks: 3

A Plan agent read the plan against #248, #17, #2, #1, the code it names and the report side's source tiers. Each
finding was checked before it was folded; verdicts below. The plan's phase order and most code claims held
(`average_gradient_percent` and `fiss_sites_<wsg>_all.csv` are read only by `0220`, `0250`, `R/fiss_parse.R` and the
tests; `gradient_raw` reaches no output table; written doubles read back exactly, so `fiss_evidence.csv` can stay
byte-identical).

## Blockers

- **B1. The stamp was HEAD, never the commit that holds the file.** Folded: the stamp is the last commit touching
  `0225` and its inputs, an ancestor of the commit a raw URL names; checked with `git merge-base --is-ancestor`.
- **B2. The ">1" check in `0220`'s end-of-run reconcile would not guard `0250`.** Confirmed: `0220` writes
  `_all.csv` (`:273`) and the GeoPackage (`:346`) before its final `stop()` (`:393`); stage A (`:135-197`) stops before
  any site table. Folded: the check goes in stage A, and `0250` and `0225` refuse a group without a passing reconcile.
- **B3. Converting per row would change which value a site takes.** Folded: the helper is applied to the site-level
  value after the Step 4 `summarise`.

## Acceptance

- **A1. The baseline cannot be byte-identical in the reconcile.** Confirmed: COTR's reconcile names the database
  (`enumerate_db_source`, `clip_polygon_source`). Folded: those rows excepted, GeoPackages compared by content.
- **A2. Phase 2's checks compared files with themselves.** Folded: five checks against the per-group files and
  reconciles, including cross-group `site_key` uniqueness and containment in the unsimplified polygon.
- **A3. The raw-URL read-back compared a column with itself.** Folded: md5 of the fetched bytes.

## Gaps

- **G1. Skip or stop on a bad group.** Folded: groups from the manifests, stop on any without a passing reconcile; a
  group with nothing placeable gets a zero-count polygon.
- **G2. The coverage layer's database.** Folded: stop when unreachable, a `polygon_source` column, the same database
  `0220` clipped with, `watershed_group_code` on both layers.
- **G3. Pinning `last_change`.** Folded: `OGR_CURRENT_DATE` through `sf::st_write(config_options =)`, sorted rows, one
  GDAL build; to be confirmed under sf's GDAL 3.8.5 in Phase 2.
- **G4. Tests and export.** Folded: an internal helper (no pkgdown entry), tested on vectors; no fixture regenerated.
- **G5. Docs and NOTICE.** Folded: both `scripts/README.md` passages, `0250`'s comments, and the coverage file under
  "Terms not yet settled" too.

## Assumptions, ordering

- **S1. Workbooks.** Folded: copy from #176's checkout; a re-fetch only as a fallback, with the fetch logs required
  unchanged.
- **S2. "No new code" on the report side overstated it.** Folded into open decision 3 and Phase 3: a lookup row, its
  layer-name form, pinned commit or `main`, and a licence string while #76 is open.
- **O1. Commit order.** Folded: Phase 1's outputs, then `0225`, then its outputs, each committed before the next.

## Scope

- **D4 (gradient: convert or rename) is not an owner question.** Accepted: #248's body offers either fix; decided
  (convert, keep the name) and moved to Decided at the gate.
- **D1's closing reason was incomplete** (#2 also covers `rag_priorities.gpkg` and a report-side record). Folded into
  open decision 1.
- **Options to build #2 or #1 here conflicted with #248's body** (work beyond one PR is filed as its own issue).
  Folded: those options are now "file as its own issue naming move 17".
- The three open decisions left (#2, #1, how the layers reach report repos with the licence string) are owner forks;
  nothing in Decided at the gate is one.

## Files the plan names

scripts/0220-fiss-xls-parse-nfc.R
scripts/0250-fiss-evidence.R
scripts/0210-fiss-xls-fetch.R
R/fiss_parse.R
tests/testthat/test-fiss_parse.R
scripts/README.md
CLAUDE.md
research/bt_spawning.md
inst/NOTICE.md
scripts/0225-fiss-nfc-rollup.R
data/nfc.gpkg
data/nfc_coverage.gpkg
data/cotr/fiss_xls_reconcile.csv
data/lnth/fiss_xls_reconcile.csv
data/unth/fiss_xls_reconcile.csv
data/upce/fiss_xls_reconcile.csv
data/pine/fiss_xls_reconcile.csv
data/fiss_evidence.csv
