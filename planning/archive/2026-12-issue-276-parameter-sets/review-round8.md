# Review round 8: closing enumeration of set A (prose claims)

## Checklist read

Set A was checked against the sources named in the brief: `data/tune/parameter_sets/*.csv` (unrounded values),
the log `scripts/logs/habitat/20261202_parameter_sets_score.txt`, the code (`data-raw/parameter_sets_read.R`,
`data-raw/parameter_sets_score.R`, `R/set_rule_in.R`, `R/tune_score.R`, `tests/testthat/test-tune_run.R`),
`data/tune/CH_rear_{summary,tune,honest,groups}.csv`, `data/tune/CH_spawn_summary.csv`, the evidence ledger's
`run_link_sha`, bcfishpass at `7bafb952` (the chinook SQL, `data/user_habitat_classification.csv` (blob sha matches
the pin), `LICENSE`, and each example folder's method file, thresholds file and README fetched at the pin; the
`parameters/` listing and its last commit read through the GitHub API), and link at `193cb8aa`
(`configs/default`, `configs/default_tuned` thresholds). Per-group sums, SEs (sqrt(n) x sd), the fwapg-MAD group set,
the psf unlisted-group totals and the agreement rates were recomputed from the tracked tables. The waterbody-line
visits' chinook count was recomputed from the published evidence in a detached worktree (removed). No checklist files
were assigned beyond the two rules named: code-check.md "A guard's scope, escape hatches, and remedies" and
writing.md "State each claim by the code's definition".

Every sentence of the listed prose was read; members below are the sentences that state a number, a quantifier or a
comparison. 3 of 122 are wrong (one of them carried in two files).

## Findings

- **[severity: fragile]** scripts/README.md:544-545 — "reduced to their chinook rules ..., then each rearing rule
  scored on the published chinook rearing population beside the published grid". The read script reduces the sets to
  five rearing rules (`ch_sets.csv` `rear_rule_id` R1-R5); R5 (`example_testing`) is not scored (`rear_scored`
  FALSE, "lists 1 of the 45 groups"), and R3 is scored only as the published grid's `default`, not as a set row. The
  set rows scored are R1, R2, R4 and `allmad` (`ch_rear_scores.csv`, seven rows). "each" covers a member it does not
  hold for.
  - **Rule:** writing.md "State each claim by the code's definition"
- **[severity: fragile]** CLAUDE.md:206 — "and their rearing rules scored beside the published chinook rearing grid":
  same plural, standing for every set's rearing rule; `example_testing`'s rule (R5) is not scored and
  `example_ccira` has none (`ch_sets.csv`). The research file and NEWS say "four of which cover enough ... to score".
  - **Rule:** writing.md "State each claim by the code's definition"
- **[severity: fragile]** research/parameter_sets.md:257-258 and data-raw/parameter_sets_read.R:23 — "both files and
  the README of each example folder" / "each example folder's two CSVs and README". At `7bafb952`,
  `parameters/example_fptwg/` and `parameters/example_psf_fraser/` hold no README (GitHub contents listing; the read
  script fetches with `required = FALSE` and records "no README" for both in `ch_sets.csv` `readme_discharge`). The
  script reads each folder's README where one exists.
  - **Rule:** writing.md "State each claim by the code's definition"

## Table of members

Abbreviations: RS = `ch_rear_scores.csv`, RUN = `ch_rear_run.csv`, BG = `ch_rear_by_group.csv`, CM =
`ch_rear_cw_mad.csv`, AG = `ch_rear_agree.csv`, SETS = `ch_sets.csv`, LOG = the score log, SQL = bcfishpass's
`load_habitat_linear_ch.sql` at the pin.

### research/parameter_sets.md

