## Checklist read

(Added by the orchestrating session, not the reviewer.) An enumeration round: the prompt gave the checklist index only to name each finding's rule, and asked for every candidate line to be checked against the code and sources, not against the convention files; no convention file was read in full or by heading. Index, diff and candidate list read from file.

# Code-check round 6 (#312): terminating enumeration

Read only, in the worktree at 607b87e7. Probes: `knw_fdis_species()` (`R/fdis_species.R`: `blocked`, and `status`'s
order present > unknown > blocked > absent); `data/fdis_species_codes.csv`'s `blocks_absence_of` (CH is blocked by AF,
AO, SA, SP; BT by the other char codes, TR, AF, SP); `data/fdis/derived/visits_species.csv` (`status` by
`absence_blocked`: no `unknown` row, so every blocked site is a "no catch, broader code" site); a recount of chinook
rearing's population with `pkgload::load_all()` and `knw_tune_run()`'s formals, as `data-raw/vignette_method.R`
builds `funnel_species` (7,918 sites meet the four conditions, 95 of them blocked, 7,823 left, in 111 groups);
`inst/vignette-data/method.rds` `funnel_species` (CH: in_range 17,942, not_blocked 17,812, no_barrier 7,823);
`data-raw/vignette_method.R:243–266` (step order); `R/link_flow.R` (`.knw_link_flow_sql()`, parent lateral) and
`fresh::frs_edge_types()`; `data/tune/*_summary.csv` `response` (rearing `U`; BT spawning the only fitted spawning
key, `S`); `data/literature_evidence.csv` (WCT rows by life stage and variable; the variables of rows 48, 75, 190,
389, 391, 471, 472, 1196, all `gradient`); `inst/receipt/*.yaml` `config_files`; `_pkgdown.yml`; the five articles'
titles; `git diff origin/main...HEAD` of README.md, CLAUDE.md and R/.

## Findings

- **[severity: fragile]** NEWS.md:3 — round 5's fix reads "a short section per species with its life history where
  the literature table has a row for it". The predicate the outcomes article follows (findings.md: "Westslope
  cutthroat rearing has no slope or size row ... so its section carries no life-history sentence") is a slope or
  stream-size row: every life-history sentence the article cites is a `gradient` row (48, 75, 190, 389, 391, 471, 472,
  1196). `data/literature_evidence.csv` holds 64 WCT rows, 34 of them rearing (temperature 25, velocity 5, degree days
  3, instream flow 1), so the literature table does have rows for WCT rearing's life history and its section still has
  none. Read as written, the bullet says WCT's section would carry one. The fix restated the predicate one condition
  short ("a row" for "a slope or size row"); "where the literature table has a slope or stream-size row for it" holds.
  - **Rule:** A proxy is not the property

