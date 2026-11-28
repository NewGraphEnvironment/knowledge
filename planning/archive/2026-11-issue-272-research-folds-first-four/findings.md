# Findings — Backlog move 20: research files folded into topic statements (#272)

## Issue context

Move 20 of `planning/backlog.md`, batch 29, eight members (#261, #263, #264, #265, #266, #267, #268, #269). The body
names the decision for the gate: #261's anchor, and how many files one PR takes.

## Measured at the plan (2026-11-28, `research_check.sh`)

Prose words, issue-headed sections, flags: bayesian_alignment 4,820 · bull_trout_life_history 8,745 ·
chinook_window_flow 3,508 (2 sections) · database_builds 3,208 (1) · fdis_export 4,359 (6; age) ·
grayling_life_history 12,690 · habitat_thresholds_tuned 7,275 (8) · minimal_network_tuning 3,874 (1) ·
rainbow_rearing_tuned 3,433. Also flagged and covered by other work: chinook_rearing_tuned, bull_trout_tuned,
grayling_rearing_tuned. This PR's four files need 200 to 900 words cut each.

## Citers outside `planning/archive/` and `docs/`

- chinook_window_flow: NEWS.md, CLAUDE.md, research/README.md, research/chinook_stream_size.md, R/link_flow.R,
  scripts/README.md, data-raw/chinook_window_flow.R, data-raw/chinook_window_tune.R (the guard)
- database_builds: NEWS.md, CLAUDE.md, research/README.md
- minimal_network_tuning: NEWS.md, CLAUDE.md, research/baseline_anchoring.md, research/habitat_thresholds_tuned.md,
  vignettes/tuning-stream-splits.Rmd, data-raw/README.md, research/README.md
- rainbow_rearing_tuned: research/habitat_thresholds_tuned.md, research/README.md
- Later PRs: bayesian_alignment (NEWS, CLAUDE.md, data-raw/bayesian_alignment_check.R), fdis_export (scripts,
  receipts, inst/method/settings.csv, tests/testthat/test-publish.R, ...), habitat_thresholds_tuned
  (tests/testthat/test-tune_repick.R, data-raw/vignette_chinook.R, every `*_tuned.md`), bull_trout_life_history and
  grayling_life_history (scripts/0280-literature-verify.R's `QUOTED_DEFAULT`).

## Errors Encountered

| Error | Resolution |
|-------|------------|
