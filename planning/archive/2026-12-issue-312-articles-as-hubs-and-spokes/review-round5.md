## Checklist read

(Added by the orchestrating session, not the reviewer.) An enumeration round: the prompt gave the checklist index only to name each finding's rule, and asked for every candidate line to be checked against the code and sources, not against the convention files; no convention file was read in full or by heading. Index, diff and candidate list read from file.

# Code-check round 5 (#312): terminating enumeration

Read only, in the worktree at 36122163. Probes: `.tune_population()` and `knw_tune_run()`'s `visits_in`
(`R/tune_run.R:178–184, 309–330`); `data-raw/vignette_method.R:243–266` (the `funnel_species` steps); the bundle
`inst/vignette-data/method.rds` (`funnel_species`, `outcomes`); a recount of each rearing key's population with and
without the `blocked` drop from the worktree's `data/fdis/derived/visits_{link,species}.csv`; `data/tune/*_summary.csv`
(`response`, `grade_withheld`, `null_heldout_curve`, `dev_curve`); `knw_spawner_evidence()`; `R/link_flow.R`'s parent
SQL, run read-only (`.knw_link_flow_sql()` into a session temp table) on the local fwapg for the 13 segments the
evidence's 26 `flow_from == "parent"` visits sit on, with the parents' edge types read from
`whse_basemapping.fwa_stream_networks_sp`; `fresh::frs_edge_types()`; `knw_fdis_place()`, `knw_fdis_quality()`;
`data/literature_evidence.csv` rows 48, 75, 190, 389, 391, 471, 472, 1196; `origin/main`'s copies of the #lost
sentence and the chinook Records and Left out rows; settings.csv and pipeline.csv against `origin/main` (no value,
unit, step or source column moved; labels, `does` text and notes only).

## Findings

