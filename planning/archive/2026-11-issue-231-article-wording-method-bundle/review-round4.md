# Code-check round 4 (#231): the enumeration

## Checklist read

- code-check-python.md: in full (the diff has no Python).
- code-check-r.md: by heading, 5 read: "knitr and pandoc rewrite a caption: `fig.cap` is evaluated late, and `alt`
  copies it"; "`match()` treats NA as a matchable VALUE, so two unknowns join to each other"; "`sub()` takes one
  replacement, not one per element"; "Postgres row order is never fixed unless the query fixes it, so a pick, a float sum
  and a presence check can each depend on it"; "`\<` and `\>` are word boundaries in R's default regex, not escaped `<`
  and `>`" (heading only matched; the diff's `gsub("<", "&lt;", fixed = TRUE)` is fixed). The rest not read.
- code-check-shell.md: 0 read (no shell in the diff).
- code-check-spatial.md: 1 read, "FWA `upstream_route_measure` misses the next segment's start".
- code-check.md: the prose of every H3 under `## Mechanisms` (tables and evidence blocks skipped), through "Zero-length,
  empty, and unset are three different things"; no standalone rule read.
- the shared writing.md: "State each claim by the code's definition" and "Check that each guard covers the set its sentence
  names", in full.

## Findings

- **[severity: bug]** inst/method/settings.csv:52 (`structures`, added) — `research/bayesian_alignment.md`'s "The
  settings" table has no `structures` row, and `data-raw/bayesian_alignment_check.R` holds that table to every key of
  settings.csv (`check_table("The settings", sets$key, ...)`, line 264: `bad(heading, ": no row for ", k)`), so the check
  the article's CLAUDE.md entry says to rerun now exits 1 on coverage. Measured: settings keys less the research
  table's keys = `structures`, nothing extra. The same file's "The steps" table (lines 306-315) still names steps 3, 6
  and 10 by their old labels ("link's stream segments", "Candidate rules", "Running the rule on link's streams"); the
  script checks only the step number, so that copy is stale wording, not a failure, but it is a restatement of a label
  the branch changed. Fix: a `structures` row with a verdict (likely "no bearing", as `tuned_as`), and the three labels.
  - **Rule:** writing.md "Check that each guard covers the set its sentence names" (a fact typed by hand: list every
    place it is restated); code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: bug]** inst/method/settings.csv:16 (`flow_parent_edges` note) — "11 visits on the full-network run of
  2026-11-03" is false. That run's evidence ledger,
  `scripts/logs/habitat/20261103_evidence_build_ledger-derived_default_20261103.csv`, records `flow_from_parent` 26.
  11 is the 2026-10-22 build's (`20261022_evidence_build_ledger.csv`); every ledger from 2026-10-27 on reads 26,
  including the published minimal build (`20261103_evidence_build_ledger-derived_minimal.csv`), and the local
  `data/fdis/derived/visits_link.csv` has 26 rows with `flow_from == "parent"`. The "(11 visits)" note entered in
  a351dd38 on 2026-10-26, a week before the run it is now dated to. NEWS.md's "the `flow_parent_edges` count is dated"
  rests on this, and `research/bayesian_alignment.md:335` carries the same 11 ("on the full-network run"). The note is
  not printed, but it is tracked public text. Fix: "26 visits on the published run (and on the full-network run of
  2026-11-03)", and the research row with it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a justification never measured; a
    compression read against its source)
