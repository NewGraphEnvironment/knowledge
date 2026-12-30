## Checklist read

- code-check-python.md: in full (the diff holds no Python).
- code-check-r.md: 27 headings, 115 not read: "Moving prose into a code chunk...", "A `data-raw/` script must load the source tree...", "Regenerated binaries churn git...", "Tests that silently do not run", "A `skip_if_not()` skips only its own...", "A duplicate knitr chunk label...", "`$` on a list partial-matches...", "`identical()` on two reader results...", "Under `R CMD check`, tests run from a temp dir...", "`paste()` with a zero-length argument...", "CSV whitespace...", "`sort()` and `order()` collate...", "`kable()` with no `format`...", "`stats::aggregate()`...", "`match()` treats NA...", "`expect_false(identical(x, y))`...", "`tolerance` in testthat is RELATIVE...", "`[[` on a named ATOMIC vector...", "`data.frame()` recycles a scalar...", "`summarise()` and `mutate()` evaluate in order...", "Inside a dplyr verb, a column named like a local variable wins", "`system2(stdout = TRUE)` warns...", "`c(name = x)` keeps `x`'s own name...", "`ifelse()` with an all-NA test...", "knitr and pandoc rewrite a caption...", "`vapply(..., USE.NAMES = FALSE)`...", "A scalar helper called from `glue()` or `mutate()`...". Long lines and the tail of the longest sections were cut at the reader's limit.
- code-check-shell.md and code-check-spatial.md: the changed code runs no shell and no spatial operation (79 and 103 headings not read).
- code-check.md: the prose of all 14 H3s under Mechanisms, table rows skipped (a few lines cut at 900 characters), with "Documentation Staleness" and "An assertion that matches an interpolated value cannot see the claim around it"; the other 23 headings not read.
- index, diff and changed files read from file

## Enumeration

