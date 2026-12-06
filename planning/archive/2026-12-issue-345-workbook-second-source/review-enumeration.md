# Enumeration closing /code-check branch for #345 (Phases 1 and 2), 2026-12-06

Round 5 (`review-round5.md`) enumerated by construction 47 restatements (every sentence the branch wrote or changed in
NEWS, the research files, the READMEs, CLAUDE.md, NOTICE, roxygen and script headers, and the bodies of #381, #384,
#386, #387 and #345's "Decided at the resume") and 13 stops. 42 restatements and all 13 stops held. The five that did
not, each fixed and measured again here:

| member | fix | measured against | verdict |
|---|---|---|---|
| `in_export` "already carries the catch" (roxygen, script header, NEWS "are in the export") | "its electrofishing catch"; NEWS "match a record from an export collection" | the export is electrofishing only (`research/fdis_export.md`); `R/bcfishobs_match_workbook.R` sets the class from `record_in_export` alone; log totals 12,422 | holds |
| script header: unmatchable "a species bcfishobs does not code" | "a label the codes table does not read and bcfishobs does not use as a code" | `.knw_workbook_class()`'s reason test, `!un$species_code %in% codes` on the code or label | holds |
| `bcfishobs_only` effort clause (NEWS, roxygen, header): found short twice (rounds 4 and 5) | cut, per the skill's rule for a second miss on one sentence: the workbook "adds its count to presence-only records" | `data/fiss_bcfishobs_class.csv`: every `bcfishobs_only` record is FDIS-keyed presence; the units carry `n_caught` | holds |
| #386: area "from whichever `method_number` sorts first" | "the first row at the lowest pass, in the forms' row order, whatever its `method_number`" | `R/fiss_visits.R`, `order(s2$site_key, s2$pass)` then `!duplicated()` | holds |
| #345 and the plan: 3,505 rows at 100 m not reproduced from the shipped table | the measurement named as counting rows with a label read as no code as unmatched | the measurement script joined on `species_code`, so a row with no code matched nothing; round 5's 3,024 + 477 unread-label rows = 3,501, the four left are the `ACT` rows the shipped classes read as a code and match (6 placeable dated `ACT` rows: 4 `bcfishobs_only`, 2 already among the 3,024), so 3,024 + 477 + 4 = 3,505 | holds |

The cut leaves no sentence that was found short twice. No member was added by these fixes beyond the five rewritten
sentences above.

## Round 6 (the merge and the Phase 3 fold), 2026-12-06

Round 6 (`review-round6.md`) listed every prose sentence of the folded `research/grayling_habitat.md` against the
pre-fold file and its sources, and checked the merge, the NEWS line and the README row. Eight sentences of the fold did
not hold; none was inside an earlier review fix. Each fix restores the pre-fold wording, measured here:

| sentence | fix | measured against | verdict |
|---|---|---|---|
| "The 54 steeper visits caught 5" | "The 54 visits over 8 % caught 5" | the gradient table: 8-12 % 49 visits, 5 caught; > 12 % 5 visits, 0 | holds |
| "115 grayling rows (data rows 1190-1304)" | "115 grayling rows from #140" | `data/literature_evidence.csv`: 145 GR rows (903-1304), 115 from row 1190 on | holds |
| "every other source calls spawning streams small" | "apart from the review's class" restored | row 1202, the review's ~10 m class | holds |
| "small tributaries or mainstem margins" | "possibly" restored | row 1274's "may" | holds |
| grayling as "more limited to cooler fifth order streams" | "appear" restored | row 1233's hedge | holds |
| workbook presences' cause | the pre-fold sentence: only the sites where a grayling was | `data-raw/grayling_workbook_use.R` takes the GR rows | holds |
| "The pattern holds under a logit link…" | names the three low classes, as before the fold | the grayling-use log's sensitivity table | holds |
| "So the retune says nothing about the width floor" | the pre-fold reason restored: the start moves only the gradient | the retune table: every one-SE pick at 5.49 % | holds |

The merge (both sides kept), the NEWS line and the README row held in round 6.
