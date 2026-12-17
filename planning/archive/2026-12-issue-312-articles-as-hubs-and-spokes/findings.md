# Findings — Backlog move 27: articles as hubs and spokes, the planning-method article, the terms a readability pass finds (#312)

## Issue context

**If we do it:** a reader skims a hub per question and opens a spoke only for the whole story, the planning method is an article reports can port, and the settings and step lists define every term they use. **If we never do:** the articles multiply with no map between them, reports paraphrase the planning method, and a reader meets undefined codes in the settings.

Backlog move 27 in `planning/backlog.md` (batches 38, 39 and 41). Run `/planning-init <this issue>`.

When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue naming move 27, for the next `/backlog-sweep` to place in another move.

## 38. Articles as hubs and spokes, the planning-method article

**Why here:** one article menu written by hand in `_pkgdown.yml`, one navbar test, one site build.

**Touches:** `_pkgdown.yml`, `tests/testthat/test-pkgdown-navbar.R`, `vignettes/tuning-method.Rmd`, `vignettes/tuning-stream-splits.Rmd`, `vignettes/tuning-bayesian-practice.Rmd`, `vignettes/tuning-chinook-rearing.Rmd`, a new `vignettes/tuning-outcomes.Rmd`, a new `vignettes/planning-method.Rmd`, a new `vignettes/tuning-outcomes.bib`, a new `vignettes/planning-method.bib`, `data-raw/vignette_bib.R`, `CLAUDE.md`

**Gate:** which articles are hubs, what the outcomes hub computes from, #1's section; #1 describes the report-priority pipeline as it stands and says what move 11 (waiting) would change.

| issue | title |
|---|---|
| #291 | Try organising the articles as hubs and spokes |
| #1 | Planning-method article for reports to port as an appendix |

## 39. Terms the second readability pass finds

**Why here:** after batch 38, so each term is defined where the new layout first uses it; one bundle rebuild and one blind pass before and after.

**Touches:** `vignettes/tuning-method.Rmd`, `vignettes/tuning-chinook-rearing.Rmd`, `vignettes/tuning-stream-splits.Rmd`, `inst/method/settings.csv`, `inst/method/pipeline.csv`, `data-raw/vignette_method.R`, `inst/vignette-data/method.rds`, `tests/testthat/test-vignette-data.R`, `tests/testthat/test-settings-register.R`, `research/bayesian_alignment.md` (its steps and settings tables repeat the labels this batch rewrites, and its check reads only each row's first and last cell)

**Gate:** rebuild the method bundle with this move, on the database's host against the published build's evidence, or with move 8's promotion.

| issue | title |
|---|---|
| #299 | Articles: terms the second readability pass still finds in the tuning articles |

## 41. Where each network cuts, in the stream-splits article

**Why here:** the same article and site build as batch 38, after it settles where the article's sections sit; text and a table only, no rerun and no rebuild of `cut_points.rds`.

**Touches:** `vignettes/tuning-stream-splits.Rmd`

**Gate:** which `link` release the token links point at; how the parent-gradient sentence reads while `link`'s province-wide parent-gradient build is open.

| issue | title |
|---|---|
| #315 | Stream-splits article: state exactly where each network cuts, and name the builds compared |




## What exploration found (2026-12-16)

- **What a label change touches.** `test-vignette-data.R` holds `settings.csv`'s printed columns to `method.rds`, and
  `pipeline.csv` by md5. `.knw_report_pins()` (`R/tuning_report.R:388`) pins the whole `settings.csv`, so every page in
  `research/tuning/` goes stale too, which the umbrella's Touches do not name. `inst/receipt/{evidence,grade}.yaml` hash
  it into their recipe ids.
- **The bundle script needs little.** Only the three snap examples query the database (`whse_basemapping`); on this
  machine `PGSERVICE=fresh_local`. It reads `../link` at 193cb8aa and `../wet` at b4bbc50, both present. #204 timed a
  rebuild at 10 s.
- **The evidence copy matters.** The main checkout's `data/fdis/derived/fdis_sites.csv` is an older file (2de46c60);
  the bundle pins 081ef5be, which an archive restore brings back. The older one raises no error.
- **The tuned keys** (from `data/tune/*_summary.csv`, 22 rows): six fitted (bull trout rearing and spawning; chinook,
  coho, grayling and steelhead rearing) and westslope cutthroat rearing, underpowered with 6 groups. Grades are withheld
  for coho and westslope cutthroat. Nested selection lost to link's current definition for grayling (915.1 against
  897.9), steelhead (447.8 against 397.5) and westslope cutthroat (1,452.0 against 1,428.8).
