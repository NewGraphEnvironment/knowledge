# Plan review: backlog sweep 2026-12-31 (#572)

Blockers raised: 0
Owner forks: 0

One round, 2026-12-31, by a fresh reviewer over the plan, the draft, the issues and the code. Each finding was probed before it was
folded. The reviewer did not open a database, so the absent `discharge.wet_load` rests on the planner's own read.

| finding | verdict |
|---|---|
| **Gap 1.** The report says `link`'s builds have started | confirmed false: they are cleared to start once its update to the latest fresh merges; reworded in the plan and the draft |
| **Gap 2.** #491 goes on saying 15 % until move 82 merges | confirmed; this pass adds one dated line to #491, and move 82 keeps the rewrite |
| **Gap 3.** Batch 102's proof shows only that the new address agrees with itself, for one file | confirmed (`data-raw/nuseds_dates_read.R:30`); the proof now compares both addresses |
| **Gap 4.** Batch 101's gate is written for a builder | confirmed; rewritten with options, a recommendation and a default |
| **Gap 5.** Two sentences of the page's block go stale, not one, and it types no digit | confirmed and folded |
| **Gap 6.** Old-address text that stays is not named | confirmed (three pages, the bundle's flow load) and folded |
| **Gap 7.** The Zotero research issue gives a wrong date | confirmed: readings run to 2026-12-19; corrected |
| **Gap 8.** #558's body calls the 40 m³/s cutthroat limit standing | confirmed; named in the large-rivers research issue, which corrects it |
| **Ordering 1.** 82 before 65 is a preference, not a wait | agreed; no wait is written, and the batch says why |
| **Assumption 1.** The bibliography script writes all six files | confirmed and folded |
| **Assumption 2.** The Zotero item is shared by other reports | folded into the batch and the report |
| **Assumption 3.** The two log names in batch 101 carry a planned date | no change: a Touches line names a new file by its planned path, and the plan may rename it |
| **Assumption 4.** The literature file has about 150 words of room | folded |
| **Scope 1.** Three things #139 left have no issue | confirmed; one paragraph in the report, nothing filed |
| **Scope 2.** `CLAUDE.md` is probably not edited by batch 101 | kept: an index file, which `lanes` passes over |
| **Acceptance 1.** The large-rivers issue misses two places | confirmed and added |

## Files the plan names

planning/backlog.md
inst/method/baselines.csv
R/baselines_register.R
tests/testthat/test-baselines-register.R
research/habitat_literature.md
research/baseline_anchoring.md
research/tuning/blocks/bull_trout_rearing.yml
research/tuning/bull_trout_rearing.md
research/README.md
research/large_rivers.md
research/run_archive.md
research/zotero_database.md
data-raw/nuseds_dates_read.R
data-raw/nuseds_dates_check.R
data-raw/timing_nuseds.R
data-raw/vignette_method.R
data-raw/vignette_bib.R
data-raw/review_grade_check.R
inst/vignette-data/method.rds
README.md
inst/NOTICE.md
data/fdis_README.md
vignettes/tuning-chinook-rearing.bib
vignettes/tuning-method.bib
vignettes/tuning-stream-splits.bib
