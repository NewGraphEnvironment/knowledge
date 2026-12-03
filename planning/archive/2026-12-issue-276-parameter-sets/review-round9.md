# Review round 9: closing enumeration of set A (prose claims)

## Checklist read

Set A was checked against the sources named in the brief: `data/tune/parameter_sets/*.csv` read unrounded
(`ch_sets.csv`, `ch_set_methods.csv` via the score script's use, `ch_rear_{scores,by_group,agree,cw_mad,run}.csv`),
the log `scripts/logs/habitat/20261202_parameter_sets_score.txt`, the code (`data-raw/parameter_sets_read.R`,
`data-raw/parameter_sets_score.R` lines 1-235, `R/set_rule_in.R`, `R/tune_score.R` lines 60-170 and 430-470),
`data/tune/CH_rear_tune.csv` (the `default` row), bcfishpass at `7bafb952` (the chinook SQL in the scratchpad copy,
read whole; `uhc.csv` recounted; `parameters/` listing and its last commit through the GitHub API; `example_ccira`'s
and `example_testing`'s files fetched at the pin), and `git log` for the commit order and the readings section at
`6464baa6` (diffed against the current text: only the candidate's wording moved). Per-group sums, SEs (sqrt(n) x sd),
the psf unlisted-group totals and maximum, the fwapg-MAD group set and every set row's agreement rates were recomputed
from the tracked tables. The rules applied: code-check.md "A guard's scope, escape hatches, and remedies" and
writing.md "State each claim by the code's definition".

Every sentence of the listed prose was read; the members below are those that state a number, a quantifier or a
comparison. 4 findings (6 places) of 124 members.

## Findings

- **[severity: fragile]** research/parameter_sets.md:28-29 and 93-94 — "Each set joined the published grid of 6,149
  rules as a candidate the pick passes over" / "The sets are scored as the tuned rules were: each joins the published
  grid ... as a candidate the pick passes over". The bullet before (line 22-26) has just named the five sets with
  chinook thresholds, four scorable, including `example_newgraph`. `example_newgraph`'s rule (R3) did not join as a
  passed-over candidate: it is already in the published grid as `default` (`data/tune/CH_rear_tune.csv` row 37,
  `is_default` TRUE, `departures` 0), a rule the pick may take; `example_testing`'s rule (R5) joined nothing
  (`ch_sets.csv` `rear_scored` FALSE). The candidates that joined are the seven set rows (`row_def` in the score
  script: R1, R2, R4 on one or two MAD sources, and `allmad`). "Each set" holds for the set rows only.
  - **Rule:** writing.md "State each claim by the code's definition"
- **[severity: fragile]** research/parameter_sets.md:31-32 and 162-163 — "`example_cwf` and an all-MAD rule on
  wet's MAD are ahead of it by just over one SE" / "Only `example_cwf` and the all-MAD rule on wet's MAD are ahead of
  `default` by more than one SE". The qualifier "on wet's MAD" binds to the all-MAD rule ("an all-MAD rule on wet's
  MAD"), leaving `example_cwf` standing for both its rows; its fwapg row is behind `default`, not ahead
  (`ch_rear_scores.csv` `set_cwf_fwapg`: `diff_default` +10.490563, `se_default` 27.854491). Only `set_cwf_wet`
  (-27.782914, SE 27.006784) is ahead. A plural (a set name) stands for a set one of whose members breaks the claim.
  - **Rule:** writing.md "State each claim by the code's definition"
- **[severity: fragile]** NEWS.md:3 — "Every set trails the tuned rule, 210 to 262 units ... behind the best and
  outside its one-SE region on every fold seed". The same bullet says the sets reduce to five rearing rules, four
  scorable; `example_testing`'s rule is not scored (`ch_sets.csv` `rear_scored` FALSE, "lists 1 of the 45 groups")
  and `example_ccira` has no rule, so neither has a score, a region or a verdict. The research file's status line
  (line 11) says "Every scored set"; the verdicts are on the seven set rows of `ch_rear_scores.csv`.
  - **Rule:** writing.md "State each claim by the code's definition"
- **[severity: fragile]** research/parameter_sets.md:17-20 — "Scored by the tuned rules' own tests, ..., each set is
  210 to 262 units ... behind the best rule ... Each is outside the one-SE region ...". Same quantifier as NEWS.md:3,
  over the sets the paragraph's subject names ("bcfishpass's example chinook rearing rules"), which include
  `example_testing`'s unscored rule. Lighter than the NEWS case because "Scored by ..." opens the sentence and line 22
  says the fifth is not scored; listed so both places move together if the wording is changed.
  - **Rule:** writing.md "State each claim by the code's definition"

## Table of members

Abbreviations: RS = `ch_rear_scores.csv`, RUN = `ch_rear_run.csv`, BG = `ch_rear_by_group.csv`, CM =
`ch_rear_cw_mad.csv`, AG = `ch_rear_agree.csv`, SETS = `ch_sets.csv`, LOG = the score log, SQL = bcfishpass's
`load_habitat_linear_ch.sql` at the pin, TUNE = `data/tune/CH_rear_tune.csv`.

### research/parameter_sets.md

| line | claim | verdict | source |
|---|---|---|---|
| 3-4 | readings and verdict rule committed at 6464baa6 before any score | holds | `git log`: 6464baa6 precedes 29093407 (first scores); readings section at 6464baa6 differs only in the candidate's wording |
| 6 | bcfishpass at `7bafb952...` | holds | SETS sha; RUN bcfishpass_sha |
| 8-9 | run 20261103_0838, md5s c746c582/6a2e28f1/2e0f0f41 | holds | RUN tune_run, evidence_md5 |
| 11 | every scored set trails | holds | RS verdict "trails" x7; `default` (R3) outside the region on every seed (RS), so trails by rule 3 |
| 11-12 | spawning cannot be scored by these tests | holds | SETS spawn_why_not_scored; CH_spawn no_response |
| 16 | about as well as `default`, well short of the tuned rule | holds | RS 1432.6-1484.6 vs 1460.4 vs 1222.2 |
| 17 | same 4,858 visits in same 45 groups | holds | RUN visits_modelled 4858, groups 45 |
| 17-18 | each set 210 to 262 behind the best | **wrong** (finding 4) | RS ddev_best 210.457-262.476 for the set rows; R5 unscored |
| 18-19 | 2.4 to 2.9 times its SE | holds | ratios 2.443 (cwf wet) to 2.923 (psf/allmad fwapg) |
| 19-20 | outside the region on main and all four other seeds; none of 200 resamples | holds for the set rows (finding 4) | RS in_region FALSE, seeds_in_region 0, boot_region_share 0; RUN n_boot 200 |
| 22 | five sets give chinook rearing thresholds | holds | SETS ch_thresholds TRUE x5 (ccira's CH row is empty at the pin) |
| 22-23 | four rules cover enough to score; the fifth lists one | holds | SETS rear_scored; testing rear45_mad 1 |
| 23-25 | all: gradient at most 5 % (5.49 % newgraph); width at least 1.5 or MAD more than 0.28 | holds | SETS rear_* for the five |
| 25-26 | differ in which groups use width and which MAD | holds | SETS method45 |
| 26 | `example_newgraph`'s rule is `default` | holds | SETS R3 for both; LOG newgraph_is_default TRUE |
| 28-29 | each set joined the grid of 6,149 as a candidate the pick passes over | **wrong** (finding 1) | TUNE row 37 (`default` in the grid, pickable); SETS R5 unscored |
| 29-30 | after the grid alone gave the run back exactly | holds | RUN control_max_dev_diff 0 |
| 31 | every set row, on either source, trails | holds | RS verdict |
| 31-32 | against `default` most within one SE | holds | 5 of 7 set rows within |
| 32 | `example_cwf` and all-MAD on wet's ahead by just over one SE | **wrong** (finding 2) | cwf fwapg +10.49 (SE 27.85); cwf wet 1.029 SE; allmad wet 1.010 SE |
| 32-33 | every set reading MAD worse on fwapg than wet | holds | 1470.9 > 1432.7; 1484.6 > 1441.1; 1484.6 > 1432.6 |
| 33 | fwapg the source bcfishpass reads | holds | SQL joins fwa_stream_networks_discharge |
| 34-35 | MAD better on wet over 45 by 29.1, SE 25.1 | holds | CM 29.066483, 25.096808; recomputed sqrt(45) sd 25.0968 |
| 35 | fwapg: 29 groups, neither | holds | CM |
| 39-49 | table: 1222.2; 1322.7; 1421.4/199.3/84.8; 1432.7/210.5/86.2; 1432.6/210.5/85.6; 1441.1/218.9/85.0; 1460.4/238.3/95.0; 1461.7/239.5/93.3 (width in all 45); 1470.9/248.8/90.4; 1484.6/262.5/89.8; 1509.3 | holds | RS each at one decimal; SETS fptwg rear45_cw 45 |
| 51-54 | segment predicate alone; bcfishpass keeps rearing on spawning streams or connected; link's third stage drops rearing with no spawning in 10 km | holds | SQL rearing-on-spawning, downstream and upstream blocks |
| 58 | six example parameter sets | holds | GitHub listing at the pin: six `example_*` dirs |
| 58-60 | thresholds and per-group method; ccira gives neither | holds | ccira thresholds row empty, method column empty, README "access model only" |
| 61 | `parameters/` last changed 1fae4eae67, 2026-07-07 | holds | GitHub commits API at the pin |
| 61-63 | five rearing rules, four scorable | holds | SETS R1-R5, rear_scored |
| 67-72 | the six rows (gradients, method counts, scored) | holds | SETS rear_gradient_max, rear45_cw/mad/unlisted |
| 74-75 | the five share width >= 1.5, MAD > 0.28 and <= 100 | holds | SETS rear_channel_width_min 1.5, rear_mad_min 0.28, rear_mad_max 100 x5 |
| 75 | newgraph = `width>=1.5\|g<=0.0549\|none` | holds | RUN rule_default; SETS R3 |
| 75-76 | no README names a source; cwf's "where available" | holds | SETS readme_discharge; testing README fetched (no source) |
| 76-77 | SQL reads fwa_stream_networks_discharge | holds | SQL |
| 77-79 | no fwapg value in 16 of 45; exactly cwf's width groups and psf's unlisted | holds | BG: !fwapg_mad == cwf cw == !psf_listed (16) |
| 85 | each set's rule read at each visit | holds | `ins_sets` and `in_newgraph` over `dm` (R5 is not; read as the scored sets, see finding 1) |
| 86 | 4,858 visits, 45 groups, 234 with chinook | holds | RUN |
| 86-89 | gradient at most max; width >= 1.5 (cw_deploy); MAD > 0.28 and <= 100; nothing unlisted | holds | R/set_rule_in.R 34-44; SQL |
| 89-90 | MAD twice, mad_pick and mad_m3s | holds | row_def set_mad |
| 90-91 | allmad 5 %, MAD in all 45 | holds | set_thr$allmad = cwf's; set_meth$allmad all mad |
| 93-94 | each joins the grid as a candidate passed over | **wrong** (finding 1) | as 28-29 |
| 94 | while any published rule is in the region | holds | departures NA; `.tune_pick` orders NA last |
| 94-95 | five folds seed 54, held-out only; bootstrap, nested, seeds 55-58 | holds | RUN seed, folds, seeds_more |
| 96 | control must give the run back or stops | holds | score script control block; LOG |
| 100-102 | SE = sd of the 45 differences x sqrt(45) | holds | `.tune_sel` |
| 103-110 | four verdicts, three of four other seeds | holds | committed rule; `verdict()` |
| 113-114 | published nested 1322.677 | holds | RS 1322.67669; LOG 1322.6767 |
| 118-120 | difference from `default` with SE over 45; one-SE wording | holds | RS diff_default, se_default |
| 122-125 | 16 unlisted, 29 listed, SE over the 29 | holds | RUN psf_unlisted_groups 16, psf_own_* |
| 127-131 | fptwg vs allmad on wet, fwapg in 29; one-SE rule | holds | BG, CM |
| 133-135 | every reading reported | holds | RS, BG, AG columns |
| 139 | all 6,149 deviances to six decimals | holds | LOG control difference 0 |
| 140 | same pick, recommended, region (102), folds | holds | LOG guard TRUE; joint region 102 |
| 140 | nested 1322.677; pick on all four other seeds | holds | LOG "nested 1322.6767, seeds 4" |
| 141 | recommended in 0.095 of 200; region 0.665 | holds | LOG boot 0.095; RS pick 0.665 (accepted) |
| 141-143 | newgraph same visits; fptwg differs only 5 to 5.49 %; psf fwapg = allmad fwapg | holds | LOG checks TRUE; check code |
| 147-148 | every set row outside on main and 55-58, no resample | holds | RS |
| 148 | pick in region on all four other seeds | holds | RS seeds_in_region 4 |
| 152-160 | nine rows: visits, chinook, behind, SE, against default, SE | holds | RS / LOG at one decimal (8.542 -> 8.5, 27.0068 -> 27.0, 27.5539 -> 27.6) |
| 162 | negative difference favours the set | holds | diff_default = set - default |
| 162-163 | only cwf and all-MAD on wet ahead by more than one SE, little more | **wrong** (finding 2) | as 32 |
| 163-164 | default_tuned ahead by 39.0 (SE 29.0) | holds | RS -39.016143, 29.031559 |
| 168-170 | 1222.2; 1322.7; sets 1432.6-1484.6 all above | holds | RS |
| 170 | sets behind nested on four of five folds | holds | every set row's fold 1, 2, 3, 5 sum above nested |
| 170-172 | fold 4: sets 279.8-286.6, default 276.2, null 283.4 below 297.0; worse than no rule | holds | RS dev_fold4 |
| 176-180 | fold table | holds | RS dev_fold1-5 min/max over set rows; default, null, nested rows |
| 184 | 29 of 45; 16 others with 1,465 visits, 54 chinook | holds | RUN; BG recount |
| 185-186 | within 3 units in each of the 16 | holds | BG max 2.746 (wet), 2.237 (fwapg) |
| 186 | 391.1, 393.8, 397.0 | holds | BG 391.143, 393.834, 396.990 |
| 186-188 | 1050.0, 1090.8; pick 820.4 (229.5, SE 78.4); default 1081.1; null 1112.3 | holds | RUN psf_own_* |
| 192 | fptwg width in every group; both at 5 % | holds | SETS |
| 197 | wet 45, MAD lower 26, width 19, +29.1, 25.1, MAD better | holds | CM |
| 198 | fwapg 29, 15, 14, -12.4, 29.1, neither | holds | CM; recomputed se 29.150 |
| 200-201 | 29 MAD groups +28.3, MAD lower 17, width 12 | holds | BG 28.283, 17, 12 |
| 201-202 | 16 width groups +0.8, 9, 7 | holds | BG 0.783, 9, 7 |
| 202 | wet: none passes 12; fwapg: one reaches 22.7 | holds | BG max 11.929; fwapg 22.673, one group |
| 206-207 | counts over the 45 and group by group | holds | AG |
| 211 | fptwg 936 (158), 1,562 (24), 464 (39), 1,896 (13) | holds | AG |
| 212 | cwf wet 749 (113), 576 (14), 651 (84), 2,882 (23) | holds | AG |
| 214-216 | the sets put in visits seldom with chinook (1.5 %), leave out where often (8.4 %, 12.9 %) | holds | every set row: set-only 1.5-3.3 %, pick-only 8.4-15.5 % |
| 220 | CH_spawn no_response | holds | SETS spawn_why_not_scored |
| 222 | link 193cb8aa, the commit the evidence was built on | holds | SETS link_default sha; ledger run_link_sha (round 8) |
| 223-225 | gradients 3 / 4 / 4.49 %; width over 4 or river polygon; MAD over 0.46 or order 8+; species-presence groups | holds | SETS spawn_*; SQL spawning block (`>` floors, `p.ch is true`) |
| 226-227 | 1,893 spawning reaches in 125 groups; 22 not | holds | uhc.csv recount |
| 231-233 | rearing kept on spawning streams and connected clusters (downstream, or upstream within 10 km, no 5 % slope) | holds | SQL |
| 234-235 | field measurements at 2,318 of 4,858 (48 %) | holds | RUN visits_field_width over `dm`; 47.7 % |
| 237-238 | first-order exception off parent order 5+, only where a width exists | holds | SQL `cw.channel_width <= max AND (... OR order rule)` |
| 239 | cw_deploy none at any of 1,082 first-order visits | holds | RUN first_order_visits 1082 = _no_width 1082 (over `dm`) |
| 240 | 256 carry a field-measured width | holds | RUN first_order_visits_field_width |
| 240-241 | no parent order, so the exception is not passed | holds | `set_in` cols carry no order/order_parent |
| 244-245 | 2 of 4,858 on a line in another waterbody, none with chinook | holds | RUN visits_on_waterbody_line 2; round 8's evidence recount (U = 0) |
| 246-247 | fwapg none at 1,539: 1,465 in the 16, 74 in the other 29 | holds | RUN 1539, 74; 1465 |
| 247-248 | wet at every visit; none over 100 on either | holds | RUN visits_no_mad_pick 0; over_100 0, 0 |
| 250-251 | 391.1, 393.8, 397.0 | holds | BG |
| 252-253 | one run, minimal network | holds | RUN tune_run |
| 257-258 | both files of each folder, README where it has one; SQL at 7bafb952 | holds | read script `fetch()`; GitHub listing |
| 259-261 | ch_sets one row per folder and default; ch_set_methods (folder, group, method) | holds | SETS 7 rows |
| 263-264 | refuses unless verdict rule as at 6464baa6 and md5s published | holds | score script; LOG line 1 |
| 265-266 | seven set rows, `_wet`/`_fwapg` where MAD, passed over | holds | row_def; departures NA |
| 266 | again on seeds 55-58 | holds | LOG |
| 267-269 | writes from group_dev/group_null; run table's listed counts | holds | RUN columns |

### NEWS.md (line 3 and line 5, the bullets this branch added)

| line | claim | verdict | source |
|---|---|---|---|
| 3 | five rearing rules, four scorable on the 45 | holds | SETS |
| 3 | scores each beside the published grid | holds | R1, R2, R4 as set rows; R3 as the grid's `default` |
| 3 | control gives the run back exactly | holds | RUN control_max_dev_diff 0 |
| 3 | verdict rule committed before any score | holds | 6464baa6 before 29093407 |
| 3 | every set trails, 210 to 262 behind, outside on every seed | **wrong** (finding 3) | RS set rows hold; R5 has no score or verdict |
| 3 | at about `default`; newgraph's rule is `default` | holds | RS; SETS R3 |
| 3 | each reading MAD worse on fwapg than wet | holds | RS |
| 3 | nothing published reads `data/tune/parameter_sets/` | holds | score script header; round 7/8 grep |
| 5 | `group_dev` columns sum to `dev_heldout`; `group_null` per group | holds | R/tune_score.R 132, 146, 159-161 |
| 5 | a cache written before them reads back as it did | holds | test-tune_run.R block (round 8) |

### research/README.md:27

| claim | verdict | source |
|---|---|---|
| five rearing rules, four scorable | holds | SETS |
| every set row behind the pick by 210 to 262 | holds | RS set rows |
| outside the region on every seed and resample | holds | RS |
| worse on fwapg's MAD than wet's | holds | RS |
| MAD better on wet, neither on fwapg | holds | CM |

### CLAUDE.md:205-209

| line | claim | verdict | source |
|---|---|---|---|
| 205-206 | reduced to chinook rules at one pinned commit | holds | SETS sha |
| 206-207 | the rules covering enough of the 45 groups scored beside the grid | holds | R1, R2, R4 set rows; R3 as `default` |
| 208 | 0325, 0330, knw_thresholds_table() never read it | holds | score script header; non-recursive listing |
| 208-209 | run table names the tuning run | holds | RUN tune_run |

### scripts/README.md:543-549

| line | claim | verdict | source |
|---|---|---|---|
| 543-544 | one pinned commit; reduced to chinook rules | holds | read script |
| 544-546 | the rules covering enough of the 45 scored beside the grid | holds | as CLAUDE.md |
| 546-547 | control must give the run back; verdict rule set first | holds | score script |
| 547-548 | no database; EVIDENCE_DIR the published evidence | holds | both scripts; md5 refusal |
| 548-549 | nothing graded, compared or published | holds | score script header |

### inst/NOTICE.md:105-109

| line | claim | verdict | source |
|---|---|---|---|
| 105-107 | thresholds and per-group methods copied from `parameters/`, and tables scored from them | holds | SETS, ch_set_methods |
| 108-109 | LICENSE: Apache 2.0 software, ODbL database, silent on the parameter files | holds | round 8 (LICENSE md5 at the pin) |

### data-raw/parameter_sets_read.R header (lines 1-30)

| line | claim | verdict | source |
|---|---|---|---|
| 6-8 | one commit; `parameters/` last changed 1fae4eae67 (2026-07-07) | holds | GitHub API |
| 9-11 | a folder's CH row and method file; unlisted group draws nothing (inner join) | holds | SQL `INNER JOIN parameters_habitat_method` |
| 11-13 | two folders share a rule on thresholds and method in each of the 45 | holds | rule id code (round 7/8) |
| 14 | no README names a source; cwf's "where available" | holds | SETS readme_discharge |
| 14-16 | SQL joins fwa_stream_networks_discharge | holds | SQL |
| 17-18 | CH_spawn no_response | holds | SETS |
| 18-19 | spawning floors strict; river polygon (cw), order 8+ (mad) | holds | SQL spawning block |
| 20-21 | link default at the ledger's run_link_sha | holds | SETS link_default sha |
| 23-24 | each folder's two CSVs, README where it has one, the SQL | holds | `fetch()` required/optional |
| 27-28 | one row per folder and default; folder x group x method for listed groups | holds | SETS 7 rows |

### data-raw/parameter_sets_score.R header (lines 1-40)

| line | claim | verdict | source |
|---|---|---|---|
| 7-8 | refuses unless committed, clean, rule as first committed | holds | lines 59-99; LOG line 1 |
| 9-13 | md5s; cut as 0320; seed 54, five folds, fe, 2.5, d_floor 200, 200 resamples, seeds 55-58 | holds | RUN settings |
| 14-18 | control to 1e-6 and 1e-3; guard on the control only | holds | control block; LOG |
| 19-23 | departures NA, sorted after every published rule in the region; set names; one extra = FALSE call per seed | holds | grid_sets; `.tune_pick`; LOG five seed calls |
| 24-26 | MAD twice; width cw_deploy | holds | row_def; set_in |
| 27-28 | nothing graded/compared/published; readers list data/tune top level | holds | round 7/8 grep |

### R/set_rule_in.R header (lines 1-15)

| line | claim | verdict | source |
|---|---|---|---|
| 3-6 | gradient at most max; cw: width at most max and at least min or first-order off parent 5+; mad: above min, at most max | holds | SQL; code 34-43 |
| 6-7 | unlisted group draws nothing (inner join) | holds | `m %in% "cw"` / `"mad"` on NA |
| 7-8 | missing gradient, width or MAD fails; no NA in result | holds | `!is.na()` guards; `%in%` |
| 8-9 | first-order exception only with order/order_parent, needs a width | holds | code 36-41 |
| 9-12 | segment predicate only; waterbody filter (accepted departure) | holds | accepted |
| 15 | logical of nrow(d) | holds | code 44 |

### R/tune_score.R roxygen (lines 74-77)

| claim | verdict | source |
|---|---|---|
| `group_dev` rows the modelled groups in `names(folds)` order | holds | `folds = sw$fold = fold_of[rownames(Sw)]` |
| columns the grid's rules named by `rule` | holds | `dimnames(group_dev) <- list(rownames(sw$Sw), grid$rule)` |
| column sums are `dev_heldout` | holds | `s0 <- .tune_sel(sw$Sw, all rows)`; `dev_heldout <- s0$tot[col]` |
| SE = sqrt(groups) x SD of differences from the best | holds | `.tune_sel` |
| `group_null` each group's no-rule deviance, same order | holds | `sw$null[rownames(sw$Sw)]` |

Set A: 124 members, 4 findings (6 places), all writing.md "State each claim by the code's definition".
