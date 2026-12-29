## Checklist read

- code-check-python.md: in full (no Python in the diff; nothing applies).
- code-check.md: the prose of all 14 headings under "Mechanisms" (table rows skipped, the longest paragraphs cut by my pager), and "An ordered dispatch makes severity ordering load-bearing, and nothing enforces it", "An assertion that matches an interpolated value cannot see the claim around it", "Documentation Staleness". The other headings by index line only.
- code-check-r.md: "Tests that silently do not run", "testthat counts an uncaught error under `error`, not `failed`", "A database driver's value is not a base R type — and it fails twice", "`match()` treats NA as a matchable VALUE, so two unknowns join to each other", "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are", "A CTE used once can re-run for every outer row", "Base name shadowing in formal args", "`$` on a list partial-matches, so a longer sibling key answers for a missing one", "`tolerance` in testthat is RELATIVE, so it pins a published figure far more loosely than it looks", "Rscript reads a script as it runs, so never edit a script while a run of it is in flight", "Postgres row order is never fixed unless the query fixes it, so a pick, a float sum and a presence check can each depend on it". The other headings by index line only.
- code-check-shell.md: headings only; the diff holds no shell.
- code-check-spatial.md: "FWA `upstream_route_measure` misses the next segment's start". The other headings by title only.

index, diff and changed files read from file

## Clean

No issues found. Neither comment round 1 changed is hit again: both now agree with the code and the tracked tables (`power_wsg` is 10; cutthroat rearing's grade record says `grade_withheld` TRUE).

## Where I looked

- **Other callers:** `.knw_review_keys()` and `.knw_review_moved()` are called only by scripts/0326-review-grade.R, data-raw/review_grade_check.R and the tests. `WCT_rear` is the only underpowered key in data/thresholds.csv, and it has all four components, so the new branch never meets a key without a published rule.
- **`link`'s side:** its review build requires a status and a `drawn` for each key and restricts neither to a pairing, so underpowered with `published` passes; its contract gives the same reason for cutthroat's missing grades.
- **STAGE=known:** nothing it reads or decides changed. Its groups and schema are its own, not 0326's defaults. Read, not run.
- **STAGE=export and STAGE=readback:** both take the config, keys, groups and files from the set and its manifest, so a new config, a fifth group and a new part (cutthroat rearing, all ungraded, as coho rearing already is) need no change. STAGE=export needs `link`'s export of the new config uploaded first, and stops without it.
- **The upload guard:** a pass is still written only after every `fail()`, still names the code and the set, and both scripts and `R/` are in the code token, so the passes of the last set do not open an upload by this code. A group passed as "none accessible" is still held by STAGE=export, row for row and by the accessible flag.
- **`.knw_review_moved()` on edges the tests leave out:** a mean difference of exactly 0.1 passes; accessible in both with nothing graded on either side fails; no rows gives no verdicts, and STAGE=published stops before that on a key with no rows.
- **0326 on a species with nothing accessible in one of its groups:** those segments are not walked, read `not_accessible`, and the per-group log line prints "-" for its means.
- **Documentation:** CLAUDE.md, scripts/README.md, research/README.md, inst/receipt/review_grade.yaml and NEWS.md say nothing the new defaults or behaviour make false. research/review_grades.md describes the set now uploaded and stays true until it is replaced. When it is revised, its reason for not tuning again ("needs five groups with fish and without, and there are four") must go the way of the header's, and so must "`link` models cutthroat in none of the four groups".
- **Database, read only:** all 31,315 of the Elk River's segments in the published minimal build are closed to grayling. The default schema 0326 now names did not exist when this was read, so no build was tested.
- **Tests:** test-review_grade.R 180 expectations and test-receipt.R 121, with 0 failed and 0 errors; no test in the first was skipped.
- **Private text:** the added lines were searched for hosts, addresses, credentials, absolute paths and mentions of people; nothing found.
