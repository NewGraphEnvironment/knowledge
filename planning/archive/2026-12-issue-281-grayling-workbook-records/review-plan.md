# Plan review for #281 (Plan agent, 2026-12-04, before the baseline)

Blockers raised: 1
Owner forks: 0

The two items under `## Open decisions` in `task_plan.md` were written before the review; the review raised no new
owner fork and called both fairly framed.

## Findings and verdicts

- **B1 (Blocker), folded.** `scripts/0250-fiss-evidence.R:348`'s `staged` keeps any row with a `species_group`, so
  GR's staged Step 2 rows reach `knw_size_class()` (line 362) with no GR breaks and stop the script after
  `fiss_evidence.csv` is written (line 326). Probed: line 348 reads as quoted. Phase 1 now restricts `staged` to groups
  the breaks tile and requires the stage table byte-identical.
- **G1 (Gap), folded.** Lines 263-264 take Step 3 min/max lengths only from classed fish, so GR rows would lose their
  lengths. Probed: as quoted. Phase 1 takes lengths from fish with length above 0 (byte-neutral for CH and char).
- **G2 (Gap), folded.** No output counts GR fish dropped as already in FDIS. Phase 1 adds a reconcile row.
- **G3 (Gap), folded as mechanism decisions.** Edge type definition, range source, "not blocked" not applying to a
  presence, the downstream-barrier function, the area filter, the flow load check, and the database. Probed the
  database: the published minimal build is in m4's database (`PGSERVICE=fresh_local`).
- **G4 (Gap), folded.** `visits_species.csv` has no group column (probed: header lacks it); boat electrofishing never
  scores in `knw_fiss_visits()`.
- **A1 (Assumption), folded.** Four reconcile rows move by construction; Phase 1 lists them.
- **A2 (Assumption), folded.** The baseline run names the database and its outputs become the comparison baseline.
- **A3, confirmed claims.** `fdis_species_codes.csv` is an md5-pinned `method.rds` source; 0293, `knw_fiss_visits()`
  and 0310 take GR rows without change. link's consumer named in 0250's header goes in the PR text.
- **Acceptance, folded.** GR fish conservation, GR `n` sums to `n_caught`, 804 vs 1,080 reconciled, the Phase 3 funnel
  ends at the totals and counts sites with no link segment.
- **Ordering, folded.** The class helper joins `grayling_use.R`'s dirty check; its rerun log is not committed.
- **Scope, folded.** Decision 2 (a) notes workbook sites that are FDIS surveys by another method; decision 1 notes the
  `species_group` divergence.

## Files the plan names

scripts/0250-fiss-evidence.R
scripts/README.md
data/fiss_evidence.csv
data/fiss_fdis_overlap.csv
data/fiss_stage_vs_class.csv
data/fiss_evidence_reconcile.csv
data/fdis_species_codes.csv
data/fdis_size_breaks.csv
R/size_class.R
R/fiss_visits.R
R/link_place.R
R/link_flow.R
R/link_width.R
R/link_barrier_dnstr.R
R/tune_run.R
data-raw/grayling_use.R
data-raw/grayling_classes.R
data-raw/grayling_workbook_use.R
data-raw/vignette_method.R
data/gr_use.csv
data/gr_use_workbook.csv
data/thresholds.csv
inst/method/baselines.csv
inst/NOTICE.md
research/grayling_habitat.md
tests/testthat/test-vignette-data.R
tests/testthat/test-baselines-register.R
NEWS.md
