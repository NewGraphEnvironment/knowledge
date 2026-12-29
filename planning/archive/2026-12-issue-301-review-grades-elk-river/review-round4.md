# Code-check round 4: the documentation of the five-group set (`git diff a6166ceb HEAD`)

## Checklist read

- code-check.md: the prose under "Mechanisms" from "A guard that fails toward pass" to "A fix lands in one of two callers that share a harness" (table rows after the first mechanism skipped; part of "A fixture that cannot reach the failure mode" cut by the pager), and "Documentation Staleness". Its other headings by title.
- code-check-python.md, code-check-r.md, code-check-shell.md, code-check-spatial.md: headings only. The change holds no code.

## Enumeration

Measured from the two logs, the segment table (1,055,999 rows, summed again here), the key table, `data/thresholds.csv`, the grade records, `R/review_grade.R`, `scripts/0326-review-grade.R`, `link`'s configs and evidence, and one read-only query of the build.

### research/review_grades.md

| lines | claim | verdict |
|---|---|---|
| 3-6 | verified date, commit `a6166ceb`, logs, third set, uploaded and read back | true: both logs name the commit; STAGE=readback passed on 10 files |
| 6, 131 | every grade of the 2026-12-28 set stands; 902,391 rows the same; 153,608 new | counts true (summed: 902,391 and 153,608). Sameness: the per-group lines of the two run logs are equal for the four groups, and `link`'s `review_set/verdict.csv` finds the four groups' rows equal in every column |
| 8-10 | five groups; five species and stages; 66,344 km | true (sum 66,344.3) |
| 11, 156 | no mean moves by more than 0.016 | true: the largest is steelhead, Bulkley, 0.154 against 0.170 |
| 30-33 | config, run, `link` commit, slope source, made for the map alone | true: manifest, log, the config's own description |
| 34-35 | five groups are too few to tune on | true as the tuning labels it: a fit under ten groups is underpowered |
| 36 | flows of 2026-10-24 | true |
| 38-39 | five of six tuned keys graded; coho withheld for its curve | true: key table; grade record |
| 39-40 | cutthroat's grades withheld "for the same reason: its rule rests on six groups" | **false reason: see Findings** |
| 40-43 | every segment kept with a reason; no slope none; the two width-tuned rules lack most sizes | true: `no_gradient` 0 throughout; Elk River 1,100 km against 13 |
| 47-63 | the 17 table rows | all 119 figures equal the log; the graded, no-size and not-accessible km also equal the sums of the segment table |
| 65-66 | grayling modelled in the Elk River, 12,487 km above a natural barrier, none graded or drawn | true: all 38,402 segments read access 0 with a natural barrier downstream |
| 68-69 | the four rearing keys grade higher on the drawn lines; spawning the other way | true in every group, the Elk River included (0.72 against 0.26; 0.57 against 0.72) |
| 78-94 | the 17 comparison rows | all equal the check log |
| 96-97 | grayling in the Elk River, nothing to compare | true: none of 38,402 here, nor of 31,315 published, is accessible |
| 99-102 | known answers in the Bulkley and Pine; all but one segment; every row joins the export | true: size differs on one segment a key at most, with no flow of its own; 0 left over on all 7 files |
| 106-118 | five rules drawn whole; bull trout spawning part; grayling `default`'s | true: key table, all 7 rows |
| 120-122 | seven others with no tuned rule on `default`'s limits; sized by flow here and by width in `default` | true: 7 keys; the Elk River is `cw` in `default` and `mad` in the tuned bundle |
| 124-126 | cutthroat in the Elk River alone; 2,515 against 2,049 km; other configs keep `default`'s limits | true: presence table; 2,514.9 and 2,049.3; the cutthroat row is equal in every other config that holds a table |
| 130-145 | the second set's story and km | true: 3,719.9, 4,734.7 and 4,007.7 km are still drawn in this build, within the rounding of the table |
| 149-151 | large rivers | true, not changed by the fifth group |
| 152-153 | spawning's grades higher off the lines in all five groups | true in all five |
| 154-159 | upper bounds 175, 106, 91 and 36 km over the first four groups, the Elk River not measured | true: `link`'s table (175.0, 105.8, 91.3, 35.9) is of four groups, and its Elk River evidence has no such table |
| 160-161 | `stream_branch` false marks the extrapolated lines | true (176,083 rows) |
| 165-170 | seven grade files, 14 key rows, seven keys with a status there alone | true |
| 172-174 | order of the next build; the two-run case | true; the script it names exists |

### Other files

| file | verdict |
|---|---|
| CLAUDE.md 765-777 | true: four tuned rules whole, cutthroat's underpowered and withheld, five groups, upload date |
| NEWS.md, development entry | every figure true; gives the right reason for cutthroat's withheld grades |
| research/README.md 62 | true |
| scripts/README.md 124-130; header of `scripts/0326-review-grade.R` | true; the header gives the right reason for cutthroat ("for the same reason", the curve) |
| planning/backlog.md 417 | names four groups as chosen on a date; true as dated |
| research/large_rivers.md | its lines on the map concern chinook, coho and steelhead, none of them modelled in the Elk River; true |
| NEWS.md, released entries (58,816 km, 902,391 rows, four groups) | kept as true then |
| vignettes, `inst/`, `man/`, tests | no copy of a changed fact |

**Private text:** the added lines, logs included, were searched for home and scratch paths, host names, private repository names and URLs, network addresses, ports, emails and credentials. None found. The two issue references added are to a public repository.

## Findings

- **[severity: fragile]** research/review_grades.md:39-40 — the page gives the wrong reason for westslope cutthroat rearing having no grades. "So are westslope cutthroat rearing's, for the same reason: its rule rests on six groups, too few to call it tuned" puts the group count after the colon, as the reason. The reason is coho's: the curve predicts groups it has not seen no better than no rule does (held-out 1,546.1 against 1,430.4 for no rule, `research/habitat_thresholds_tuned.md`:125; `grade_withheld` TRUE in `data/tune/WCT_rear_grades_record.csv`). The group count sets the status, `underpowered`, and withholds nothing: in `.knw_review_keys()` an underpowered key whose curve passed would be graded. A reader would expect grades once more groups are sampled, whatever the curve does. This is round 1's first finding again, fixed in the script's header and restated here; NEWS.md has it right. Ending the sentence at "for the same reason", with the six groups in a sentence of their own about the status, fixes it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

Nothing else false was found.
