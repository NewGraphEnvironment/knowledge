# Findings — Backlog move 13: One research page per key, chinook rearing first (#232)

## Issue context

**If we do it:** chinook rearing has one research page generated from the tracked tables, in the template every key will share, with a register of the stability checks and the direction each points. **If we never do:** the tuning write-ups stay eight hand-written shapes whose numbers drift from the tables.

Batch 20 of `planning/backlog.md`. Run `/planning-init <this issue>`: one phase per batch, one PR.
When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue naming move 13, and leaves it out of `planning/backlog.md`: the next `/backlog-sweep` places it in another move.

## Batch 20: one research page per key

**Why here:** batch 7 of move 4 (#173) split to #211 on 2026-11-13; #211 carries #90 and #64 and settles what #173's plan review found (the check register, what the generator asserts, the prior's rows, figures out of the chinook article, the page's pins, floodplain hectares withheld until a promotion).

**Touches:** `research/tuning/`, `research/README.md`, `research/chinook_rearing_tuned.md`, `data-raw/tuning_reports.R`, `inst/method/` (a check register and its `settings.csv` rows), `scripts/0335-promote.R` (its NOT DONE HERE list), `CLAUDE.md`

**Decided (Al, 2026-11-12, at #173's gate):** one template, #64's order with a plain-language walk first and #90's fields beneath; the generator writes any key and runs here for chinook rearing. **Decide at the gate:** page names (`<key>.md` or `<species>_<stage>.md`), and where the check register lives.

| issue | title |
|---|---|
| #211 | One generated research page per key: the template, the generator, and chinook rearing first |
| #90 | Tuning reports in research/tuning/, generated from the tables, with their figures |
| #64 | One template per species: life-history prior, evidence, recommendation, what it draws, left open |

## #211's body (the member that carries the work)

**If done:** chinook rearing has one research page generated from the tracked tables, in the template every key will share: a plain-language walk first, then #64's order (life-history prior, evidence, recommendation, what it draws, what is left open), with #90's fixed fields and figures beneath as the specification, and no number typed by hand. **If never:** the tuning write-ups stay eight hand-written shapes whose numbers drift from the tables.

Split from #173 (backlog move 4, batch 7): the plan review measured batch 6 (#81, #77) alone as one PR, so batch 7 moved here (Al, 2026-11-13). Members: #90, #64.

## Decided (Al, 2026-11-12, at #173's gate)

- One template. #64's order supplies the sections, with a plain-language walk first; #90's fixed fields and figures go beneath as the specification. Every number comes from the tables.
- The generator writes any key. This issue runs it for chinook rearing. The 15 unfitted keys get one row each in `research/tuning/README.md`'s table across keys, and no page.
- `research/chinook_rearing_tuned.md` gets #90's move: #54's record (from line 232 on) and its four embedded figures go to `planning/archive/`, a one-line pointer stays at the old path, and every reference is updated in one pass.

## What #173's plan review found that this has to settle

- **A register for the checks.** No table holds the stability checks in one order with the direction each points (`default_in_region`, `honest_dev_*`, `seeds_*`, `boot_rec_share`, `*_ddev`/`*_se` in the summary; `<key>_honest.csv`, `<key>_seeds.csv`; `data/compare/<key>_checks.csv`). It needs a register (under `inst/method/`, the `*_smoke.csv` shape), and a `settings.csv` row for any threshold that shapes a verdict. #90 item 7's readiness test reads the same register.
- **What the generator asserts.** If a page's numbers are placeholders filled from tables, a number cannot "move"; the claims around it can ("default outside the region"). Each hand-written block records its expectations (values or predicates) so a refusal and a mutation test mean something. Some evidence counts come from the ignored visit tables, not `data/tune`: name the source (for chinook, the chinook bundle).
- **The prior.** `data/literature_evidence.csv` has 116 chinook rearing rows (111 quoted) and `data/ip_model_registry.csv` 9, but no id column, and 11 rows share a citation, page, variable, parameter and bound. A page can cite rows only with each row's expected content asserted. The season of flow under "left open" reads `data/life_history_timing.csv`. The prior's standing comes from #139's register (open).
- **Figures.** The detection-curve and profile figures exist only as chunks in the chinook article. Reusing them for any key means extracting functions from the article (render before and after, diff the text). Page maps use `knw_compare_map()`'s context arguments from #173 (`width`, `scalebar`, `keymap`, `places`, `basemap`).
- **Provenance.** Pin the page to `tune_run` (the tuning run) and the comparison's `config_sha`, not `run_uid` (link's build, which a retune on the same build shares). A test fails when a page's pins are not the tracked tables'. 0335 does not regenerate pages, so add "regenerate research/tuning/" to its NOT DONE HERE list and to CLAUDE.md's promotion paragraph.
- **Floodplain hectares.** The tracked `data/compare/floodplain.csv` rows for chinook are #65's, from a rule since replaced: #145's promotion only deleted rows. Since #173, `0330 STAGE=floodplain` writes `tune_run`, `config_sha` and `tuned_rule` on every row, but only on a candidate run, so new rows need a comparison and a promotion (Al's word). Until then the page withholds floodplain hectares and says why.
- **Names.** `research/tuning/<key>.md` against #90's `<species>_<stage>.md` and `research/`'s lowercase `<topic>.md`: decide at the gate.
- Tests that read `research/tuning/` skip where `research/` is absent (it is in `.Rbuildignore`).

## Tasks

- [ ] The check register and its settings rows
- [ ] The template, and `data-raw/tuning_reports.R KEYS=` writing `research/tuning/<key>.md` and `research/tuning/fig/<key>_*.png` from the tracked tables, refusing when a block's expectation fails
- [ ] Chinook rearing's page and its hand-written block
- [ ] `research/tuning/README.md`: links the methodology article for the method, and holds one table across all 22 keys
- [ ] #90's move of `chinook_rearing_tuned.md`, with every reference updated
- [ ] `research/README.md` states the template and the order to read the files in (#64)

## Next, filed when this lands

- The other six fitted keys' pages (BT rearing and spawning, CO, GR, ST, WCT rearing), with pointer files at their old `_tuned.md` paths.
- #90 item 7: one data bundle per key (generalising `data-raw/vignette_chinook.R`), the readiness test, and example watershed groups ranked from the data.

## What the exploration found (2026-12-07, on `origin/main` 69c6ec71)

**The published run is not the old file's.** Lines 1 to 231 of `research/chinook_rearing_tuned.md` describe #73's run
(pick: MAD ≥ 0.75 m³/s, ≤ 13 %, a ≥ 3 m³/s river within 1 km). The tracked tables are the minimal network's run
`20261103_0838`, promoted 2026-11-13: `data/tune/CH_rear_summary.csv` gives `rule_recommended`
`mad>=0.75|g<=0.09|Q3@D1000`, 7,823 visits in, 235 detections, 111 groups, 45 with both outcomes, a region of 102
rules, `default` outside it (238.3 behind, SE 95.0), `seeds_same_rec` 4 of 4, `boot_rec_share` 0.095, the curve
(1,167.6) ahead of no rule on its own visits (1,502.6), so the grade is published. So the page generated here does not
restate the old file: it replaces it, and the old file is history from its first line.

**The keys.** 22 `data/tune/*_summary.csv`: 6 `fitted` (BT rear, BT spawn, CH rear, CO rear, GR rear, ST rear), 1
`underpowered` (WCT rear, 6 groups), 8 `no_response`, 4 `no_stream_rule`, 3 `not_modelled`. Seven keys carry
`_tune`, `_honest`, `_seeds`, `_smoke`, `_curves`, `_groups` and `_grades_record` tables and `data/compare/<key>_*`.

**The checks today.** In the summary: `default_in_region`, `default_ddev`, `default_se`, `link_tuned_in_region`,
`link_tuned_ddev`, `link_tuned_se`, `honest_dev_{rec,default,null}`, `seeds_same_rec`, `seeds_default_in_region`,
`seeds_rec_in_region`, `seeds_n`, `boot_rec_share`, `dev_curve`, `null_heldout_curve`, `grade_withheld`,
`groups_both`, `status`. Per fold in `<key>_honest.csv` (`fold, rule, n_wsg, dev_rec, dev_default, dev_null`); per
seed in `<key>_seeds.csv` (`seed, best, pick, recommended, default_in_region, main_rec_in_region, region_n`); the
trial run's gates in `<key>_smoke.csv` (`check, value, limit, pass`, then its rule rows); on link's segments in
`data/compare/<key>_checks.csv` (`fdis_visits` by rule and segment; `bcfishobs_outside` with `lift`, `lift_lo`,
`lift_hi`, and a `door_minus_default` row). `scripts/0320-tune-run.R` lines 542 to 549 write the summary's stability
columns; `R/tune_score.R` line 181 the bootstrap shares. `CLAUDE.md`, "Reading the tuning's stability checks: say
what each one counts", is the reading each register row must carry.

**Settings keys a direction can rest on already exist:** `se_region` (1), `se_strict` (1.96), `min_wsg` (5),
`power_wsg` (10), `seeds_more` (55;56;57;58), `n_boot` (200), `cmp_n_boot` (200). A new row in
`inst/method/settings.csv` would stale `inst/vignette-data/method.rds` (`test-vignette-data.R` holds the register's
printed columns to the bundle), whose rebuild needs the published evidence, a database and the link and wet
checkouts, and would need a row in `research/bayesian_alignment.md`'s settings table
(`data-raw/bayesian_alignment_check.R`). The plan avoids a new row.

**The prior's sources.** `data/literature_evidence.csv`: 1,304 rows, 116 for chinook rearing, no id column (a row is
cited by data row; data row N is file line N + 1). `data/ip_model_registry.csv`: 81 rows, 9 for chinook rearing,
unique on model, species, stage and form. `inst/method/baselines.csv` holds chinook's six rows since #331: rearing
gradient 0.0549 (rows 12 and 40), channel width 1.5 (row 5, a placeholder), MAD 0.5 `proposed` (row 412).
`data/life_history_timing.csv` has 14 chinook rows in BULK, MORR, UFRA and COTR (migration, spawning, incubation,
emergence, fry migration, outmigration) and no rearing row for any species; GR and WCT have none.
`.knw_rows_md5()` (`R/rows_md5.R`) hashes one species and stage's rows of a table with `species_code` and `stage`
columns (`inst/method/baselines.csv`, `data/thresholds.csv`, the comparison tables); the literature, registry and
timing tables carry `life_stage`, and it stops on them with "has no CH rear rows", so cited rows need their own
function. Of the 116 chinook rearing literature rows, 25 sit in 10 groups sharing citation key, page, variable,
parameter and bound, and 4 still share those with `value_min`, `value_max` and `unit` added.

**What else the Plan review measured (2026-12-07; each probed, `review-plan.md`).** `data/thresholds.csv` already
publishes `CH_rear_v1`'s region by component (`range_lo`, `range_hi`: size 0.1 to 1, gradient 0.07 to 0.3, river 1 to
10, distance 1,000 to 2,000), `rule_196` and `readings_in` 5 of 5. `data/compare/BT_spawn_checks.csv` has no
`fdis_visits` rows (written for rearing only). The four `KO` and `RB` summaries have 69 columns, the other 18 have
48. `inst/NOTICE.md` lines 14 and 15 name "the maps in `research/fig/`". The chinook article's `other-checks` chunk
(lines 360 to 378) already prints a "Points to" for the seeds and nested selection.
`research/chinook_window_flow.md` gives "No window reading beats MAD", tracked in
`data/tune/flow_window/ch_rear_verdict.csv` (`beats_mad` `FALSE` on each reading).

