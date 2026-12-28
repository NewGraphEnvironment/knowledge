# Plan review for #531, 2026-12-27

Blockers raised: 1
Owner forks: 0

One `Plan` agent read the plan against the issue and the code. Each finding's verdict:

1. **Blocker / Acceptance: the `"cw"` coverage run could not fail. Folded.** With no `cw` pair the predicates are
   compiled with no near-river table while chinook's rules still inherit the pair, and fresh stops with "a rule carries
   near_river but near_river_table is NULL" (reproduced on fresh 0.61.2 with link's rules at `193cb8aa`). The mutation
   now hands the `cw` entry the `mad` call, and only different km count as coverage.
2. **Ordering: the throwaway run would overwrite the run's log. Folded** (the script names its log by date alone):
   the real log is committed first and restored after.
3. **Ordering: an install into a missing `R_LIBS` directory lands in the user library. Folded:** make the directories
   first, pass `lib =` and `upgrade = "never"`, check `.libPaths()[1]` before, and the shared library's version after.
4. **Gap: the floor was never run against the database. Folded:** the check also runs on fresh 0.62.0, its log kept
   under its own name.
5. **Acceptance: a km difference could not be attributed. Folded:** on a difference, `origin/main`'s code runs on the
   same fresh.
6. **Gap: two details. Folded:** `NEWS.md` needs its `(development version)` heading added; the version helper returns
   a `package_version` (or `NULL` with no fresh), so the refusal test needs no fresh and no skip.

## Files the plan names

R/compare_rules.R
tests/testthat/test-compare_rules.R
DESCRIPTION
data-raw/compare_fresh_check.R
data-raw/near_river_fixture.R
inst/testdata/near_river/parameters_habitat_thresholds.csv
inst/testdata/near_river/rules.yaml
man/knw_compare_rules.Rd
CLAUDE.md
research/database_builds.md
NEWS.md
inst/method/settings.csv
scripts/0298-ch-rule-compare.R
data-raw/walk_bank_check.R
data/tune/CH_rear_grades_record.csv
data/compare/CH_rear_compare.csv
