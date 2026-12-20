# Plan review of #312, 2026-12-16, before the baseline

Blockers raised: 1
Owner forks: 1

A read-only review of the plan against #312, its four members and the code. Each finding was probed before it was folded.

## Findings

1. **Blocker, confirmed, folded.** The outcomes hub would print `link`'s "current" values that `link` no longer holds.
   `default`'s thresholds at v0.78.1 and v0.107.0: grayling `rear_gradient_max` 0.0349 to 0.0549 (the tuned value),
   chinook `rear_mad_min` 0.28 to 0.5. The hub now dates `link`'s side and says what moved (Phase 3, "Decided").
2. **Gap, confirmed, folded.** Chinook rearing's default rule in the tune table is not the one the comparison drew: the
   comparison's adds an allowance on wetland lines. The other six keys' two rules agree (Phases 2 and 3).
3. **Gap, confirmed, folded.** Pinning `inst/method/checks.csv` would stale `method.rds` on any edit to it. The data
   tables are pinned instead, and a test recomputes the helper (Phase 2; `CLAUDE.md` in Phase 7).
4. **Gap, confirmed, folded.** #426 to #429 each add a research page, so page links in the bundle would go stale unseen.
   They are a list in the article, held by a test (Phase 3, Phase 7).
5. **Gap, confirmed, folded.** `data/corpus_tags.csv` is rewritten after store updates (2026-12-06, 2026-12-15); dropped
   from the planning bundle (Phase 4).
6. **Gap, confirmed but for one count, folded.** The planning article's outline said things the code does not do: 4,522
   of the 5,656 unmatched rows are habitat inventory `0161` never tries; only name and keyword hits are screened to the
   group; a zone is read in two printed forms only, else zone 10; the counts cover nine groups. The review's "34 rows
   starting with zone 9 or 11, all unplaced" was not reproduced (a narrower pattern found none), so the plan states the
   rule and no count (Phase 4).
7. **Gap, confirmed, folded.** The NOTICE entry needed its sections named (Phase 4).
8. **Gap, confirmed, folded.** `vocabulary.csv` does not name the Atlas line ends; link's `research/minimal_network.md`
   at v0.81.0 line 84 does (Phase 5). The limits file's path is written in full.
9. **Ordering, confirmed, folded.** Articles read the installed bundle, so the branch is reinstalled after each rebuild
   (Phases 1, 2, 4 and 6).
10. **Scope, for the owner.** The review would split #1 out as more than this pull request should carry. Move 25's split
    was the owner's decision at its gate, so this one is open decision 1, with the split recommended. Phase 4 comes out
    whole.
11. **Assumption, confirmed, folded.** Four receipts hash `settings.csv`, not two, and move 12's archive does not record
    the acceptance the draft claimed.
12. **Acceptance, confirmed, folded.** The new section on Bayesian practice names its source (`x$scope`) and its guards.
13. **Acceptance, confirmed, folded.** The alignment check's two logs are committed.

Found sound by the review, not re-probed: the counts quoted in `findings.md`, link's cut tokens at both tags,
`default_parent` at v0.81.0, what the navbar and register tests hold, and the archived evidence's md5s. It read only: no
build, test or rebuild was run.

## Files the plan names

```
_pkgdown.yml
CLAUDE.md
NEWS.md
README.md
R/checks_register.R
R/tune_repick.R
R/tuning_report.R
data-raw/README.md
data-raw/bayesian_alignment_check.R
data-raw/public_sweep.py
data-raw/tuning_reports.R
data-raw/vignette_bib.R
data-raw/vignette_method.R
data/compare
data/literature_evidence.csv
data/priority_farmed_all.csv
data/rag_priorities.gpkg
data/thresholds.csv
data/tune
inst/NOTICE.md
inst/method
inst/receipt
inst/vignette-data
planning/backlog.md
research/README.md
research/bayesian_alignment.md
research/tuning
scripts/0161-priority-farm-reconcile.R
scripts/0162-priority-spatialize.R
scripts/0336-archive.R
scripts/README.md
scripts/wf_farm_priority.js
scripts/wf_report_harvest.js
tests/testthat/test-pkgdown-navbar.R
tests/testthat/test-settings-register.R
tests/testthat/test-tuning-report.R
tests/testthat/test-vignette-data.R
vignettes
```
