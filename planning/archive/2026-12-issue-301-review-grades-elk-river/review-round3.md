## Checklist read

- code-check-python.md: in full (no Python in the diff; nothing applies).
- code-check.md: the prose of all 14 headings under "Mechanisms" (table rows skipped), and "An ordered dispatch makes severity ordering load-bearing, and nothing enforces it", "An assertion that matches an interpolated value cannot see the claim around it", "Documentation Staleness". The other 22 headings by index line only.
- code-check-r.md: "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are", "A database driver's value is not a base R type — and it fails twice", "`match()` treats NA as a matchable VALUE, so two unknowns join to each other", "Base name shadowing in formal args", "A CTE used once can re-run for every outer row", "Postgres row order is never fixed unless the query fixes it, so a pick, a float sum and a presence check can each depend on it", "A `data-raw/` script must load the source tree, not the installed package", "`tolerance` in testthat is RELATIVE, so it pins a published figure far more loosely than it looks", "Tests that silently do not run", "`$` on a list partial-matches, so a longer sibling key answers for a missing one", "Rscript reads a script as it runs, so never edit a script while a run of it is in flight", "testthat counts an uncaught error under `error`, not `failed`", "A value compared as `::text` in SQL has PostgreSQL's spelling, not R's". The other headings by index line only.
- code-check-shell.md: headings only; the diff holds no shell.
- code-check-spatial.md: "FWA `upstream_route_measure` misses the next segment's start", "FWA main flow is not edge type 1000 alone". The other headings by title only.

index, diff and changed files read from file

## Clean

No issues found.

## The mechanism, and what was checked against it

Both of round 1's findings were a reason written from memory of the plan where the code or a tracked table holds the reason. So every reason and count the diff adds in a comment, a log line or a commit message was set beside what decides it:

- **"A fit on fewer than ten groups is called underpowered":** `R/tune_run.R:280` labels a fit by its groups with both outcomes against `power_wsg`, whose default is 10. The six fitted keys have 11 to 76 such groups, westslope cutthroat rearing has 6. True.
- **"the review draws five":** the default `WSG` holds five codes. True.
- **"So has westslope cutthroat rearing, for the same reason":** its grade record says `grade_withheld` TRUE, as coho's does, and no other record does; its held-out deviance is 1,546.1 against 1,430.4 for no rule. True.
- **"draws four tuned rules whole ... and one underpowered rule", "any other is refused", "sizes these groups by channel width and the tuned build by flow":** `.knw_review_keys()` run on `link`'s bundle files at `6c9a7d09` gives `published` for the rearing of bull trout, chinook, coho, steelhead and cutthroat and for nothing else; `default` sizes all five groups by `cw` and the tuned bundle all five by `mad`. True.
- **The comments on `.knw_review_moved()` and STAGE=published:** each clause matches an arm of the function, and the limits printed are its defaults.
- **The commit messages:** the body of the first is what the code does. Its title says "Grade a rule tuned on too few groups"; the rule gets a key row and segment rows, and its grades stay withheld. Do not carry that wording to the pull request or NEWS.

## What was run

- **STAGE=published's own lines, on the last set with the Elk River's published rows added for the three graded keys modelled there:** all 18 key and group pairs pass, and grayling's Elk River is the one named as having nothing to compare. This stands in for the coming build; its real Elk River grades were not there to compare.
- **0326's grading path on grayling in the Elk River (published minimal build):** nothing is walked, all 31,315 rows read `not_accessible`, and the log line for the group formats with no value missing. Cutthroat rearing's rows there all read `withheld`, with the columns' types right.
- **The full network's Elk River segments, on a standing build of `default`:** no two share a position and none lacks a measure, so the row maker's refusals do not fire on that group's shape.
- **tests/testthat/test-review_grade.R:** 180 expectations, 0 failed, 0 errors, 0 skipped.

## Where I looked for a failure on the coming run

- **The upload:** `knw_publish()` compares tables and schemas with the published manifest, not the parts, so a new part (cutthroat rearing) and a new config are accepted, and the column types are declared, so an all-missing grade column stays a double. The receipt declaration names no config, group or part.
- **The wrong set going up:** the gate asks for passes of this code and of this set's every part, and the last set's passes name other code.
- **Grayling's access:** the pass needs it closed in the new build too. `link`'s grayling lift needs two grayling records since 1990 above a barrier; the group holds one, from before 1990. If the build opens a segment all the same, STAGE=published stops, which is what it is for.
- **Not testable yet:** the schema `fresh_default_tuned_review` does not exist, so what it logs, and the build check on it, were read and not run. STAGE=export needs `link`'s export of that config uploaded first.
- **Private text:** the added lines were searched for addresses, emails, absolute paths, credentials, host names and disk sizes; nothing found.
