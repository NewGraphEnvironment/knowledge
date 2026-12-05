# Findings — Backlog move 29: research files folded, the second PR (#343)

## Issue context

Backlog move 29, batch 42: fold #263, #266 and #267 under the research-file check's limits, one PR. Body and gate as on
the issue; its comments hold only the in-flight claim.

## Measured at the plan (2026-12-05, `origin/main` 54e184d2)

`research_check.sh` on the four files this PR touches:

| file | prose words | issue-headed sections | verified | verdict |
|---|---|---|---|---|
| `research/bayesian_alignment.md` | 4,836 | 0 | 2026-11-12 | FLAG words |
| `research/fdis_export.md` | 5,287 | 6 | 2026-09-26 | FLAG words, sections, age |
| `research/habitat_thresholds_tuned.md` | 7,275 | 8 | 2026-11-13 | FLAG words, sections |
| `research/minimal_network_tuning.md` | 2,997 | 0 | 2026-11-28 | OK (3 words under the limit; an edit there must not add words) |

`Rscript data-raw/bayesian_alignment_check.R` on `main`: `FAILED: 15 problems`, all `file:line` anchors in `R/tune_run.R`
and `R/tune_score.R` (each cited line sits six to eight lines below where the file now has it).

Headings that citers pin (grep of `CLAUDE.md`, `scripts/`, `R/`, `tests/`, `research/`): see `task_plan.md`.

## Errors Encountered

| Error | Resolution |
|-------|------------|
