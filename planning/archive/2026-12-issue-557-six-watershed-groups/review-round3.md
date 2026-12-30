## Checklist read

- code-check-python.md: in full (the diff holds no Python).
- code-check-r.md: 27 headings, 115 not read: "Moving prose into a code chunk...", "A `data-raw/` script must load the source tree...", "Regenerated binaries churn git...", "Tests that silently do not run", "A `skip_if_not()` skips only its own...", "A duplicate knitr chunk label...", "`$` on a list partial-matches...", "`identical()` on two reader results...", "Under `R CMD check`, tests run from a temp dir...", "`paste()` with a zero-length argument...", "CSV whitespace...", "`sort()` and `order()` collate...", "`kable()` with no `format`...", "`stats::aggregate()`...", "`match()` treats NA...", "`expect_false(identical(x, y))`...", "`tolerance` in testthat is RELATIVE...", "`[[` on a named ATOMIC vector...", "`data.frame()` recycles a scalar...", "`summarise()` and `mutate()` evaluate in order...", "Inside a dplyr verb, a column named like a local variable wins", "`system2(stdout = TRUE)` warns...", "`c(name = x)` keeps `x`'s own name...", "`ifelse()` with an all-NA test...", "knitr and pandoc rewrite a caption...", "`vapply(..., USE.NAMES = FALSE)`...", "A scalar helper called from `glue()` or `mutate()`...". A few long lines and the longest section were cut at the reader's limit.
- code-check-shell.md: index only, no heading names something this diff uses (79 sections not read).
- code-check-spatial.md: index only, no heading names something this diff uses (103 sections not read).
- code-check.md: the prose of all 14 H3s under Mechanisms, table rows skipped, and "Documentation Staleness" and "An assertion that matches an interpolated value cannot see the claim around it"; the other 23 headings not read.
- index, diff and changed files read from file

## Enumeration

