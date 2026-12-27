# Plan review for #539, 2026-12-27

Blockers raised: 0
Owner forks: 0

A Plan agent read the plan, the script, the draft and the issues they name against the tree, fresh, link and GitHub. Each
finding was checked before it was folded.

1. **Gap, folded.** Batch 46's Touches lacked `scripts/0325-publish.R`, whose line 53 names the evidence version, and
   `inst/receipt/fdis.yaml` and `scripts/README.md`, which state it. Added.
2. **Gap, folded.** A committed test comparing fresh's internal with its export would itself keep taking the internal, which
   fresh's open issue waits to see gone. The comparison is now run once and logged, and the test pins values.
3. **Gap, folded.** fresh 0.67.0 breaks link 0.56.0 to 0.115.0, and the link installed here is 0.78.1. Batch 95 now installs fresh in a
   library of its own. Not put to the owner: the shared library is left alone, so nothing of theirs changes.
4. **Gap, folded.** #531 names a fresh issue that has closed. The edit to its body now names the open one.
5. **Gap, folded.** Orders were written at one end only: batch 46's text now carries the preference for moves 76 and 77 first, and
   #70 and #303 join the bodies to edit.
6. **Gap, folded.** Batch 96 allowed moving a section to a new file, which its Touches line did not cover and #530 does not ask
   for. Dropped, and both cited headings stay.
7. **Ordering, folded.** #101 (parked) edits `R/compare_rules.R` too. Said in batch 95.
8. **Ordering, folded.** Fixes made in the draft at the go are lost when a build restarts. They go in the script.
9. **Smaller, folded.** The template of `.gitleaks.toml` was not found, and findings said it had been read; move 11's dates; the
   40 words left in `research/database_builds.md`; the waits stated twice in #491's body.

Clean: the ten anchors and the refused second run; the allowance for #537, tried in memory on made-up references; the two
fresh exports at their tags; counts, versions and dates; the closed list; the lanes; the placed count. Not read by the review:
most of the other open issues' bodies in full, and the two packages' test suites.

## Files the plan names

planning/backlog.md
data-raw/public_sweep.py
.gitleaks.toml
R/compare_rules.R
man/knw_compare_rules.Rd
tests/testthat/test-compare_rules.R
DESCRIPTION
CLAUDE.md
research/database_builds.md
data-raw/compare_fresh_check.R
data-raw/walk_bank_check.R
scripts/0298-ch-rule-compare.R
research/fdis_export.md
research/README.md
scripts/0325-publish.R
scripts/0299-fdis-publish.R
inst/receipt/fdis.yaml
inst/method/pipeline.csv
data/fdis_README.md
scripts/README.md
