# Plan review of #394 (backlog move 38), 2026-12-06

A `Plan` agent reviewed `task_plan.md` against #394, its five member issues and the code, read-only, before the park.
Each finding is listed below with its verdict. The lead session probed findings 1, 2, 3 and 12 before folding them in:
`0220` sets no `OGR_CURRENT_DATE` and records `current_database()`; `0225:60-62` refuses uncommitted inputs; the
grayling script reads `data/fdis/derived`; and `git check-ignore` on a symlinked `fiss_xls` exits 1. The other findings
rest on the reviewer's read-only measurements over the tracked forms, recorded as its own.

Blockers raised: 1
Owner forks: 3

1. **Acceptance, blocks the build: the baseline cannot be byte-identical.** The cause is GeoPackage `last_change` plus
   the database name in the reconcile. Folded: the plan now defines when the baseline holds (CSVs byte-identical bar one
   reconcile row, GeoPackages compared by content), and the baseline outputs are checked out afterwards. If placement
   does not reproduce, the build stops and writes the case under Open decisions.
2. **Ordering: `0225` needs a commit after `0220`.** Folded: the plan runs `0220`, commit, `0225`, commit, `0250`, the
   class script, then the grayling script.
3. **Gap: the grayling script's inputs.** Folded: the derived evidence is copied after an md5 check, and the schema and
   flow-load prerequisite is named.
4. **Gap (#391): withholding an estimate changes which rows survive.** Folded into decision 1: a withheld row stays,
   with `n_caught` blank. The rule lives in one function. In `knw_fiss_nfc()` the value is withheld only inside
   `total_fish`. `n_estimated` reaches the class table by a join in the class script, a mechanism the plan decides.
   Site 51767:8 gets an issue of its own, also decided in the plan.
5. **Gap: the pass helper's contract, and blank against 0.** The column contract is mechanism, decided in the plan
   (`haul_pass` required, `method_number` optional). Writing blank for 0 changes stored data, so it became an owner
   fork under decision 2. The check that `nfc` is unchanged is folded in.
6. **Gap: `total_ef_len_m` is decided nowhere.** It became an owner fork under decision 2.
7. **Decision 2's numbers.** Corrected: 1,770 boat sites, 4,586 electrofishing sites, and no site with both. Option (c)
   is dropped, since the per-method columns never collide.
8. **Gap (#386): a pass with two seconds keeps one pass's area.** It became an owner fork under decision 3: one
   ambiguity rule over seconds, length and area, and how to treat passes that lack an area.
9. **Acceptance (#387): other `0250` outputs move.** Folded into the expected-moves list (the overlap, the reconcile
   and inherited methods). The refusal on a changed evidence file is kept.
10. **Gap (#387): the label list.** Folded: the written-out list is enumerated (Peamouth, Lamprey) and code-like labels
    are only logged.
11. **Assumption (#384): the `ogr2ogr` load.** Folded: the command flags, the columns the matcher reads (the
    findings.md line naming the geometry is corrected), the database in the log, and what an identical key set means.
12. **Assumption: the workbook symlinks are not ignored.** Folded: `.git/info/exclude`, with every commit staged by path.
13. **Acceptance: proofs that fail on main.** Folded: reconcile rows for #387 and #391, and a scripted per-table check
    of expected moves in place of a diff someone reads.
14. **Acceptance: #346's check script is its record.** Folded: a new script, `data-raw/fiss_effort_area_check.R`,
    based on 770dfe41.
15. **Scope: the GR rows at 17042.** Folded as the measured reason the evidence holds.
16. **Gap: details for the builder.** Folded: the member re-check convention is spelled out; Phase 2 says what happens
    under decisions 4(b) and 5(c); and decision 4 is narrowed to the real fork (now or wait). Upstream's file over a
    hand run is decided in the plan.

## Files the plan names

R/fiss_nfc.R
R/fiss_visits.R
R/tune_run.R
R/bcfishobs_match_workbook.R
man/knw_fiss_nfc.Rd
man/knw_fiss_visits.Rd
tests/testthat/test-fiss_nfc.R
tests/testthat/test-fiss_visits.R
scripts/0220-fiss-xls-parse-nfc.R
scripts/0225-fiss-nfc-rollup.R
scripts/0230-fdis-load.R
scripts/0250-fiss-evidence.R
data-raw/workbook_bcfishobs_class.R
data-raw/grayling_workbook_use.R
data-raw/fiss_visits_effort_check.R
data-raw/fiss_effort_area_check.R
data-raw/README.md
data/fdis_species_codes.csv
data/fiss_evidence.csv
data/fiss_site_species.csv
data/fiss_bcfishobs_class.csv
data/fiss_fdis_overlap.csv
data/fiss_evidence_reconcile.csv
data/fiss_stage_vs_class.csv
data/gr_use_workbook.csv
data/nfc.gpkg
data/nfc_coverage.gpkg
data/thresholds.csv
data/cotr/fiss_sites_cotr_all.csv
data/lnth/fiss_sites_lnth_all.csv
data/pine/fiss_sites_pine_all.csv
data/unth/fiss_sites_unth_all.csv
data/upce/fiss_sites_upce_all.csv
research/fdis_export.md
research/grayling_habitat.md
inst/NOTICE.md
NEWS.md