Counts were re-derived from `data/fdis/derived` (md5s equal to the summary's `evidence_md5`) through `.tune_base()` and `.tune_population()`: 1,238 visits, 577 with a catch, six groups; by class 470/279, 208/96, 243/93, 269/97, 43/11, 3/1, 2/0. Both articles were rendered from the source tree into a scratch directory, and the sentences below are the rendered ones.

### A. Sentences, captions, headings and comments (49)

| # | where | claim, and its population | source read | verdict |
|---|---|---|---|---|
| 1 | outcomes, The answer | the choosing beat `link` for all but three keys (the seven tuned) | `outcomes` honest scores | holds |
| 2 | outcomes, The answer | records from 6 groups show cutthroat on streams steeper than `link`'s limit | evidence by group | holds |
| 3 | outcomes, The answer | they do not show how steep the limit should be | tune table, close calls by limit | holds |
| 4 | outcomes, The answer | the other 15 species and stages have none | `outcomes` status | holds |
| 5 | outcomes, cutthroat | flow for width, 8.49 to 25 %, 18 % more habitat | summary, comparison | holds |
| 6 | outcomes:318 | cutthroat use streams steeper than the limit | 109 catches, six groups | holds |
| 7 | outcomes:318-321 | in the six groups, crews caught it on 109 of 317 visits to segments steeper than 8.49 % (every such visit, as written) | evidence, all stream-line visits | **wrong as stated**: 317 are the scored visits; crews made 1,195 there, 206 with a catch (finding 2) |
| 8 | outcomes:321 | every one of the groups, in the Kettle River only once | the same | **wrong as stated**: once among scored visits, 7 of 214 over all (finding 2) |
| 9 | caption | visits and catches by the segment's slope as `link` maps it, six groups | `by_group` | holds, read with 11 |
| 10 | headings and rows | slope, visits, with cutthroat, share; seven classes | re-derived counts | holds; the shares round correctly |
| 11 | outcomes:339 | the table counts the visits the tuning scores, less those it found above a barrier; link to every step | `.tune_population()`, `#lost` | holds; `#lost` lists every step |
| 12 | outcomes | shares not corrected for effort; none under ten visits | chunk `wct-slope` | holds |
| 13 | outcomes | the share falls as streams steepen (classes with a share) | 59, 46, 38, 36, 26 % | holds |
| 14 | outcomes | partly because of where crews went | each group's gentle rate over its steep visits gives 42 %, against 51 % and 34 % | holds |
| 15 | outcomes | Elk River: catches common, 48 % of gentler visits, 22 % of steeper | 329 of 514; 0.483, 0.218 | holds |
| 16 | outcomes | much lower in two groups, about the same or higher in four | gaps -32, -50; +5, 0, +5, 0 points | holds |
| 17 | outcomes | the records do not show where the limit belongs | as 3 | holds |
| 18 | outcomes | 104 close calls, limits 4, 13, 15, 20, 25, 30 %, none `link`'s | tune table: 8, 32, 7, 21, 24, 12; none at 0.0849 | holds |
| 19 | outcomes | at the flow floor 25 % scores 1.1 better than 20 %, of about 1,392 | 1,391.7 and 1,392.9 | holds |
| 20 | outcomes | that rests on 3 visits, 1 with a catch | `n_in` 1,049 less 1,046; class 6 | holds |
| 21 | outcomes | `link` reads over 20 % as a barrier unless records of the species, or confirmed habitat, lie above | `parameters_fresh.csv` and `lnk_barrier_overrides()` at 193cb8aa: 0.2, one record, `WCT` | holds |
| 22 | outcomes:353 | the tuning leaves out sites it finds above a barrier, so few steep visits is not few fish | `.tune_population()` | holds |
| 23 | outcomes:309 | a later check let those sites in where the barrier opens without the site's own survey | `knw_access_gate()`, `research/access_gate.md` | holds |
| 24 | outcomes | usable catches 577 to 1,121, groups 6 to 13 | `wct_readings.csv` | holds |
| 25 | outcomes | the tuned definition still a close call, `link`'s still not, the limit still not settled | `wct_rules.csv`; region 4 to 30 % | holds |
| 26 | outcomes:313-314 | the check found 5 of the table's visits above a barrier the tuning had missed, the only catch between 20 and 25 % among them | `wct_gate.csv`, `visits_link.csv`, #131's record | **wrong**: they are at a barrier's foot, below it (finding 1) |
| 27 | outcomes | this checks the published result, which rests on 6 groups | `wct_tune_run.csv` | holds |
| 28 | outcomes | four checks point against it | `checks_away`, less `power` | holds |
| 29 | bullet 1 | the choosing did not beat `link`'s; the check did not fully hold its test data out | 1,452.0 against 1,428.8; `#bayes` | holds |
| 30 | bullet 2 | no grade: the model predicts left-out groups no better than no definition | 1,546.1 against 1,430.4 | holds |
| 31 | bullet 3 | catch rate lower outside than `link`'s, and lower inside | 19.8 against 24.1 %; 30.8 against 31.5 % | holds |
| 32 | bullet 4 | `bcfishobs` observations not more frequent per km | lift 1.47 against 1.54, difference below 0 | holds |
| 33 | outcomes | much steeper than the program's reaches | 25 against 2 to 4 % | holds |
| 34 | outcomes | under 10 groups a choice is labelled underpowered; a cutoff we set | `power_wsg`, source `convention` | holds |
| 35 | outcomes | `default_tuned` keeps `default`'s definition | thresholds at 193cb8aa and v0.112.1: 1.5 m, 0.0849 in both | holds |
| 36 | method:190-192 | 6,100 to 8,400 definitions for each of 6 species and stages scored on at least 10 groups | `picks`, `groups_both` 11 to 76 | holds |
| 37 | method | a group can be scored where a catch, or spawner evidence, was found at some sites and not others | `knw_tune_run()` | holds for both stages |
| 38 | method | the 10 is a cutoff we set, not calculated | `settings.csv` | holds |
| 39 | method | cutthroat rearing scored on 6, chosen the same way; the section link; that makes 7 | summary; anchor present | holds |
| 40 | NEWS.md:3 | the articles say what six groups show, where they had said not to be trusted | diff | holds |
| 41 | NEWS.md:3 | caught on 109 of 317 visits to segments steeper than 8.49 %, in all six groups | as 7 | **wrong as stated** (finding 2); no table note stands beside it here |
| 42 | NEWS.md:3 | limits of 4 % and of 13 to 30 % score alike | grid values from 13 up: 13, 15, 20, 25, 30, all present | holds |
| 43 | NEWS.md:3 | 25 and 20 % parted by three visits, whose one catch lies above a barrier the tuning had missed | as 26 | three visits holds; **the barrier half is wrong** (finding 1) |
| 44 | NEWS.md:3 | #131's check, four checks, ten a working cutoff; no definition, km or grade changes | diff: nothing under `data/`, `R/`, `inst/method/` | holds |
| 45 | CLAUDE.md:118 | what `wct_slope` holds, and when the readings go | script and chunk | holds |
| 46 | vignette_method.R:42 | the four access-gate files are `access_gate_tune.R`'s | both scripts' headers | **wrong** for `wct_gate.csv`, which `access_gate_build.R` writes (finding 3) |
| 47 | vignette_method.R:51-54 | what `wct_slope` holds; the scored visits above a barrier the tuning missed | as 26 | **the last clause is wrong** (finding 1) |
| 48 | vignette_method.R:570-574, 611-613 | the section's comments; the paragraph is gone until `access_gate_tune.R` is rerun | `access_gate_tune.R:79-80` | first holds; **the remedy is incomplete** (finding 3) |
| 49 | vignette_method.R:632-633 | the filter misses a barrier with no watershed codes, and #131 counted those | #131's archive: cutthroat has none | **wrong** (finding 1) |

Copies elsewhere, read for each fact the diff changed: README.md, `inst/method/{checks,settings}.csv`, `research/tuning/`, `research/README.md`, `research/habitat_thresholds_tuned.md`, `research/access_gate.md`, the chinook and Bayesian-practice articles. None calls the choice untrusted, and none repeats finding 1. `research/access_gate.md` contradicts it. The older cutthroat write-up describes an earlier run, left alone by the plan.

### B. Guards (32 rows; tests that protect one claim share a row)

Each was read for its empty, NA and missing cases. The rows marked M were also run on a changed bundle (22 mutants of the bundle, with the article's own chunks).

| # | condition | protects (row in A) | can it fail; does it cover the set |
|---|---|---|---|
| 1 | each part is a data frame, has rows, columns and no NA (four tests) | every number | yes, M (missing, empty, NA) |
| 2 | `slope_to` present | 10, 20 | yes |
| 3 | flow for width; no near-a-river part (four tests) | 5 | yes |
| 4 | `lim_tuned > lim_link` | 5 | yes |
| 5 | `checks_away` is those five | 28 to 32, 34 | yes, M; not the test-data clause of 29 |
| 6 | `!higher_in`, `lower_out` | 31 | yes |
| 7 | `lim_tuned >= 8` | 33 | yes |
| 8 | six groups, each with a steep catch, Kettle River alone at one (three tests) | 2, 6, 7, 8 | yes, M; over scored visits only, the same narrow view as the sentences (finding 2) |
| 9 | the share falls class to class | 13 | yes, M |
| 10 | two groups under -25 points, four over -1, six in all (three tests) | 16 | yes; a NaN gap fails |
| 11 | Elk River over half caught; its shares over 2 to 1 (two tests) | 14, 15 | yes; an absent group is NA and stops |
| 12 | one row at each limit; the class between has rows and visits (four tests) | 19, 20 | yes, M |
| 13 | the pick is recommended and best at its floor (two tests) | 19 | yes |
| 14 | the difference in visits let in equals the class's | 20 | yes, M |
| 15 | close calls each side, none at `link`'s, more than two limits (four tests) | 3, 17, 18 | yes, M |
| 16 | one record lifts a barrier | 21 | yes, M; the species and habitat halves have no guard |
| 17 | the readings are drop and gate; the first has the published groups (two tests) | 24, 27 | yes |
| 18 | catches rise with the gate | 24 | yes; groups falling would pass (M), but the sentence prints both numbers and stays true |
| 19 | the pick in, `default` out, in both readings (two tests) | 25 | yes, M |
| 20 | the gated close calls span both limits (two tests) | 25 | yes, M |
| 21 | one catch in the class, in a row of `missed_barrier` (two tests) | 26 | yes, M (row gone, table empty). **It proves the visit is not `open`, not that it is above a barrier** (finding 1) |
| 22 | method: fitted keys are the picks; the one underpowered; seven tuned (three tests) | 36, 39 | yes |
| 23 | method: fitted at or over ten, cutthroat under, the rest not modelled, no rule or no response (three tests) | 36, 39 | yes; NA stops |
| 24 | script: one access limit; each limit a class edge | 10, 21 | yes; an NA limit stops |
| 25 | script: totals and groups equal the run's | 10 | yes; no `default` row stops |
| 26 | script: one row per limit at the floor | 19 | yes; no rows would pass here and stop at row 1 |
| 27 | script: the token (evidence, run, gate md5) | 23 to 26 | yes |
| 28 | script: the readings match the published population | 24 | yes |
| 29 | script: every scored visit has one of four reasons | 26 | a missing row stops; **`blocked` does not say a barrier lies below the visit** (finding 1) |
| 30 | test: complete, unique, catches within visits, totals, groups | 10 | yes |
| 31 | test: limits, scores, close calls equal the tune table's | 18, 19, 20 | yes |
| 32 | test: the readings, or none, by the same token | 24, 26 | yes for the readings; `missed_barrier` only for its shape |

**Sentences with no guard, and whether it matters after a promotion.**
- "That check did not fully hold its test data out" (29): it matters. A retune on today's code makes it false, and nothing stops the build if the choosing still loses. The method article's `#bayes` and the Bayesian-practice article say the same with no guard, and CLAUDE.md has the articles' review follow a promotion by hand, so this is noted, not raised.
- `default_tuned` (35) and the species and habitat halves of 21 are facts about `link`, not moved by a promotion alone.
- 12, 22, 23, 34, 37 and 38 describe the code and do not move with data.

## Findings

- **[severity: bug]** vignettes/tuning-outcomes.Rmd:313-314, NEWS.md:3, data-raw/vignette_method.R:54 and :632-633 — "The check also found 5 of the table's visits above a barrier the tuning had missed, the only catch between 20 and 25 % among them" is false. The five sit at a barrier's **foot**, just below it, and the tuning missed nothing. In `visits_link.csv` each is 0 to 5 m downstream of its segment's start (`segment_start_offset_m` 0, 3, 1, 0 and 5), and that segment starts at the barrier, so `link`'s access for the visit is that of the water above. `barrier_dnstr_wct` is FALSE because no barrier lies below them. #131's record says so: the visits its gate leaves out that count today are 11 for cutthroat, all 11 at a barrier's foot, and cutthroat has none above a barrier with no watershed codes (`planning/archive/2026-12-issue-131-link-access-gate/`, `review-round3b.md` and `README.md`; `research/access_gate.md` says such visits "should read the water below"). The same 11 come out of `wct_gate.csv` as `blocked`, and four of them are these. The fifth is at the foot of a barrier that is lifted. So the reader is told the one catch behind 25 % over 20 % came from ground the tuning should have left out, when it was caught below the barrier and is read with the slope of the segment above it. **This lies inside round 1's fix**: round 1 took `why != "open"` for "above a barrier" and named the wrong cause (#491), and round 2 confirmed it from the same column. Drop the sentence and the NEWS clause, or say that five visits, that catch among them, sit at the foot of a barrier and carry the slope and access of the water above it. Rename `missed_barrier`, and correct the script's comments and `findings.md`. No guard can see this.
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: bug]** vignettes/tuning-outcomes.Rmd:318-321 and NEWS.md:3 — "In the 6 watershed groups ..., crews caught it on 109 of 317 visits to stream segments that `link` maps as steeper than 8.49 %" is stated over every such visit, and counts only the scored ones. In those groups the evidence holds 1,195 stream-line visits steeper than 8.49 %, 206 with cutthroat; 870 of them, 96 with a catch, are above a natural barrier. "In the Kettle River only once" is false of the same population: 7 of 214. The rate a reader takes away is 34 %, against 17 % over all of them. The article names the population only after the table, and NEWS never does. The guard reads the same scored rows, so it agrees by construction. This is original text, not an earlier fix. Say "on 109 of the 317 such visits the tuning scores" in both places; the Kettle River clause then holds.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** data-raw/vignette_method.R:42 and :611-613 — the header gives `access_gate_tune.R` as the source of all four files, but `wct_gate.csv` is written by `data-raw/access_gate_build.R`. The comment says the paragraph is gone "until data-raw/access_gate_tune.R is rerun". After a promotion onto new evidence that script stops, asking for `access_gate_build.R` first (`access_gate_tune.R:79-80`), so the remedy as written does not work. Name both scripts, build first.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Checked and not findings

- C, the code: no fault found in the dplyr evaluation, the class edges (`findInterval(left.open = TRUE)` agrees with a rule's `g<=`), `$` on the bundle's lists, the empty paragraph when the readings are gone, chunk labels, or the links and anchors. Every md5 in `meta$md5` matches its file, the four access-gate files included, and nothing under `data-raw/` or `R/` changed after the commit the bundle names.
- `test-vignette-data.R`: no failure or error, two skips for opt-in or absent inputs. Both articles render with every guard passing. pkgdown and `R CMD check` were not run.
- Correcting finding 1 changes no number in the slope table, the close calls or the readings.
- Private text: the diff's added lines were searched for home and temp paths, machine names, addresses, ports, database service entries, session links and credentials; nothing found.