- **[severity: fragile]** README.md:71–72 (outside round 5's set; branch-added) — "It links two articles that each take
  one of its questions in full", naming the stream-splits and Bayesian-practice articles. The methodology article says
  "Four questions have an article of their own" (tuning-method.Rmd:157) and links all four from its hub list: the
  outcomes article, the chinook article, and (through `#cuts` and `#bayes`) the two the README names. A count of two
  reads as the whole set and disagrees with the article's own count of four. Naming them as its two spokes ("It has two
  articles of its own that each take one of its questions in full") or "Two of the articles it links" would hold.
  - **Rule:** One fact derived twice

## Enumeration

Round 5's verdicts are taken for lines its fixes did not touch, each re-read once here (marked "R5, re-read"). Line
numbers are the worktree's at 607b87e7: tuning-method.Rmd lines after 463 sit two lower than round 5's numbering, and
lines after 609 three lower. "No claim" groups hold only code, markup, YAML, guard mechanics or blank lines.

**NEWS.md** (5 lines)
| line | claim | source | verdict |
|---|---|---|---|
| diff header, 1, 2, 4 | no claim | | |
| 3 | tuning articles as two hubs and their spokes | `_pkgdown.yml` sections, method hub list, outcomes | held |
| 3 | outcomes: one table of the seven tuned species and stages against `link`'s definition at 0.78.1 | outcomes guard :72 (`nrow(t7) == 7`, `link_v == "0.78.1"`) | held |
| 3 (fix touched) | a short section per species with its life history "where the literature table has a row for it" | WCT has 34 rearing rows and no life-history sentence; the article's predicate is a slope or size row | **failed** (finding 1, fragile) |
| 3 | each section says what changed and what weakens it | sections :147–264 (chinook says none points against it) | held |
| 3 | reads `outcomes`, built by the helper behind `research/tuning/README.md`’s table | `data-raw/vignette_method.R`, `.knw_report_outcomes()` | held |
| 3 | methodology article answers questions with an article of their own in a sentence or two and links each; gains a Bayesian-practice section and Terms | method :157–167, `#bayes` :419, `#terms` :569 | held |
| 3 | Articles menu has two sections, each hub first | `_pkgdown.yml` navbar and `articles:` | held |
| 3 | stream-splits gains a cuts table, names the builds, links `default_parent` | stream-splits :390–426, :181–182, :638–639 | held |
| 3 | no setting's value moves; settings.csv md5 does; evidence, grade, habitat-grade, threshold receipts carry new recipe ids | round 5's merge by key (only `label`, `note` differ); `config_files` in `inst/receipt/{evidence,grade,habitat_grade,thresholds}.yaml` | held |

**README.md** (9 lines)
| line | claim | source | verdict |
|---|---|---|---|
| diff header | no claim | | |
| 70–71 | method article: how the tuning works, every species by the same steps, its limits | method article | held |
| 71–72 | "It links two articles that each take one of its questions in full" | method :157 "Four questions have an article of their own", four linked | **failed** (finding 2, fragile) |
| 73, 75, 76, 78 | titles and URLs | vignettes' `title:`; `_pkgdown.yml` (Bayesian-practice built at its own URL) | held |
| 74 | stream-splits: how where `link` cuts a stream changes the slope limit the records choose | stream-splits; method `#cuts` guard (CH limit differs) | held |
| 77 | outcomes: what the tuning found, species by species; chinook rearing has an article of its own | outcomes; chinook article | held |

**inst/method/pipeline.csv** (4 lines)
| line | claim | source | verdict |
|---|---|---|---|
| diff header | no claim | | |
| 3 (step 2) | two matches; nearest named stream within reach even past a nearer; no code → nearest, kept when near enough; code naming no stream in reach → dropped | `knw_fdis_place()`, `knw_fdis_quality()` | held (R5, re-read) |
| 5 (step 4) | `pick` routed unless absent or, on own line, far under the balance | settings `flow_far_low` | held (R5, re-read) |
| 9 (step 8) | made again on other dealings, four-then-fifth, redraws | `knw_tune_score()` | held (R5, re-read) |

**inst/method/settings.csv** (29 lines: diff header + 28 rows)
| key(s) | source | verdict |
|---|---|---|
| diff header | no claim | |
| sentinel_min; snap_search, snap_limit, snap_limit_code, snap_edges_excluded; ws50_code_length, ws50_code_zeros | `0230`, `knw_fdis_place()`; 3 + 7 × 6 = 45, 42 | held (R5, re-read) |
| flow_far_low; cw_agree_min | wet `routed_far_low`; `knw_link_width()` | held (R5, re-read) |
| flow_parent_edges ("Edge types a segment with no flow of its own never borrows flow from", 1100;1150;1300;1350;2300) | `R/link_flow.R:89` `NOT IN (1100, 1150, 1300, 1350, 2300)` | held (re-read the SQL) |
| regulated_edges; wetland_ha_min, lake_ha_min | `R/link_regulated.R`; `knw_link_width()` | held (R5, re-read) |
| seed, folds, fit, prior_sd, smoke_tol_null; spawn_codes; seeds_more, n_boot, seed_boot | `knw_tune_run()`, `knw_tune_score()`, `knw_tune_smoke()`, `knw_spawner_evidence()` | held (R5, re-read) |
| curve_k, grade_ref, grade_classes, dist_offset; bridge_distance, bridge_gradient | `knw_tune_curve()`, `knw_grade()`; link v0.78.1 `parameters_fresh.csv` | held (R5, re-read) |
| (all rows) no value, unit, step or source moved | round 5's merge by key | held (R5) |

**vignettes/tuning-bayesian-practice.Rmd** (3 lines): diff header and blank no claim; :138 back-link to
`tuning-method.html#bayes`, section at method :419 — held (R5, re-read).

**vignettes/tuning-chinook-rearing.Rmd** (27 lines)
| line(s) | claim | source | verdict |
|---|---|---|---|
| diff header, 47–55, 59, 61, 179 | no claim | | |
| 56–58 `line_words` | edge types 1000, 1100, 2000, 2300 (settings `edge_stream`), not through a wetland, waterbody tests | `.tune_base()`, settings :30 | held (R5, re-read) |
| 60 `link_steps` | three stages | `0330` | held (R5, re-read) |
| 178 | back-link to `tuning-outcomes.html#chinook` | outcomes :184 | held (R5, re-read) |
| 211 | minimal network leaves out cuts at fish, crossings, hand-mapped ends | stream-splits cuts table | held (R5, re-read) |
| 244–247 | footnote: network, steps, wetland lines, site set | `0330` | held (R5, re-read) |
| 255 | first-order into order 5+ counts on width-sized streams | R3 | held (R5, re-read) |
| 428 Records (fix touched) | `visits_in` 7,823 sites in 111 groups; 45 groups both outcomes | `CH_rear_summary.csv` (7823, 111, 45); recount 7,823 in 111 | held |
| 428 Records (fix touched) | the 7,823 are those on stream lines, with the fished area, with no barrier, in the groups `link` modelled chinook in, "less those where no chinook were caught but fish were recorded under a broader code that could include chinook" | recount: 7,918 meet the four, 95 blocked, 7,918 − 95 = 7,823; `blocked` = `!present` and a caught code whose `blocks_absence_of` names CH (AF, AO, SA, SP: all broader); no `unknown`-status visit exists, so none escapes the clause | held |
| 429 Placement | 500 m code-named, else dropped; no code → nearest within 200 m | `knw_fdis_place()`, `knw_fdis_quality()` | held (R5, re-read) |
| 434 Run by | `fresh` through `link_steps` | `0330` | held (R5, re-read) |
| 435 Left out | not caught but broader code, off stream lines, area, barrier | `knw_fdis_species()`, `.tune_population()` | held (re-read; now matches Records) |

**vignettes/tuning-method.Rmd** (148 lines)
| line(s) | claim | source | verdict |
|---|---|---|---|
| diff header, 87–90, 158, 168, 227–228, 411–412, 417–418, 420–422, 428–429, 440, 553, 570–571, 587, 592–593, 627 | no claim | | |
| 91–92, 413–416, 423–427, 572–573, 588–591 (guard comments) | match their `stopifnot()` | chunks | held (R5, re-read) |
| 157–167 hub list | four questions, 7 tuned, flow and near-river, "It can", two to change | `outcomes`, guards | held (R5, re-read) |
| 182–186 | full network's extra cuts; stream line definition | `.tune_base()`, settings `edge_stream` | held (R5, re-read) |
| 191–192 | WCT underpowered; makes 7 | inline guard | held (R5, re-read) |
| 236–237, 283 | 51,587; repeat survey once; drop reasons; 45,529 | `funnel` | held (R5, re-read) |
| 309–314 | three re-choosings; chinook numbers | `stability`, guard | held (R5, re-read) |
| 379–381, 393, 398, 404 | pick order and allowance rule; both widths; headers | `.tune_pick()`, `picks` | held (R5, re-read) |
| 408–410 | 0.78.1; 0.107.0 holds GR rearing to 5.49 % | link v0.107.0 | held (R5, re-read) |
| 430–439 #bayes | three ways, hedged; penalty; all/none groups left out; two to change | spoke, `scope` guard | held (R5, re-read) |
| 461–463 | stream line, edge types, waterbody tests; fished area; groups `link` models; no barrier | `.tune_population()`, funnel steps `stream_branch`, `fished_area`, `in_range`, `no_barrier` | held |
| 463–465 (fix touched) | "A site where the species was not caught is also dropped when fish there were recorded under a broader code that could include it ... since that code could hide it" | `status == "blocked"` drop; funnel step `not_blocked`, column "not hidden"; codes table | held; the sentences now name every step the table under them prints (stream line, fished area, where expected, not hidden, no barrier, then scored groups) |
| 465–466 | the score uses the groups where the species was caught at some sites and not others | `groups_both`, `scored` step | held (R5, re-read) |
| 509–515 #cuts | full network cuts at fish; CH limits; others moved; stamp | `cut_points.rds`, guard | held (R5, re-read) |
| 532 | crews' slope at N of the placed sites | inline guard | held (R5, re-read) |
| 574–586 edge words | each code's words against FWA's table | `fresh::frs_edge_types()` | held (re-read) |
| 594–601 | blue line and measure; edge type list; 1:50k code | FWA; `ws50_code_length` | held (R5, re-read) |
| 602 | `pick` is `wet`’s default flow (step 4); `mad_pick` the segment's mean annual flow from it | `R/link_flow.R:45` | held |
| 602–604 (fix touched) | a segment with none of its own borrows the flow of the nearest segment not of edge types 1100, 1150, 1300, 1350, 2300, on its own line or the main stem it lies beside | `R/link_flow.R:86–91`: fires when `own.mad_pick IS NULL` (or no codes, but then `mad_pick` stays the own flow, :45), `p.blue_line_key IN (s.watershed_key, s.blue_line_key)`, `p.edge_type NOT IN (1100, 1150, 1300, 1350, 2300)`, `ORDER BY p.geom <-> s.geom`; edge 1410 parents now admitted by the words | held |
| 605–606 `fe` | group base rate, fixed effect, no pooling | `knw_tune_score()` | held (R5, re-read) |
| 607–609 | folds, seed, redraw with replacement, same size | `knw_tune_score()` | held (R5, re-read) |
| 610–612 Deviance (fix touched) | what was recorded: the catch for rearing, spawner evidence for bull trout spawning; summed over sites | summaries: every rearing key `response = U`; BT spawning `S`, the only fitted spawning key (others 0 groups) | held |
| 613–615 | penalty, normal prior 2.5 on cloglog; cloglog step ×2.7 | `knw_tune_score()`; definition | held (R5, re-read) |
| 616–618 | walk and hop; trial run | `inst/sql/ch_dist_profile.sql`; `knw_tune_smoke()` | held (R5, re-read) |
| 619–621 | maturity codes; coded set; BT spawner evidence | `knw_spawner_evidence()` | held (R5, re-read) |
| 622–626 | connectivity 10 km, 5 %; door | link v0.78.1; `R/compare_rules.R` | held (R5, re-read) |

**vignettes/tuning-outcomes.Rmd** (295 lines; untouched by round 5's fixes)
| line(s) | claim | source | verdict |
|---|---|---|---|
| diff header and the no-claim groups round 5 listed | no claim | | |
| 38, 70–87 | comments match guards; one version 0.78.1; CH near-river 1,000 m | bundle | held (R5, re-read) |
| 90–103 | definition; 7 tuned; less/more; lost; WCT on 6; 15 others | `outcomes`, guard | held (R5, re-read) |
| 107–109, 126–132 | default at 0.78.1; km; "beat"; grade gate by response; CH wetland lines within 1 km | `.knw_report_outcomes()`, `R/tune_run.R:290`, summaries | held (R5, re-read) |
| 135–143 | `default_tuned`; 0.107.0's three changes; two kept; flow floor | link v0.107.0, v0.112.1 | held (R5, re-read) |
| 147–164 | Bustard and Schell p. 106 (row 190); McPhail and Baxter p. 5 (row 75); BT changes; spawner evidence; weaknesses | rows, `outcomes`, `knw_spawner_evidence()` | held (R5, re-read) |
| 167–177, 197–202, 214–216, 231–235, 249–251, 267–271 | guards match prose | bundle | held (R5, re-read) |
| 180–194 | research links; Kirsch p. 42 (row 48); CH changes; none against | `test-tuning-report.R`, row 48, guard | held (R5, re-read) |
| 207–211 | Porter p. 67 (rows 471–472); CO; grade not published | rows, guard | held (R5, re-read) |
| 221–228 | Stamford p. 16 (row 1196); GR; three checks | row, guard | held (R5, re-read) |
| 240–246 | Cooney and Holzer p. C-17 (rows 389, 391); ST; 11 of 78 | rows, guard | held (R5, re-read) |
| 256–264 | WCT flow, slope, % more, 6 < 10, four checks | guard | held (R5, re-read) |
| 276–281, 285 | other spawning; no stream test; not modelled; stamp | `knw_spawner_evidence()`, guard, `meta` | held (R5, re-read) |

**vignettes/tuning-stream-splits.Rmd** (70 lines; untouched by round 5's fixes)
| line(s) | claim | source | verdict |
|---|---|---|---|
| diff header, 54–59, 167, 390, 396–400, 408–415, 422–423, 427–428 | no claim | | |
| 158–160, 391–395, 424–426 | guard comments match | guards | held (R5, re-read) |
| 166 | back-link to `#cuts` | method :507 | held (R5, re-read) |
| 176–177, 181–182 | minimal leaves out fish, crossings, hand-mapped cuts; `default_parent` since 0.81.0, four groups | cuts table; link v0.81.0 | held (R5, re-read) |
| 350, 381–382, 401–407 | research write-up; both networks' cuts; 15/20/25 % | `research/tuning/`; link v0.78.1 | held (R5, re-read) |
| 416–421 | barrier lift, five Pacific salmon records since 1990 unless the control table; builds named | `lnk_barrier_overrides()` v0.78.1; `setups$link_run` | held (R5, re-read) |
| 551, 573, 638–639, 649–655, 661–662 | caption; before both-outcomes filter; `default_parent` transfer; three cuts together; scored visits; stamp | `vignette_cut_points.R`, bundle, guard | held (R5, re-read) |

**Counts.** Lines walked: 590 (NEWS 5, README 9, pipeline 4, settings 29, bayesian 3, chinook 27, method 148,
outcomes 295, stream-splits 70). Claims checked: 160 (NEWS 9, README 6, pipeline 3, settings 28, bayesian 1, chinook
17, method 45, outcomes 33, stream-splits 18). Held: 158. Failed: 2 (findings 1 and 2, both fragile). Round 5's four
bugs: each now held (Records definition reproduces 7,823; #lost names the "not hidden" step; `mad_pick` states the
`NOT IN` list; Deviance names spawner evidence).

## Copies of changed facts

| fact (changed by round 5's fixes) | copy | verdict |
|---|---|---|
| Blocked-absence rule (a site that did not catch the species is dropped when fish were recorded under a broader code that could include it) | tuning-chinook-rearing.Rmd:428 (Records) | agrees; its count reproduces |
| | tuning-chinook-rearing.Rmd:435 (Left out) | agrees |
| | tuning-method.Rmd:463–465 (#lost) and :478 (column "not hidden") | agree; the column is now defined |
| | `R/tune_run.R:309` comment, `R/site_gradient.R:14` roxygen ("not blocked"); `R/fdis_species.R` roxygen | agree |
| | CLAUDE.md, NEWS.md, README.md, settings.csv, pipeline.csv, outcomes, stream-splits, bayesian-practice | no copy |
| `mad_pick` parent fallback (any segment but edge types 1100, 1150, 1300, 1350, 2300, on its own line or its main line) | tuning-method.Rmd:602–604 (Terms) | agrees |
| | settings.csv `flow_parent_edges` label and `where` | agrees |
| | `R/link_flow.R:9` roxygen ("the nearest primary-flow segment") | disagrees in the old way (an edge 1410 connector parent is not primary flow); pre-existing on `origin/main`, not in the candidate set, not counted |
| | CLAUDE.md (#161's parent flow: a tie goes to the lower id) | agrees; names no edge types |
| What the score's deviance measures (the catch for rearing, spawner evidence for BT spawning) | tuning-method.Rmd:610–612 (Terms) | agrees |
| | tuning-outcomes.Rmd:128–130 footnote, :156–158, :210, :276–277 | agree |
| | inst/method/checks.csv `curve_gate` question ("detection for rearing, spawner evidence ...") | agrees |
| | tuning-bayesian-practice.Rmd:170, :479, :500; tuning-method.Rmd steps 7, 9 and #se | rearing reading only; pre-existing on `origin/main` (accepted in findings.md), not counted |
| | CLAUDE.md (`research/tuning` pages worded by `response`) | agrees |
| Which outcomes sections carry a life-history sentence | NEWS.md:3 | **one condition short** (finding 1) |
| | CLAUDE.md:105 ("each life-history sentence cited to a literature row read against its PDF") | agrees (claims no section has one where it has none) |
| | planning/active/findings.md:136 ("no slope or size row") | agrees; the predicate NEWS should carry |