Counts were derived again from `data/fdis/derived` (md5s equal to the summary's `evidence_md5`) through `.tune_base()` and `.tune_population()`: 1,809 usable visits, 577 with a catch, 14 groups; 1,238 scored, 577, six groups; by class 470/279, 208/96, 243/93, 269/97, 43/11, 3/1, 2/0; above 8.49 %, 317 and 109, by group BULL 28/23, ELKR 69/25, KETL 49/1, KOTL 102/40, KOTR 49/17, SMAR 20/3. Both articles were rendered from the source tree into a scratch directory, and the rendered sentences were read. "New" marks what changed since round 2's fixes; the rest keep round 3's verdict only where its row was re-read and supports it, or where a number above gives it again.

### A. Sentences, captions, headings, list items and comments (60)

| # | where | claim, and its population | source read | verdict |
|---|---|---|---|---|
| 1 | outcomes, The answer | the choosing beat `link` for all but three of the seven tuned keys | `outcomes` nested scores | holds |
| 2 | outcomes, The answer | records from 6 groups show cutthroat on streams steeper than `link`'s limit | counts by group | holds |
| 3 | outcomes, The answer | they do not show how steep the limit should be | close calls by limit | holds |
| 4 | outcomes, The answer | the other 15 species and stages have none | `outcomes` status | holds |
| 5 | outcomes, cutthroat | flow for width, 8.49 to 25 %, 18 % more habitat | summary, comparison (18.45) | holds |
| 6 | outcomes:315 | cutthroat use streams steeper than the limit | 109 catches in six groups | holds |
| 7 | outcomes:315-316 | "the 6 watershed groups where the species was both caught and missed" | every in-range stream-line visit of a size the tuning takes, barrier column ignored | **wrong as stated**: 13 groups; six is the count after the visits above barriers are dropped (finding 1) |
| 8 | outcomes:316-318, new | crews caught it on 109 of the 317 visits the tuning scores on segments `link` maps as steeper than 8.49 % | counts above | holds |
| 9 | outcomes:318 | every one of the groups, in the Kettle River only once | the same, over the scored visits | holds now |
| 10 | caption | visits and catches by the segment's slope as `link` maps it, in the 6 groups | `by_group` | holds, read with 12 |
| 11 | headings and rows | slope, visits, with cutthroat, share; seven classes | counts above | holds; shares 59, 46, 38, 36, 26 % |
| 12 | outcomes | the table counts the visits the tuning scores, less those it found above a barrier; the link lists every step | `.tune_population()`, `#lost` | holds |
| 13 | outcomes | shares not corrected for effort; none under ten visits | chunk `wct-slope` | holds |
| 14 | outcomes | the share falls as streams steepen (classes with a share) | as 11 | holds |
| 15 | outcomes | partly because of where crews went | each group's gentle rate over its steep visits gives 42 %, between 51 % and 34 % | holds |
| 16 | outcomes | Elk River: catches common, 48 % of gentler visits, 22 % of steeper | 329 of 514; 445 of 921; 69 of 317 | holds |
| 17 | outcomes | much lower in two groups, about the same or higher in four | by group | holds |
| 18 | outcomes | the records do not show where the limit belongs | as 3 | holds |
| 19 | outcomes | 104 close calls at 4, 13, 15, 20, 25 and 30 %, none `link`'s | tune table: 8, 32, 7, 21, 24, 12 | holds |
| 20 | outcomes | at the flow floor 25 % scores 1.1 better than 20 %, of about 1,392 | 1,391.7 and 1,392.9 | holds |
| 21 | outcomes | that rests on 3 visits, 1 with a catch | 1,049 less 1,046; class 6 | holds |
| 22 | outcomes | `link` reads over 20 % as a barrier unless records of the species, or confirmed habitat, lie above | `parameters_fresh.csv` and `lnk_barrier_overrides()` at 193cb8aa: 0.2, one record, `WCT`, any date | holds |
| 23 | outcomes | the tuning leaves out sites it finds above a barrier, so few steep visits is not few fish | `.tune_population()` | holds |
| 24 | outcomes | a later check let those sites in where the barrier opens without the site's own survey | `research/access_gate.md`, `wct_gate.csv` | holds |
| 25 | outcomes | usable catches 577 to 1,121, groups 6 to 13 | `wct_readings.csv` | holds |
| 26 | outcomes, shortened | the tuned definition still a close call, `link`'s still not, the limit still not settled | `wct_readings.csv`, `wct_rules.csv`; 4 to 30 % | holds |
| 27 | outcomes, joined | this checks the published result, which rests on the 6 groups | `wct_tune_run.csv` | holds; "This" now follows the check's result and still reads |
| 28 | outcomes | four checks point against it | `checks_away`, less `power` | holds |
| 29 | bullet 1 | the choosing did not beat `link`'s; the check did not fully hold its test data out | 1,452.0 against 1,428.8; `#bayes`; NEWS 0.18.0 | holds |
| 30 | bullet 2 | no grade: the model predicts left-out groups no better than no definition | 1,546.1 against 1,430.4 | holds |
| 31 | bullet 3 | catch rate lower outside than `link`'s, and lower inside | 98 of 494 against 284 of 1,177; 1,199 of 3,897 against 1,013 of 3,214 | holds |
| 32 | bullet 4 | `bcfishobs` observations not more frequent per km | 1.47 against 1.54, interval below 0 | holds |
| 33 | outcomes | much steeper than the program's reaches | 25 against 2 to 4 % | holds |
| 34 | outcomes | under 10 groups a choice is labelled underpowered; a cutoff we set | `power_wsg`, source `convention` | holds |
| 35 | outcomes | `default_tuned` keeps `default`'s definition | threshold files at 193cb8aa: the same row | holds |
| 36 | method:190-192 | 6,100 to 8,400 definitions for each of 6 species and stages scored on at least 10 groups | `picks`, `groups_both` 11 to 76 | holds |
| 37 | method:192-193 | a group can be scored where the evidence was found at some sites and not at others | as 7 | **incomplete**: by this rule cutthroat has 13 groups, not the 6 the next sentence gives (finding 1) |
| 38 | method | the 10 is a cutoff we set, not calculated | `settings.csv` | holds |
| 39 | method | cutthroat could be scored on 6, chosen the same way; the section link; that makes 7 | summary; the anchor is in the page | holds |
| 40 | NEWS.md:3 | the articles say what six groups show, where they had said not to be trusted | diff | holds |
| 41 | NEWS.md:3, new | caught on 109 of the 317 visits the tuning scores on segments steeper than 8.49 %, in all six groups | counts above | holds |
| 42 | NEWS.md:3 | limits of 4 % and of 13 to 30 % score alike; the records do not show where the limit belongs | as 19 | holds |
| 43 | NEWS.md:3, new | 25 and 20 % are parted by three visits | as 21 | holds |
| 44 | NEWS.md:3 | #131's check, four checks, ten a working cutoff; no definition, km or grade changes | the branch touches nothing under `data/`, `R/`, `inst/method/` | holds |
| 45 | CLAUDE.md:118 | what `wct_slope` holds, and when the readings go | script, chunk | holds |
| 46 | vignette_method.R:42-43, new | `access_gate_tune.R` writes three of the files, `access_gate_build.R` writes `wct_gate.csv`, read for its md5 only | both scripts; the four uses of `f_gate` | holds |
| 47 | vignette_method.R:52-55, new | what `wct_slope` holds, the readings or NULL | the bundle: `by_group`, `limits`, `close_calls`, `access`, `gate` | holds |
| 48 | vignette_method.R:571-575 | the section's opening comment | code below it | holds; "let in" is where a barrier opens, as 24 says |
| 49 | vignette_method.R, class, population, floor and token comments (4) | a class that straddled a limit; the pick's floor and near-a-river part; the readings' token; the classes' edge | code | holds |
| 50 | vignette_method.R:613-614, new | the paragraph is gone until the two scripts are rerun, build first | both scripts' own stops | order holds; **the rerun stops after the promotion it names** (finding 2) |
| 51 | chunk `wct-data`, 3 comments | what `w` is; an empty condition passes; the paragraph goes with the readings | code; the bundle with no readings renders | holds |
| 52 | chunk `wct-guard`, bullets comment | four bullets, the group count apart | `checks_away` | holds |
| 53 | chunk `wct-guard`, new | the fault is the published run's own, fixed in 0.18.0; a retune moves this score | NEWS 0.18.0; #131's `drop` reading, today's code on the same evidence: 1,419.3 | holds |
| 54 | chunk `wct-guard`, "much steeper" | at least twice the reaches' top | 25 against 4 | holds |
| 55 | chunk `wct-guard`, the records' comments (4) | a catch in every group; the falling share; the two margins; Elk River | counts above | holds |
| 56 | chunk `wct-guard`, the open-question comments (3) | the best at its floor; both sides of `link`'s limit; one record lifts a barrier | as 19 to 22 | holds |
| 57 | chunk `wct-guard`, readings comment | still not settled | as 26 | holds; the comment on the missed class is gone with its test |
| 58 | test, 3 comments | the section reads the bundle; the floor's rows; the readings, or none | test body | holds |
| 59 | findings.md:95-98, new | five scored visits at a barrier's foot, 0 to 5 m from their segment's start: two, two (the one catch) and one by class; no barrier below | `visits_link.csv`, `wct_gate.csv` | holds: offsets 0, 3, 1, 0, 5; four `blocked`, one lifted |
| 60 | findings.md:99-100, new | 1,195 stream-line visits over 8.49 % in the six groups, 206 with a catch, 870 above a barrier | `visits_link.csv` by edge type | holds |

### B. Guards changed since round 3 (6)

Run on a changed bundle with the article's own chunks; the unchanged bundle passes.

| # | condition | can it fail, on what | does it cover its sentence |
|---|---|---|---|
| 1 | the published nested score, within 0.0005 of 1,451.9798 | yes: 1,440 stops here; 1,419.3 and NA stop earlier, at the list of keys the choosing did not beat | yes: a rescoring on today's code gives another score, and the sentence then has to go |
| 2 | the four conditions kept on the readings | yes: rows reversed, the pick out, the region moved, no rows | yes; both conditions on the missed class went with their sentence |
| 3 | the columns required of the readings, without `missed_barrier` | yes, on no rows | yes: every column the paragraph and guard read is in the list |
| 4 | script: the token of evidence, run and gate md5 (its use of the gate table is now that alone) | yes | yes |
| 5 | test: readings equal the tracked table's, or none | yes | yes; nothing still names `missed_barrier` |
| 6 | the six groups: `nrow(over)` equals `groups_both` (unchanged; re-read for row 7) | yes | **no**: both sides are counted after the barrier step, so it cannot see that 13 groups had a catch and a miss (finding 1) |

### C. Copies of the facts the fixes changed (4)

| # | fact | copies read | verdict |
|---|---|---|---|
| 1 | visits above a barrier the tuning had missed | whole repository outside the archive and logs | gone; only the review records and findings.md, which says it was wrong, hold it |
| 2 | 109 of 317 | outcomes, NEWS, findings.md (under "the published run's visits"), task_plan.md | **task_plan.md:4-5 keeps the old sentence** (finding 3) |
| 3 | which script writes the gate table | script header, `research/access_gate.md`, both scripts' headers | agree |
| 4 | the nested check's fault | outcomes, `#bayes`, the Bayesian-practice article, findings.md | agree |

### D. Code

- Every md5 in `meta$md5` matches its file (87), and `data-raw/vignette_method.R` has not changed since the commit the bundle names.
- `test-vignette-data.R`: 385 expectations, no failure or error, two skips for opt-in or absent inputs. Both articles render. The whole suite, pkgdown and `R CMD check` were not run.

## Findings

- **[severity: bug]** vignettes/tuning-outcomes.Rmd:315-316 and vignettes/tuning-method.Rmd:192-193 — "In the 6 watershed groups where the species was both caught and missed" is true only of the visits left after the tuning drops those above a barrier. Over the stream-line visits in the species' range and of a size the tuning takes, crews both caught and missed cutthroat in 13 groups: the six, and CLRH, COLR, DUNC, KHOR, LARL, REVL and SLOC. The methodology article has the same gap: "It can score a group where the evidence it looks for ... was found at some sites and not at others" gives 13 for cutthroat, and the next sentence says 6. The outcomes article partly answers itself three paragraphs later (6 to 13 groups once such sites are let in), but only while that paragraph is in the bundle. This lies inside earlier fixes: round 3's moved the visits to "the visits the tuning scores" and left the groups on the wider wording, and the methodology sentence was round 2's. The guard compares two counts both taken after the barrier step, so it agrees by construction. Say "In the 6 watershed groups the tuning could score, crews caught it on 109 of the 317 visits it scores ..." and, in the methodology article, "was found at some of the sites it uses and not at others". No number changes.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** data-raw/vignette_method.R:613-614 — the comment says a promotion drops the paragraph "until data-raw/access_gate_build.R and then data-raw/access_gate_tune.R are rerun". After a promotion onto new evidence the first stops at its typed md5 of the published build's match table (`access_gate_build.R:95`), and after a retune that moves the nested score the second stops at its typed scores of the 2026-12-20 rescoring (`access_gate_tune.R`, `nested_published`). Both stops are loud, so nothing wrong is published, but the remedy as written does not bring the paragraph back. This lies inside round 3's fix (c), which put the scripts in order. Say that both hold values typed from the published run, to be updated first.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** planning/active/task_plan.md:4-5 — "westslope cutthroat were caught on 109 of 317 visits to stream segments steeper than `link`'s `default` limit of 8.49 %, in all six watershed groups with both outcomes" is the sentence round 3 found false and corrected in the article and NEWS; findings.md now gives 1,195 such visits, 206 with a catch. The plan goes to the public archive with it. Say "of the 317 visits the tuning scores".
  - **Rule:** code-check.md "Documentation Staleness"

## Checked and not findings

- Private text: the diff's added lines were searched for home and temp paths, machine names, addresses, ports, database service entries, session links and credentials, and the public sweep's tree and commit modes were run; nothing in the branch's own text.
- The steelhead section's "11 watershed groups where steelhead were both caught and missed" has the same shape as finding 1. The branch did not write it, so it is noted only.
