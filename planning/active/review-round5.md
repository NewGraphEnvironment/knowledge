Commit reviewed: e4de38ce (round 4's fixes, 82a116ac, with main merged in).

## Checklist read

- code-check-python.md: in full (the diff holds no Python).
- code-check-r.md: 17 headings, 125 not read: "Moving prose into a code chunk...", "A `data-raw/` script must load the source tree...", "Regenerated binaries churn git...", "Tests that silently do not run", "A `skip_if_not()` skips only its own...", "A duplicate knitr chunk label...", "`$` on a list partial-matches...", "`identical()` on two reader results...", "Under `R CMD check`, tests run from a temp dir...", "`kable()` with no `format`...", "`stats::aggregate()`...", "`match()` treats NA...", "`expect_false(identical(x, y))`...", "`tolerance` in testthat is RELATIVE...", "`[[` on a named ATOMIC vector...", "`data.frame()` recycles a scalar...", "knitr and pandoc rewrite a caption...". Table rows and evidence blocks skipped, and each section cut at about 2,200 characters.
- code-check-shell.md and code-check-spatial.md: the changed code runs no shell and no spatial operation; no heading read (79 and 103).
- code-check.md: the prose of the 14 H3s under Mechanisms, table rows skipped and long lines cut at 500 to 700 characters, with "Documentation Staleness" and "An assertion that matches an interpolated value cannot see the claim around it"; the other 23 headings not read.
- index, diff and changed files read from file

## Enumeration

Counts derived again from `data/fdis/derived` (md5s equal to the summary's) through `.tune_base()` and `.tune_population()`:

| population | visits | with a catch | groups |
|---|---|---|---|
| P1: usable, in range, not blocked, no natural barrier found downstream | 1,809 | 577 | 14, of which 6 with a catch and a miss |
| P2: P1 in those 6 groups, the scored visits | 1,238 | 577 | 6 |
| P2 over 8.49 % | 317 | 109 | 6: BULL 28/23, ELKR 69/25, KETL 49/1, KOTL 102/40, KOTR 49/17, SMAR 20/3 |
| P3: P1's steps with #131's gate in place of the barrier step | 2,978 | 1,121 | 16, of which 13 with both; 2,727 visits scored |
| P4: the same steps before the barrier one | | | 13 with both |

Both articles were rendered from the source tree at 82a116ac into a scratch directory and the rendered sentences read; the merge changed no file they read. "New" marks text changed since round 4. The other rows keep round 4's verdict where the text was re-read and is unchanged.

### A. Sentences, captions, headings, list items and comments (62)

| # | where | set the words name | set it was counted on | verdict |
|---|---|---|---|---|
| 1 | outcomes, The answer: the choosing beat `link` for all but three | the seven tuned keys | the same | holds |
| 2 | outcomes, The answer: records from 6 groups show the fish above `link`'s limit | records from the scored groups | P2 | same; holds |
| 3 | outcomes, The answer: not how steep the limit should be | the same records | close calls on P2 | holds |
| 4 | outcomes, The answer: the other 15 have none | keys without a tuned rule | `outcomes`: 15 | holds |
| 5 | outcomes, cutthroat: flow for width, 8.49 to 25 %, 18 % more habitat | the comparison's groups | the comparison | holds, unchanged |
| 6 | outcomes: "What the records show", cutthroat use streams steeper than the limit | the species | 109 catches in six groups | holds |
| 7 | outcomes, new: "In the 6 watershed groups the tuning could score" | groups with both outcomes among the visits the tuning uses | P2, 6 | same; holds. P4's 13 no longer fit the words |
| 8 | outcomes, new: crews caught the species on 109 of the 317 visits it scores, over 8.49 % as `link` maps it | scored visits | P2 over 8.49 % | same; holds |
| 9 | outcomes: every one of the groups, in the Kettle River only once | the groups of 7, the catches of 8 | P2 by group: least is KETL 1, next SMAR 3 | holds |
| 10 | caption: visits and catches by slope, in the 6 groups | with 12 directly below, the scored visits | P2 | holds |
| 11 | column headings and seven rows | as 10 | P2: 470/279, 208/96, 243/93, 269/97, 43/11, 3/1, 2/0 | holds |
| 12 | outcomes, new: "The table counts the visits the tuning scores." | scored visits | P2, 1,238 and 577 | same; holds |
| 13 | outcomes, new: they leave out those above a natural barrier, and lie in groups where the visits left both caught and missed it | P1 kept to its groups with both | P2 is that by construction | same; holds. It names the order of the two steps, which is what round 4 asked for |
| 14 | outcomes: shares are of visits, not corrected for effort, none under ten visits | the table | the chunk | holds |
| 15 | outcomes: the share falls, partly because of where crews went | scored visits | P2: 59, 46, 38, 36, 26 % | holds, unchanged |
| 16 | outcomes: Elk River, catches common, 48 % of the gentler and 22 % of the steeper visits | scored visits | P2: 329 of 514; 445 of 921; 69 of 317 | holds |
| 17 | outcomes: much lower in two groups, about the same or higher in four | the six groups | P2 by group | holds |
| 18 | outcomes: "What they leave open", the records do not show where the limit belongs | the scored records | close calls on P2 | holds |
| 19 | outcomes: 104 close calls at 4, 13, 15, 20, 25 and 30 %, none `link`'s | the definitions scored | tune table: 8, 32, 7, 21, 24, 12 | holds |
| 20 | outcomes: 25 % scores 1.1 better than 20 %, of about 1,392, on 3 visits, 1 with a catch | scored visits | P2: 1,391.7 and 1,392.9; 1,049 less 1,046; class 6 | holds |
| 21 | outcomes: `link` reads over 20 % as a barrier unless records of the species or confirmed habitat lie above | `link` | its parameters at the comparison's commit | holds, unchanged |
| 22 | outcomes: the tuning leaves out sites it finds above a barrier, so few steep visits is not few fish | visits dropped at the barrier step | P4 against P1 | holds |
| 23 | outcomes: a later check let those sites in where the barrier opens without the site's own survey | sites of 22 | P3 | holds |
| 24 | outcomes: visits with a catch the tuning can use go from 577 to 1,121 | usable visits | P1 and P3 (also P2 and P3 scored) | same; holds |
| 25 | outcomes, new: the groups it can score go from 6 to 13 | groups with both outcomes among the visits used | P1 and P3 | same term as 7, same count rule; holds |
| 26 | outcomes: the tuned definition still a close call, `link`'s still not, the limit not settled | the check's reading | `wct_readings.csv`, `wct_rules.csv`: in, out, 4 to 30 % | holds |
| 27 | outcomes: this checks the published result, which rests on the 6 groups | the published run | P2 | holds |
| 28 | outcomes: "What weakens the choice", four checks point against it | the register's checks away, the group count apart | `checks_away` | holds |
| 29 | bullet 1: the choosing did not beat `link`'s; the check did not fully hold its test data out | the published run | 1,452.0 against 1,428.8 | holds, unchanged |
| 30 | bullet 2: no grade | the curve's visits | 1,546.1 against 1,430.4 | holds, unchanged |
| 31 | bullet 3: the catch rate lower outside and lower inside | visits on `link`'s segments, as it says | the comparison's check | holds, unchanged |
| 32 | bullet 4: `bcfishobs` observations not more frequent per km | that source | its check | holds, unchanged |
| 33 | outcomes: much steeper than the program's reaches | the 2 to 4 % reaches | 25 % | holds |
| 34 | outcomes, new: underpowered when it rests on fewer than 10 groups "it can score" | groups with both outcomes among the visits used | `n_both < power_wsg`, `R/tune_run.R:293` | same; holds |
| 35 | outcomes: a working cutoff we set, not a calculation | the setting | `settings.csv`, `convention` | holds |
| 36 | outcomes: `default_tuned` keeps `default`'s definition | `link` | round 4's reading | holds, only the line break moved |
| 37 | method: 6,100 to 8,400 definitions for each of 6 species and stages the tuning could score on at least 10 groups | fitted keys | groups with both: 76, 22, 45, 63, 27, 11; derived again for the five rearing ones | holds |
| 38 | method, new: it can score a group where the evidence was found at some of the sites it uses and not at others | groups with both outcomes after every filter | the code's rule; P1's 6 for cutthroat | same; holds. 13 no longer fits the words |
| 39 | method: the 10 is a cutoff we set | the setting | as 35 | holds |
| 40 | method: cutthroat rearing could be scored on 6 | as 38 | P2 | same; holds |
| 41 | method: chosen the same way; its section says what those groups show; that makes 7 | the tuned keys | `outcomes`; the anchor is in the page | holds |
| 42 | method, `#lost` (not the branch's): the score uses the groups where the species was caught at some sites and not others | sites kept by the filters of the sentences before it | the same rule as 38 | agrees with 7 and 38 |
| 43 | NEWS: the articles say what six groups show and leave open | the articles | the diff | holds |
| 44 | NEWS: 109 of the 317 visits the tuning scores, in all six groups | scored visits | P2 | same; holds |
| 45 | NEWS: a new table gives the catch by slope | the table | P2 | holds |
| 46 | NEWS: alike-scoring limits of 4 % and 13 to 30 %; 25 and 20 % parted by three visits | the definitions scored | as 19 and 20 | holds |
| 47 | NEWS: #131's check, the four checks, the working cutoff | the section | rows 23 to 35 | holds |
| 48 | NEWS: no definition, km or grade changes | published tables | the branch touches nothing under `data/`, `R/` or `inst/method/` | holds |
| 49 | CLAUDE.md: `wct_slope` holds the scored visits by slope and group, and when the readings go | scored visits | P2; script and chunk | holds |
| 50 | vignette_method.R header, inputs: which script writes which file | the four files | both scripts | holds, unchanged |
| 51 | vignette_method.R header, output: what `wct_slope` holds | the scored visits | the bundle | holds, unchanged |
| 52 | vignette_method.R, the section's opening comment | "the scored visits (the groups with both outcomes)" | P2, through `.tune_population()` | holds |
| 53 | vignette_method.R, class, floor, token and same-run comments (4) | the code below each | the code | holds, unchanged |
| 54 | vignette_method.R, new: the paragraph is gone until the build script and then the tune script are rerun, each with the values it types from the published run brought up to date first | both scripts' typed values | `access_gate_build.R:95` types the match table's md5; `access_gate_tune.R:52` types the rescored nested check | holds: each script does type one, and that stop is what a rerun meets |
| 55 | chunk `wct-data`, 3 comments | the bundle's elements | the bundle; with no readings the chunks pass | holds |
| 56 | chunk `wct-guard`, first bullet's comment, new line break only | the published run | as 29 | holds |
| 57 | chunk `wct-guard`, the records' comments (4) | the scored visits | P2 | holds; the Elk River one now says what `with()` computes |
| 58 | chunk `wct-guard`, open-question and readings comments (5) | the definitions scored, the readings | as 19 to 26 | holds, unchanged |
| 59 | test, 3 comments | the bundle and the tables | the test body | holds, unchanged |
| 60 | method bundle, new: only `meta$commit` moved since round 4's | the bundle | `identical()` element by element; against main's bundle `wct_slope` and `meta` alone differ | holds |
| 61 | task_plan.md opening, new: 109 of the 317 visits the tuning scores, in all six groups it could score | scored visits | P2 | same; holds |
| 62 | findings.md: 1,195 stream-line visits over 8.49 % in the six groups, 206 with a catch, 870 above a barrier | every stream-line visit there | derived again: 1,195, 206, 870 | holds |

### B. Guards (5) and code

Run on a changed bundle with the article's own chunks; the unchanged bundle passes.

| # | condition | can it fail, on what | does it cover its sentence |
|---|---|---|---|
| 1 | Elk River, rewritten: `sum(caught) > sum(visits) / 2` over the group's rows | yes: FALSE at 256 of 514, and FALSE with the group gone (0 > 0) | yes: the same quantity as before, since the two halves it replaced are all the group's rows |
| 2 | the names in that `with()` | `caught` and `visits` are held to be columns of `by_group`, complete, before it | yes |
| 3 | the number of groups equals `groups_both` (now under "could score") | yes: 7 or 11 groups in the summary, or the Elk River's rows gone, stop it | yes: the words now name the set both sides count |
| 4 | method: fitted keys on at least 10, cutthroat under 10, seven tuned | yes | yes: `groups_both` is the count the new sentence defines |
| 5 | the readings: catches rise, the first `groups_both` is the published 6 | yes on the catches; a second count of 6 passes | the sentence prints both counts from the reading, so it cannot misstate them |

`test-vignette-data.R` 385 expectations, `test-tuning-report.R` 228 and `test-pkgdown-navbar.R` 17 at e4de38ce: no failure or error, two skips for opt-in or absent inputs. All 87 md5s in `meta$md5` match their files. `vignette_method.R` has not changed since the commit the bundle names. The whole suite, the pkgdown build and `R CMD check` were not run.

### C. Copies of the facts the fixes changed (4)

| # | fact | copies read | verdict |
|---|---|---|---|
| 1 | the 317 visits are the scored ones | outcomes, NEWS, task_plan.md, findings.md (its table opens "The published run's visits") | agree |
| 2 | what makes a group one the tuning can score | outcomes (4 places), method, `#lost`, `research/access_gate.md` ("the watershed groups that can score a definition from 6 to 13"), the check register, the generated pages | agree |
| 3 | what a rerun of the access-gate scripts needs | the script's comment, both scripts | agree |
| 4 | "not trusted" wording | every tracked `.md`, `.Rmd`, `.R` and `.yml` outside the archive and logs | gone but where the plan, findings.md and NEWS say what was replaced |

README.md does not mention the species.

### D. The merge, e4de38ce (3)

| # | what | how | verdict |
|---|---|---|---|
| 1 | the resolution of `NEWS.md` | `--remerge-diff`: only the conflict markers go and a blank line takes one's place. From `# knowledge 0.24.2` to the end the file is byte for byte main's; what is above it is byte for byte the branch's block | right |
| 2 | where the branch's bullet sits | `(#557)` appears once, under `# knowledge (development version)`; `DESCRIPTION` stays main's 0.24.2 | right |
| 3 | main's 19 files against this branch | the upper Bulkley low-flow flag, its tables, write-up, log and archive, one line of the research index, `planning/backlog.md`, the version. None is pinned by `method.rds` or read by either article; no file of the branch but `NEWS.md` moved; the branch's sentences name no flow build and no release; the pins and tests above were run after the merge | nothing contradicted, no pin broken |

Private text: the diff's added lines were searched for home and temporary paths, a database service setting and session links, and the public sweep's tree and commit modes were run at e4de38ce; no hits in the branch's own text.

Size: 62 rows in A, 5 in B, 4 in C, 3 in D.

## Clean

No issues found.
