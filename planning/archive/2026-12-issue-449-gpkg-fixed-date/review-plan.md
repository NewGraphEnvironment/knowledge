# Plan review of #449's plan, 2026-12-20

Blockers raised: 1
Owner forks: 2

One read-only Plan review of the first draft, which narrowed the date's path list to the parser's four files. Each
finding was probed before a verdict. "(b)/(c)" means folded into the plan's "If the owner picks otherwise" text, since
the recommended fix is now one fixed date.

1. Blocker: the test compared the traced files with the list, not with what the date uses. True. (b)/(c): folded. Under
   the fixed date the test compares the constant with the committed files.
2. Gap: `all.names()` misses default arguments. Confirmed by probe. (b)/(c): folded.
3. Gap: `=`, non-name assignment, `.onLoad` and S3 methods pass the planned test; none exists in `R/`. (b)/(c): folded.
4. Gap: `load_all()` also sources `tests/testthat/helper*.R` (pkgload 1.5.0, `helpers = export_all`); no name collides.
   (b)/(c): folded. Declined under the fixed date: it bears on the dirty check, which this issue does not change.
5. Assumption: the list covers R code only; bytes also depend on library builds and the database. Folded: the header
   wording in Phase 1, and the `system.file` check under (b)/(c).
6. Ordering: a date path moved on `main` but not merged in makes the PR merge the stamp; `0225` omitted. (b)/(c):
   folded. Does not arise under the fixed date.
7. Ordering: later edits or history rewrites undo a rewrite of the files. (b)/(c): folded.
8. Acceptance: a second run being clean passes without the fix. True: Phase 2 now commits an unrelated `R/` change first.
9. Assumption: the two database-name reconcile rows should not differ. Confirmed by the probe run (no file differed).
10. Gap: `WSG_TARGET` must be upper case. Folded.
11. Acceptance: the baseline omitted `0225` and named no comparison. Superseded: the probe compared every tracked file
    byte for byte, and `0225`'s inputs do not change under the fixed date.
12. Scope: the guard never runs in CI. (b)/(c): folded. Declined under the fixed date: one constant against five files,
    run by `devtools::test()`.
13. Gap: which logs to commit was unclear. Folded: verification runs go to the ignored `runs/`; (b) names the five logs.

Owner forks as raised: how the committed files keep matching (with a third option, one fixed date), and whether to
rewrite them. Both are one question under `## Open decisions`, with the rewrite written into the options.

## Files the plan names

```
scripts/0220-fiss-xls-parse-nfc.R
scripts/0225-fiss-nfc-rollup.R
scripts/README.md
tests/testthat/test-fiss_stamp.R
CLAUDE.md
NEWS.md
research/fdis_export.md
R/fiss_method.R
R/fiss_nfc.R
R/fiss_parse.R
R/fiss_visits.R
data/fdis_species_codes.csv
data/fiss_seen_rows.csv
data/cotr/fiss_sites_cotr.gpkg
data/lnth/fiss_sites_lnth.gpkg
data/pine/fiss_sites_pine.gpkg
data/unth/fiss_sites_unth.gpkg
data/upce/fiss_sites_upce.gpkg
data/nfc.gpkg
data/nfc_coverage.gpkg
.github/workflows/pkgdown.yaml
NAMESPACE
```
