## Checklist read

(Added by the orchestrating session, not the reviewer.) An enumeration round: the prompt gave the checklist index only to name each finding's rule, and asked for every candidate line to be checked against the code and sources, not against the convention files; no convention file was read in full or by heading. Index, diff and candidate list read from file.

# Code-check round 4 (#312): terminating enumeration

Read only. Probes: `.tune_base()`, `.tune_population()`, `knw_fdis_species()`'s `blocked` line, `knw_link_width()`'s
waterbody SQL, `knw_link_flow()`'s parent SQL, `knw_tune_score()` (`prior_sd`, the ridge's `pen` columns, the
bootstrap and nested loops), `.tune_pick()`, `knw_grade()`, `knw_spawner_evidence()`, `knw_fdis_place()`'s
documentation, `0230`'s sentinel lines, `0330`'s `groups_sp()`, `.knw_report_outcomes()`, `R/receipt.R`'s config files;
the bundle `inst/vignette-data/method.rds` (`outcomes`, `funnel`, `funnel_species`, `stability`); the worktree's
`data/fdis/derived/visits_link.csv`, `data/tune/*_tune.csv`, `data/tune/CH_rear_summary.csv`,
`data/compare/{BT_spawn,GR_rear,WCT_rear}_checks.csv` and `.knw_checks_eval()` on four keys; `data/literature_evidence.csv`
rows 48, 75, 190, 389, 391, 471, 472, 1196 with their notes; `link` at `v0.78.1` (`parameters_fresh.csv`,
`lnk_barrier_overrides()`, `lnk_pipeline_prepare.R`'s call), `v0.106.1`..`v0.107.0` (thresholds diff), `v0.81.0`
(`default_parent`, `research/minimal_network.md`), `v0.112.1` (`default_tuned/README.md`); `fresh::frs_edge_types()`.

## Findings

- **[severity: bug]** vignettes/tuning-method.Rmd:463–464 and vignettes/tuning-chinook-rearing.Rmd:428 (Records row) —
  round 3's fix put the blocked-absence condition back as a list item of its own: "keeps the sites ...: on a stream
  line (...), with a fished area of ..., in the watershed groups `link` models the species in, **where it was not
  caught**, no fish recorded under a broader code that could include it (...), and no natural barrier to it
  downstream", and in the Records row "those on ordinary stream lines (...), with a fished area of ..., **where no
  chinook were caught**, no fish recorded under a broader code ..., and with no natural barrier". Read as the list it
  is written as, both sentences say the kept population is sites where the species was not caught, which the code
  does not do: `.tune_population()` drops only `status == "blocked"`, and `knw_fdis_species()` sets
  `blocked[k] <- !present[k] && any(...)`, so the rule is "caught, or no broader code" (a disjunction), and the
  sentences now state a conjunction. The chinook population they describe holds 234 sites that caught chinook among
  the 4,858 scored (`CH_rear_tune.csv`, default row), which the same Records row prints two clauses later. The Left out
  row (:435, "with no chinook caught but fish recorded under a broader code") states the rule correctly; the fix of the
  full statement was right there and the two list forms were patched with a phrase, not with the condition's shape.
  Something like "and, where it was not caught, no fish recorded under a broader code ..." would carry it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** vignettes/tuning-outcomes.Rmd:128–129 (table footnote, printed under every row) — "\"Grade\": the
  use to expect on each stretch of stream, published only where the model behind it predicts the catch on groups left
  out better than no habitat definition at all." For bull trout spawning, a row of the table with grade "published",
  the model behind the grade predicts spawner evidence, not the catch: `knw_tune_run()` fits spawning's curve on `S`
  from `knw_spawner_evidence()`, and the check register's `curve_gate` question says so ("detection for rearing,
  spawner evidence for spawning"). The footnote restates the gate from its rearing reading and drops the stage
  condition, so it is false of one of its seven rows. The article's own bull trout section words it right ("Spawning
  is scored on spawner evidence"), and the research pages word a page by the summary's `response`.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Enumeration

Source of truth named per group; "no claim" groups hold only code, markup, headers, guards' mechanics or blank lines.

**inst/method/pipeline.csv** (4 lines: diff header + rows 3, 5, 9)
| line | claim | source | verdict |
|---|---|---|---|
| header | no claim | | |
| 3 (step 2) | two snaps; nearest named stream within reach even past a nearer one; no code → nearest, kept when near enough; code naming no stream in reach → dropped | `knw_fdis_place()` doc, `knw_fdis_quality()` `ws50_mismatch` step, funnel | held |
| 5 (step 4) | default flow PCIC routed unless absent or, on own line, far under the balance | settings `flow_far_low` (0.2), wet ref | held |
| 9 (step 8) | other fold dealings, four-then-fifth, redraws | `knw_tune_score()` `extra` block | held |

**inst/method/settings.csv** (29 lines: diff header + 28 rows)
| key | source | verdict |
|---|---|---|
| sentinel_min ("... in counts, fishing time and fished length and width", 9999) | `0230` lines 97, 111, 170–179, 256 | held (R3 fix) |
| snap_search, snap_limit, snap_limit_code, snap_edges_excluded | `0230`, `knw_fdis_place()` | held |
| ws50_code_length (45 = 3 + 7×6), ws50_code_zeros (42) | `0230`, research/fdis_export.md | held |
| flow_far_low | wet's `routed_far_low` | held |
| cw_agree_min ("within 5 % of the stored ones") | `knw_link_width()` `tol = 0.05` on `MODELLED` rows; `0310` passes `agree_min` | held |
| flow_parent_edges | `R/link_flow.R:89` `p.edge_type NOT IN` | held |
| regulated_edges | `R/link_regulated.R` | held |
| wetland_ha_min ("Smallest wetland whose lines are wetland lines"), lake_ha_min | `knw_link_width()` SQL (`area_ha >= %2$s`, lakes and man-made ≥ `%3$s`); measured: no stream-type visit has `wb_lake` from a man-made waterbody alone (0 of 32,097 with `wb_any_lake` FALSE are `wb_lake` TRUE) | held (R3 fix) |
| seed, folds, fit, seeds_more, n_boot, seed_boot | `knw_tune_run()`/`knw_tune_score()` formals | held |
| prior_sd ("Spread (standard deviation) of the normal prior that holds the data-set and period terms near zero") | `knw_tune_score()` `@param prior_sd`, `pen = grepl("^(data_set|era)")`, `knw_tune_curve()` `paraPen` on the nuisance terms | held (R3 fix) |
| smoke_tol_null | `knw_tune_smoke()` check 1 | held |
| spawn_codes | `knw_spawner_evidence()` `coded` | held |
| curve_k ("size, distance and slope") | `knw_tune_curve()` `k = c(size, dist, grad)` | held |
| grade_ref ("Quantile ... on reachable stream segments that a grade of 1 stands for") | `knw_grade()` `quantile(acc, ref_quantile)`, `pmin(rate / reference, 1)` | held |
| grade_classes, dist_offset | `knw_grade()`, `R/tune_curve.R` | held |
| bridge_distance, bridge_gradient | link `parameters_fresh.csv` v0.78.1 (10000, 0.05) | held |

**vignettes/tuning-bayesian-practice.Rmd** (3 lines): diff header and blank no claim; :138 back-link to `tuning-method.html#bayes` — the section exists — held.

**vignettes/tuning-chinook-rearing.Rmd** (27 lines)
| line(s) | claim | source | verdict |
|---|---|---|---|
| header, 47–55, 59, 61, 179 | no claim (code, guard, blank) | | |
| 56–58 `line_words` | edge types 1000, 1100, 2000, 2300; single-line streams and canals not through a wetland; not in a river polygon, wetland ≥ 1 ha, lake ≥ 100 ha | `.tune_base()` | held (R3 fix) |
| 60 `link_steps` | three stages in order | CLAUDE.md "link's CH rearing", `0330` | held |
| 178 | back-link to `tuning-outcomes.html#chinook` | section exists | held |
| 211 | minimal network cuts at barriers and chinook's impassable slopes, not at fish, crossings, hand-mapped ends | stream-splits cuts table, link v0.81.0 notes | held |
| 244–247 (footnote) | groups `link` classified for chinook, minimal network, `link_steps`; wetland lines in both totals; sites on reachable stream, river, wetland lines, wider set | `0330` `groups_sp()`, compare rules | held |
| 255 | bcfishpass width exception on first-order into order ≥ 5 | R3's check of the SQL at the pin | held |
| 428 Records | count and groups | `CH_rear_summary.csv` (7,823; 111; 45) | held |
| 428 Records | stream lines (`line_words`), fished area, natural barrier, groups modelled | `.tune_base()`, `.tune_population()` | held |
| 428 Records | "where no chinook were caught, no fish recorded under a broader code" | `knw_fdis_species()`, `.tune_population()` | **failed** (finding 1) |
| 429 Placement | code-named stream within 500 m, else dropped; no code → nearest within 200 m | `knw_fdis_place()`, `knw_fdis_quality()` | held |
| 434 Run by | `fresh` through `link_steps` | `0330` | held |
| 435 Left out | `bcfishobs` not scored; sites off stream lines, outside area, no chinook but broader code, barrier | `.tune_population()`, `blocked` line | held |

**vignettes/tuning-method.Rmd** (146 lines)
| line(s) | claim | source | verdict |
|---|---|---|---|
| header, 87–90, 168, 227–228, 412, 417–418, 420–422, 428–429, 440, 552, 569–570, 586, 591–592, 625 | no claim (code, markup, blank, link to Terms) | | |
| 91–92, 413–416, 423–427 (guard comments) | each comment matches its `stopifnot()` | the chunk | held |
| 157–167 hub list | four questions with articles; 7 tuned; flow and near-river for chinook; "It can"; Bayesian "it does, with two to change" | `outcomes`, guards, spoke answer | held |
| 182–186 Terms stream line and full network | edge types and waterbody tests; full network's extra cuts | `.tune_base()`, link v0.81.0 notes | held (R3 fix) |
| 191–192 | WCT underpowered; makes 7 | inline guard | held |
| 236–237 | 51,587 visits, a survey loaded twice counted once | `funnel` row 1, `0230` repeat drop | held |
| 283 | drop reasons at step 5; 45,529 of 51,587 remain | `funnel` rows 6–9 | held |
| 309–314 | three re-choosings; CH 4 of 4, 9.5 %, all 4 close calls, 1,323 against 1,460 | `stability`, guard :98 | held |
| 379–381 | pick: fewest parts, then best score; under 200 m allowance → first close call with none or ≥ 200 m | `.tune_pick()`; no unconverged rule in any key's region (measured) | held |
| 393, 398, 404 | both widths reported; table headers | `picks` | held |
| 408–410 | default at 0.78.1; 0.107.0 holds grayling rearing to 5.49 % | link v0.106.1..v0.107.0 diff | held |
| 430–439 #bayes | follows *Statistical Rethinking* in three ways, the third hedged; prior as penalty; score leaves out all/none groups; two things to change | spoke's answer (:146–155), `scope` guard | held (R3 fix) |
| 461–462 | stream line, edge types and waterbody tests | `.tune_base()` | held (R3 fix) |
| 463–464 | "where it was not caught, no fish recorded under a broader code ..." | `knw_fdis_species()`, `.tune_population()` | **failed** (finding 1) |
| 463–464 | groups `link` models, no natural barrier | `in_range`, `barrier_dnstr_<sp>` | held |
| 508–514 #cuts | full network cuts at fish; CH 13 % against 9 %; other keys moved; data stamp | `cut_points.rds`, guard | held |
| 531 | crews' slope at N of the 45,529 after step 5 | inline guard | held |
| 571–572 (comment), 573–585 edge words, 587–590 guard | each word against FWA's code table | `fresh::frs_edge_types()` | held |
| 593–595 | blue line and measure | FWA | held |
| 596–597 | edge type list | as above | held |
| 598–600 | 1:50k code: 3-digit basin, 6-digit levels; Atlas cross-reference | `ws50_code_length`, `fwa_streams_20k_50k` | held |
| 601–603 | `pick`, `mad_pick`; borrow from nearest non-secondary segment on own line or main stem | `R/link_flow.R` parent SQL | held |
| 604–605 `fe` | group intercept, no pooling | `knw_tune_score()` doc | held |
| 606–608 | folds, seed, redraw with replacement, same size | `sample.int(nw, nw, replace = TRUE)` | held |
| 609–612 | deviance; penalty a normal prior of 2.5 on cloglog | `knw_tune_score()` | held |
| 613 | cloglog step of 1 multiplies rate by ~2.7 | definition | held |
| 614–615 | walk and hop | `inst/sql/ch_dist_profile.sql` (CLAUDE.md) | held |
| 616 | trial run on a handful of definitions | `knw_tune_run()` doc | held |
| 617–619 | maturity codes; coded; BT spawner evidence SP/ST or M Aug–Oct | `knw_spawner_evidence()` lines 47–53 | held |
| 620–622 | connectivity step, 10 km, 5 % | link v0.78.1 `parameters_fresh.csv`, `frs_cluster()` (R3) | held |
| 623–624 | door gives wetland lines the stream test (grad and (size or exception)) | `R/compare_rules.R:188,193` | held |

**vignettes/tuning-outcomes.Rmd** (294 lines)
| line(s) | claim | source | verdict |
|---|---|---|---|
| header, 1–37, 39–69, 111–124, 132–133, 143–145, 149, 158, 164–165, 177–178, 182–184, 194–195, 202–205, 211–212, 216–219, 228–229, 235–238, 246–247, 251–254, 264–265, 271–274, 281–293 | no claim (YAML, code, markup, blank, citation chunk) | | |
| 38, 70–87 (comments and guard) | each comment matches its guard; keys, version, CH's wetland allowance at 1,000 m | bundle | held |
| 90–95 | definition; what `knowledge` and `link` do | package | held |
| 97–103 answer | 7 tuned; less for BT, CH, CO, ST rearing; more for BT spawning, GR, WCT; lost on GR, ST, WCT; WCT on 6 groups; 15 others | `outcomes`, guard | held |
| 107–109 | default at 0.78.1; km on the minimal network across groups `link` models the species in | `.knw_report_outcomes()` (`ALL` row), `0330` `groups_sp()` | held |
| 125–127 footnote "beat" | four-then-fifth, summed over five | `honest_dev_rec` < `honest_dev_default` | held |
| 128–129 footnote "grade" | "predicts the catch" for every row | `curve_gate` register row; BT spawning's curve is on `S` | **failed** (finding 2) |
| 129–131 footnote | CH default also counts wetland lines within 1 km of a large river | `rule_default_compare`, guard | held |
| 134–142 | `default_tuned` from the tuning; 0.107.0's three changes (5.49 %, 0.28→0.5, 4→3 m); two kept; width-tuned keys keep the flow floor | link v0.106.1..v0.107.0 diff; v0.112.1 `default_tuned/README.md` | held |
| 146–148 | Bustard and Schell p. 106 (33 places, 1–14.5 %); McPhail and Baxter p. 5 | rows 190, 75 | held |
| 150–157 | BT rearing flow 0.35, 43 % less; spawning 5.49→25 %, near-river, 65 % more; spawner evidence; 22 groups | `outcomes`, `knw_spawner_evidence()` | held |
| 159–163 | BT weaknesses (`fdis_inside`, `bcfishobs_lift`); much steeper than described | `.knw_checks_eval()`; BT spawning's lift difference −0.62 (−0.72, −0.50) | held |
| 166–176, 196–201, 213–215, 230–234, 248–250, 266–270 (guards) | match prose | bundle | held |
| 179–181, 190–193 | research page links | `test-tuning-report.R` | held |
| 185–190 | Kirsch p. 42; CH flow, 1 km, steeper slope, 16 % less; no check against | row 48, `outcomes` | held |
| 206–210 | Porter p. 67 (2.45–3.25 % high, low above); CO 3 % less; `curve_gate` | rows 471–472, `outcomes` | held |
| 220–227 | Stamford p. 16; GR 3.49→5.49 %, 11 % more; three checks away | row 1196, `.knw_checks_eval()` (inside 0.147 < 0.154; lift difference −0.30, hi −0.19) | held |
| 239–245 | Cooney and Holzer p. C-17 (0.5–4 %, 3.8–25 m, not confined; > 7 % none); ST 18 % less; `nested`; 11 of 78 | rows 389, 391, `outcomes` | held |
| 255–263 | WCT flow 0.03, 8.49→25 %, 18 % more, 6 < 10, four more checks | `outcomes`, `power_wsg`, lift difference −0.075 (hi −0.039) | held |
| 275–280 | spawning no response; no stream test; not modelled | `outcomes` statuses | held |
| 284 | data stamp | bundle `meta` | held |

**vignettes/tuning-stream-splits.Rmd** (70 lines)
| line(s) | claim | source | verdict |
|---|---|---|---|
| header, 54–59, 167, 390, 396–400, 408–415, 422–423, 427–428 | no claim (code, markup, blank) | | |
| 158–160 | scored visits a subset; every crossing chinook catch among them | guard | held |
| 166 | back-link to `tuning-method.html#cuts` | section exists | held |
| 176–177 | minimal leaves out fish, crossing, hand-mapped cuts | cuts table, link v0.81.0 notes | held |
| 181–182 | `default_parent` since 0.81.0, four groups | link v0.80.0 (absent) / v0.81.0 config and notes | held |
| 350 | research write-up holds every species tuned | `research/tuning/` | held |
| 381–382 | both cut at Atlas line ends, natural barriers, impassable steep sections | cuts table | held |
| 391–395 (comment), 401–407 (cuts table) | cuts per network at the builds' tags; 15/20/25 % | link v0.78.1 `parameters_fresh.csv` (access 0.15, 0.20, 0.25) | held |
| 416–419 | enough records lift a barrier for a species; CH: 5 records of CH/CM/CO/PK/SK since 1990, unless the control table holds it | `lnk_barrier_overrides()` v0.78.1 (`HAVING count(DISTINCT ...) >= 5`, `observation_date >= '1990-01-01'`, control `NOT EXISTS` when `observation_control_apply`); `lnk_pipeline_prepare.R:612` passes `control` | held (R3 fix) |
| 420–421, 424–426 | builds named; guard | `setups$link_run` | held |
| 551 caption | 1 m below to 5 m above; same visits on each network; stream lines it scores | `vignette_cut_points.R` `at_site`, `stream_branch()` | held |
| 573 | visits in range before the both-outcomes filter | `st`, `both_out` | held |
| 638–639 | `default_parent` since 0.81.0; transfer draws less | as above, bundle | held |
| 649–655 | three cuts together; scored visits and the same chinook catches | guard :160 | held |
| 661–662 | bundle date; checked against logs | `vignette_cut_points.R` | held |

**Counts.** Lines walked: 573. Claims checked: 147 (pipeline 3, settings 28, bayesian 1, chinook 18, method 46,
outcomes 33, stream-splits 18). Held: 144. Failed: 3 (finding 1 at two places, finding 2 at one).

## Copies of changed facts

| fact (changed by round 3) | copy | verdict |
|---|---|---|
| Blocked-absence rule (only an absence a broader code could hide is dropped) | tuning-method.Rmd:463–464 (#lost) | **disagrees** (finding 1) |
| | tuning-chinook-rearing.Rmd:428 (Records) | **disagrees** (finding 1) |
| | tuning-chinook-rearing.Rmd:435 (Left out) | agrees |
| | tuning-method.Rmd:477 (funnel column "not hidden") | agrees |
| | `R/tune_run.R:11–12` (roxygen, "no code blocking the species' absence") | agrees |
| | CLAUDE.md, NEWS.md, README.md, settings.csv, pipeline.csv | no copy |
| Stream line: edge types 1000, 1100, 2000, 2300, not through a wetland, not in a river polygon, wetland ≥ 1 ha or lake ≥ 100 ha | tuning-method.Rmd:183–186 (Terms), :461–462 (#lost) | agree |
| | tuning-chinook-rearing.Rmd:56–58 (`line_words`), :428, :435 ("ordinary stream lines") | agree |
| | settings.csv `edge_stream`, `wetland_ha_min`, `lake_ha_min` | agree |
| | tuning-stream-splits.Rmd:551 ("the stream lines it scores"; `stream_branch()` is `.tune_base()`'s filter) | agrees |
| | tuning-method.Rmd:256, :259, :520, :624 (use, no definition) | agree |
| | README.md:64 ("On a stream line" is link's stream branch for a link rule, another set; unchanged on this branch) | not a copy |
| Barrier lift conditions | tuning-stream-splits.Rmd:416–419 | agrees |
| | tuning-method.Rmd Limits ("segments still end at access gradients") and :182 | agree (no lift stated) |
| | CLAUDE.md, NEWS.md, README.md | no copy |
| #bayes attributed to *Statistical Rethinking*, with the hedge | tuning-method.Rmd:430–437 | agrees |
| | tuning-method.Rmd:166–167 (hub list) | agrees |
| | tuning-bayesian-practice.Rmd:146–150 (spoke answer) | agrees |
| | CLAUDE.md ("with *Statistical Rethinking* and *BDA3* cited"; `#bayes` links it), NEWS.md:172, README.md | agree |
| prior_sd is a normal prior's SD on the data-set and period terms | settings.csv `prior_sd` | agrees |
| | tuning-method.Rmd:611–612 (Terms), :423–426 (guard comment) | agree |
| | tuning-bayesian-practice.Rmd:273–277 | agrees |
| | NEWS.md:404 ("normal prior (SD 2.5) on the data-set and era terms") | agrees |
| Sentinel scope: counts, fishing time, fished length and width | settings.csv `sentinel_min` label | agrees |
| | settings.csv `sentinel_min` note ("counts, fishing time and fished length"; not printed) | omits width, says nothing false; `0230:97` and research/fdis_export.md:127 name width |
| | research/fdis_export.md:132 (channel and wetted widths use 9999 and 0, read by `cw_sentinel` at ≥ 500, not `sentinel_min`) | consistent with the label's scope |
