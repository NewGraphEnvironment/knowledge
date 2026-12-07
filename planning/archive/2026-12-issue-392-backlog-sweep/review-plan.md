# Plan review of the backlog sweep plan for #392 (2026-12-06)

Blockers raised: 1
Owner forks: 2

A `Plan` agent read `planning/active/task_plan.md`, the draft backlog and the nine issues against `origin/main` 69c6ec71.
Each finding was probed before it was folded or declined.

## Blocker

- **B1. #391 does not reach `data/fiss_evidence.csv`.** Probed: `scripts/0250-fiss-evidence.R:300` filters
  `!is.na(species_group)`; the table holds no fractional `n_caught` (its three rows of report 17042 are GR counts of 1, corrected at the
  build's code-check round 1). Folded: the evidence
  claim rests on #386 alone in the premise bullet, batch 56, move 8's row, the top three and umbrella 38's draft. The
  move 8 edge stands on #386.

## Gaps

- **G1.** #386's area reaches `data-raw/grayling_workbook_use.R` (probed: it calls `knw_fiss_visits()` at line 100),
  `data/gr_use_workbook.csv` and `research/grayling_habitat.md`. Folded into batch 56's Touches.
- **G2.** `man/knw_fiss_nfc.Rd` changes with the step2 columns the per-pass read needs. Folded.
- **G3.** `0225` rewrites `data/nfc_coverage.gpkg`. Folded.
- **G4.** `data-raw/fiss_visits_effort_check.R` measures the read #381 and #386 change. Folded; the new logs in words.
- **G5.** `data-raw/workbook_bcfishobs_class.R:51` writes the fixed path `data/fiss_bcfishobs_class.csv` (probed). Folded
  into batch 57's Touches, with `data-raw/README.md` for a table of its own.
- **G6.** An instructions-file line if `data/fiss_site_species.csv` gains a column. Folded, in words.
- **G7.** Three stale lines in the draft (batch 47's #318 line; the gradient track's and #277's order with move 32).
  Folded: each now names move 38 or batch 58.

## Ordering

- **O1.** The reruns go `0220`, commit, `0225`, `0250`, the class script. Folded into batch 56.
- **O2.** The edges: the four new clashes match `lanes`; 28 → 40 is already implied through 36. No change.

## Assumptions

- **A1, A2.** #381 does not reach the evidence; the plan claimed nothing more. No change.
- **A3.** An estimate column goes only into `data/fiss_site_species.csv` and the class table, since `0250` refuses
  evidence tables whose columns differ from FDIS's. Folded into batch 56's gate.
- **A4.** #387's label list stays in `0250`, away from `data/fdis_species_codes.csv`, which #277 edits. Folded.

## Scope

- **S1.** #380 could join move 36's batch 54. Declined, a mechanism decided in the plan: it can land now, while move 36
  waits on move 35, which is in flight.
- No closure is warranted.

## Owner forks (written under `## Open decisions` in task_plan.md)

1. Whether move 8's owner-authorized retune waits on move 38.
2. Whether move 25 waits on move 39's Zotero sitting.

## Files the plan names

planning/backlog.md
R/fiss_nfc.R
tests/testthat/test-fiss_nfc.R
man/knw_fiss_nfc.Rd
R/fiss_visits.R
man/knw_fiss_visits.Rd
tests/testthat/test-fiss_visits.R
scripts/0250-fiss-evidence.R
scripts/0310-evidence-build.R
data/fiss_evidence.csv
data/fiss_site_species.csv
data/fiss_bcfishobs_class.csv
data/nfc.gpkg
data/nfc_coverage.gpkg
research/fdis_export.md
data-raw/grayling_workbook_use.R
data/gr_use_workbook.csv
research/grayling_habitat.md
data-raw/fiss_visits_effort_check.R
data-raw/workbook_bcfishobs_class.R
data-raw/README.md
data/zotero_attachment_verdicts.csv
scripts/0156-rag-dedup.R
scripts/0153-reports-to-zotero.py
data-raw/zotero_upload_check.py
research/stream_temperature.md