- **The planning tables today:** `data/priority_farmed_all.csv` holds 6,257 rows from 163 reports, 5,656 of them matched
  to no crossing (4,522 are habitat inventory, which `0161` never tries to match); `rag_priorities.gpkg` holds 256 standouts (191 on a surveyed crossing, 35 from the report's
  coordinates, 30 on a named or parent stream) and 1,601 placed sites; `corpus_tags.csv` 255 documents. The July archive
  says about 9,100 rows from 218 extracts, so it is not a source for the article.
- **`0161`'s header and code disagree:** the header says an ambiguous reference takes the first match; `choose()` returns
  NULL, so the row stays unmatched. #180 already lists it.
- **No record of an accuracy check on the transcribed rows** was found in the July archives or the script headers.
- **link's networks.** `cut-full-top` cuts at each species' highest record on each line, gradient barriers, falls,
  user-definite barriers, hand-mapped habitat ends and crossings; `cut-min` only at the gradient barriers, falls and
  user-definite barriers. Both list a 30 % class, and the highest access limit in `default` at v0.78.1 is 25 %. Both
  tokens were later retired for versions that cut elsewhere.
- **The bundle already names the builds:** `cut_points.rds`'s `premise$link` (0.78.2, 0.78.1), `setups$link_run` and
  `meta$link_run_{full,minimal}`, whose prefix is the date.
- **`default_parent`:** link's `research/minimal_network.md` has "Classifying on the parent's gradient" from tag v0.81.0.
  Its province-wide build is still open.
- **link's `default_tuned`** (read at v0.112.0) carries the fitted rules of `data/thresholds.csv` at knowledge v0.7.0, on
  the full network. `default` does not, with one exception: from v0.107.0 its grayling rearing slope limit is 5.49 %,
  the tuned value (3.49 % when the tuning ran), and its chinook rearing flow floor is 0.5 m³/s (0.28 then). Bull trout spawning's slope limit stays at `default`'s 5.49 % there, "the
  published 0.25 to be refit", so the outcomes hub must say that limit is not in use. Its text says the rules were tuned
  on fwapg's discharge, while our register says the evidence reads `wet`'s; check before repeating either.
- **Edge types** have a code table in the database (`whse_basemapping.fwa_edge_type_codes`), for example 1000 "Single
  line blueline, main flow".
- **Anchors other files use:** `tuning-method.html` `#thresholds`, `#se`, `#steps`, `#snap`, `#cuts`, `#lost`, `#limits`,
  and stream splits' `#what-does-it-mean-for-someone-using-the-thresholds`.
- **The field assessment protocol is in the group library three times** (`moe2011Fieldassessment`,
  `moe2011Fieldassessmenta`, `ministryofenvironment2011Fieldassessment`); the report repositories cite the first.
- **Installed `knowledge` here is 0.4.50**, so an article built without installing the branch reads an old bundle.

## Phase 1 measurements (2026-12-17, m4)

- **Evidence restored** with `PULL=TRUE Rscript scripts/0336-archive.R` (no grade tables): `fdis_sites.csv` 081ef5be,
  `visits_link` c746c582, `visits_species` 6a2e28f1, `walks` 2e0f0f41.
- **Control:** `data-raw/vignette_method.R` from 25df0547 with `PGSERVICE=fresh_local` (13 s) gives a bundle identical to
  the tracked one in every slot but `meta$written` and `meta$commit`.
