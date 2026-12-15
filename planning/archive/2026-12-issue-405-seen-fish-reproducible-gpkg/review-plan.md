# Plan review of #405 (backlog move 43), run before the park, 2026-12-15

Blockers raised: 4
Owner forks: 1

Read against the issue, #402, #403 and the code by a Plan agent; each finding probed or weighed before it was folded.

## Blockers (all folded)

1. `knw_fiss_nfc()`'s treatment of a seen row was unstated, and move 38's estimate rule (leave `caught` alone) gives
   the wrong `nfc` for 51767:8. Folded: "knw_fiss_nfc() with a seen reading" under Decided at the gate; `nfc_source`
   "seen" put into decision 4(a).
2. Copying the estimate pattern in `0250` (blank `total_number`) writes an `unmeasured` evidence row with `n` NA, which
   is 1(b), not 1(a). Folded: "0250 with a seen reading".
3. Step 3 observation fish had no mechanism (the bucket reconcile, `n_seen` beside `n_measured`, inherited methods).
   Folded: the `seen` bucket and the unit's `n_seen` rule.
4. No box edited the class script, though both class tables gain `n_seen`. Folded: its own box and a decided join.

## Owner fork raised (written under Open decisions)

- Fish a comment names beyond its row (another species, or on a no-fish row): decision 3.

## Ordering (all folded)

- `0220` refuses while its own script is uncommitted, so #402's box now commits before running twice.
- `SN`: answered by the review (seine net); kept as a confirm step, since one probe here did not reproduce its read.
- Commit `0250`'s outputs before the class and grayling scripts, whose dirty checks cover `R` and `data`.
- The final reproduce check moved to Phase 2, after the branch review; merge `main`, never rebase.
- The check script's first part is committed before the baseline.

## Gaps (folded unless said)

- The reader's interface, the list's matching rules (normalisation, per-group refusal, duplicates, copied comments,
  no double count with observation rows), the class script's join (max over methods): Decided at the gate.
- Two stamp inputs added (`data/fdis_species_codes.csv`, `fiss_xls_reports.csv`); the stamp at the top of `0220`.
- Expected moves now list the site tables' `nfc` columns and the two reconcile rows; `last_change` and
  `polygon_source` on the no-fish layers; `gr_use_workbook.csv` moves under either option.
- Reader tests in a file of their own; `0220` adds no column to `step2`; withholding after method inheritance and
  `drop_fdis`; the label comparison keeps fish in hand only; BASE named.
- Declined: "progress.md names a Resume block that does not exist" (the park appends it); "the plan's dates are
  2026-12-15 but today is 2026-12-14" (stored dates are UTC, and the park ran at 2026-12-15 02:55Z).

## Assumptions and scope (folded)

- Counts corrected (74 rows, 72 distinct, at 51 sites; owner-group method counts), 52772:38 and the 52772 sites
  described rightly (checked).
- Decision 2 now states what 2(a) costs the evidence (the 48876 bull trout and grayling) and the no-fish layer.
- Decision 3 of the first draft (list or rule) was half mechanism: the list is decided in the plan, and the readings
  it cannot settle go to the owner at the build.
- `CLAUDE.md` and `scripts/README.md` lines for the no-fish rule and the dirty check: a box.
- The exclude line is already in the shared exclude file; the box checks it.

## Acceptance (folded)

- 51767:8 is read per unit; the reconcile row is paired with the reader's tests and the list's reading; the `NULL`
  test reworded; the proof of #402 repeated after the last commit to a stamp path.

## Files the plan names

planning/active/task_plan.md
planning/active/findings.md
planning/active/progress.md
scripts/0220-fiss-xls-parse-nfc.R
scripts/0225-fiss-nfc-rollup.R
scripts/0250-fiss-evidence.R
scripts/0310-evidence-build.R
scripts/README.md
R/fiss_nfc.R
R/fiss_parse.R
R/fiss_visits.R
R/fiss_method.R
R/bcfishobs_match_workbook.R
man/knw_fiss_nfc.Rd
tests/testthat/test-fiss_nfc.R
tests/testthat/test-fiss_seen.R
data-raw/fiss_seen_check.R
data-raw/fiss_effort_area_check.R
data-raw/workbook_bcfishobs_class.R
data-raw/grayling_workbook_use.R
data-raw/README.md
data/fiss_seen_rows.csv
data/fdis_species_codes.csv
data/fdis_size_breaks.csv
data/fdis_evidence.csv
data/thresholds.csv
data/cotr/fiss_xls_fetch_log.csv
data/cotr/fiss_xls_manifest.csv
data/cotr/fiss_xls_reports.csv
data/cotr/fiss_xls_reconcile.csv
data/cotr/fiss_sites_cotr.gpkg
data/cotr/fiss_sites_cotr.csv
data/cotr/fiss_sites_cotr_all.csv
data/cotr/fiss_step2_fishcoll_cotr.csv
data/cotr/fiss_step3_fish_cotr.csv
data/lnth/fiss_xls_fetch_log.csv
data/lnth/fiss_xls_manifest.csv
data/lnth/fiss_xls_reports.csv
data/lnth/fiss_xls_reconcile.csv
data/lnth/fiss_sites_lnth.gpkg
data/lnth/fiss_sites_lnth.csv
data/lnth/fiss_sites_lnth_all.csv
data/lnth/fiss_step2_fishcoll_lnth.csv
data/lnth/fiss_step3_fish_lnth.csv
data/pine/fiss_xls_fetch_log.csv
data/pine/fiss_xls_manifest.csv
data/pine/fiss_xls_reports.csv
data/pine/fiss_xls_reconcile.csv
data/pine/fiss_sites_pine.gpkg
data/pine/fiss_sites_pine.csv
data/pine/fiss_sites_pine_all.csv
data/pine/fiss_step2_fishcoll_pine.csv
data/pine/fiss_step3_fish_pine.csv
data/unth/fiss_xls_fetch_log.csv
data/unth/fiss_xls_manifest.csv
data/unth/fiss_xls_reports.csv
data/unth/fiss_xls_reconcile.csv
data/unth/fiss_sites_unth.gpkg
data/unth/fiss_sites_unth.csv
data/unth/fiss_sites_unth_all.csv
data/unth/fiss_step2_fishcoll_unth.csv
data/unth/fiss_step3_fish_unth.csv
data/upce/fiss_xls_fetch_log.csv
data/upce/fiss_xls_manifest.csv
data/upce/fiss_xls_reports.csv
data/upce/fiss_xls_reconcile.csv
data/upce/fiss_sites_upce.gpkg
data/upce/fiss_sites_upce.csv
data/upce/fiss_sites_upce_all.csv
data/upce/fiss_step2_fishcoll_upce.csv
data/upce/fiss_step3_fish_upce.csv
data/nfc.gpkg
data/nfc_coverage.gpkg
data/fiss_site_species.csv
data/fiss_evidence.csv
data/fiss_evidence_reconcile.csv
data/fiss_stage_vs_class.csv
data/fiss_fdis_overlap.csv
data/fiss_bcfishobs_class.csv
data/fiss_bcfishobs_class_20261208.csv
data/gr_use_workbook.csv
research/fdis_export.md
research/grayling_habitat.md
NEWS.md
CLAUDE.md
