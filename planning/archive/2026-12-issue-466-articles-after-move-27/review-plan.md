# Plan review of #466 (move 60), 2026-12-20

Blockers raised: 0
Owner forks: 0

A Plan subagent reviewed `task_plan.md` against #466, #454, #455 and the code, read-only. Each finding was probed
before it was folded.

1. **Assumption: the Bayesian-practice article names 0.78.2 in prose.** Probed: `grep -c "0\.78"` on the article is 0;
   0.78.2 appears only in the stream-splits article and `vignette_cut_points.R`. Folded: open decision 1's premise
   corrected.
2. **Assumption: the other checks pointing away are single-valued.** Probed: `nested`'s value is (score, folds won)
   and `power`'s limit is (power_wsg, min_wsg) in `inst/method/checks.csv`. Folded: part C's wording rule allows a
   folds-won sentence.
3. **Gap: a literature number in the article cannot be guarded.** Probed: `.Rbuildignore` holds `^data$`. Folded: the
   number is typed, as the siblings' are, and audited against the row and PDF.
4. **Ordering: `/code-check` after the regeneration.** Probed: pages pin `R/tuning_report.R` (`R/tuning_report.R:388`).
   Folded: `/code-check` on the helper diff before part E; a later helper edit reruns E.
5. **Gap: `data/westslope_cutthroat_additions.csv` and `0280`'s tracked logs.** Probed: `0270`'s INPUT header reads
   `data/<collection>_additions.csv`; `scripts/logs/habitat/20261215_literature_verify*.csv` are tracked. Folded into
   part A.
6. **Gap: no rule for unrelated bibliography drift.** Not probed against Zotero (needs it running). Folded: keep a
   Zotero correction and name it in the PR; revert anything else.
7. **Gap: smaller text and test items.** Folded: `vignette_method.R`'s OUTPUT header in part F; the test goes in
   `test-tuning-report.R` with an untuned summary; the database service named.
8. **Acceptance: open decisions do not say whether they can be undone.** Folded: an "Undoable" line on each, builder
   detail cut from decision 1 (b), decision 2 (a) names the group-library item and the append-only table. The
   "Decided at the gate" heading is kept (the frame requires it) and its note says the owner decided none of it.

Found sound by the reviewer (probed): the list column binds with `NULL` rows; the README writer reads only
`checks_away` and `checks_not_run`; only `vignette_method.R`, `test-vignette-data.R` and the article read the helper's
output; `meta$md5` covers data sources only, so only `outcomes` and `meta` move; the bibliography script reads only
`meta$ledger` and `meta$wet_sha` from the bundle; no test pins the article's wording; move 55 touches neither the bundle
nor the bibliographies.

## Files the plan names

R/tuning_report.R
R/checks_register.R
inst/method/checks.csv
data-raw/vignette_bib.R
data-raw/vignette_method.R
data-raw/tuning_reports.R
vignettes/tuning-outcomes.Rmd
vignettes/tuning-outcomes.bib
vignettes/tuning-bayesian-practice.Rmd
vignettes/tuning-bayesian-practice.bib
vignettes/tuning-chinook-rearing.bib
vignettes/tuning-method.bib
vignettes/tuning-stream-splits.bib
inst/vignette-data/method.rds
tests/testthat/test-vignette-data.R
tests/testthat/test-tuning-report.R
research/tuning/README.md
research/tuning/bull_trout_rearing.md
research/tuning/bull_trout_spawning.md
research/tuning/chinook_rearing.md
data/literature_evidence.csv
data/westslope_cutthroat_additions.csv
data/westslope_cutthroat_members.csv
scripts/0270-habitat-collection-build.py
scripts/0280-literature-verify.R
scripts/0336-archive.R
CLAUDE.md
NEWS.md
