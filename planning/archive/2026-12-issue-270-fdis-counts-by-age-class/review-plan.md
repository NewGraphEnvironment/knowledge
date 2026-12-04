# Plan review of #270 (move 18, the age half and the workbook split), 2026-12-03

Blockers raised: 3
Owner forks: 1

One Plan reviewer, run before the baseline. Each finding was probed before it was folded in; `task_plan.md`'s
"Decided at the gate" names the finding behind each change.

## Blockers

- **B1. The visit age table built from the passes cannot sum to `catch`.** Confirmed: `knw_fdis_passes()` keeps
  `counts$KEY %in% p$KEY` (`R/fdis_passes.R:70`), `catch` keeps every `KEY` of a visit, and the published build's log
  names 885 visit × species with no pass row. Folded: each age table is built from `counts` at its sibling's grain.
- **B2. The function needs the passes.** Folded: `knw_fdis_age_catch(counts, passes, keep, codes, ages)`.
- **B3. The proof step's inputs do not exist as written.** Confirmed: the main checkout's build holds no pass files,
  the `knowledge-231` worktree's does; `MANIFEST.md5` lists 26 files, all md5-checked; `0240` reads `sites.rds`.
  Folded: Phase 1 assembles a proof build (every manifest entry linked, the pass files from that worktree, `sites.rds`
  copied) and runs a baseline `PLACE=FALSE` before any code change.

## Gaps

- **G1. The sum check needs its join rules.** Folded: the full-join, 0 and `NA` rules and a totals check.
- **G2. Most multi-row pairs are length bins.** Folded: the doc says bins are summed; Phase 5 reads the raw rows; the
  research file's grain for `counts.csv` is corrected.
- **G3. Bad length bounds.** Folded: Phase 5 screens and counts them; `catch` left alone.
- **G4. `0240`'s age guard.** Folded: subset checks, and a decided behaviour where the age files are absent.
- **G5. Files missed.** Folded: `scripts/README.md`, `0299`'s header and note, the receipt comment, the receipt test's
  count, `data/fdis_README.md` riding #219's upload; NOTICE needs no edit (its FDIS row covers `data/fdis_*.csv`).
- **G6. Codes found only in the fish files.** Folded: the codes table covers both files and Phase 5 refuses an
  unlisted fish code.

## Assumptions

- **A1. Blank and written `NA` are one code under `0230`'s reader.** Folded: one `NA` row, `age_code` unique, the join
  never on `counts` in `0230`.
- **A2. The reading rules covered under half the codes.** Folded: rules by class, an `age_status` column, ambiguous
  letters `unknown`, built from a count-weighted list.
- **A3. "Revisable without rebuilding" did not hold with the reading inside the tables.** Folded: the age tables carry
  the code alone; the reading is its own table.
- **A4. Two planning measurements were wrong.** Confirmed by arithmetic against my own read (15,361 non-empty strings
  less 30 that `rd()` reads as `NA` is 15,331). Folded: findings.md corrected, the numbers dropped from Phase 5's text.
- **A5. Adding `age_code` to `counts` is safe.** No change.

## Ordering

- **O1. Baseline before the change.** Folded into Phase 1.
- **O2. File the split issue first.** Folded into Phase 1.
- **O3. Codes table after its rules.** Folded: rules decided in the plan, table built in Phase 2.

## Scope

- **S1. Open decision 2 also decides how the reading is published** (owner fork, counted above). Folded into its text:
  three tables, the reading as a lookup.
- **S2. The age half is otherwise covered.** No change.
- **S3. Name `0310`'s existing workbook tables in the split issue.** Folded into Phase 1.

## Acceptance

- **AC1, AC2.** Folded: the expected messages match the proof build's inputs; row counts, the absent-age-file run, the
  receipt count and the codes table's coverage are acceptance lines.

## Files the plan names

CLAUDE.md
NEWS.md
NAMESPACE
_pkgdown.yml
R/fdis_age_catch.R
R/fdis_passes.R
R/size_class.R
R/fiss_visits.R
R/bcfishobs_match.R
man/knw_fdis_age_catch.Rd
tests/testthat/test-fdis_age_catch.R
tests/testthat/test-receipt.R
scripts/0230-fdis-load.R
scripts/0240-fdis-evidence.R
scripts/0250-fiss-evidence.R
scripts/0299-fdis-publish.R
scripts/README.md
scripts/logs/fdis/
data-raw/fdis_age_codes.R
data-raw/fdis_age_size_check.R
data/fdis_age_codes.csv
data/fdis_species_codes.csv
data/fdis_size_breaks.csv
data/fdis_README.md
inst/NOTICE.md
inst/receipt/fdis.yaml
research/fdis_export.md
planning/backlog.md
