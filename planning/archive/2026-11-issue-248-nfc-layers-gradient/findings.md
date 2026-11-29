# Findings — Backlog move 17: layers for report repos (the no-fish layer, a snapshot pull, a planning-method vignette) (#248)

## Issue context

**If we do it:** the no-fish-captured layer and the groups it covers reach report repos through the same manifest that governs every other background layer, with the knowledge commit that made them recorded in the file. **If we never do:** the layer stays a per-group file in this repo, and the only way into a report project is a hand copy.

Backlog move 17 in `planning/backlog.md` (batch 12). Run `/planning-init 248`.

When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue naming move 17, for the next `/backlog-sweep` to place in another move.

Split from #176 (backlog move 7, batch 12) at its gate (Al, 2026-11-20): batch 11 (#7, #34, #10) alone was one PR's work, so this batch moved here. Members: #17, #2, #1. It reads the outputs batch 11 regenerates, so it follows that PR.

## Members

| issue | title |
|---|---|
| #17 | Cross-group NFC roll-up plus a coverage layer, synced so report repos can load it by manifest |
| #2 | Snapshot consumer: pull a layer at a recorded knowledge SHA into a report repo |
| #1 | Planning-method vignette for reports to port as an appendix |

## Decide at the gate

Carried open from #176's gate (deferred, Al, 2026-11-20):

- Does #17's commit SHA, stamped into the GeoPackages, make #2's snapshot helper unnecessary?
- Is #1's planning-method vignette still wanted?

## Owed from #176

- [ ] The per-group tables and GeoPackages carry Step 4's `average_gradient_percent` as the workbook cell stores it, a fraction (2.5 % as 0.025): #176 converted it only in `0250`'s `data/fiss_evidence.csv` (#34). Convert it, or rename the column, before these layers reach report repos.

## Touches

`data/nfc.gpkg` and `data/nfc_coverage.gpkg` (new, cross-group), an upload to the bucket the stores already use, gq styles for both layers, `R/` (a snapshot helper if #2 is kept), `vignettes/planning-method.Rmd` and `_pkgdown.yml` (if #1 is kept). The report side is a companion issue in the consuming repo.



Also at the gate: #2 and #1 were written when the package lived in `pkg/` and this repo was private; the package is the repo root now, and a layer at a commit can be read from the public raw URL.

## Exploration (2026-11-28)

- `0220` writes, per group, `fiss_sites_<wsg>.gpkg` (layer `fiss_sites`, placeable and clipped), `.csv` and
  `_all.csv`; it has run on five groups: COTR, LNTH, UNTH, UPCE, PINE. `0250` reads `fiss_sites_<wsg>_all.csv` and
  converts `average_gradient_percent` (fraction) to `gradient_pct`, with a failing reconcile check on raw values
  above 1 (`scripts/0250-fiss-evidence.R:136-149`, `:416`).
- The workbooks (`data/*/fiss_xls/`) are gitignored and absent from both checkouts on m4; `0210` re-fetches them from
  each group's fetch log, which carries `xls_url`.
- The bucket's `knowledge/` and `fdis/` prefixes answer HTTPS GET with 200 (`knowledge/fdis/v2/manifest.json`,
  `fdis/README.md`); `rag/` answers 403.
- The report side's `aws` tier (its shell pass in the report-side package) downloads `<base>/<path>/<layer>.fgb.zip` over
  HTTPS (default base another bucket, with a per-layer base and path override), so it needs a public object in
  FlatGeobuf. Its `url` tier reads any GDAL-readable URL into a GeoPackage, so a raw
  GitHub URL at a commit is readable with no new code.
- `inst/NOTICE.md` lists `data/<wsg>/fiss_*` and the tables built from them under "Terms not yet settled" (#76 open).
- `knw_publish()` writes Parquet sets only; it does not write GeoPackage or FlatGeobuf.
- #1 and #2 name `pkg/`, which no longer exists, and #2 assumes a private repo.
