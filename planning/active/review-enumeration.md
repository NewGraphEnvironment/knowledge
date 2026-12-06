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
