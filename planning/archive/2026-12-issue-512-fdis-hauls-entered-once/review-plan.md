# Plan review for #512 (2026-12-24)

Blockers raised: 1
Owner forks: 1

An independent reviewer read the plan against the issues and the code. Each finding was probed before it was folded.

1. **Blocker: the reading guide gives wrong readings on the wider set.** Confirmed: it could not read `CCG, BT, RB, BT` in
   `151746_1_1`, and it joined rows of several species that look like a repeat series. Folded: a rule per shape, with counts,
   and the first shape joined by rule with a few false joins expected.
2. **Gap: `catch.rds` is not in the archive.** Confirmed in `R/archive.R`. Folded: rebuilt before the load changes.
3. **Gap: `n_rows` would break `HAULS=recorded`.** Confirmed: `PLACE=FALSE` compares with `identical()`. Folded: the column
   appears only where the input has it.
4. **Gap: the published run's ledger is not named.** Confirmed. Folded: resolved through the chinook rearing grade record.
5. **Gap: the placement columns are not listed.** Confirmed: the 20 named are exactly the site table's others. Folded.
6. **Gap: blank length and width must count as agreeing.** Folded, with a test.
7. **Gap: text that becomes false.** Confirmed by search, and `data-raw/fdis_downstream_end_check.R` added. Folded.
8. **Gap: decisions not written for the owner.** Folded: the combined effort, whether each can be undone, plainer words.
   The combined figure is 189,912 s over all four shapes, and about 153,000 s over the three that would be joined.
9. **Acceptance: two proofs had no checkbox.** Folded into Phase 4.
10. **Acceptance: Phase 4 left columns unchecked.** Folded: every column but four must be identical.
11. **Scope: the no-fish rows are the owner's.** Accepted: now open decision 3.

The reviewer also read, with no change needed: `fish.rds` and `catch.rds` contents stay the same; the pass-count checks are
covered; no repeat-survey pair can be gained; `any` breaks no reader in this repo.

## Files the plan names

scripts/0230-fdis-load.R
scripts/0240-fdis-evidence.R
scripts/0250-fiss-evidence.R
scripts/0299-fdis-publish.R
scripts/0310-evidence-build.R
scripts/0336-archive.R
scripts/README.md
R/archive.R
R/fdis_age_catch.R
R/fdis_passes.R
R/fdis_species.R
R/settings_register.R
_pkgdown.yml
data-raw/vignette_method.R
data-raw/fdis_downstream_end_check.R
data/fdis_species_codes.csv
data/fdis_repeat_surveys.csv
data/fdis_evidence.csv
data/fdis_summary_ch_bt.csv
data/fdis_maturity_check.csv
data/fiss_evidence.csv
data/fdis_README.md
data/tune/CH_rear_grades_record.csv
inst/method/pipeline.csv
inst/vignette-data/method.rds
inst/NOTICE.md
tests/testthat/test-fdis_passes.R
tests/testthat/test-fdis_species.R
tests/testthat/test-vignette-data.R
research/fdis_export.md
CLAUDE.md
NEWS.md
