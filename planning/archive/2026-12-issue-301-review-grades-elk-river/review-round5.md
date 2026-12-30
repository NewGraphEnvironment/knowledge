# Code-check round 5: the branch with main merged in (an enumeration round)

## Checklist read

- code-check-python.md: in full (no Python in the diff; nothing applies).
- code-check.md: the prose of all 14 headings under "Mechanisms" (table rows skipped; paragraphs over 900 characters cut there), and "Documentation Staleness", "An ordered dispatch makes severity ordering load-bearing, and nothing enforces it", "An assertion that matches an interpolated value cannot see the claim around it", "Do not edit files a long test run is reading". The other 21 headings by index line only.
- code-check-r.md, the opening 2,600 characters of each: "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are", "A database driver's value is not a base R type — and it fails twice", "`match()` treats NA as a matchable VALUE, so two unknowns join to each other", "Base name shadowing in formal args", "A CTE used once can re-run for every outer row", "Postgres row order is never fixed unless the query fixes it, so a pick, a float sum and a presence check can each depend on it", "A `data-raw/` script must load the source tree, not the installed package", "`tolerance` in testthat is RELATIVE, so it pins a published figure far more loosely than it looks", "Tests that silently do not run", "`$` on a list partial-matches, so a longer sibling key answers for a missing one", "Rscript reads a script as it runs, so never edit a script while a run of it is in flight", "testthat counts an uncaught error under `error`, not `failed`". The other headings by index line only.
- code-check-shell.md: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's". The others by title; the diff holds no shell.
- code-check-spatial.md: "FWA `upstream_route_measure` misses the next segment's start". The others by title.

index, diff and changed files read from file

## Clean

No issues found.

**No finding is in the hand resolution of NEWS.md.** It is right: the file is this branch's first four lines followed by `origin/main`'s NEWS.md, byte for byte. Each side's bullet appears once, this branch's under the development heading and the base's under 0.24.0, with no conflict marker left. The heading's form is the one main used before.

None of the three passages earlier rounds changed is hit again. All three now agree with the code and the tracked tables.

## How the merged base meets the branch

- **Files both sides changed:** CLAUDE.md, NEWS.md and research/README.md. For every file the branch changes, its added and removed lines against the new base are the ones it had against the old base, so the merge dropped and doubled nothing.
- **Functions:** of R's existing files the base changed `R/tune_run.R` alone. The review grading calls nothing in it. The new `gate` argument comes last and defaults to `NULL`. No function is defined twice across `R/`.
- **The reasons the branch states still stand in the merged code:** `power_wsg` is 10 and `min_wsg` 5; `grade_withheld` is still set where the curve's held-out deviance is no lower than no rule's.
- **Line numbers:** outside `planning/archive/`, only `research/bayesian_alignment.md` cites lines of `R/tune_run.R`, and the base moved them to 307, 333 and 343, which hold what they name. Round 1's and round 3's records cite two lines as they stood before the merge; they are dated records.
- **Two accounts of cutthroat:** `research/access_gate.md` and 0.24.0's entry give six groups and 577 catches today, ten groups for power, and grades withheld because the curve does worse than no definition. The branch says the same.
- **The upload guard:** `.knw_review_reads` holds `R`, `DESCRIPTION` and `NAMESPACE`, which the base changed, so the passes of the uploaded set do not open an upload by the merged code. That is the design. The page names the commit the set was made at, `a6166ceb`, which stays true.

## Enumeration

**The mechanism:** a reason or a count written from memory of the plan, where the code or a tracked table holds it. The set below is every sentence the diff wrote or changed, grouped by passage, and each copy of a changed fact elsewhere in the tree. Nothing was chosen by a word search.

Measured from: the two logs of 2026-12-29 and those of 2026-12-26 and 2026-12-28, the set on disk (1,055,999 rows, summed again), the published grade tables (every key and group compared again, unrounded), the grade records and summaries, `data/thresholds.csv`, `link`'s configs at `ca2a9ba1` and its tracked evidence for this set, and one read-only query of the build.