| line | claim | verdict | source |
|---|---|---|---|
| 3-4 | readings and verdict rule committed at 6464baa6 before any score | holds | `git log`: 6464baa6 precedes 29093407, the first commit adding RS and the log |
| 6 | bcfishpass at `7bafb952...` | holds | SETS `sha`; RUN `bcfishpass_sha` |
| 8-9 | run `20261103_0838`, evidence md5s c746c582/6a2e28f1/2e0f0f41 | holds | RUN `tune_run`, `evidence_md5`; CH_rear_summary |
| 11 | every scored set trails by the rule set beforehand | holds | RS `verdict` all "trails" (7 set rows) |
| 11-12 | spawning cannot be scored by these tests | holds | CH_spawn_summary status `no_response` |
| 16 | the sets about as well as `default`, well short of the tuned rule | holds | RS: sets 1432.6-1484.6, default 1460.4, pick 1222.2 |
| 17 | same 4,858 visits in same 45 groups | holds | RUN `visits_modelled` 4858, `groups` 45 |
| 18 | each set 210 to 262 behind the best | holds | RS ddev_best 210.457-262.476 |
| 18-19 | 2.4 to 2.9 times its SE | holds | ratios 2.443 (cwf wet) to 2.923 (psf/allmad fwapg) |
| 19 | outside region on main folds and all four other seeds | holds | RS in_region FALSE, seeds_in_region 0 for all set rows |
| 20 | inside it in none of 200 bootstrap resamples | holds | RS boot_region_share 0; RUN n_boot 200 |
| 22 | five sets give chinook rearing thresholds | holds | SETS ch_thresholds TRUE for cwf, fptwg, newgraph, psf_fraser, testing |
| 22-23 | four of their rules cover enough to score; the fifth lists one | holds | SETS rear_scored; testing rear45_mad 1, unlisted 44 |
| 23-25 | all: gradient at most 5 % (5.49 % newgraph), at least 1.5 m wide or MAD more than 0.28 | holds | SETS rear_* of the five; SQL lines 87, 102, 109 |
| 25-26 | they differ in which groups use width and which MAD | holds | SETS method45 / rear45_* |
| 26 | `example_newgraph`'s rule is link's `default` | holds | SETS rear_rule_id R3 for both |
| 28-30 | published grid of 6,149 rules; control gave the run back exactly | holds | RUN rules_published 6149, control_max_dev_diff 0 |
| 31 | every set row on either source trails | holds | RS verdict |
| 31-32 | against `default` most within one SE; cwf and all-MAD on wet ahead by just over one SE | holds | 5 of 7 rows within; cwf wet 27.78/27.01 = 1.03, allmad wet 27.82/27.55 = 1.01 |
| 32-33 | every set that reads MAD worse on fwapg than wet | holds | cwf 1470.9 > 1432.7; psf 1484.6 > 1441.1; allmad 1484.6 > 1432.6 |
| 33 | fwapg the source bcfishpass reads | holds | SQL lines 42, 80, 133, 223 |
| 34-35 | MAD better on wet by 29.1 against SE 25.1 over 45 groups | holds | CM wet sum_diff 29.066, se 25.097, "MAD better" |
| 35 | fwapg: 29 groups with a value, neither | holds | CM fwapg 29 groups, "neither"; RUN groups_with_fwapg_mad 29 |
| 39 | tuned pick 1222.2, 0 | holds | RS 1222.169301 |
| 40 | nested selection 1322.7 | holds | RS 1322.67669 |
| 41 | default_tuned 1421.4, 199.3, 84.8 | holds | RS link_tuned row; CH_rear_summary rule_link_tuned |
| 42 | cwf wet 1432.7, 210.5, 86.2 | holds | RS |
| 43 | all MAD wet 1432.6, 210.5, 85.6 | holds | RS 1432.626517, 210.457, 85.598 |
| 44 | psf wet 1441.1, 218.9, 85.0 | holds | RS |
| 45 | default 1460.4, 238.3, 95.0 | holds | RS 1460.445619 |
| 46 | fptwg (width in all 45) 1461.7, 239.5, 93.3 | holds | RS; SETS rear45_cw 45 |
| 47 | cwf fwapg 1470.9, 248.8, 90.4 | holds | RS |
| 48 | psf or all MAD fwapg 1484.6, 262.5, 89.8 | holds | RS, two identical rows |
| 49 | no rule 1509.3 | holds | RS 1509.258027 |
| 51-54 | bcfishpass keeps rearing only on spawning streams or where connected; link's third stage drops rearing with no spawning within 10 km | holds | SQL lines 66-114, 117-207, 210-362; CLAUDE.md link CH rearing |
| 58 | six example parameter sets | holds | `parameters/` at the pin: six `example_*` dirs |
| 58-60 | ccira gives neither (access only) | holds | ccira README; SETS ccira row |
| 61 | `parameters/` last changed at 1fae4eae67, 2026-07-07 | holds | GitHub commits API on `parameters` at the pin |
| 61-63 | five rearing rules, four scorable | holds | SETS R1-R5, rear_scored |
| 67 | cwf 5 %, width 16, MAD 29 | holds | method file recount; SETS |
| 68 | fptwg 5 %, width all 45 | holds | recount |
| 69 | newgraph 5.49 %, width all 45 | holds | recount |
| 70 | psf 5 %, MAD 29, 16 unlisted | holds | recount |
| 71 | testing 5 %, MAD in 1 | holds | recount |
| 72 | ccira none | holds | SETS |
| 74-75 | all five share width >= 1.5, MAD > 0.28 and <= 100 | holds | thresholds files at the pin |
| 75 | newgraph = `width>=1.5\|g<=0.0549\|none` | holds | CH_rear_summary / RUN rule_default |
| 75-76 | no set's README names a source; cwf's "where available" | holds | READMEs at the pin (four exist; none names a source) |
| 76-77 | SQL reads `fwa_stream_networks_discharge` | holds | SQL |
| 77-79 | fwapg no value in 16 of 45 groups, exactly cwf's width groups and psf's unlisted | holds | BG fwapg_mad FALSE set == cwf_method cw set == psf_listed FALSE set (16); script note not printed |
| 85-86 | 4,858 visits, 45 groups, 234 with chinook | holds | RUN |
| 86-89 | gradient at most max; width >= 1.5 (cw_deploy); MAD > 0.28 and <= 100; nothing unlisted | holds | R/set_rule_in.R lines 34-44 |
| 89-90 | MAD read twice, mad_pick and mad_m3s | holds | score script row_def |
| 90-91 | allmad gradient 5 %, MAD in all 45 | holds | set_thr$allmad = cwf; set_meth$allmad all "mad" |
| 93-94 | joins grid of 6,149 as candidate passed over; five folds seed 54 | holds | score script header; RUN seed 54, folds 5 |
| 95 | four more seeds 55 to 58 | holds | RUN seeds_more |
| 96 | control must give the run back or stops | holds | score script lines 248-272 |
| 100-102 | SE = sd of 45 groups' differences times sqrt(45) | holds | R/tune_score.R line 457 |
| 103 | one of four verdicts | holds | score script `verdict()` |
| 105-110 | the four verdict definitions (three of four other seeds) | holds | `verdict()`: ddev_best == 0 and >= 3 seeds best; !in_region; >= 3 seeds in region |
| 113-114 | published nested total 1322.677 | holds | CH_rear_honest.csv dev_rec sums to 1322.67669 |
| 118-120 | difference from default with SE over 45 | holds | `pair()`; BG recompute |
| 122-124 | 16 unlisted groups draw nothing; 29 groups; SE over the 29 | holds | RUN psf_unlisted_groups 16; psf_own_* over 29 |
| 127-131 | fptwg vs allmad per group, wet; fwapg in the 29 groups; one-SE rule | holds | BG; CM `reading` code |
| 133-135 | every reading reported | holds | RS, BG, AG columns |
| 139 | all 6,149 deviances to six decimals | holds | LOG control difference 0 |
| 140 | same pick, recommended, region (102 rules), folds | holds | LOG guard TRUE; CH_rear_tune in_region count 102 |
| 140 | nested 1322.677 | holds | LOG 1322.6767 |
| 140-141 | the pick on all four other seeds | holds | LOG seeds 4; CH_rear_summary seeds_same_rec 4 |
| 141 | recommended in 0.095 of 200 resamples | holds | LOG boot 0.095 |
| 141 | in the one-SE region in 0.665 | holds | RS pick 0.665 = CH_rear_tune pick 0.665; no set row is in any resample's region, so the control's share equals the joint's |
| 141-143 | three rendering checks held | holds | LOG checks TRUE; their code |
| 147-148 | every set row outside region on main, 55 to 58, no bootstrap | holds | RS |
| 148 | pick in region on all four other seeds | holds | RS seeds_in_region 4 |
| 152-160 | the nine table rows (visits, chinook, behind, SE, against default, SE) | holds | RS, each at one decimal |
| 162-163 | only cwf and all-MAD on wet ahead by more than one SE, by little more | holds | 1.03 and 1.01 SE; others within |
| 163-164 | default_tuned ahead by 39.0 (SE 29.0) | holds | RS -39.016143, 29.031559 |
| 168-170 | 1222.2, 1322.7, sets 1432.6 to 1484.6 all above | holds | RS |
| 170 | sets behind nested on four of five folds | holds | folds 1, 2, 3, 5: every set's fold sum above nested |
| 170-172 | fold 4: sets 279.8-286.6, default 276.2, no rule 283.4 below 297.0 | holds | RS dev_fold4 |
| 176-180 | fold table ranges | holds | RS dev_fold1-5 min/max per fold, default and null rows |
| 184 | 29 of 45 listed; 16 others 1,465 visits, 54 with chinook | holds | RUN psf_unlisted_visits, _detections |
| 185-186 | within 3 units in each of the 16 | holds | BG max abs 2.746 |
| 186 | totals 391.1 wet, 393.8 fwapg, no rule 397.0 | holds | BG sums 391.143, 393.834, 396.990 |
| 186-188 | 1050.0, 1090.8, pick 820.4 (229.5 behind, SE 78.4), default 1081.1, no rule 1112.3 | holds | RUN psf_own_* |
| 197 | wet 45 groups, MAD lower 26, width 19, +29.1, 25.1, MAD better | holds | CM |
| 198 | fwapg 29, 15, 14, -12.4, 29.1, neither | holds | CM |
| 200-201 | 29 MAD groups summed +28.3, MAD lower 17, width 12 | holds | BG recompute 28.283, 17, 12 |
| 201-202 | 16 width groups +0.8, MAD lower 9, width 7 | holds | BG 0.783, 9, 7 |
| 202 | wet: no group passes 12; fwapg: one reaches 22.7 | holds | BG max 11.929; fwapg max 22.673 |
| 206-207 | counts over 45 groups and group by group | holds | AG "all" rows and 45 group codes |
| 211 | fptwg 936 (158), 1,562 (24), 464 (39), 1,896 (13) | holds | AG |
| 212 | cwf wet 749 (113), 576 (14), 651 (84), 2,882 (23) | holds | AG |
| 214-216 | sets put in visits seldom with chinook (1.5 % fptwg), leave out where often (8.4 %, 12.9 %) | holds | 24/1562 = 1.54 %; 39/464 = 8.41 %; 84/651 = 12.90 %; every set's set_only 1.5-3.3 % against rule_only 8.4-15.5 % |
| 220 | CH_spawn no_response | holds | CH_spawn_summary |
| 222 | link `193cb8aa`, the commit the evidence was built on | holds | evidence ledger run_link_sha |
| 223-225 | spawning gradients 3 / 4 / 4.49 %; width over 4 m or river polygon; MAD over 0.46 or order 8+; species-presence groups | holds | thresholds at the pin; link default 0.0449; SQL lines 22-49 |
| 226-227 | 1,893 chinook spawning reaches in 125 groups, 22 not spawning | holds | uhc.csv: CH spawning 1 = 1893 rows, 125 groups; -1 = 22 |
| 231-233 | rearing kept on spawning streams and connected clusters (downstream, or upstream within 10 km with no 5 % slope between) | holds | SQL lines 66-362 |
| 234-235 | field measurements at 2,318 of 4,858 (48 %) | holds | RUN visits_field_width 2318; 47.7 % |
| 237-238 | first-order exception off a parent of order 5+, only where a width exists | holds | SQL lines 99-104 |
| 239 | `cw_deploy` no value at any of 1,082 first-order visits | holds | RUN first_order_visits 1082, _no_width 1082 |
| 240 | 256 of those carry a field-measured width | holds | RUN first_order_visits_field_width 256 |
| 243-245 | 2 of 4,858 on a line inside another waterbody, none with chinook | holds | RUN visits_on_waterbody_line 2; evidence recompute: both U = 0 |
| 246-247 | fwapg no MAD at 1,539: 1,465 in the 16 groups, 74 in the other 29 | holds | RUN visits_no_mad_m3s 1539, _in_psf_mad_groups 74, psf_unlisted_visits 1465 |
| 247-248 | wet at every visit; none over 100 on either | holds | RUN visits_no_mad_pick 0; over_100 0 and 0 |
| 250-251 | 391.1, 393.8, 397.0 | holds | BG sums |
| 257-258 | reads both files and the README of each example folder | **wrong** | fptwg and psf_fraser have no README at the pin; SETS "no README" |
| 259-261 | ch_sets.csv one row per folder and link's default, columns listed; ch_set_methods (folder, group, method) | holds | SETS 7 rows; methods columns set, watershed_group_code, model (+ rear_scored_group) |
| 263-264 | refuses unless verdict rule as at 6464baa6 and md5s published | holds | score script lines 59-99 |
| 265-266 | seven set rows, `_wet`/`_fwapg` where MAD | holds | row_def |
| 266 | again on seeds 55 to 58 | holds | seed_runs |
| 267-269 | run table records commits, run, evidence, population, settings and the listed counts | holds | RUN columns |