**Floodplain.** `data/compare/floodplain.csv` has 48 chinook rearing rows and no `tune_run`, `config_sha` or
`tuned_rule` column: they are #65's rows, on a rule since replaced. Withheld, as decided.

**References to the old path** outside `planning/archive/` and `scripts/logs/`: `research/README.md` (row),
`research/habitat_thresholds_tuned.md` (lines 6, 19), `research/ip_models.md` (92), `research/chinook_stream_size.md`
(159), `CLAUDE.md` (the `ch_rule_*.csv` entry), `scripts/0297-ch-rule-tune.R` (95, 122) and
`scripts/0298-ch-rule-compare.R` (55, 444) for the figure paths, and `planning/backlog.md` (four lines, left as they
are). `research/fig/` holds the four chinook figures and `setups_ch_rear_mork.png`. No vignette cites the file.
GitHub's issue search returned no open issue for the path though #90's body holds it, so the build greps the bodies.

**The figures (the split).** The chinook article draws three: `river` (the fitted chance by distance for four flows,
from the bundle's `surface`, which comes from the ignored curve), `profile` (from the tune table and
`knw_tune_repick()`), and the map (the bundle's Bulkley segments, through `knw_compare_map()`).
`data-raw/readme_figure.R` is the worked example of a composed map from the bundle with Esri tiles.
`data/tune/<key>_curves.csv` (tracked, for all seven keys: `size_mad` or width, `gradient`, `dist_to_Q<q>_m`) can
draw detection curves for any key with no ignored file.

**Where code goes.** `R/` holds the baselines register's reader and checker as internal functions with a test that
runs in CI because `inst/method/` ships; `research/`, `planning/` and `data-raw/` are in `.Rbuildignore`, so a test
that reads `research/tuning/` skips under `R CMD check`. `yaml`, `ggplot2`, `gq` and `png` are in `Suggests`.

**Packages.** The stale-install check lists link (0.78.1 installed), wet and others as behind their releases. The
work reads tracked tables and loads neither, so nothing is installed for it.

## The claim walk: lines 1 to 231 of `research/chinook_rearing_tuned.md` (2026-12-07)

Every number in these lines is #73's run on `fresh_default` (pick MAD ≥ 0.75 m³/s, ≤ 13 %, Q3 within 1 km); the
published tables are the minimal network's run `20261103_0838` (≤ 9 %). So no number carries over as written: each
claim is regenerated from the published tables, kept in chinook's block with an expectation, or history that stays in
the archived copy.

| lines | claim | verdict |
|---|---|---|
| 1-15 | header: dates, issues, producers, status | regenerated: the header line names `tune_run`, the grade record and the sources |
| 17-34 | what to expect of juvenile chinook: the IP models' floors and limits, by literature row | kept in the block's prior, citing rows 120, 412, 403, 57, 37, 50 and 45 with their eight fields and line md5 (412 also a baselines source); every value a placeholder over the cited row; link's `default` printed from the tune table |
| 36-44 | evidence: visits, detections, groups, the gradient-class rates, the near-river split | counts regenerated (summary: visits in, detections, groups, groups with both; tune table: visits modelled); the gradient-class rates and the near-river split read the ignored visit tables: history |
| 46-55 | recommended rule, its departures, region size and spread, catch rates inside and outside, the two gates' shares | regenerated (summary, tune rows, `data/thresholds.csv` ranges); the gates' shares read the visit tables: history |
| 57-61 | `default` and `default_tuned` outside the region; best without the exception; best width rule | regenerated: the register's first two checks and "the best rule without each part" |
| 63-69 | the pick from link's flow start, and where the two starts part | regenerated (`rule_recommended_flow`, its row of the tune table) |
| 71-73 | the picks at 1.96 SE | regenerated (`rule_196`, `rule_flow_196` of `data/thresholds.csv`) |
| 75-83 | nested selection, extra seeds | regenerated through the register; the fold picks from `<key>_honest.csv` |
| 84-88 | bootstrap shares by component | the exact rule's share regenerated (register, `reported`); the per-component shares are in no tracked table: history |
| 89-93 | profiles | the figures' issue (#398); the page names the article's profile figure |
| 94-103 | the joint curve's fit, its gate and its shape | the gate regenerated (register `curve_gate`); `curve_edf` printed; the shape's relative rates read the ignored curve: the article's figure until #398 |
| 105-121 | what it is not | kept in the block, rewritten for the 9 % pick without the visit-table counts; the claims about #73's 13 % and #67's 15 % are history |
| 117-146 | the gradient ladder (#67, `data/tune/grad_ext/`) | history: #67's evidence, not the published run's |
| 147-159 | the intercept fit | history: a method fix (#73), in the methodology article and the archived record |
| 161-173 | the grade: segments, walks, reference rate, graded km | regenerated: the grade record (walk, reference edges, flow load), graded km from the comparison; the segment and reference-rate counts from the chinook bundle's `meta$grade`, a declared source |
| 175-200 | the comparison's three structures | the door alone regenerated (`<key>_compare.csv`, `<key>_change.csv`): `0330` regenerates `default` and `door` only since #112, so the free pass and the narrow scope are history |
| 202-210 | FDIS and bcfishobs checks on link's segments | regenerated through the register (`fdis_inside`, `bcfishobs_lift`) |
| 211-221 | the structure decision (door, pair on every line) | kept in the block as a decision made before the run, with `near_river_scope` printed from `data/thresholds.csv` and an expectation that it is `both` |
| 222-231 | through-wetland lines | regenerated from the chinook bundle's `wetland` (declared source), all groups; the five groups' figures are history |

## The cited literature rows, read against their PDFs (2026-12-07)

Each row the chinook block cites, read in its PDF's text around the quote (`scratch_keytext.py` from the #29 archive):
row 120 and row 57 (Sheer et al. 2009, p. 13, both "Spence/Agrawal": juvenile fall-run chinook IP, maximum gradient
8 % with very low potential above 3.5 %, minimum MAD 0.28 m³/s); row 412 (Woll 2015, Table 3, juvenile chinook in
summer: under 0.5 m³/s mean annual flow is "No potential"); row 403 (Cooney and Holzer 2006, Table C-1, spring and
spring/summer chinook spawning and initial rearing: bankfull under 3.7 m rates None in every valley class); row 37
(Woll et al. 2017, Table 17, chinook rearing: gradient over 7 % Not Suitable); row 50 (Partridge and Platts 1978, p. 9:
chinook "not found in channels exceeding 10 percent gradient"); row 45 (Beamer et al. 2013, small non-natal streams:
"channels steeper than 6.5% did not have juvenile Chinook salmon present"). Each says what the block says of it; row
403 is "spawning and initial rearing", and the block says so.

## Phase 3's restore-the-bug runs (2026-12-07)

On a copy of the tree (`data/`, `inst/`, `research/`, `vignettes/` in the scratchpad), through `.knw_report_write()`:

| mutation | result |
|---|---|
| `CH_rear_summary.csv` `default_in_region` `FALSE` to `TRUE` | refused: expectation `link's default is outside the region` does not hold |
| one row's `tuned_rule` in `CH_rear_compare.csv` | refused: `CH_rear_compare.csv's tuned_rule mad>=1|g<=0.09|Q3@D1000 is not the summary's pick` |
| `data/literature_evidence.csv` row 412's `page` 39 to 40, the line edited in place | refused: `literature row 412's page is 40, where the block expects 39` (a `write.csv` round trip re-quotes every line, and the first cited row's md5 refuses first) |
| BULK's `accessible_km` + 1 in `CH_rear_compare.csv` | no refusal, by design; the regenerated page differs from the committed one (the file's pin) |

On the real tree, the regenerate-and-compare test (`test-tuning-report.R`, "byte for byte") fails on a digit edited in
the committed page, on a block edited and not regenerated, and on one cell of `CH_rear_compare.csv`; it passes once
each is restored.

The build found a defect of its own: the comparison tables carry an `ALL` row (`R/compare_rules.R`, `per_group(...,
"ALL")`), so the first draft summed every group twice (209,502 km under `default` for 104,751). Totals now come from
the `ALL` row and the per-group figures exclude it; the fixture carries an `ALL` row and the generator refuses a
comparison without exactly one.

## The split issue (draft, filed in Phase 1)

Title: Figures on the generated research pages: detection curves, profiles and one map per key

> **If done:** each generated page under `research/tuning/` carries its figures, drawn by the same generator from the
> same tables: the detection curves, the profiles with the region, and one map panel, each naming its key and run.
> **If never:** the pages point to the chinook article's figures, and the other six keys have none.
>
> Split from backlog move 13 (#232) when its plan measured the page's text, tables and register as one PR
> (2026-12-07). Carries #90 item 5 and #211's "Figures" finding. The next `/backlog-sweep` places it.
>
> ## What it has to settle
>
> - **Detection curves** for any key from `data/tune/<key>_curves.csv` (tracked), into
>   `research/tuning/fig/<page>_curves.png`.
> - **Profiles.** The chinook article's `profile` chunk becomes a function both the article and the generator call;
>   render the article before and after and compare the text, then `alt`, `title`, `id` and `href`.
> - **One map panel** per key through `knw_compare_map()`'s context arguments (`width`, `scalebar`, `keymap`,
>   `places`, `basemap`). Chinook's reads the chinook bundle, as `data-raw/readme_figure.R` does; a key with no
>   bundled segments gets no map until #90 item 7's per-key bundle, and its page says so.
> - Each figure is checked at its published width, with alt text and a caption that names every mark.
> - A test fails when a figure is older than the tables it reads; the page's pins cover its figures.
> - The chinook page's pointer to the article's figures goes once its own are drawn.
>
> ## Tasks
>
> - [ ] The curve and profile functions, and the article on the shared profile function
> - [ ] The generator writes `research/tuning/fig/<page>_*.png` and the page embeds them
> - [ ] Chinook rearing's three figures, reviewed as rendered
> - [ ] The figure-age test

## Errors Encountered

| Error | Resolution |
|-------|------------|
| The full suite errored in `test-tune_anchor.R` (12 tests): `.knw_rule_parts(tune, i, b)` unused arguments | `R/tuning_report.R` had defined its own `.knw_rule_parts()`, and `load_all()` sources `R/` alphabetically, so it replaced `R/tune_anchor.R`'s; renamed `.knw_report_rule_parts()` and checked every new top-level name against `R/` for another definition (none) |
