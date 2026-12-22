## Outcome

`scripts/0220-fiss-xls-parse-nfc.R` dated each group's GeoPackage from the last commit touching the script, its
inputs or any file under `R/`, so a commit that changed no row left the committed files a date field apart from a
rerun. It now writes one fixed date, the one the five committed files already carried, chosen by the owner over
narrowing the list of files that date them. No stored file changes, and the date no longer says which code built a
file. `tests/testthat/test-fiss_stamp.R` holds the literal to the committed files; it says nothing about whether a
rerun builds the same rows. The issue offered two options; measuring the third showed it needed no rewrite, where
narrowing the file list meant rewriting seven stored files.

## Measurement

- `0220` for `COTR`, `LNTH`, `PINE`, `UNTH` and `UPCE` against a local fwapg: 24 reconcile checks each, every
  GeoPackage rewritten, no tracked file changed.
- After a comment-only commit under `R/`, `PINE` rerun: no tracked file changed. Control, the previous script after
  the same commit: `fiss_sites_pine.gpkg` changed and took the commit's date. One group was rerun for this pair.
- The test fails with another date, with the previous script, and with an expression in place of the literal.

The run logs were written to the ignored `scripts/logs/fiss/runs/` and are not committed.

Closed by: the pull request for branch 449-0220-s-geopackage-stamp-moves-with-every