- **[severity: fragile]** vignettes/tuning-chinook-rearing.Rmd:281 ("Every close call changes all three parts on stream
  lines, so the choice is the best scorer of them all"); vignettes/tuning-stream-splits.Rmd:538-540 ("so the choice is
  the best scorer") and :487 ("the slope limit is the best fit for the slopes it was tuned on") — the guards
  (chinook :83-84 `all(region$departures == 3)`; stream-splits :104, the same over every setup) cover the tie on parts,
  not the other way the choice can leave the best scorer: `knw_tune_repick()` passes over the first close call when its
  allowance distance is under `d_floor` (`R/tune_repick.R:54-55`). Today every close call on every setup has a 1000 or
  2000 m allowance, so the sentences hold on the data only; a promotion reruns the chinook bundle, and a 100 m best
  scorer would leave them false with the build green. Fix: `stopifnot(rec$ddev_best == 0)` beside the chinook guard, and
  per setup in stream-splits that the pick is the region's lowest score (or `min(exc_d) >= d_floor` in each region).
  - **Rule:** writing.md "Check that each guard covers the set its sentence names"
- **[severity: fragile]** research/fdis_export.md:3 — "#231 (span published)". The span is on `fdis_sites.csv` in the
  ignored `data/fdis/derived/` and the bucket's private archive; `knowledge/fdis/v3`, the first set to carry it, is not
  uploaded (0299's header, CLAUDE.md), and v2 does not carry it. Line 263's body ("`fdis_sites` carries the span since
  #231") is right; the parenthetical says more. Fix: "(span on `fdis_sites`)".
  - **Rule:** none

## Enumeration: every sentence the branch adds or changes

Verdict "holds" means checked against the source named; "guard" names a `stopifnot()` where one covers the claim.

### CLAUDE.md, NEWS.md

| # | Sentence (claim) | Rests on | Checked against | Guard | Verdict |
|---|---|---|---|---|---|
| 1 | CLAUDE.md:361: a full 0240 would rewrite the md5-pinned `fdis_sites.csv`, which carries the span and `flag_span_capped` since #231 | 0240 output columns | `scripts/0240-fdis-evidence.R` select (:193-194) | none | holds |
| 2 | NEWS: the three articles define each term before use and call one thing by one name; `link`'s current habitat definition by that name alone; three parts; floor or limit; four terms defined in every article that uses them | the articles' text | grep of the three Rmds: no "standard settings", "dial", "cut-off" in prose; first uses of "close call" (method :275, chinook :275, stream-splits :526), "minimal network", "watershed group", "grade" each defined in place | none | holds (vocabulary choices accepted) |
| 3 | NEWS: a slope limit prints at one precision in all of them | every limit formatter | chinook `grad()` :71, method `rule_words()` :69 and `#cuts` :452-453, stream-splits `lim()` :52: all `signif(100 * g, 3)`; stream-splits `grad()` (1 decimal) prints only segment slopes (:357, :372-373, :459) | none (by code) | holds |
| 4 | NEWS: the two stability counts say what they count | method step 8; chinook outcomes table | "exact habitat definition, all three parts at once" and "recommended slope limit in" / "all three parts at once, in" | n/a | holds |
| 5 | NEWS: stream-splits opens with its question and its answer for a user | stream-splits :145-165 | text | n/a | holds |
| 6 | NEWS: bundle rebuilt on the published run with the same words in step names, settings labels, diagrams; no "rule"; package names in code font, monospace in diagrams | `method.rds`; CSVs | `test-vignette-data.R` 257 pass, 0 fail (scratch worktree at HEAD); no "rule" or bare package name in any label, does, inputs, outputs or scripts cell (scan) | md5 test | holds |
| 7 | NEWS: register gains `structures`; `tuned_as` note; `flow_parent_edges` count dated | settings.csv; 0330 | `structures` row present, `test-settings-register.R` 274 pass; 0330:91 default "reported"; the count's date is wrong | register test | **fails** (finding 2; finding 1 for the research copy) |
| 8 | NEWS: `fdis_sites.csv` carries the span (#23), so the evidence is archived under a new id; restore with `PULL=TRUE scripts/0336-archive.R` | 0240; re-archive | 0240 select | n/a | holds (re-archive accepted) |
| 9 | NEWS: no published threshold or grade moved | tracked tables | branch diff touches no `data/thresholds*.csv` or `data/tune/` file | n/a | holds |

### Comments and descriptions (data-raw, 0240, 0299, vignette_method.R)

| # | Sentence | Checked against | Verdict |
|---|---|---|---|
| 10 | fdis_downstream_end_check.R:130-131: `fdis_sites.csv` carries this span from 0240, by the same function on the same line tops; computed here so the check runs on an older build | both use `knw_fdis_span()` on `max(upstream_route_measure)` per blue line from `fwa_stream_networks_sp` | holds |
| 11 | segment_flow_resolution_check.R:175-176: the same | same | holds |
| 12 | vignette_method.R:426-427: an HTML-like label, wrapped, escaped, backticked names in monospace | `lab()`: `&`, `<`, `>` escaped after `strwrap()`, then `FONT FACE="monospace"`; no backticked span in any diagram label holds a space, so no span is split across a `<BR/>` | holds |
| 13 | 0240:20-22: `fdis_sites.csv` carries the fished stretch, from the measure up the blue line for the fished length, cut at the top (`flag_span_capped`), by `knw_fdis_span()`; a missing, zero or sentinel length gives none | `R/fdis_span.R` (len NA unless 0 < len < 9999) | holds |
| 14 | 0240:113: each blue line's top measure, where the span is cut | query `max(upstream_route_measure) GROUP BY blue_line_key` | holds |
| 15 | 0240:193: the flag is named beside its measure, not swept up by `starts_with("flag_")` | source column is `span_capped`, renamed in the same `select()` | holds |
| 16 | 0299:22: v3's `fdis_sites` also gains the span (#23, #231) | 0240 | holds |
| 17 | 0299:127-129: v3 description: the stretch each visit fished, from its measure up the line for the fished length, `flag_span_capped` where the top cut it short | `knw_fdis_span()`; `tables_v3$table == "fdis_sites"` matches a row | holds |

### research/fdis_export.md

| # | Sentence | Checked against | Verdict |
|---|---|---|---|
| 18 | :3 Verified date for the span; "#231 (span published)" | 0299 (v3 unpublished) | **fails** (finding 4) |
| 19 | :263-264 `fdis_sites` carries the span since #231: 0240 writes both columns by `knw_fdis_span()` on each blue line's top | 0240 | holds |
| 20 | :264-265 the checks still compute it, so they run on an older build | rows 10-11 | holds |

### inst/method/pipeline.csv (labels and `does`)

| # | Cell | Checked against | Verdict |
|---|---|---|---|
| 21 | step 3 label, does, scripts, inputs (backticks only) | unchanged meaning | holds |
| 22 | step 4 does (backticks, ’) | unchanged meaning | holds |
| 23 | step 5 does: "slope" for gradient | `knw_link_place` joins the segment gradient | holds |
| 24 | step 6 label "Candidate habitat definitions"; does: a size floor, a slope limit, and an allowance near a river | `knw_tune_grid()` | holds |
| 25 | step 7 does: scored on held-out groups; close calls; the choice changes the fewest parts | `knw_tune_repick()` (departures, then score; `d_floor` omitted, accepted in round 3) | holds |
| 26 | step 8 does: more fold seeds, chosen on four folds and scored on the fifth, bootstrap resamples | `honest` nested selection, FOLDS 5 | holds |
| 27 | step 9 does: slope; "unless the curve does no better than no habitat definition" | `null_heldout_curve` gate | holds |
| 28 | step 10 label and does: `fresh`'s habitat test, hand-mapped habitat in `link`, the step that drops rearing with no spawning nearby | CLAUDE.md "link's CH rearing: regenerate it": predicate, user-habitat overlay, connectivity | holds |
| 29 | step 11 does (backticks) | unchanged | holds |

### inst/method/settings.csv (labels and notes changed)

| # | Key: new text | Checked against | Verdict |
|---|---|---|---|
| 30 | `sentinel_min`: least value read as a no-value code | 0230 `x >= sentinel_min` | holds |
| 31 | `flow_parent_edges` note: 11 visits on the full-network run of 2026-11-03 | evidence ledgers | **fails** (finding 2) |
| 32 | `walk_q`: river sizes a walk looks for downstream | `q_grid` | holds |
| 33 | `grid_mad`: average-flow floors tried | `knw_tune_grid` | holds |
| 34 | `grid_width`: channel-width floors tried | same | holds |
| 35 | `grid_grad`: slope limits tried | same | holds |
| 36 | `grid_q`: near-a-river allowance: river sizes tried | same | holds |
| 37 | `grid_d`: near-a-river allowance: distances tried | same | holds |
| 38 | `gradient_col`: slope the habitat definitions are scored on | `cols[grad]` | holds |
| 39 | `fit`: how each watershed group's own term is fitted | `fit = "fe"` | holds |
| 40 | `prior_sd`: prior spread on the data-set and period terms | prior on data set and era | holds |
| 41 | `se_region`: close-call width | `se_mult` | holds |
| 42 | `se_strict`: stricter close-call width | 1.96 reading | holds |
| 43 | `d_floor`: near-a-river distance under which the choice passes over a close call | `R/tune_repick.R:54-55` | holds |
| 44 | `smoke_tol_null`: trial run, tolerance against no habitat definition | `knw_tune_smoke` | holds |
| 45 | `smoke_coef_max`: trial run, largest coefficient other than a watershed group's | `knw_tune_smoke` (non-group coefficients) | holds |
| 46 | `flow_src`: flow source the habitat definitions read | `src` | holds |
| 47 | `era_breaks`: years that divide the periods | `c(-Inf, 1994, 2004, Inf)` | holds |
| 48 | `dist_cap`: longest walk distance the curve reads | `dist_cap_m` | holds |
| 49 | `q_default`: river size walked to where the choice has no allowance | `q_default` | holds |
| 50 | `curve_k`: (size, distance, slope) | `k` | holds |
| 51 | `grad_clamp`: slope ceiling the curve and grade read | `pmin(..., 0.2)` | holds |
| 52 | `grade_grad_col`: slope the grade reads on `link`'s segments | `grade_species.R` | holds |
| 53 | `grade_size_mad`: flow read under a definition sized by average flow | `grade_species.R` | holds |
| 54 | `grade_size_width`: width read under a definition sized by channel width | same | holds |
| 55 | `bridge_gradient`: connectivity bridge slope | link `cluster_bridge_gradient` | holds |
| 56 | `cmp_check_edges`: edge types of the electrofishing visits it counts | `compare_rules.R` | holds |
| 57 | `tuned_as` label: through-wetland structure reported as tuned | 0330 `TUNED_AS` | holds |
| 58 | `tuned_as` note: compares it with `default` alone; `STRUCTURES=all` runs every other structure | 0330:91, :346; `R/compare_rules.R:67-70` | holds |
| 59 | `structures` label: through-wetland structures the comparison runs; value `reported` | 0330:91 | holds (finding 1: research coverage) |
| 60 | `structures` note: the reported structure beside `default`; all to run every structure a species has | 0330:346; `compare_rules.R:67` | holds |
| 61 | `link_default_flow`: `discharge_source` in `link`'s `default` config | link config path | holds |

### vignettes/tuning-chinook-rearing.Rmd

| # | Sentence | Checked against | Guard | Verdict |
|---|---|---|---|---|
| 62 | :166-167 records put chinook in more small streams near rivers, fewer far, than `link`'s current fish habitat definition, its few thresholds on size and slope, allows | comparison; wetland pair said later (accepted) | :153 | holds |
| 63 | :168-172 current definitions kept in `default`, from New Graph's `bcfishpass` thresholds; `bcfishpass` described | unchanged substance | n/a | holds |
| 64 | :172-173 for chinook rearing, `link`'s current habitat definition is `words(dflt)` | computed | n/a | holds |
| 65 | map caption: watershed group defined; minimal network, the segments tuned on | `meta$schema` | :63 | holds |
| 66 | :189-193 Bulkley km on the minimal network, cut at barriers and slopes chinook cannot pass, not at observations, crossings, hand-mapped habitat | round 3 (lowest access gradient is chinook's) | :63 | holds |
| 67 | :196-198 the rest from the two definitions' slope limits and flow floors, and the connectivity step | `bk` breakdown | :153 | holds |
| 68 | :200 grade, the use to expect, from 0 to 1 | `R/grade.R` capped ratio | n/a | holds |
| 69 | table rows "Sites on/off the habitat that caught chinook" | `rate()` shares | :102 | holds |
| 70 | :219 `link`'s current habitat definition leaves that exception off | `dflt` has no exc | :83 `is.na(dflt$exc_q)` | holds |
| 71 | :274 another draw of watershed groups | folds are groups | n/a | holds |
| 72 | :278-280 the tuning takes the close call changing the fewest parts, then the best scorer, fixed before the run | `knw_tune_repick()` (`d_floor` omitted, accepted) | none | holds |
| 73 | :281 every close call changes all three parts, so the choice is the best scorer of them all | `departures`; `d_floor` path | :83 covers departures only | **fails as guarded** (finding 3; true on data) |
| 74 | :281-282 `link`'s is N SE behind | computed | :83 | holds |
| 75 | profile caption: each threshold value (accepted) | panels | n/a | holds |
| 76 | :333-336 at 1.96 the choice changes the fewest parts, keeps the slope limit, raises the floor, same allowance | `ch196` | :111-115 | holds |
| 77 | strict footnote "SE: standard error" | n/a | n/a | holds |
| 78 | outcomes cell: recommended definition, all three parts at once, in `boot_rec_share` | exact-rule share | n/a | holds |
| 79 | :386-389 median grade defined: 0 to 1, 1 as high as the top twentieth of reachable stream segments | `pmin(rate / q95, 1)` over accessible stream-branch | :137 | holds |
| 80 | :390 "The thresholds are a judgment call" | bullet text | n/a | holds |
| 81 | :400 beats `link`'s current habitat definition, not `bcfishpass`'s | no stream-order candidate | n/a | holds |
| 82 | Candidates row "from its three parts" | grid | n/a | holds |
| 83 | code comment :110 "departs from link's in fewer parts" | :111 `departures <` | :111 | holds |
| 84 | `grad()` at `signif(, 3)`; `bold_if` compares formatted strings | CH grid values distinct at 3 digits | n/a | holds |

### vignettes/tuning-method.Rmd

| # | Sentence | Checked against | Guard | Verdict |
|---|---|---|---|---|
| 85 | :127 a habitat definition writes that down as a few thresholds on size and slope | grid parts | n/a | holds |
| 86 | :127-129 this package, `knowledge`, tests those thresholds against the records | n/a | n/a | holds |
| 87 | :137-138 `fresh`, the stream network engine that applies them | n/a | n/a | holds |
| 88 | :147 each question is answered against a value in a config | link configs | n/a | holds |
| 89 | :153-154 threshold: a floor or a limit | vocabulary | n/a | holds |
| 90 | :154-156 a definition is the thresholds in up to three parts | `departures` counts three | n/a | holds |
| 91 | :156-158 a tuned threshold starts at `link`'s value and moves only where records support it | method | n/a | holds |
| 92 | :160-161 watershed group; scoring on whole groups left out | folds | n/a | holds |
| 93 | :161-162 segments, each with its own slope | link | n/a | holds |
| 94 | :162-164 minimal network cuts at barriers and slopes a species cannot pass; full also at crossings, hand-mapped habitat, observations | round 3 | :63 of bundle | holds |
| 95 | :210-211 FDIS = Fisheries Data Information System | bib entry title; research/fdis_export.md:12 | n/a | holds |
| 96 | :244-245 flows from the R package `wet`; PCIC expanded | `wet::wet_db_load` | n/a | holds |
| 97 | :266 thousands of definitions around `link`'s current habitat definition | grid | n/a | holds |
| 98 | :273-274 a score, how well it predicts catches in held-out groups (lower is better) | `knw_tune_score` | n/a | holds |
| 99 | :275-276 close calls within one SE; the choice changes the fewest parts | `se_region` = 1; repick (`d_floor` omitted, accepted) | none | holds |
| 100 | :287-289 exact definition, all three parts at once, on N splits, P of redraws; one part alone at least as high | `seeds_same_rec`, `boot_rec_share` | by construction | holds |
| 101 | :289-291 stayed a close call on all splits; choosing beat `link`'s current one held out | `st` | :90-99 | holds |
| 102 | :306 the habitat mapped by hand in `link` | overlay | n/a | holds |
| 103 | :355 from the close calls, fewest parts, then best scorer | repick | none | holds |
| 104 | :367 the choice can stay nearer `link`'s current one | 1.96 picks | n/a | holds |
| 105 | picks column header | n/a | n/a | holds |
| 106 | :410 full network cuts some streams where fish were observed | link full network | n/a | holds |
| 107 | :474 limits bullet: minimal network not cut at observations, crossings, hand-mapped habitat | link#441 | n/a | holds |
| 108 | :492-494 tested is not tuned: tuned chosen from records, tested re-run on another value | the `tested = yes` rows' notes | n/a | holds |
| 109 | :496-497 walk and hop | `ch_dist_profile.sql` | n/a | holds |
| 110 | :497-498 trial run | `knw_tune_smoke` | n/a | holds |
| 111 | :498-499 cloglog: a step of 1 multiplies the rate by about 2.7 | e | n/a | holds |
| 112 | :499-501 through-wetland structure; the door gives a stream line's test | `compare_rules.R:188` | n/a | holds |
| 113 | :84 comment: backticked names become code after escaping | `code_html()` | n/a | holds |
| 114 | `rule_words()` slope at `signif(, 3)` | row 3 | n/a | holds |

### vignettes/tuning-stream-splits.Rmd

| # | Sentence | Checked against | Guard | Verdict |
|---|---|---|---|---|
| 115 | :151-152 `link` maps where species reach, spawn and rear | n/a | n/a | holds |
| 116 | :152-155 cuts streams into segments, tests each against a definition (parts listed) | link via `fresh` | n/a | holds |
| 117 | :155-156 a segment's slope is its drop over its whole length | segment gradient | n/a | holds |
| 118 | :156-157 some cuts fall where fish were caught; change the cuts and the choice can change | bundle | :90 | holds |
| 119 | :157-159 limit X on the full network, Y on the minimal, which leaves out cuts at records, crossings, hand-mapped habitat | `s_of()` | :90 | holds |
| 120 | :159 yet the two draw much the same habitat | `hab_spread` | :101 | holds |
| 121 | :161-162 the slope limit is the best fit for the slopes it was tuned on | pick = best scorer on minimal | :104 covers departures only | **fails as guarded** (finding 3; true on data) |
| 122 | :162-164 a definition tuned there runs on the full network, each segment reading its minimal parent's slope | link#463 | n/a | holds |
| 123 | :164-165 in one watershed group the two differ in short pieces of small streams | map | `km_cls`/`small` guards | holds |
| 124-129 | :313-320 "What do `link` and `knowledge` do?": recipes; a recipe is a config; sets a habitat definition; obstacles; `fresh` runs it; files make a model traceable | moved text | n/a | holds |
| 130-133 | :322-329 `knowledge` the evidence tool; starts from life history; tunes values, keeps the smallest change to `link`'s current habitat definition; a habitat map steers effort | moved text | n/a | holds |
| 134 | :331-332 chinook rearing the worked example; research notes hold every species | moved text | n/a | holds |
| 135 | :521 candidates, each a different set of thresholds | grid | n/a | holds |
| 136 | :536-540 the choice changes the fewest parts, then the best scorer; every close call changes all three, so the choice is the best scorer | repick | :104 covers departures only | **fails as guarded** (finding 3; true on data) |

## Restated copies of what the branch changed

| Fact | Copies | Agree? |
|---|---|---|
| Step names (pipeline labels 3, 6, 7, 10) | method headings (from the CSV), `method.rds` diagrams (test-vignette-data), `research/bayesian_alignment.md` "The steps" rows 3, 6, 10 | research rows stale (finding 1, wording) |
| Settings keys (`structures` added) | `research/bayesian_alignment.md` "The settings", held to settings.csv by `data-raw/bayesian_alignment_check.R` | **no** (finding 1) |
| Old settings labels | grep of the repo outside `planning/`: none left | yes |
| `flow_parent_edges` count | settings.csv note; `research/bayesian_alignment.md:335`; NEWS ("dated") | **no** against the ledgers (finding 2) |
| Slope-limit formatter | chinook `grad()`, method `rule_words()` and `#cuts`, stream-splits `lim()`: all `signif(, 3)` | yes |
| `fdis_sites` span | CLAUDE.md:361, NEWS, 0240 header, 0299 header and description, research/fdis_export.md :3 and :263, both data-raw comments | yes, but research :3 "(span published)" (finding 4) |
| `structures` / `STRUCTURES` | settings.csv rows `tuned_as` and `structures`; 0330:91, :101, :346; `R/compare_rules.R:67-70`; CLAUDE.md:719 | yes |
| `tuned_as` = door | settings.csv; 0330 `TUNED_AS`; chinook guard :137 (`wl$structure == "door"`); method's door sentence; research/bayesian_alignment.md:390 | yes |

Table complete: 136 sentences or cells (rows 124-129 and 130-133 group moved sentences). Tests run in a scratch
worktree at HEAD: `test-settings-register.R` 274 pass, `test-vignette-data.R` 257 pass (3 skips), `test-pkgdown-navbar.R`
10 pass, no failures.

index, diff and changed files read from file