- **"Before" site:** the branch installed into a scratch library, `pkgdown::build_articles()` into a scratch destination
  (49 s). A local build writes `pkgdown/favicon/` into the source tree: delete it before any `git add`.
- **#291's measure.** Six reader questions, each with the article a reader opens first (the menu's first article, or the
  article whose title names the question) and the phrase where the answer starts; the words passed from the top of that
  article's stripped text to the phrase (`words_to.py`, whitespace normalised; the stripped text includes each step's
  collapsed "Code and settings"):

  | # | question | opened first, before | words, before |
  |---|---|---|---|
  | 1 | Which species have a tuned habitat definition, and what is it? | `tuning-method` ("link’s current habitat definition and the one chosen") | 3,257 |
  | 2 | How much does the tuning change chinook rearing? | `tuning-chinook-rearing` ("The records support a slope") | 205 |
  | 3 | Does where `link` cuts a stream change the habitat definitions? | `tuning-method` ("Does where link cuts a stream change") | 3,868 |
  | 4 | Does the tuning hold up against Bayesian practice? | `tuning-method` ("against Bayesian practice is set out") | 3,245 |
  | 5 | Did grayling rearing's tuned definition beat `link`'s on groups it was not chosen from? | `tuning-method` | not on the site (only `research/tuning/README.md`) |
  | 6 | How is a site placed on a stream? (control: no hub changes it) | `tuning-method` ("How is a site placed?") | 2,742 |

  The method article is 5,925 words of stripped text, chinook rearing 2,448, stream splits 2,696, Bayesian practice 4,141.

## Phases 3 and 5 (2026-12-17)