### NEWS.md (bullets this branch added)

| line | claim | verdict | source |
|---|---|---|---|
| 3 | five rearing rules, four scorable on the 45 groups | holds | SETS |
| 3 | `parameter_sets_score.R` scores each (the four) beside the published grid | holds | R1, R2, R4 as set rows; R3 as the grid's `default` |
| 3 | control gives the published run back exactly | holds | RUN control_max_dev_diff 0 |
| 3 | verdict rule committed before any score | holds | 6464baa6 before 29093407 |
| 3 | every set trails, 210 to 262 behind, outside region on every fold seed | holds | RS |
| 3 | `example_newgraph`'s rule is `default` | holds | SETS R3 |
| 3 | each that reads MAD worse on fwapg than wet | holds | RS |
| 3 | nothing published reads `data/tune/parameter_sets/` | holds | grep: only the two data-raw scripts; 0325/0330/knw_thresholds_table list data/tune non-recursively |
| 5 | `group_dev` columns sum to `dev_heldout`; `group_null` per group | holds | R/tune_score.R lines 146, 159-161, 455 |
| 5 | a cache written before them reads back as it did | holds | tests/testthat/test-tune_run.R added block |

### research/README.md row (line 27)

| claim | verdict | source |
|---|---|---|
| five rearing rules, four scorable on the 45 groups | holds | SETS |
| every set row behind the tuned pick by 210 to 262 | holds | RS ddev_best (pick is the best) |
| outside region on every seed and bootstrap resample | holds | RS |
| worse on fwapg's MAD than wet's | holds | RS |
| MAD better on wet, neither on fwapg | holds | CM |