| # | place | claim | verdict |
|---:|---|---|---|
| 1 | NEWS.md, development entry | fifth group; `link` models cutthroat there | true: key table, groups `ELKR` |
| 2 | same | 4,308 and 3,221 km | true: 4,307.6 and 3,220.5 |
| 3 | same | no mean moves by more than 0.016 | true unrounded: the largest is 0.0155 (steelhead, Bulkley) |
| 4 | same | 902,391 rows of the first four groups unchanged | count true; `link`'s verdict file finds the four groups' rows equal in every column |
| 5 | same | six groups; withheld because the curve predicts no better than no rule | true: `groups_both` 6; 1,546.05 against 1,430.36; `grade_withheld` TRUE |
| 6 | same | 0326 now takes such a rule, and a group where a species reaches nothing | true end to end (see the note below) |
| 7 | same | no published definition or grade changes | true: no file under `data/` in the diff |
| 8 | CLAUDE.md, the review-grades section | "a few groups" read on another scale | true |
| 9 | same | four rules in full; the review config draws cutthroat rearing's too, underpowered, withheld | true: key table |
| 10 | same | uploaded 2026-12-29, five groups | true: log, readback on 10 files |
| 11 | research/README.md, the page's row | five groups; 0.016 | true |
| 12 | scripts/README.md, 0326 | default schema and groups | true: equal to the script's |
| 13 | R/review_grade.R, comment on the underpowered branch | tuned on too few groups to be adopted; whole, or `default` | true: the two arms, anything else stops |
| 14 | R/review_grade.R, comment on `.knw_review_moved()` | the limits, the two words for a group, a missing value fails | true: each clause is an arm; a count that is missing stops |
| 15 | data-raw/review_grade_check.R, header | nothing accessible in either passes and is named; in one alone fails | true |
| 16 | same, log and failure strings | 0.1 and 10 %; "nothing to compare" | true: the function's defaults |
| 17 | scripts/0326-review-grade.R, "not a new tuning" | under ten groups is underpowered; the review draws five | true |
| 18 | same, "the published scale" | a few groups would set another | true |
| 19 | same, "every segment is kept" | cutthroat's grades withheld for coho's reason | true: 4,583.4 against 4,416.8 for coho, and row 5 |
| 20 | same, "the key table" | four tuned rules whole and one underpowered; others refused; `default` by width, the build by flow | true: key table; both method tables, all five groups |
| 21 | same, RUN and defaults | config, schema, groups | true: equal to the code |
| 22 | tests, test names and comments | an underpowered key draws one of two rules; `link`'s bundle has the tuned gradient and no upper flow | true: 0.25 and 9999 at `ca2a9ba1` |
| 23 | tests, comments on the group-by-group test | each case named | true: 180 expectations, 0 failed, 0 errors, 0 skipped |
| 24 | research/review_grades.md 3-6 | date, commit, logs, third set, uploaded and read back | true |
| 25 | same, 8-11 | five groups, five species and stages, 66,344 km, 0.016 | true: 66,344.3 |
| 26 | same, 30-33 | config, run, `link` commit, slope source, made for the map alone | true: log; the config's own description |
| 27 | same, 34-35 | nothing tuned again: five groups are too few to tune on | true as a judgement (see the note below) |
| 28 | same, 38-40 | coho and cutthroat withheld for one reason; six groups a separate fact | true: rows 5 and 19 |
| 29 | same, 40-43 | every reason a grade is missing; no segment lacks a slope; the width rules lack most sizes | true |
| 30 | same, the first table | 17 rows, 119 figures | all equal the log |
| 31 | same, 65-66 | grayling in the Elk River: 12,487 km, all above a natural barrier, none graded or drawn | true: all 38,402 segments closed with a barrier downstream |
| 32 | same, 68-69 | rearing grades higher on the lines, spawning the other way | true in every row |
| 33 | same, the second table | 17 rows, 68 figures | all equal the check log |
| 34 | same, 96-97 | nothing accessible there in the published network either | true: 0 of 31,315 |
| 35 | same, 106-118 | five rules in full; the seven-row table | true: key table |
| 36 | same, 120-122 | seven others on `default`'s limits; sockeye rearing in lakes alone | true: 7 keys |
| 37 | same, 124-126 | cutthroat in the Elk River alone; 2,515 against 2,049 km; the other configs keep `default`'s limits | true: 2,514.9 and 2,049.3; every other config with a table of its own has `default`'s cutthroat limits |
| 38 | same, 130-131 | the third set adds 153,608 rows | true: four keys of 38,402 |
| 39 | same, 133-143 | the second set's story, and km before and since | true: 3,465, 4,370 and 3,646 from the first log; 3,719.9, 4,734.7 and 4,007.7 now |
| 40 | same, 152-153 | spawning's grades higher off the lines in all five groups | true |
| 41 | same, 157-159 | upper bounds over the first four groups | true: 175.0, 105.8, 91.3 and 35.9 km in `link`'s table |
| 42 | same, 165-170 | seven files; seven keys with a status in the key table alone | true |
| 43 | the archive README | no plan here, it is `link`'s; the rounds are beside it | true |
| 44 | review-round1 to review-round4 | what each round measured | dated records; the figures checked again (76 groups for bull trout rearing, 15 and 18 pairs, 180 expectations, the deviances, `link`'s bounds) hold |
| 45 | NEWS.md, released entries on the first two sets | four groups, 58,816 km | true then, dated |
| 46 | planning/backlog.md 437 | the first map's four groups | dated; true |
| 47 | research/large_rivers.md, data-raw/grade_reference.R, inst/receipt/review_grade.yaml | the map, a few groups | true; none counts the groups |
| 48 | research/access_gate.md, research/westslope_cutthroat_rearing_tuned.md, research/habitat_thresholds_tuned.md, research/tuning/README.md, vignettes/tuning-outcomes.Rmd | cutthroat's status, groups and withheld grades | agree with rows 5 and 28 |

**Total: 48 passages and copies, none false.** 187 table figures were compared by script, with no mismatch.

### Two sentences read closely and not raised

- **Row 27.** The scorer would fit on five groups (its floor is five), and `data/tune/BT_rear_groups.csv` lists all five of these for bull trout rearing. The sentence is a judgement, that a fit so small is not one to adopt, and it agrees with the sentence below it on six groups. The script's header gives the exact reason, under ten is underpowered.
- **Row 6.** The grading code of 0326 did not change for a group with nothing accessible. What changed is the check whose pass an upload by 0326 needs: before, it failed such a group with no stretch in common. So 0326 could not have uploaded this set before, and can now.

**Private text:** the added lines, logs included, were searched for home and scratch paths, host names, network addresses and ports, emails, credentials and issue references. None found, bar references to issues in public repositories.
