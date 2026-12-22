# Plan review of #1, 2026-12-20, before the baseline

Blockers raised: 2
Owner forks: 1

A read-only review of the plan against #1's body, the scripts the article describes and the tracked tables. "Reproduced"
means the number was recomputed here from the tables with `0162`'s own functions; "read" means the cited lines were read.

## Findings

1. **Blocker (B1), reproduced, folded.** Matches by a report's own reference are by number alone and some are the wrong
   crossing: 6 of 165 comparable standouts lie 75 to 248 km from their printed position. Counted in the bundle and stated
   as a limit (Phases 1 and 2).
2. **Blocker (B2), reproduced with a smaller unread count (1,251, not 1,348), folded.** Most printed positions are not
   read at all; the plan said only that their zone is taken as 10. Limit rewritten, read and unread counted.
3. **Gap (G1), reproduced, folded.** 4,656 rows have no point and 11 high or moderate crossing rows are not standouts.
4. **Gap (G2), reproduced, folded.** 163 reports are 175 readings.
5. **Gap (G3), reproduced, folded.** Of 1,134 rows tried and not matched, 841 are not from crossing tables.
6. **Gap (G4), read, folded.** Only reports chosen for their tables were read; a limit with no count.
7. **Gap (G5), read in `0161`, folded.** A row's group is defined. The 4 of 109 mislabelled points were not reproduced and
   are not quoted.
8. **Gap (G6), read, folded.** Two of the four ways a report is found are only in `scripts/README.md`; `0153` and the
   Peace workflow are not evidence for them.
9. **Gap (G7), reproduced, folded.** The outlines do not drop a stray matched by number.
10. **Gap (G8), read, folded.** The template report repository is pointed to without its name.
11. **Ordering (O1), folded.** The menu section comes before the test change.
12. **Assumption (A1), read in `choose()`, folded.** The first-listed rule holds in either group.
13. **Assumption (A2), reproduced, folded.** 196 points exact, 194 rounded; 82 are group-and-reference pairs.
14. **Assumption (A3), read, folded.** "Recorded as high or moderate", since the transcription normalises wording.
15. **Assumption (A4), not probed, folded.** Zotero is checked first in Phase 2.
16. **Scope (S1), read for `_pkgdown.yml`, `vignette_bib.R` and the test, folded.** The stale text is named in Phase 3.
17. **Acceptance (C1), folded.** The test also adds placed and unplaced, read and unread.
18. **Acceptance (C2), folded.** An unexpected bibliography diff stops the run.
19. **Owner fork, written under `## Open decisions`.** Whether to publish while the map holds known wrong locations.

## Files the plan names

```
.Rbuildignore
CLAUDE.md
NEWS.md
README.md
_pkgdown.yml
data-raw/README.md
data-raw/public_sweep.py
data-raw/vignette_bib.R
data/priority_farmed_all.csv
data/rag_priorities.gpkg
data/zotero_key_map.csv
inst/NOTICE.md
inst/vignette-data
scripts/0100-pscis-acat-reports.R
scripts/0110-gnis-collision-check.R
scripts/0153-reports-to-zotero.py
scripts/0161-priority-farm-reconcile.R
scripts/0162-priority-spatialize.R
scripts/README.md
scripts/wf_bowr_mcgr_harvest.js
scripts/wf_farm_priority.js
scripts/wf_keyword_backfill.js
scripts/wf_peace_report_harvest.js
scripts/wf_report_harvest.js
tests/testthat/test-pkgdown-navbar.R
tests/testthat/test-vignette-data.R
vignettes
```