### CLAUDE.md (lines 205-209)

| line | claim | verdict | source |
|---|---|---|---|
| 205-206 | sets reduced to their chinook rules at one pinned commit | holds | SETS sha |
| 206 | their rearing rules scored beside the published grid | **wrong** | R5 (`example_testing`) not scored; ccira has no rule |
| 208 | 0325, 0330, knw_thresholds_table() never read it | holds | list.files without recursion |
| 208-209 | run table names the tuning run | holds | RUN tune_run |

### scripts/README.md (lines 543-548)

| line | claim | verdict | source |
|---|---|---|---|
| 544 | read at one pinned commit, reduced to chinook rules | holds | read script |
| 544-545 | each rearing rule scored on the published population beside the grid | **wrong** | R5 not scored (SETS rear_scored FALSE); R3 only as `default` |
| 545-546 | control must give the published run back; verdict rule set first | holds | score script |
| 546-547 | no database; EVIDENCE_DIR must hold the published evidence | holds | both scripts read no database; md5 refusal |
| 547-548 | nothing graded, compared or published | holds | score script header |

### inst/NOTICE.md (lines 105-109)

| line | claim | verdict | source |
|---|---|---|---|
| 105-107 | chinook thresholds and per-group methods copied from `parameters/`, and tables scored from them | holds | SETS, ch_set_methods |
| 108-109 | LICENSE: software Apache 2.0, database ODbL, does not say which covers the parameter files | holds | LICENSE at the pin (md5 matches the pinned fetch): SOFTWARE and DATABASE sections, no mention of parameters |