- **[severity: bug]** vignettes/tuning-chinook-rearing.Rmd:428 (Records row) — round 4's cut left a count defined by
  a list one condition short. The row reads "`r n0(summ$visits_in)` sites in ... watershed groups: those on ordinary
  stream lines (...), with a fished area of ..., and with no natural barrier to chinook downstream, in the watershed
  groups `link` modelled chinook in". `visits_in` is `nrow(d)` after `.tune_population()`, which also drops
  `status == "blocked"` (no chinook caught, fish recorded under a broader code). Recounted from the evidence: 7,918
  sites meet the four conditions the row states; 95 of them are blocked; the row prints 7,823. So the number no longer
  counts the set its own colon defines. The Left out row (:435) names the dropped kind, which makes the table as a
  whole consistent but leaves the Records sentence false on its own. `origin/main` carried the condition here ("with no
  code in the catch that could hide chinook"); the branch's round 3 restated it as a conjunct, round 4 found that wrong
  and cut it, and neither restored it in its disjunctive shape. Round 4's suggested wording carries it: "and, where no
  chinook were caught, no fish recorded under a broader code that could include chinook".
  - **Rule:** One fact derived twice

- **[severity: bug]** vignettes/tuning-method.Rmd:461–463 (#lost) — the same cut, in the methodology article. "Each
  species then keeps the sites its habitat definitions can speak to: on a stream line (...), with a fished area of ...,
  in the watershed groups `link` models the species in, and with no natural barrier to it downstream." The table
  printed directly under it (`funnel-species`, :474–476) has a column "not hidden" between "where expected" and "no
  barrier" that drops 130 chinook, 294 bull trout, 71 coho, 25 grayling and 345 steelhead sites, and after the cut no
  sentence in the article says what that filter is (grep of the five articles for "hidden", "broader code",
  "blocked": only the column header and the chinook Left out row). The sentence lists the kept set's conditions as
  complete and the table beside it contradicts it; the method article is the reference the chinook Left out row's
  "(More)" links to, and it no longer explains the condition that row names. `origin/main` had it ("with no code that
  could hide it"). Restore it as a disjunction, not a conjunct: "and, where it was not caught, no fish recorded under a
  broader code that could include it".
  - **Rule:** A guard's scope, escape hatches, and remedies

- **[severity: bug]** vignettes/tuning-method.Rmd:600–602 (Terms, `mad_pick`) — "a segment with none of its own
  borrows the flow of the nearest main-flow segment on its own line or on the main stem it lies beside." The
  predicate (`R/link_flow.R`, parent lateral) excludes only the secondary-flow types (`p.edge_type NOT IN (1100, 1150,
  1300, 1350, 2300)`, settings `flow_parent_edges`), so construction lines that are not main flow (1400, 1410, 1450 and
  the like) are eligible parents. Measured: of the 13 segments the evidence's 26 parent-flow visits sit on, run through
  the parent SQL on the local fwapg, 12 borrow from edge 1250 and 1 from edge 1410 ("Construction line, network
  connector" in FWA's code table, `fresh::frs_edge_types()`), which is not a main-flow line by FWA's words or by the
  Terms list's own (1410 is not in `edge_words` at all). The label adds a restriction the code does not apply. Something
  like "the nearest segment on its own line or the main stem it lies beside that is not a side channel or other
  secondary flow" states the predicate. (The local database's flow load may not be the published build's; the
  predicate's admission of non-main-flow parents does not depend on it.)
  - **Rule:** A proxy is not the property

- **[severity: bug]** vignettes/tuning-method.Rmd:608–609 (Terms, Deviance) — "The unit of the score: how badly the
  predictions miss what crews caught, summed over sites." This is a copy of the fact round 4 corrected in the outcomes
  footnote: bull trout spawning, one of the species and stages the method article's picks table prints, is scored on
  spawner evidence `S` from `knw_spawner_evidence()` (`BT_spawn_summary.csv` `response = S`), defined only on visits
  that caught bull trout and maturity-coded one, so its deviance measures misses of spawner evidence, not of the catch.
  The Terms line was added on this branch and restates the score from its rearing reading. Suggest "how badly the
  predictions miss what the tuning scores (the catch for rearing, spawner evidence for spawning)". The same rearing
  reading sits in pre-existing lines this branch did not add (tuning-method.Rmd:297, :321, :373;
  tuning-bayesian-practice.Rmd:171, :479; all on `origin/main`); listed under Copies, not counted here.
  - **Rule:** A guard's scope, escape hatches, and remedies

- **[severity: fragile]** NEWS.md:3 (outside the candidate set; a branch-added claim about the articles) — "then a
  short section per species with its life history, what changed and what weakens it". The westslope cutthroat trout
  section (tuning-outcomes.Rmd:254–264) has no life-history sentence, deliberately (findings.md: no WCT slope or size
  row in `data/literature_evidence.csv`). The bullet is false for one of the seven sections; "with its life history
  where a source gives one" would hold.
  - **Rule:** none

## Enumeration

Round 4's verdicts are taken for lines its fixes did not touch, each re-read once here (marked "R4, re-read"). Line
numbers are the worktree's at 36122163 (method lines after 463 sit one lower than round 4's numbering). "No claim"
groups hold only code, markup, YAML, guards' mechanics or blank lines.

**inst/method/pipeline.csv** (4 lines)
| line | claim | source | verdict |
|---|---|---|---|
| diff header | no claim | | |
| 3 (step 2) | two matches; nearest named stream within reach even past a nearer; no code → nearest, kept when near enough; code naming no stream within reach → dropped | `knw_fdis_place()` (`confirmed`, `flag_ws50_mismatch <- ws50_checked & !confirmed & placed`), `knw_fdis_quality()` `ws50_mismatch` step | held (R4, re-read) |
| 5 (step 4) | `pick` is PCIC routed unless absent or, on own line, far under the water balance | settings `flow_far_low` 0.2 | held (R4, re-read) |
| 9 (step 8) | made again on other fold dealings, four-then-fifth, redraws | `knw_tune_score()` | held (R4, re-read) |

**inst/method/settings.csv** (29 lines: diff header + 28 rows)
| key(s) | source | verdict |
|---|---|---|
| diff header | no claim | |
| sentinel_min | `0230` | held (R4, re-read) |
| snap_search, snap_limit, snap_limit_code, snap_edges_excluded | `0230`, `knw_fdis_place()` | held (R4, re-read) |
| ws50_code_length, ws50_code_zeros | 3 + 7 × 6 = 45; 42 | held (R4, re-read) |
| flow_far_low | wet `routed_far_low` | held (R4, re-read) |
| cw_agree_min | `knw_link_width()` `tol = 0.05` | held (R4, re-read) |
| flow_parent_edges ("Edge types a segment with no flow of its own never borrows flow from") | `R/link_flow.R` `NOT IN` | held (R4, re-read); the Terms copy fails, finding 3 |
| regulated_edges | `R/link_regulated.R` | held (R4, re-read) |
| wetland_ha_min, lake_ha_min | `knw_link_width()` SQL | held (R4, re-read) |
| seed, folds, fit, prior_sd, smoke_tol_null | formals and doc of `knw_tune_run()`, `knw_tune_score()`, `knw_tune_smoke()` | held (R4, re-read) |
| spawn_codes | `knw_spawner_evidence()` `coded` | held (re-read the function) |
| seeds_more, n_boot, seed_boot | `knw_tune_run()`, `knw_tune_score()` | held (R4, re-read) |
| curve_k, grade_ref, grade_classes, dist_offset | `knw_tune_curve()`, `knw_grade()` | held (R4, re-read) |
| bridge_distance, bridge_gradient | link v0.78.1 `parameters_fresh.csv` | held (R4, re-read) |
| (all rows) | no value, unit, step, source or `tested` moved against `origin/main` | measured: merge of the two files by key, 70 = 70 rows, only `label` and `note` differ | held |

**vignettes/tuning-bayesian-practice.Rmd** (3 lines): diff header and blank no claim; :138 back-link to
`tuning-method.html#bayes`, the section exists (:419) — held (R4, re-read).

**vignettes/tuning-chinook-rearing.Rmd** (27 lines)
| line(s) | claim | source | verdict |
|---|---|---|---|
| diff header, 47–55, 59, 61, 179 | no claim | | |
| 56–58 `line_words` | edge types, not through a wetland, waterbody tests | `.tune_base()` | held (R4, re-read) |
| 60 `link_steps` | three stages | `0330` | held (R4, re-read) |
| 178 | back-link to `tuning-outcomes.html#chinook` | section at outcomes:184 | held |
| 211 | minimal network cuts at barriers and impassable slopes, not fish, crossings, hand-mapped ends | cuts table | held (R4, re-read) |
| 244–247 | footnote: groups, network, steps, wetland lines, wider site set | `0330` | held (R4, re-read) |
| 255 | bcfishpass first-order exception | R3 | held (R4, re-read) |
| 428 Records (fix touched) | count 7,823 in 111 groups; tests on 45 groups | `CH_rear_summary.csv`, bundle `no_barrier` = 7,823 | held |
| 428 Records (fix touched) | the 7,823 are "those on ordinary stream lines, with a fished area of ..., and with no natural barrier ..., in the groups `link` modelled chinook in" | recount: 7,918 meet those four; 95 blocked dropped | **failed** (finding 1) |
| 429 Placement | 500 m code-named, else dropped; no code → nearest within 200 m | `knw_fdis_place()`, `knw_fdis_quality()` | held (re-read) |
| 434 Run by | `fresh` through `link_steps` | `0330` | held (R4, re-read) |
| 435 Left out | not caught but broader code, off stream lines, area, barrier | `knw_fdis_species()` `blocked`, `.tune_population()` | held (R4, re-read) |

**vignettes/tuning-method.Rmd** (145 lines)
| line(s) | claim | source | verdict |
|---|---|---|---|
| diff header, 87–90, 158, 168, 227–228, 411–412, 417–418, 420–422, 428–429, 440, 551, 568–569, 585, 590–591, 624 | no claim | | |
| 91–92, 413–416, 423–427 (guard comments) | match their `stopifnot()` | chunks | held (R4, re-read) |
| 157–167 hub list | four questions, 7 tuned, flow and near-river, "It can", two to change | `outcomes`, guards | held (R4, re-read) |
| 182–186 Terms prose | full network's extra cuts; stream line | `.tune_base()`, link notes | held (R4, re-read) |
| 191–192 | WCT underpowered; makes 7 | inline guard | held (R4, re-read) |
| 236–237 | 51,587, a repeat survey counted once | `funnel`, `0230` | held (R4, re-read) |
| 283 | drop reasons; 45,529 of 51,587 | `funnel` | held (R4, re-read) |
| 309–314 | three re-choosings, chinook numbers | `stability`, guard | held (R4, re-read) |
| 379–381 | pick order and 200 m allowance rule | `.tune_pick()` | held (R4, re-read) |
| 393, 398, 404 | both widths; headers | `picks` | held (R4, re-read) |
| 408–410 | 0.78.1; 0.107.0 holds GR rearing to 5.49 % | link v0.107.0 | held (R4, re-read) |
| 430–439 #bayes | three ways, hedged; penalty; all/none groups left out; two to change | spoke, `scope` guard | held (R4, re-read) |
| 461–462 | stream line, edge types, waterbody tests | `.tune_base()` | held |
| 461–463 (fix touched) | "Each species then keeps the sites ...: [stream line], [area], [groups], and [no barrier]" as the full filter | `.tune_population()` drops `blocked` too; the table under it prints a "not hidden" step no sentence defines | **failed** (finding 2) |
| 463 (fix touched) | "The score uses the groups where the species was caught at some sites and not others" | `groups_both`, `.tune_fold_setup()` | held |
| 507–513 #cuts | full network cuts at fish; CH 13 % vs 9 %; others moved; stamp | `cut_points.rds`, guard | held (R4, re-read) |
| 530 | crews' slope at N of the 45,529 | inline guard | held (R4, re-read) |
| 570–571 (comment), 572–584 edge words, 586–589 guard | words against FWA's table | `fresh::frs_edge_types()` | held (re-read; the list covers the codes settings name, by its guard) |
| 592–594 | blue line and measure | FWA | held (R4, re-read) |
| 595–596 | edge type list | as above | held |
| 597–599 | 1:50k code: 3-digit basin, 6-digit levels; Atlas table | `ws50_code_length` | held (R4, re-read) |
| 600 | `pick` is `wet`’s default flow (step 4); `mad_pick` its mean annual flow | `R/link_flow.R` | held |
| 600–602 | borrows "the nearest main-flow segment on its own line or on the main stem it lies beside" | parent SQL excludes secondary types only; 1 of 13 measured parents is edge 1410 | **failed** (finding 3) |
| 603–604 `fe` | group base rate as a fixed effect, no pooling | `knw_tune_score()` | held (R4, re-read) |
| 605–607 | folds, seed, redraw with replacement, same size | `knw_tune_score()` | held (R4, re-read) |
| 608–609 Deviance | "how badly the predictions miss what crews caught" | BT spawning scores `S` (`response = S`) | **failed** (finding 4) |
| 610–611 | penalty, normal prior 2.5 on cloglog, data-set and period terms | `knw_tune_score()`, guard | held (R4, re-read) |
| 612 | cloglog step of 1 ≈ ×2.7 rate | definition | held |
| 613–614 | walk and hop | `inst/sql/ch_dist_profile.sql` | held (R4, re-read) |
| 615 | trial run | `knw_tune_smoke()` | held (R4, re-read) |
| 616–618 | maturity codes; coded set; BT spawner evidence SP/ST, or M Aug–Oct | `knw_spawner_evidence()` (`spawner <- kind %in% c("SP/ST", "M Sep-Oct", "M Aug")`, `is_coded <- mc %in% coded`) | held (re-read) |
| 619–621 | connectivity step, 10 km, 5 % | link v0.78.1, `frs_cluster()` | held (R4, re-read) |
| 622–623 | door gives wetland lines the stream test | `R/compare_rules.R` | held (R4, re-read) |

**vignettes/tuning-outcomes.Rmd** (294 lines)
| line(s) | claim | source | verdict |
|---|---|---|---|
| diff header, 1–37, 39–69, 88–89, 96, 104–106, 110–124, 133–134, 144–146, 150, 159, 165–166, 178–179, 183–185, 195–196, 203–206, 212–213, 217–220, 229–230, 236–239, 247–248, 252–255, 265–266, 272–275, 282–294 | no claim | | |
| 38, 70–87 | comments match guards; one version 0.78.1; CH compare rule's near-river parts at 1,000 m | bundle | held (R4, re-read) |
| 90–95 | definition; what the packages do | package | held (R4, re-read) |
| 97–103 | 7 tuned; less/more; lost; WCT on 6; 15 others | `outcomes`, guard | held (R4, re-read) |
| 107–109 | default at 0.78.1; km on minimal network over groups modelled | `.knw_report_outcomes()` | held (R4, re-read) |
| 126–127 | "beat": four-then-fifth, summed | `honest_dev_rec < honest_dev_default` | held (R4, re-read) |
| 128–130 (fix touched) | grade published only where the curve predicts what the tuning scores (catch for rearing, spawner evidence for spawning) on groups left out better than no habitat definition | `R/tune_run.R:290` (`cv$heldout >= null_heldout_curve` withholds); summaries: rearing `response = U`, BT spawning `S`; the five published keys' `dev_curve` < `null_heldout_curve`, CO and WCT's above | held |
| 130–132 | CH default also counts wetland lines within 1 km of a large river | guard :78–82 | held (R4, re-read) |
| 135–143 | `default_tuned`; 0.107.0's three changes; two kept; width-tuned keys keep the flow floor | link v0.107.0, v0.112.1 | held (R4, re-read) |
| 147–149 | Bustard and Schell p. 106 (33 places, Thautil and Gosnell, 1–14.5 %); McPhail and Baxter p. 5 | rows 190, 75 (re-read quotes) | held |
| 151–158 | BT rearing flow, % less; spawning slope, near-river, % more; spawner evidence wording; groups | `outcomes`, `knw_spawner_evidence()` | held (re-read) |
| 160–164 | BT weaknesses; much steeper than described | `.knw_checks_eval()`, row 75 | held (R4, re-read) |
| 167–177, 197–202, 214–216, 231–235, 249–251, 267–271 | guards match prose | bundle | held (R4, re-read) |
| 180–182, 191–194 | research page links | `test-tuning-report.R` | held (R4, re-read) |
| 186–191 | Kirsch p. 42; CH flow, 1 km, steeper slope, % less; no check against | row 48 (re-read quote), guard | held |
| 207–211 | Porter p. 67 (2.45–3.25 % high, low above); CO; grade not published because the curve does not predict the catch | rows 471–472 (re-read); CO is rearing, so "the catch" holds | held |
| 221–228 | Stamford p. 16; GR slope change, % more; three checks | row 1196 (re-read) | held |
| 240–246 | Cooney and Holzer p. C-17; ST; 11 of 78 | rows 389, 391 (re-read) | held |
| 256–264 | WCT flow, slope, % more, 6 < 10, four checks | `outcomes`, guard | held (R4, re-read) |
| 276–281 | other spawning: tuning reads spawner evidence for bull trout only; no stream test; not modelled | `knw_spawner_evidence()` stops unless `species == "BT"`; guard :83–87 | held (re-read) |
| 285 | data stamp | bundle `meta` | held |

**vignettes/tuning-stream-splits.Rmd** (70 lines)
| line(s) | claim | source | verdict |
|---|---|---|---|
| diff header, 54–59, 167, 390, 396–400, 408–415, 422–423, 427–428 | no claim | | |
| 158–160 | guard comment matches | guard | held (R4, re-read) |
| 166 | back-link to `#cuts` | method :482 | held |
| 176–177 | minimal leaves out fish, crossings, hand-mapped cuts; same habitat | cuts table | held (R4, re-read) |
| 181–182 | `default_parent` since 0.81.0, four groups | link v0.81.0 | held (R4, re-read) |
| 350 | research write-up holds every species tuned | `research/tuning/` | held (R4, re-read) |
| 381–382 | both networks cut at line ends, natural barriers, impassable steep sections | cuts table | held (R4, re-read) |
| 391–395, 401–407 | cuts per network; 15/20/25 % | link v0.78.1 | held (R4, re-read) |
| 416–419 | barrier lift; CH five Pacific salmon records since 1990 unless the control table holds it | `lnk_barrier_overrides()` v0.78.1 | held (R4, re-read) |
| 420–421, 424–426 | builds named; guard | `setups$link_run` | held (R4, re-read) |
| 551 caption | 1 m below to 5 m above; same visits; stream lines it scores | `vignette_cut_points.R` | held (R4, re-read) |
| 573 | before the both-outcomes filter | `st`, `both_out` | held (R4, re-read) |
| 638–639 | `default_parent`; transfer draws less | bundle | held (R4, re-read) |
| 649–655 | three cuts together; scored visits; same chinook catches | guard :160 | held (R4, re-read) |
| 661–662 | bundle date; checked against logs | `vignette_cut_points.R` | held (R4, re-read) |

**Counts.** Lines walked: 573. Claims checked: 145 (pipeline 3, settings 28, bayesian 1, chinook 17, method 45,
outcomes 33, stream-splits 18; round 4's two blocked-clause claims are gone with the cut). Held: 141. Failed: 4
(findings 1–4). Outside the candidate set: NEWS.md:3, failed (finding 5).

## Copies of changed facts

| fact (changed by round 3 or 4) | copy | verdict |
|---|---|---|
| Blocked-absence rule: a site that did not catch the species is dropped when fish were recorded under a broader code that could include it | tuning-chinook-rearing.Rmd:428 (Records) | **missing**, so the count's definition is short (finding 1) |
| | tuning-method.Rmd:461–463 (#lost) | **missing**, so the filter list is short and the table's "not hidden" step is undefined (finding 2) |
| | tuning-chinook-rearing.Rmd:435 (Left out) | agrees |
| | tuning-method.Rmd:476 (funnel column "not hidden") | agrees, but now defined nowhere (finding 2) |
| | `R/tune_run.R:11–12` roxygen; `R/tune_run.R:309` comment ("not blocked") | agree |
| | CLAUDE.md, NEWS.md, README.md, settings.csv, pipeline.csv | no copy |
| What the score and the grade gate predict: the catch for rearing, spawner evidence for spawning | tuning-outcomes.Rmd:128–130 (footnote) | agrees |
| | tuning-outcomes.Rmd:156–158 (BT section), :210 (coho, rearing: "the catch"), :276–277 | agree |
| | tuning-method.Rmd:608–609 (Terms, Deviance; added on this branch) | **disagrees** (finding 4) |
| | tuning-method.Rmd:297 (step 7, "predicts where the species was caught"), :321 (step 9, "how often the species is caught"), :373 (#se) | disagree for BT spawning; pre-existing on `origin/main`, not added by this branch |
| | tuning-bayesian-practice.Rmd:171, :479 ("predicts the catch") | disagree for BT spawning; pre-existing on `origin/main` |
| | pipeline.csv step 9 ("unless the curve does no better than no habitat definition") | agrees (no response named) |
| | `R/tuning_report.R` research pages (worded by `response`) | agree |
| | CLAUDE.md ("words a page by the summary's `response` (rearing's catch, spawning's spawner evidence...)") | agrees |
| | NEWS.md, README.md | no copy |
| `mad_pick` parent fallback (not changed by a round; checked because its Terms copy was branch-added) | settings.csv `flow_parent_edges` (label and code) | agrees with `R/link_flow.R` |
| | tuning-method.Rmd:600–602 | **disagrees** (finding 3) |
| Round 3's facts (stream line, barrier lift, #bayes hedge, prior_sd, sentinel scope) | as listed in review-round4.md's table | re-read; unchanged by round 4's fixes; agree |