- **`link`’s `default` and `default_tuned` at later tags** (read from the tags' csv and README): `default` at v0.107.0 and
  v0.112.1 differs from v0.78.1, for the tuned keys, only in grayling rearing's slope (3.49 to 5.49 %) and chinook's
  `rear_mad_min` (0.28 to 0.5, not read by `default`'s width rule). `default_tuned` at v0.112.1 fills the fitted rules of
  `data/thresholds.csv` at knowledge v0.7.0 (equal to today's for the six fitted keys), keeps bull trout spawning's slope
  at 5.49 %, leaves westslope cutthroat at `default`’s, and puts every group on flow, so grayling rearing and bull trout
  spawning (tuned on width) keep `default`’s flow floor.
- **The checks fail for different reasons**: bull trout rearing's catch rate is higher inside the tuned habitat
  (0.214 against 0.169) and also outside it (0.080 against 0.063); grayling's and westslope cutthroat's are lower
  inside. The bundle carries the check names only, so the outcomes article says what each check tests, not which half
  failed.
- **`spawn_codes`' label is wrong**: `IM;M;MT;SP;ST` are the codes that make a fish count as coded (the denominator);
  spawner evidence is `SP` or `ST` at any date, or `M` in August to October (`knw_spawner_evidence()`). Fixed in Phase 6.
- **Life-history sentences, each read against its PDF**: Bustard & Schell 2002 p. 106 (33 locations, 1 to 14.5 %, Thautil
  and Gosnell); McPhail & Baxter 1996 p. 5 (spawning sites at relatively low gradients); Kirsch et al. 2014 p. 42;
  Porter et al. 2008 p. 67 (coho capacity HIGH at 2.45 to 3.25 %, LOW at 3.25 % or more); Stamford et al. 2017 p. 16;
  Cooney & Holzer 2006 p. C-17 (Table C-2, steelhead spawning and initial rearing: 0.5 to 4 % High in moderate and wide
  valleys, Low in confined, none above 7 %, for 3.8 to 25 m bankfull). Westslope cutthroat rearing has no slope or size
  row in `data/literature_evidence.csv`, so its section carries no life-history sentence.
- **`vignette_bib.R` rewrites `tuning-bayesian-practice.bib`'s `link` version from 0.78.2 to 0.78.1** (the run's
  version from the chinook bundle; the committed file has said 0.78.2 since #204). Not this move's: reverted, left as
  found.
- **Zotero's connector answers `curl` with an empty reply** while `rbbt` exports fine; the sandbox also blocks the port,
  so the bib script runs outside it.
- **Guards caught a wrong draft**: westslope cutthroat's tuned rule is a flow floor and a 25 % slope, not a near-a-river
  allowance; the first draft's guard would have stopped the build.

## Phase 6 checklist: the terms (2026-12-17)

Each item of #299, then the new ones the "before" pass (`readability-before.md`) found, with its fix and the code each
definition was read from.

| term | article | fix | read from |
|---|---|---|---|
| `fe` | method | Terms: a fixed effect per group's base rate; label "How each watershed group's own base rate is fitted" | `knw_tune_run(fit =)`, settings note |
| prior spread | method | label "How far the penalty lets the data-set and period terms stray from zero"; Terms "The penalty" | `knw_tune_score()` |
| deviance | method | Terms: the score's unit; unit column kept | `knw_tune_score()` |
| fold, fold seed, extra fold seeds | method | labels "Folds the watershed groups are dealt into", "Seed for dealing…", "Seeds for the extra ways…"; Terms; step 8 "dealt into folds … other ways" | `knw_tune_score()` |
| bootstrap resamples, seed | method | "Redraws of the watershed groups", "Seed for the redraws…"; Terms | `knw_tune_score()` |
| edge types | method | Terms: every code the settings name, in words from the Atlas's code table, guarded by `setequal` | `whse_basemapping.fwa_edge_type_codes` |
| 1:50k code, basin | method | labels "Length of the 1:50k tributary code…", "Digits after a 1:50k code's 3-digit basin that, all zero, mark a code naming no tributary…"; Terms | `0230` and the settings note |
| `pick`, `mad_pick` | method | Terms | `knw_link_flow()` |
| maturity codes | method | Terms; label "Maturity codes that mark a fish as coded…" (the old label said they count as spawner evidence, which is wrong) | `knw_spawner_evidence()`, `research/fdis_export.md` |
| connectivity bridge | method | labels for distance and slope; Terms "Connectivity step" (spawning upstream, or within 10 km downstream over no segment steeper than 5 %) | link's `dictionary_parameters_fresh.csv` at v0.78.1 |
| grade reference quantile | method | "Quantile of expected use on reachable stream segments that a grade of 1 stands for" | `knw_grade()` |
| smooth basis sizes | method | "How much the curve may bend along size, distance and slope (basis sizes)" | `knw_tune_curve(k =)` |
| blue line and measure | method | Terms | FWA |
| the 200 m rule | method | `#se`: "If its allowance near a river reaches less than 200 m, the next close call in that order is taken instead" | `knw_tune_repick()` lines 54-55 |
| stream-line site, river polygon | method | defined in `#thresholds`'s terms paragraph, before step 3 uses them | `edge_stream`, `wetland_ha_min`, `lake_ha_min` |
| hand-mapped habitat | all three | "the ends of stretches whose habitat has been mapped by hand" at first use | link's `cut-full-top` |
| a usual fished area | method, chinook | "a fished area of 10 to 10,000 m²", from the register | `area_range`, `cmp_area_min`/`max` |
| a code that could hide a species | method, chinook | "fish recorded under a broader code that could include it (such as salmon in general)" | `knw_fdis_species()`, `data/fdis_species_codes.csv` (AF, AO, SA, SP) |
| where `link` expects the species | method, chinook | "the watershed groups `link` models the species in" | `0310` range |
| the comparison, all of `link`’s steps | chinook | "the two habitat definitions run side by side (the comparison)"; the three steps named | pipeline step 10 |
| parent | chinook | bcfishpass's rule: "a first-order stream that flows into one of order 5 or more"; method: the flow fallback is "borrows"; "parent" kept only as stream splits' "minimal parent" | `knw_link_flow()` |
| crosswalk | chinook, method | kept for the flow's fork only; the 1:50k one is "a table relating it to its own streams" | |
| split | method | step 8 "dealt into folds"; "split" kept only for cutting streams | |
| Atlas line, research notes, three `link` versions | stream splits | "The Freshwater Atlas draws each stream as a chain of lines"; "our research write-up"; the figure caption names each network | |
| about 400 and 225 | stream splits | each count says its visits (in chinook's range before the groups are cut; in the groups with both outcomes), its limits (9 % or 13 %), and a guard that the 7 with chinook are the same | `x$sites` |
| 45,529 | method | "sites kept after every step above" | `funnel`'s last row |
| sentinel, snap, regulated reach, wetland branch, width model, routed flow | method | labels rewritten in plain words | settings notes, `R/link_regulated.R`, `R/link_width.R`, `0310` |
| "came back" | method | step 8 "was chosen again" | `seeds_same_rec` |
| diagram node ids (`cluster_src`, `x_fdis`, …) | method | left: the stripped text reads Graphviz's ids, which a reader of the page does not see (they are SVG ids, not drawn text) | |
| function names, file paths, issue links in "Code and settings" | method | left: they are the folded code view, for a reader who wants the code | |
| `link` 0.78.1 against 0.78.2 citation | Bayesian practice | left (see Phases 3 and 5) | |

## #291's measure, after (2026-12-17)

The same six questions, on the built "after" text (`words_to.py`); the reader opens the hub of the question's menu
section first, or the article whose title names it.

| # | question | opened first, after | words, after | before |
|---|---|---|---|---|
| 1 | Which species have a tuned habitat definition, and what is it? | `tuning-outcomes` ("species and life stages have a habitat definition chosen") | 111 | 3,257 (`tuning-method`) |
| 2 | How much does the tuning change chinook rearing? | `tuning-chinook-rearing` ("The records support a slope") | 224 | 205 |
| 3 | Does where `link` cuts a stream change the habitat definitions? | `tuning-method`'s list ("It can") | 494 | 3,868 |
| 4 | Does the tuning hold up against Bayesian practice? | `tuning-method`'s list ("In how it scores") | 515 | 3,245 |
| 5 | Did grayling rearing's tuned definition beat `link`'s on groups it was not chosen from? | `tuning-outcomes` ("for all but grayling rearing") | 175 | not on the site |
| 6 | How is a site placed on a stream? (control) | `tuning-method` ("How is a site placed?") | 3,130 | 2,742 |

What it cost: the methodology article grew from 5,925 to 7,179 words of stripped text, most of it the Terms section
(#299) and the hub list; every question it answers from its own steps moved about 390 words further down (question
6). The chinook article gained the one line back to its hub (19 words).

## Errors Encountered

| Error | Resolution |
|-------|------------|

## Notes for the archive README (2026-12-17)

- Phases 3 and 5 landed in one commit (39961b4f), because `vignettes/tuning-stream-splits.Rmd` carries both phases' changes.
- The rule-word helper prints 10.49 % as "10.5 %" (3 significant figures) in the method and outcomes articles alike; left as it was.
- Steelhead's and bull trout's cited sources include US ones (Kirsch et al. 2014, Cooney & Holzer 2006, Table C-2 "spawning and initial rearing") where no BC row carries the value.

## Cut after two findings (code-check round 4, 2026-12-17)

The blocked-absence condition (a site is dropped where the species was not caught and a broader code could hide it)
was found short in round 3 and again in round 4 after one rewording, in the methodology article's #lost sentence and
the chinook article's Records row. Cut from both lists rather than reworded a third time; the chinook Left out row and
the methodology article's filter table ("not hidden") still carry it. Passages for the owner, if the lists should name
it again: `vignettes/tuning-method.Rmd` #lost ("Each species then keeps the sites ...") and
`vignettes/tuning-chinook-rearing.Rmd`'s Records row.

The cut was the wrong remedy (round 5): both lists define the count beside them, so the clause went back as a clause of
its own ("less those where …", "a site where the species was not caught is also dropped when …"), which cannot be read
as a filter on every site. Pre-existing, not changed here (round 5's copies): `tuning-method.Rmd`'s steps 7 and 8 and
its #se prose, and `tuning-bayesian-practice.Rmd` (two places), describe the score as against the catch only, though
bull trout spawning is scored on spawner evidence; they were on main before this branch.
