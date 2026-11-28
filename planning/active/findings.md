# Findings — Backlog move 12: Article wording and one method-bundle rebuild (#231)

## Issue context

**If we do it:** the three tuning articles define each term before using it, call one thing by one name, and say
"habitat definition" in the text they print from the methodology bundle too, in one rebuild of that bundle that also
carries the settings register's `structures` row. **If we never do:** readers meet "watershed group", "grade" and
"minimal network" before they are explained, link's current definition goes by four names, and the bundle's step names
and diagrams still say "rule".

Batches 19 of `planning/backlog.md`. Run `/planning-init <this issue>`: one phase per batch, one PR.
When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and
files each other piece as its own issue naming move 12, and leaves it out of `planning/backlog.md`: the next
`/backlog-sweep` places it in another move.

### Batch 19: article wording and one method-bundle rebuild

**Why here:** #201's labels and diagrams, #202's settings-table jargon and #115's register row all change what
`data-raw/vignette_method.R` writes into `inst/vignette-data/method.rds`, so one rebuild on the published build's host
carries all three, and one blind readability pass on the rendered articles checks #202 before and after.

**Touches:** `scripts/0240-fdis-evidence.R`, `vignettes/tuning-*.Rmd`, `inst/method/pipeline.csv`,
`inst/method/settings.csv`, `data-raw/vignette_method.R`, `inst/vignette-data/method.rds`,
`tests/testthat/test-vignette-data.R`, `tests/testthat/test-settings-register.R`

**Carried from move 6 (#175, #23):** `fdis_sites.csv` gains each visit's site span (`upstream_route_measure`, the
downstream measure plus the fished length capped at the blue line's top, and its flag) in
`scripts/0240-fdis-evidence.R` at this rebuild, because `method.rds` pins that table's md5. Move 6 computes the span in
its checks only (decided 2026-11-20).

**Decide at the gate:** whether the bundle is rebuilt on its own now, on the database's host against the published
build's evidence, or waits for move 8's promotion, which reruns it last; and #115's `tuned_as` note wording.

| issue | title |
|---|---|
| #201 | Methodology bundle text: say habitat definition in step names, settings labels and diagrams |
| #202 | Articles: define each term before it is used, and one name per thing |
| #115 | Settings register: STRUCTURES row and the tuned_as note, at the next method bundle rebuild |

## What exploration found (2026-11-28, at origin/main 9eadc747)

- `vignette_method.R` writes `method.rds`; its only database query is the FWA snap example (`:369-394`). It needs the
  published run's evidence (`data/fdis/derived/{visits_link,visits_species,walks,fdis_sites}.csv`,
  `data/fdis/build/{reconcile.csv,sites.rds,fish.rds}`), the ledger the grade records name, `../link` and `../wet` at
  the run's commits, and the tracked `data/tune/` files. `fdis_sites.csv` is pinned in `meta$md5_local`.
- `fdis_sites.csv` is one of the seven evidence files in the archive MANIFEST (`R/archive.R`,
  `.knw_archive_evidence_files`), so a new column moves the evidence id. `.knw_archive_sites_check()` compares shared
  columns with `sites.rds` only, so added columns pass. `0310`'s receipt hashes `sites.rds`, not `fdis_sites.csv`.
- A full `0240` reads `catch.rds` (`:83`), which a restore lacks: `PLACE=FALSE 0230` rebuilds it. It reads the
  database for FWA basins (`:104-110`) and writes the tracked `data/fdis_evidence.csv`, `data/fdis_summary_ch_bt.csv`,
  `data/fdis_maturity_check.csv`.
- `knw_archive_plan()` needs every key's grade table matching its record (`R/archive.R:212-214`), so the re-archive
  needs `GRADES=TRUE` on the restore.
- `pipeline.csv`'s `does` text is printed by no article. The step label feeds a markdown heading, the `detail()` HTML
  list (escaped by `esc()`, `tuning-method.Rmd:83`) and a diagram node (`node()`/`lab()`, `vignette_method.R:426-430`).
- Term counts in the sources (grep): "close call" first used at the method article's line 88, defined in step 8;
  "minimal network" 7 uses in the method article, 5 in chinook; "dial" 12 in chinook; "watershed group" used in all
  four tuning articles and defined in none; "standard settings" in chinook and stream splits.
- `knw_fdis_span()` is also called by `data-raw/fdis_downstream_end_check.R:130` and
  `data-raw/segment_flow_resolution_check.R:175`.

## Errors Encountered

| Error | Resolution |
|-------|------------|
