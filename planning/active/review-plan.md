# Plan review: backlog move 66 (#510)

Blockers raised: 0
Owner forks: 0

Reviewed 2026-12-23, before the baseline, by a fresh read-only reviewer against the issues and the code. 16 findings;
each was checked before it was folded.

1. **Acceptance: equal logs cannot prove "zero" safe.** Folded. Checked: 32 rows have a 0 value and 13 quotes hold
   "zero", none in both. The table query is the proof; the logs prove the PDF-state change, compared in every column.
2. **Gap: the PDF states and their order were incomplete.** Folded: a full order, the choice made in a tested helper.
3. **Acceptance: the forced proof reached two of three new statuses.** Folded, with a second current PDF as a case.
4. **Assumption: "two new statuses" are three.** Folded; the helper file's opening comment is named too.
5. **Gap: the list of rows to append broke #492's rule.** Folded. Checked: no row holds the chinook 25.1; rows 603 to 606
   say what the originals say and stand.
6. **Gap: which of Brett's lower limits.** Folded. Checked in Table XII: 1.7 (coho) and 0.8 (chinook) at 10 °C
   acclimation, as the relays print, so row 634 stands. The text layer garbles coho's figure, so a fallback is named.
7. **Gap: row 672's note would become false.** Folded.
8. **Gap: `coho_spawning.md` states the return twice.** Folded. Checked: line 21, in the opening list.
9. **Gap: more sentences to change in `thermal_requirements.md`.** Folded. Checked: lines 149 and 194-195.
10. **Ordering: no gate run before the rows are committed.** Folded: a scratch run in Phase 3.
11. **Ordering: Phase 4 named a log Phase 5 makes.** Folded: moved to Phase 5.
12. **Ordering: the CI job was proved only after the pull request opened.** Folded: run on the pushed branch.
13. **Assumption, sound: the test file runs outside the package.** Checked: 10 tests, none failed or skipped. Setup
    timeouts folded.
14. **Assumption: `commits` calls no API.** Folded. Checked: it reads `git log`.
15. **Assumption: rows 865 and 866 do not quote the "9 out of the 13 years".** Folded. Checked: no row does.
16. **Scope: rows 111 and 888 already carry the note.** Folded.

Not checked by the review, and left to the build's reading: Brett 1952 beyond its summary and tables, Fraser et al. 1983's
pages, Gottesfeld & Rabnett 2007 p. 7.

## Files the plan names

scripts/0280-literature-verify.R
R/literature_verify.R
R/zot_check_files.R
R/literature.R
tests/testthat/test-literature_verify.R
.github/workflows/R-CMD-check.yaml
data/literature_evidence.csv
inst/method/baselines.csv
research/coho_spawning.md
research/thermal_requirements.md
research/segment_low_flow.md
research/coho_rearing.md
research/flow_requirements.md
data-raw/public_sweep.py
data-raw/window_low_flow.R
scripts/README.md
CLAUDE.md
NEWS.md
