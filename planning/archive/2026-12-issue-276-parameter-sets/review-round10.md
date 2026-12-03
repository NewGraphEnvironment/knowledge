# Review round 10 (#276): closing enumeration of set A, the branch's prose claims

## Checklist read

I checked set A against the sources the brief names: `research/parameter_sets.md` (whole file, with the verdict-rule
block judged as a rule written before the scores), the NEWS bullets this branch added, the `research/README.md` row,
the `CLAUDE.md` lines, the `scripts/README.md` entry, the `inst/NOTICE.md` lines, the header comments of
`data-raw/parameter_sets_read.R`, `data-raw/parameter_sets_score.R` and `R/set_rule_in.R`, and the roxygen added to
`R/tune_score.R`. The sources were the tracked `data/tune/parameter_sets/*.csv`, the log
`scripts/logs/habitat/20261202_parameter_sets_score.txt`, `data/tune/CH_rear_{summary,tune,honest}.csv` and
`CH_spawn_summary.csv`, the code, the evidence ledger `20261103_evidence_build_ledger-derived_minimal.csv`, bcfishpass at
`7bafb952` (the chinook SQL, `LICENSE`, the known-habitat CSV, and `parameters/` through the GitHub API: listing,
each folder's files, the READMEs, `example_ccira`'s two CSVs, the commit history of `parameters/` and `main`), and the
published evidence. I read the published evidence in a detached worktree that I have since removed. All values came
from unrounded table values. Abbreviations: SC = `ch_rear_scores.csv`, RUN = `ch_rear_run.csv`,
BG = `ch_rear_by_group.csv`, CM = `ch_rear_cw_mad.csv`, AG = `ch_rear_agree.csv`, SETS = `ch_sets.csv`, LOG = the score log.

## Findings

- **[severity: fragile]** research/parameter_sets.md:28: "Seven set rows were scored (three sets, two of them on both
  MAD sources, and an all-MAD rule)". Added by round 9's fix. Read as written, the parenthetical adds up to six rows:
  `example_fptwg` 1, `example_cwf` 2, `example_psf_fraser` 2, plus one all-MAD rule. The seventh row is the all-MAD
  rule's second MAD source. SC holds `set_allmad_wet` and `set_allmad_fwapg`, and RUN has `set_rows` 7. The count is
  right; the breakdown omits that the all-MAD rule is also read on both sources. Fix: "(three sets, two of them on
  both MAD sources, and an all-MAD rule on both)".
  - **Rule:** writing.md "State each claim by the code's definition" (the breakdown should describe the rows that
    `row_def` in `parameter_sets_score.R` defines)

No other member is wrong.

## Members

