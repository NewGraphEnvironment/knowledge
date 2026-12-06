# Plan review of #345 (backlog move 32), before the baseline

Blockers raised: 3
Owner forks: 3

A Plan agent read the draft against #345, #346, #333 and #359 and the code it names (2026-12-06). Each finding was probed
before it was folded into `task_plan.md`; verdicts below.

## Blockers

- **B1. Batch 51 (#359) missing.** Confirmed: #345's body gained batch 51 at 05:55 UTC on 2026-12-06, after the first
  read. Folded: Phase 3, `Closes #359`, `research_check.sh` in Phase 3.
- **B2. Move 30 (#344) not merged.** Confirmed: #344 open and in flight; #345 now says to start once it has merged.
  Folded: Phase 0 gate. The park itself builds nothing, so it does not wait.
- **B3. Three classes cannot partition every unit** (undated, unplaceable, no Step 1 site). Accepted from `0250`'s code
  (`n_undated`, `placeable`, `no_step1_site`). Folded: a counted `unmatchable` bucket with its reason.

## Gaps

- G1 which electrofishing test filters effort: folded (exactly `"electrofishing"`, effort keyed by site × method; `is_ef`
  stays in `0250`).
- G2 class 1 never checked against bcfishobs: folded (classes split by the matched record's collection; shared
  `fshclctn_id` helper; cross-tab against `in_fdis`).
- G3 the measuring step aimed at non-FDIS records: folded (rewritten as report-keyed matches).
- G4 unit site × species × method double counts: folded (unit site × species × date, precedence, per-method not
  additive), decided as mechanism.
- G5 species scope and pooled char codes: folded (every species in the new table; char pooling in the sensitivity
  table), decided as mechanism since #333 asks for counts by species.
- G6 Step 2 dates: folded (carried in the new table; ± 1 day in the sensitivity table).
- G7 class-2 join and link's class-3 records not delivered: folded into Open decision 2 (row-level table recommended).
- G8 NOTICE statement wrong: confirmed (bcfishobs is under OGL-BC); folded.
- G9 ignored inputs unlisted: folded (copies listed, md5s held to the ledger and `evidence_md5`).
- G10 two-group repeats and conflicting seconds: folded (distinct rows ignoring the group; conflicts read no seconds).
- G11 `**Produced by:**` missing: folded.

## Ordering

- O1 as B2. O2 three `0250` reruns: folded (baseline, after the method move, after the new table). O3 measure before the
  table: folded. O4 `_pkgdown.yml` entry in Phase 1: folded. O5 the fold after Phase 1: folded. O6 a fresh load before
  the class-3 step, filed as its own piece if chosen: folded into Open decision 3.

## Assumptions

- A1 reason for "no evidence recipe moves" was wrong: fixed (the recipe names the commit and hashes Step 2); conclusion
  stands. A2 snapshot identity: folded (count and newest date logged; changed since 2026-11-20). A3 no workbook past 2021:
  folded into Open decision 3. A4 diagnosis step for a non-identical rerun: folded. A5 measure distances first: folded.
  A6 machine names out of tracked files: folded (public sweep in Validation).

## Scope

- S1 as B1. S2 `knw_fiss_nfc()` sibling: folded (filed as its own issue in Phase 1). S3 beyond Touches: stated. S4 the
  two-regions rule: stated (five groups). S5 owner choices: tolerances decided as mechanism by a sensitivity table, owner
  asked only if counts move; species scope and unit decided as mechanism; the row-level table and the catalogue-layer
  option added to Open decisions 2 and 3.

## Acceptance

- AC1 the equality test could not fail and skipped in CI: replaced by a pinned label table. AC2 partition passes by
  construction: folded (totals against the input, class 1 held to the export, a stated `in_fdis` band). AC3 descriptive
  effort log: folded (stops on #346's examples and a direct sum). AC4 more fixtures: folded. AC5 Validation gaps: folded.

## Files the plan names

R/fiss_method.R
tests/testthat/test-fiss_method.R
R/fiss_visits.R
man/knw_fiss_visits.Rd
tests/testthat/test-fiss_visits.R
R/fiss_nfc.R
R/bcfishobs_match.R
R/bcfishobs_match_workbook.R
tests/testthat/test-bcfishobs_match_workbook.R
scripts/0250-fiss-evidence.R
scripts/0310-evidence-build.R
scripts/README.md
data-raw/fiss_visits_effort_check.R
data-raw/workbook_bcfishobs_class.R
data-raw/grayling_workbook_use.R
data-raw/fdis_downstream_end_check.R
data-raw/README.md
data/fiss_evidence.csv
data/fiss_fdis_overlap.csv
data/fiss_stage_vs_class.csv
data/fiss_evidence_reconcile.csv
data/fiss_site_species.csv
data/fiss_bcfishobs_class.csv
data/fdis_repeat_surveys.csv
data/gr_use_workbook.csv
data/thresholds.csv
research/fdis_export.md
research/grayling_habitat.md
research/README.md
research/baseline_anchoring.md
inst/NOTICE.md
NAMESPACE
_pkgdown.yml
NEWS.md
CLAUDE.md
planning/backlog.md