### data-raw/parameter_sets_read.R header (lines 1-28)

| line | claim | verdict | source |
|---|---|---|---|
| 6-8 | one commit; `parameters/` last changed 1fae4eae67 (2026-07-07); pin is main on 2026-12-02 | holds | GitHub API: main's head through 2026-12-02 is 7bafb952 |
| 9-11 | unlisted group draws nothing (SQL inner-joins the method table) | holds | SQL line 81 |
| 12-13 | two folders share a rule when thresholds and method in each of the 45 groups match | holds | rule id code |
| 14 | no README names a source; cwf's "where available" | holds | READMEs |
| 15-16 | SQL joins `fwa_stream_networks_discharge` | holds | SQL |
| 17-18 | CH_spawn no_response | holds | CH_spawn_summary |
| 18-19 | spawning floors strict; river polygon (cw), order 8+ (mad) | holds | SQL lines 26, 33-34 |
| 20-21 | link default at the ledger's run_link_sha | holds | ledger line 8 |
| 23 | each example folder's two CSVs and README | **wrong** | two folders have no README at the pin (same as research 257-258) |
| 26-27 | one row per folder and link's default; folder x group x method for listed groups | holds | SETS 7 rows; ch_set_methods |

### data-raw/parameter_sets_score.R header (lines 1-40)