| file:line | claim | verdict | source |
|---|---|---|---|
| research:3-4 | readings and verdict rule committed at `6464baa6` before any score | holds | RUN verdict_rule_commit 6464baa6; ancestor of scoring HEAD 12478e42 |
| research:4-5 | issues #276, #301, #139, #323 | holds | titles fetched |
| research:9 | evidence md5s c746c582, 6a2e28f1, 2e0f0f41 | holds | RUN evidence_md5; CH_rear_summary |
| research:11 | every scored set trails the tuned rules | holds | SC verdict trails on all 7 rows (3 sets) |
| research:16-17 | the sets predict about as well as `default`, well short of tuned | holds | SC diff_default within about 1 SE; ddev_best 210 to 262 |
| research:17-18 | same 4,858 visits, 45 groups | holds | RUN visits_modelled 4858, groups 45 |
| research:18-19 | each scored set row 210 to 262 behind, 2.4 to 2.9 times its SE | holds | SC ddev_best 210.457 to 262.476; ratios 2.443 to 2.923 |
| research:19-20 | outside the region on main folds and all four other seeds; in none of 200 bootstrap resamples | holds | SC in_region FALSE, seeds_in_region 0, boot_region_share 0; RUN n_boot 200 |
| research:22-23 | five sets give CH rearing thresholds; four rules cover enough to score; the fifth lists one | holds | SETS ch_thresholds; rear_scored; testing rear45_mad 1 |
| research:23-25 | all: at most 5 % (5.49 % newgraph); at least 1.5 m or more than 0.28 MAD | holds | SETS rear_* columns |
| research:25-26 | they differ in which groups use width or MAD; newgraph's rule is `default` | holds | SETS method45; rear_rule_id R3 = link_default R3 |
| research:28 | seven set rows (three sets, two on both sources, and an all-MAD rule) | **wrong** | the breakdown counts 6; allmad has 2 rows (finding) |
| research:28-30 | each joined the grid of 6,149; control gave the published run back exactly | holds | RUN rules_published 6149, control_max_dev_diff 0 |
| research:31 | every set row, on either source, trails | holds | SC verdict |
| research:31-32 | most within 1 SE of `default`; cwf and all-MAD on wet ahead by just over 1 SE | holds | 5 of 7 within; 27.78/27.01 = 1.03, 27.82/27.55 = 1.01 |
| research:33 | every MAD-reading set row worse on fwapg's than on wet's | holds | cwf 1470.9 > 1432.7; psf 1484.6 > 1441.1; allmad 1484.6 > 1432.6 |
| research:33 | fwapg's is the source bcfishpass reads | holds | SQL lines 42, 80, 133, 223 |
| research:34-35 | wet: MAD better, 29.1 against SE 25.1; fwapg, 29 groups: neither | holds | CM |
| research:39-49 | table: deviance, behind the best and SE for 11 rows | holds | SC, each to 1 decimal (e.g. 84.966 → 85.0, 262.476 → 262.5) |
| research:46 | fptwg channel width in all 45 | holds | SETS rear45_cw 45 |
| research:51-54 | segment predicate alone; bcfishpass keeps rearing on spawning or connected; link's third stage drops with no spawning within 10 km | holds | SQL lines 69-362; CLAUDE.md link CH rearing |
| research:58 | six example sets in `parameters/` | holds | API listing: 6 `example_*` folders |
| research:58-60 | a set gives thresholds and a per-group method; `example_ccira` gives neither (access only) | holds | ccira method column blank, thresholds blank; its README says "access model only" |
| research:61 | `parameters/` last changed at 1fae4eae67, 2026-07-07 | holds | API commits on path |
| research:61-63 | five CH rearing rules, four cover enough to score | holds | SETS R1 to R5 |
| research:67-72 | table: gradient, methods and scored for six sets | holds | SETS rear_gradient_max, rear45_*, rear_scored, why_not_scored |
| research:74-75 | all five share size limits: at least 1.5 m, or MAD above 0.28 and at most 100 | holds | SETS |
| research:75 | newgraph = `default` `width>=1.5\|g<=0.0549\|none` | holds | RUN rule_default |
| research:75-76 | no README names a discharge source; cwf says "where available" | holds | READMEs fetched (fptwg and psf have none) |
| research:76-77 | the SQL reads `fwa_stream_networks_discharge` | holds | SQL |
| research:77-79 | fwapg has no MAD in 16 of 45 groups: exactly cwf's cw groups and psf's unlisted groups | holds | BG: !fwapg_mad == cwf cw == !psf_listed, 16 |
| research:85-86 | 4,858 visits in 45 groups with both outcomes, 234 with chinook | holds | RUN; LOG |
| research:86-89 | the rendering: at most the gradient; width at least 1.5 m; MAD above 0.28 and at most 100; nothing in unlisted groups | holds | `R/set_rule_in.R`; SQL 87-111 |
| research:89-91 | MAD read twice (mad_pick, mad_m3s); allmad at 5 %, MAD in all 45 | holds | score script row_def, set_meth, set_thr |
| research:93-96 | joins the grid as a candidate passed over; five folds, seed 54; bootstrap, nested, seeds 55 to 58; control first | holds | score script lines 166-172, 236-281; RUN seed, seeds_more |
| research:98-135 | verdict rule (judged as a rule) | holds | SE definition matches `.tune_sel()` line 457; 1322.677 matches CH_rear_honest sum |
| research:139-141 | control: 6,149 rules to 6 decimals; pick, recommended, region 102, folds; nested 1322.677; pick on 4 seeds; boot 0.095 (0.665 region) | holds | LOG control line and guard; CH_rear_tune region 102; 0.665 accepted |
| research:141-143 | rendering checks: newgraph = default; fptwg differs only at 5 to 5.49 %; psf fwapg = allmad fwapg | holds | LOG checks TRUE |
| research:147-148 | every set row outside on main and on seeds 55 to 58, no bootstrap region; pick in region on all four | holds | SC seeds_in_region 0 / pick 4 |
| research:150-160 | table: visits, chinook, behind, SE, against `default` and SE | holds | SC (e.g. 1.247 → +1.2, 8.542 → 8.5) |
| research:162-163 | only cwf and all-MAD (wet) ahead of `default` by more than 1 SE, by little more | holds | 1.03 and 1.01 SE; the others within |
| research:163-164 | default_tuned ahead by 39.0 (SE 29.0) | holds | SC −39.016, 29.032 |
| research:168-170 | best 1222.2 is lowest of thousands; nested 1322.7; every set row 1432.6 to 1484.6, above it | holds | SC |
| research:170 | set rows behind the nested selection on four of five folds | holds | fold 4 only below |
| research:170-172 | fold 4: set rows 279.8 to 286.6, default 276.2, no rule 283.4 below 297.0 | holds | SC fold4 |
| research:174-180 | fold table | holds | SC dev_fold1 to dev_fold5 (min and max over 7 set rows) |
| research:184 | psf lists 29 of 45; other 16 hold 1,465 visits, 54 with chinook | holds | RUN psf_unlisted_* |
| research:185-186 | within 3 units in each of the 16; 391.1 / 393.8 against 397.0 | holds | BG: max 2.75 / 2.24; sums 391.143, 393.834, 396.990 |
| research:186-188 | own 29: 1050.0 / 1090.8; pick 820.4 (229.5 behind, SE 78.4); default 1081.1; no rule 1112.3 | holds | RUN psf_own_* |
| research:192 | fptwg (width in every group) against allmad, both at 5 % | holds | SETS; set_thr allmad = cwf |
| research:197-198 | table: 45 / 26 / 19 / +29.1 / 25.1; 29 / 15 / 14 / −12.4 / 29.1 | holds | CM |
| research:200-201 | 29 MAD groups: +28.3, MAD lower 17, width 12 | holds | BG 28.283, 17/12 |
| research:201-202 | 16 width groups: +0.8, 9 / 7 | holds | BG 0.783, 9/7 |
| research:202 | wet: no group passes 12; fwapg: one reaches 22.7 | holds | BG max 11.93; fwapg 22.67, next 8.78 |
| research:206-207 | AG counts for each set row against the pick and `default`, over 45 groups and by group | holds | AG structure |
| research:211-212 | agreement table | holds | LOG / AG |
| research:214-216 | 1.5 %, 8.4 %, 12.9 % | holds | 24/1562, 39/464, 84/651 |
| research:220-221 | no CH spawner evidence; CH_spawn no_response | holds | CH_spawn_summary status |
| research:221-222 | ch_sets lists spawning thresholds (ccira none) beside link default at 193cb8aa, the evidence's commit | holds | SETS; ledger run_link_sha |
| research:223-225 | 3 % / 4 % / 4.49 %; width over 4 m or river; MAD over 0.46 or order 8+; species-presence groups | holds | SETS spawn_*; SQL 22-49 |
| research:226-227 | 1,893 CH reaches spawning in 125 groups; 22 not spawning | holds | uhc.csv: spawning 1 = 1893 in 125 groups, −1 = 22 |
| research:231-233 | rearing on spawning streams and clusters downstream, or upstream within 10 km with no 5 % slope between | holds | SQL 66-362 |
| research:234-236 | 2,318 of 4,858 field widths (48 %) | holds | RUN visits_field_width; 47.7 % |
| research:237-238 | first-order exception off parent order 5+, only where a width exists | holds | SQL 99-104 (`cw <= max` needs non-NULL) |
| research:238-241 | cw_deploy none at 1,082 first-order visits; 256 field-measured; no parent order in evidence; exception not passed | holds | RUN; visits_link has no parent stream order column; set_in cols |
| research:243-245 | waterbody filter; 2 of 4,858 on a line in a waterbody, none with chinook | holds | RUN 2; the evidence read: both in the 14 segment visits, 0 detections |
| research:246-248 | fwapg no MAD at 1,539 = 1,465 + 74; wet at every visit; none over 100 | holds | RUN |
| research:249-251 | 391.1 / 393.8 against 397.0 | holds | BG |
| research:252-253 | run 20261103_0838 on the minimal network | holds | CLAUDE.md, CH_rear_summary |
| research:257-261 | read script: both files and README, SQL at the pin, stops on the SQL, ch_sets columns, ch_set_methods | holds | read script; API listing (ccira and others: 2 CSVs plus README where present) |
| research:262 | `.set_rule_in()` and its test | holds | files exist |
| research:263-269 | score script: refusals, population, control, 7 rows, seeds, group_dev/group_null, run record's counts | holds | score script; RUN columns |
| NEWS:3 | five rules, four cover enough; scores each beside the grid; control exactly; verdict rule first | holds | SETS; R3 as the grid's `default` (as rounds 8 and 9 read it); RUN |
| NEWS:3 | every scored set trails, 210 to 262 behind, outside the region on every seed, about `default` | holds | SC (the 3 sets' rows span 210.49 to 262.48) |
| NEWS:3 | each that reads MAD worse on fwapg's | holds | SC |
| NEWS:5 | group_dev rows/columns, columns sum to dev_heldout; group_null; old cache reads back | holds | tune_score.R 159-161; test-tune_run.R, test-tune_score.R |
| research/README row | five rules, four scorable; verdict first; 210 to 262 behind the pick; outside on every seed and bootstrap; worse on fwapg; MAD better on wet, neither on fwapg | holds | SC (best = pick); CM |
| CLAUDE.md:205-209 | one pinned commit; rules that cover enough scored beside the grid; 0325/0330/thresholds_table never read; run table names the tuning run | holds | RUN tune_run; publishers list data/tune non-recursively |
| scripts/README:543-549 | read then score; control; verdict rule first; no database; EVIDENCE_DIR; nothing graded | holds | scripts |
| NOTICE:105-109 | parameter files copied; LICENSE Apache 2.0 software, ODbL database, silent on the parameter files | holds | LICENSE SOFTWARE / DATABASE sections |
| read.R:6-8 | one commit over HTTPS; parameters/ last changed 1fae4eae67; pin is main on 2026-12-02 | holds | API: main tip 7bafb952 (2026-11-26) |
| read.R:9-13 | thresholds and method per group; unlisted draws nothing (inner join); rules shared on 45 groups | holds | SQL 81 inner join |
| read.R:14-16 | no README names a source; cwf "where available"; SQL joins fwapg discharge | holds | READMEs; SQL |
| read.R:17-22 | spawning listed; no_response; strict floors; river polygon, order 8; link at run_link_sha | holds | SQL 22-37; ledger |
| read.R:24-29 | inputs and outputs | holds | script |
| score.R:7-8 | refuses unless committed and clean, rule as first committed, logged | holds | score.R 59-89 |
| score.R:9-13 | evidence md5 refusal; cut as 0320; knw_tune_run defaults (54, 5, fe, 2.5, 200, 200, 55 to 58); knw_rule_in on the walk index, src pick | holds | knw_tune_run formals; score.R 99-182 |
| score.R:14-18 | control guards to 1e-6 and 1e-3 | holds | score.R 247-265 |
| score.R:19-23 | departures NA, passed over; set_<set> names; per-seed extra = FALSE; pick columns not written | holds | score.R 166-170, 281, scores columns |
| score.R:24-28 | MAD twice; cw_deploy; nothing published reads the outputs | holds | score.R 145, 177 |
| score.R:30-38 | inputs and outputs | holds | script |
| set_rule_in.R:3-6 | predicate as the SQL reads it | holds | SQL 87-111 |
| set_rule_in.R:6-8 | unlisted draws nothing; NA fails as NULL; no NA in result | holds | code lines 30-44 |
| set_rule_in.R:8-12 | first-order exception only with order cols, needs width; no connectivity; no waterbody filter, population leaves out river/wetland/lake | holds | code; population waterbody handling accepted |
| tune_score.R roxygen | group_dev order, names, column sums, SE as sqrt(groups) times SD; group_null same order | holds | tune_score.R 132-161, 445-457 |

Set A: 96 members. 1 wrong.
