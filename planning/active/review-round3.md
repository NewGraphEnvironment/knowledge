## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (table rows skipped) and "Documentation Staleness"; the other headings under "Rules that stand alone", "Security" and "Spreadsheets and PDFs" not read.
- `code-check-r.md`: none of its headings' sections read (the only R change is two numbers in a comment).
- `code-check-shell.md`: none read (the diff runs no shell).
- `code-check-spatial.md`: none read (the diff runs no spatial tool).

Index, diff and changed files read from file.

## Findings

- **[severity: bug]** research/fdis_export.md:56 - "so per-pass tables would weight depletion sites up to 24×" is not supported. The visit that sets the maximum (`151746_1_1`) is not a depletion series. Each of its 24 rows carries exactly one species, and the rows share only 11 distinct fishing times (four rows at 490 s, four at 622 s, and so on). Ten of those times are the 10 hauls of `151747_1_1`, at the same UTM, where one haul carries up to three species. So it reads as hauls entered one row per species, not as 24 passes of one population. Also, 39 of the 53 visits above 8 rows are multi-method, and the next sentence says their sweeps count as passes, which are not depletion passes either. The repo's own reference says which passes form one closed population is the caller's choice (`data/fdis_README.md`, `knw_fdis_passes()`). The pass range (2–24, as a count of rows) holds. The word "depletion" was carried over from the "up to 8×" sentence while only the number was re-measured, and earlier rounds checked the counts, not the noun. A reader sizing a removal model would take it that depletion sites run to 24 passes. "weight multi-pass visits up to 24×" says only what the data shows. The script header uses the same word; its wording is outside this change by the owner's decision.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** planning/active/findings.md:72 - "3,026 before, 2,861 after ... The aim of 2,750 is missed by 111" is stale. 2,861 is the count at c7f48763. The round 1 fix added four words, and the research-file check now reads 2,865, so the miss is 115. This record goes into the archive as the measurement.
  - **Rule:** code-check.md "Documentation Staleness"

## Mechanism behind round 1, and where it reaches

The mechanism: a statement is carried over from an earlier account (the old sentence, the plan's or issue's wording, the parked resume block, a figure taken before the last edit) and re-verified only on the axis the edit meant to change. The dry-year replacement was checked for the superseded reason and lost the other caveat. The resume block was checked for its instructions, not the path rule. The index note came from a partial reading of the diff.

Places it reaches in this diff:

| carried statement | checked against | result |
|---|---|---|
| "depletion sites" beside the new 24× | `visits.csv`, `counts.csv` | fails, finding 1 |
| "A pass is a method × haul row" (issue's sentence) | all 62,892 KEYs against `METHOD_NUMBER` and `HAUL_OR_PASS` | holds |
| "the rest 2–24", 47,270 of 53,018 with one | recount | holds |
| word count in `findings.md` | the research-file check at HEAD | stale, finding 2 |
| dry-year replacement sentence (round 1's fix) | `modelled_discharge.md`, `segment_low_flow.md` | holds |
| `segment_low_flow.md` pointer (plan's wording) | that file: reach, 1.60 and 5.11 times at 08EE003 | holds |
| header pointers, dates, issues and row accounting | evidence table: 1,304 / 429 / 384 / 38 / seven earlier rows | holds |
| audit and re-verification sentences condensed | #44 and #412 archive READMEs | holds, scope unchanged; counts and causes are where the pointer says |
| `0280` rescale sentence | the script's comment and scale table | holds |
| six late sources status sentence, `discharge` bullet | old text, #44 archive | holds; nothing current lost |
| "nearest such", "748 moved", "By species", the two "values:" bullets | old text | same values and qualifiers |
| index note in `findings.md` (round 1's fix) | diff of the park base against the merged main | holds, two rows |
| multi-method counts in `findings.md` (2,569; 2,459 one date; 39 of 53) | recount | holds |
| resume block in `progress.md` | `public_sweep.py tree` | no hits now (`task_plan.md`'s validation line still expects some; it is a plan, not a finding) |

Private text by kind (home paths, host names, private repository names): no hits from the tree sweep.

## Outside this diff

The same visit's time sums to 21,491 s over its rows against 10,919 s over its distinct fishing times, so if the rows are one haul split by species, the evidence build's summed effort for it is about doubled. That predates this branch and may be worth its own issue.
