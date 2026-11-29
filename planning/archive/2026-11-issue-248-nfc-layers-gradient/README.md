## Outcome

Backlog move 17 (#248). `0220` now writes Step 4's `average_gradient_percent` in percent (owed from #176) through
`.knw_fiss_gradient_pct()`, and fails a site value outside 0–1 in its first reconcile, before any site table is
written; `0250` reads the percent and refuses a group whose `0220` reconcile is missing, failed or predates the
conversion. New `scripts/0225-fiss-nfc-rollup.R` (#17) writes `data/nfc.gpkg` (the 660 placeable no-fish sites of the
five parsed groups) and `data/nfc_coverage.gpkg` (one FWA polygon per group with its counts), both stamped on every
row with the commit whose code and inputs built them; report repos read them from the public raw URL at a commit.
Al decided at the resume: #2 closes (a layer at a commit is its raw URL), #1 stays out (retitled, body updated, left
for the next sweep), and nothing is uploaded. Styles are NewGraphEnvironment/gq#126; the report side's lookup rows are
a companion issue in the report-side package. What the review taught: each round-1 to round-4 defect was a guard
taking its list from a second source that agrees with what it guards only in the normal case (files present now, a
passing reconcile, a named database, git's default pathspec mode); the loop ended on an enumeration of every refusal
the branch adds, each planted and fired (`review-enumeration.md`).

## Measurement

- Baseline: the unchanged `0220` on m4's local fwapg reproduced every tracked per-group CSV byte for byte except the
  two reconcile rows naming the database, and every GeoPackage by attributes and geometry (5 groups, 249 workbooks
  copied from m1, md5s equal).
- After the change: in the 15 per-group site tables only `average_gradient_percent` moved, all 469 non-NA site
  values exactly × 100; `data/fiss_evidence.csv` and `0250`'s other tables byte-identical; the gradient ratio check
  unchanged at 0.925 over 16 sites. No committed site value was negative or above 1.
- `0225`: two runs at one commit give the same md5s; `gpkg_contents.last_change` holds the stamp's commit date. The
  coverage file is 1,144 KB, kept unsimplified so shared group boundaries stay exact. Both files fetched back from the
  raw URL had the local md5s, and GDAL reads them over `/vsicurl/`.
- `/code-check branch`: 4 rounds (3, 0, 3, 1 findings; round 4's inside round 1's fix), ended by enumeration.

Closed by: PR for branch `248-backlog-move-17-layers-for-report-repos`
