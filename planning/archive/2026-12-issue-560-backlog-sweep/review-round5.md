# Code check, round 5 (closing enumeration): the cutthroat passage of #491's body (#560)

Read at branch head d7ebec81, whose last commit touches only `planning/active/review-round4.md`; `planning/backlog.md` is as round 4 read it.
Read from the code, not run, bar the `git grep` and the bundle's own values.

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: "A guard that fails toward pass", "A fixture that cannot reach the failure mode", "A proxy is not the property" and "A guard's scope,
  escape hatches, and remedies" (prose, some long lines cut short on screen), "One fact derived twice" and "Documentation Staleness" (prose, whole). The
  other 9 sections under `## Mechanisms` and the other 24 after it: not read.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: headings only, no section read. The set is prose about R code, and no index heading
  names a tool or shape it uses.

Read from file: the changed files' list, the index's headings, and part of the diff (its start; the set is an issue body, which the diff does not hold).

## Findings

- **[severity: fragile]** #491's body, the passage's closing paragraph (sentence 14) — "`git grep -n '0\.18\.0' -- vignettes` finds each place" is false: it
  misses one. `vignettes/tuning-bayesian-practice.Rmd:308-313`, on the scorer's fallback fit without the prior, ends "so that rests on a check (the
  published tables predate it)". That check is one of the three fixes of knowledge 0.18.0 (the same article's line 451, and NEWS.md under 0.18.0, #203),
  so the parenthesis stops being true at the promotion like the others, but its paragraph never names the version. The nearest hits are lines 266 and 391,
  in other sections. A session that trusts "each place" corrects the hits and publishes this one, and no guard holds it. The same search also lands
  about ten lines short of the article's summary table's two verdicts, "fixed for the next retune" (lines 225 and 227), in the same chunk as hits 213 and 220.
  What softens it: the box in #348 and #349 on `fallback_no_prior` tells the session to drop "the published tables predate it" from the article, which is
  this line's wording.
  Fix: `git grep -nE '0\.18\.0|published tables predate|next retune' -- vignettes`. Run here, it finds all of these: 13 lines, among them 225, 227
  and 313. **This hits a sentence changed since round 4.**
  - **Rule:** code-check.md "Documentation Staleness"

No other finding, and no security problem in the passage.

## Every sentence

The passage has 14 sentences, the lead-in "What is known now:" counted as one.

| # | sentence | verdict | what decides it |
|---:|---|---|---|
| 1 | The article's westslope cutthroat section ... sentence by sentence | held | `vignettes/tuning-outcomes.Rmd:256-369` states the published run's results; the rest is an instruction |
| 2 | Its build stops until the `wct-guard` chunk ... not every sentence has a guard | held | lines 371-411, a `stopifnot()` on this run's score, checks and groups; lines 336 and 351 have none |
| 3 | What is known now | held | claims no completeness, and sentence 1 has the whole section read |
| 4 | **The check on the choosing.** The sentence ... comes out, with the guard (1,451.9798) | held | lines 358-359; line 380, `abs(... - 1451.9798) < 5e-4`; the bundle's value rounds to 1,451.98 |
| 5 | The rest of that bullet goes only if the corrected check no longer points away | held (changed since round 4) | line 358's first sentence is the `nested` check's verdict, which `inst/method/checks.csv` keeps under the corrected check; 0.18.0 changed how it is computed, not what it asks |
| 6 | The guard also pins every check that points away, and the prose lists four of them | held (changed since round 4) | line 376, all five pinned as one string; four bullets at lines 358-364, and the fifth, `power`, is told at lines 366-368 |
| 7 | **The paragraph on #131's access check** leaves by itself | held | `data-raw/vignette_method.R:620-642` leaves `gate` NULL on another run, evidence or gate table; `gate_words` is then empty |
| 8 | `data-raw/access_gate_build.R` cannot bring it back on this build | held | line 95 pins the published build's record table by md5; line 168 calls `.lnk_pipeline_prep_obs_province(conn, loaded, ...)` with the build's own link, whose signature is `(conn, loaded, schema, ...)` at v0.83.0 and `(conn, schema, observations, map, ...)` at v0.84.0 and v0.126.0 |
| 9 | If the paragraph is wanted again, it is written on the gate #558 builds | held | #558's first plan box: `0310` writes the gate from the build's own records |
| 10 | **A slope limit that is not an edge** ... edit `wct_edges` there | held | `wct_edges` is 0.03, 0.0549, 0.0849, 0.15, 0.20 and 0.25; the loop under it stops on `default`'s limit, the pick's or link's access limit |
| 11 | **If #558's gate is in the promoted run,** the section's two sentences ... no guard holds them | held | lines 336 and 351, the only two outside the paragraph of sentence 7; the gate lets in some visits above a barrier, so both stop being true as written |
| 12 | `data-raw/vignette_method.R` stops too, because it works out the population itself | held (changed since round 4) | `visits_in` is counted after the gate (`R/tune_run.R:195`), and the funnel filters on `barrier_dnstr_<sp>` and stops where the two differ |
| 13 | Give it the gate wherever it does, and leave its count checks as they are | held (changed since round 4) | the walk below |
| 14 | The methodology and Bayesian-practice articles also say ... finds each place | false (changed since round 4) | the finding; its first half holds (`vignettes/tuning-method.Rmd:451` and the Bayesian-practice hits) |

Count: 14 sentences, 13 held, 1 false, 0 short.

## The walk for sentence 13

Every place `data-raw/vignette_method.R` filters or counts the tuning's population, and what each does once it takes the gate:

| place | filter | check, left as it is | with the gate |
|---|---|---|---|
| the per-species funnel | its own, `barrier_dnstr_<sp>` | last count equals the summary's `visits_in` | passes, and `funnel_species`, which the methodology article prints, holds the gated counts |
| the site gradient's limits | `knw_site_gradient_population()` (`R/site_gradient.R:61-71`), its own filter, not `.tune_population()` | rearing's rows equal the key's `n_visits` | passes; the function needs a gate argument of its own. Its one call covers bull trout spawning too, which has no count check |
| `scope`'s split of groups | `.tune_population()`, no gate passed | group counts equal the summaries' | passes with `gate =` |
| cutthroat's catch by slope | `.tune_population()`, no gate passed | visits, catches and groups equal the default rule's and the summary's | passes with `gate =` |
| the segment at a site, and the site gradient's agreement | stream branch only | none on a species' population | takes no gate, rightly |
| #131's readings | read from its tables | today's visits equal the published population | skipped on another run (sentence 7) |

So following the sentence gives a script that can run and print right counts: each unfixed rearing filter stops at its own check. The second row is the
one easy to miss, since its filter sits in the package, but rearing's check stops there, and the function's fix reaches spawning through the same call.
The methodology article's words around the counts ("with no natural barrier to it downstream", the column "no barrier") change as well: #558's plan has
a box for that section, and its "To decide" 1 sends what describes the published run to #491.

## Agreement

The passage, batch 46 (`planning/backlog.md:1266-1284`, whose text #491's body repeats unchanged) and #558's "To decide" 1 agree: the gate rides or
follows, whichever is planned first asks the owner before the evidence build; if it rides, #558 lands code alone with the gate off, and what needs the new
build or describes the published run comes to #491. The passage says "if #558's gate is in the promoted run", which presumes neither answer.
