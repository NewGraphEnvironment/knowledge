# Plan review for #343 (Plan agent, 2026-12-05)

Blockers raised: 0
Owner forks: 1

Verdicts (each probed against the repo before folding):

- Gap 1, pinned fdis headings carry `#91` and `#23`: confirmed; folded (rename to plain "Placement" and "The site span").
- Gap 2, incomplete pin table (Method section; `CLAUDE.md` "Method and tie-break"; `habitat_weights.md`, `field_gradient.md`; "Which gradient is scored"): confirmed; folded into Phase 2.
- Gap 3, `test-tune_repick.R` pins no heading: confirmed; Phase 2 says it is a prose-against-replay check.
- Gap 4, sweep omitted `data-raw/`, `inst/`, `_pkgdown.yml`, `vignettes/`: folded into Phase 4.
- Assumption, word limits: cuts of 38 %, 43 % and 59 %; tables are not counted, so per-key numbers kept as tables cost no words; an escape is now named.
- Ordering: the check runs last and no `##` heading goes inside the pinned tables' sections; the failing run's untracked log was deleted so one day has one log; `minimal_network_tuning.md` is 3 words under the limit, so any reword adds none.
- Acceptance: `research_check.sh` OK on all four files, and the new date first after `**Verified:**`; folded.
- Scope: three folds is large; the plan's carve-out stands (carry the first piece, file the rest naming move 29).
- Owner fork: whether the thresholds file keeps each key's numbers until #211's pages carry them (issue's own gate question), left under `## Open decisions` with the recommendation to keep them as tables. The fdis-before-#322 order is decided in the plan.

## Files the plan names
research/bayesian_alignment.md
research/fdis_export.md
research/habitat_thresholds_tuned.md
data-raw/bayesian_alignment_check.R
research/minimal_network_tuning.md
research/README.md
planning/backlog.md
CLAUDE.md
scripts/0230-fdis-load.R
research/discharge_resolution.md
research/bull_trout_tuned.md
research/chinook_rearing_tuned.md
research/habitat_weights.md
research/field_gradient.md
tests/testthat/test-tune_repick.R
vignettes/tuning-bayesian-practice.Rmd
data/thresholds.csv
R/tune_run.R
R/tune_score.R
NEWS.md
