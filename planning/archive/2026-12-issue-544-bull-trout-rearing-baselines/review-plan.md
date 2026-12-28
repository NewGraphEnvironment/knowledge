# Plan review: #544, bull trout rearing's baselines

Blockers raised: 1
Owner forks: 1

One Plan agent, 2026-12-28, on the plan before its baseline commit. Each finding was probed before it was folded.

1. **Blocker, folded.** Decision 1(c) said 20 % rests on a few steep sightings. Row 1163 (Washington's 2019 manual,
   p. 10-7) states 20 % as the upper limit of rearing habitat. Confirmed in the row; 1(c) rewritten, rows 1156, 1160 and
   1163 added to the reading, a rearing row to be appended. The owner decides it in decision 1.
2. **Acceptance, folded.** 1(a) left out that row 95 pools cutthroat, row 487's 12 %, the request to `link` and the
   full network's reading. Confirmed; added.
3. **Acceptance, folded.** The width sentence ignored rows 108 and 474 (about 3 m bankfull, low and not absent).
   Confirmed; a 3 m start gives the same one-SE picks.
4. **Assumption, folded.** Decision 2 falls away under 1(b), and #491 does not wait on `link` taking the value.
   Confirmed in #491's body; a checkbox adds the note.
5. **Gap, folded.** The control command lacked `EVIDENCE_DIR`. Confirmed in `scripts/0320`.
6. **Gap, folded.** `tune_table_compare.R` stops on a pick that differs. Confirmed; `PICKS` spelled out.
7. **Gap, folded.** The page's block pins the md5 of six literature rows, row 124 among them.
8. **Ordering, folded.** The page is regenerated in the commit that adds the register rows.
9. **Gap, folded.** The register rows are now given for 1(b) and 1(c).
10. **Gap, folded.** The two life-history files the issue names are read in Phase 1.
11. **Gap, folded.** Row counts in two other research files, and a second row of the index.
12. **Assumption, folded.** The proposal asks `link` for the exact value.
13. **Scope, folded.** At most three new sources are filed; the rest go to an issue.
14. **Gap, declined.** No resume block yet: the park writes it after this review.

Also declined: the review's side note that the evidence ledger has no line for `fish.rds`. It has (`md5_fish`,
`8cf27351…`), so the staged file is held to it. The review reproduced the forecast table and ran the register's tests
with the three rows added; it did not run the DEV runs, `0280` or the package check.

## Files the plan names

inst/method/baselines.csv
R/baselines_register.R
tests/testthat/test-baselines-register.R
tests/testthat/test-tuning-report.R
data/literature_evidence.csv
data/bt_rear_use_curve.csv
data/tune/BT_rear_tune.csv
data/tune/BT_spawn_tune.csv
data/tune/BT_rear_summary.csv
scripts/0320-tune-run.R
scripts/0280-literature-verify.R
R/tune_grid.R
R/tuning_report.R
data-raw/baseline_repick.R
data-raw/tune_table_compare.R
data-raw/tune_anchor_check.R
data-raw/tuning_reports.R
research/habitat_literature.md
research/baseline_anchoring.md
research/README.md
research/bull_trout_juveniles.md
research/bull_trout_forms.md
research/flow_requirements.md
research/thermal_requirements.md
research/tuning/bull_trout_rearing.md
research/tuning/blocks/bull_trout_rearing.yml
CLAUDE.md
NEWS.md