| line | claim | verdict | source |
|---|---|---|---|
| 7-8 | refuses unless committed and clean and the rule as first committed | holds | lines 59-86 |
| 9-13 | md5s; cut as 0320; seed 54, five folds, fe, 2.5, d_floor 200, 200 resamples, seeds 55-58 | holds | lines 96-120, 236-240 |
| 14-16 | control: every deviance to 1e-6, pick, recommended, region, counts, folds, summary's three to 1e-3 | holds | lines 244-264 |
| 19-23 | sets passed over; names set_<set>[_wet/_fwapg]; one extra = FALSE call per seed; pick columns not written | holds | grid_sets, seed_runs, score_row |
| 24-26 | MAD twice; width cw_deploy | holds | row_def, set_in |
| 27-28 | nothing graded/compared/published; readers list data/tune top level | holds | grep |
| 30-38 | inputs and outputs | holds | code |

### R/set_rule_in.R header (lines 1-15)

| line | claim | verdict | source |
|---|---|---|---|
| 3-6 | gradient at most max; cw: width at most max and at least min or first-order off parent >= 5; mad: above min, at most max | holds | SQL lines 87-111; code lines 34-43 |
| 6-7 | unlisted group draws nothing (inner join) | holds | SQL line 81; `m %in%` |
| 7-8 | missing gradient, width or MAD fails; no NA in result | holds | code `!is.na()` guards |
| 8-9 | first-order exception only with `order`/`order_parent`, needs a width | holds | code lines 36-41 |
| 9-12 | segment predicate only; waterbody filter (accepted departure) | holds | accepted |
| 15 | returns logical of nrow(d) | holds | code line 44 |

Set A: 122 members, 3 wrong (4 places).
