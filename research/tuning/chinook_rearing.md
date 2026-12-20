# Chinook rearing: the tuned rule beside link's `default`

**Verified:** 2026-11-03, the date of tuning run `20261103_0838`, on link build `20261102_203300-60ab009d` (link 0.78.1, `193cb8aa`) · **Issues:** #54, #57, #73, #80, #120, #145, #211, #232; the record of #54 and #73 is archived at `planning/archive/2026-10-issue-54-chinook-rearing-tuned/chinook_rearing_tuned.md` · **Produced by:** `data-raw/tuning_reports.R` from the tables under "Provenance" · **Status:** generated from the published tables; nothing on this page is applied in link.

This page is generated. Edit its prose in `research/tuning/blocks/chinook_rearing.yml` and run `KEYS=CH_rear Rscript data-raw/tuning_reports.R`; never edit the page. The method is the methodology article, <https://newgraphenvironment.github.io/knowledge/articles/tuning-method.html>.

## In plain words

link draws chinook rearing where a stream is at least 1.5 m wide and no steeper than 5.49 %, with no allowance for small streams near a river. We asked which rule of stream size, gradient and nearness to a river best predicts where juvenile chinook were caught by electrofishing, scoring every rule of a grid on watershed groups it was not fitted to. link's rule is not among the close calls: it scores 238.3 behind the best, 2.5 standard errors. The rule chosen reads flow instead of width, allows a steeper slope and admits small streams close to a large river: MAD ≥ 0.75 m³/s, gradient ≤ 9 %, a ≥ 3 m³/s river within 1,000 m. Every close call shares that shape: each reads flow, and each carries the near-a-river allowance.

|   | link's default | tuned |
|---|---|---|
| Stream size | channel width ≥ 1.5 m | MAD ≥ 0.75 m³/s |
| Gradient | gradient ≤ 5.49 % | gradient ≤ 9 % |
| Near a river | no near-a-river allowance | a ≥ 3 m³/s river within 1,000 m |
| Held-out score (lower is better) | 1,460.4 | 1,222.2 |
| Stream km drawn (door) | 104,751 | 87,606 |

## Life history and prior

Chinook fry and parr rear in larger streams than coho do, and in small streams mostly where those are tributaries of a river that holds chinook. The intrinsic-potential models set a size floor well above zero: Agrawal's juvenile model, as Sheer et al. (2009) summarise it, at a mean annual discharge of 0.28 m³/s (`data/literature_evidence.csv` row 120); Woll (2015) at 0.5 m³/s, below which a stream has no summer potential (row 412); and Cooney and Holzer (2006) at a bankfull width of 3.7 m for spawning and initial rearing (row 403). The gradient limits run from the 5 % above which Woll's summer model gives no potential (row 40) and Cooney and Holzer exclude rearing by expert opinion (row 12), through the 6.5 % above which Beamer et al. (2013) found no juvenile chinook in small non-natal streams (row 45), Woll et al.'s (2017) 7 % (row 37) and Agrawal's 8 %, with very low potential on much gentler slopes (row 57), to Partridge and Platts' (1978) 10 %, above which they found none (row 50). So the expectation is a size floor near 0.28 to 0.5 m³/s or a few metres of width, an allowance for small streams close to a river, and a gradient limit between 5 and 10 %, against link's `default` of channel width ≥ 1.5 m, gradient ≤ 5.49 %, no near-a-river allowance.

The baselines register (`inst/method/baselines.csv`) holds 3 rows for chinook rearing, each the value we stand behind for a part of link's `default`:

| part | value | unit | link version | purpose | standing | sources |
|---|---|---|---|---|---|---|
| rear_gradient_max | 0.0549 | fraction | 0.106.0 | biological | grounded | literature_evidence:12; literature_evidence:40 |
| rear_channel_width_min | 1.5 | m | 0.106.0 | screening | placeholder | literature_evidence:5; start |
| rear_mad_min | 0.5 | m3/s | 0.107.0 | biological | grounded | literature_evidence:412 |

Where link's values appear on this page: `default` and `default_tuned` are link 0.78.1's, the build the tuning scored; a baselines row is link's `default` at the version it names, or `proposed`, in no release.

## Evidence

7,823 electrofishing visits in 111 watershed groups were in the tuning's population, 235 of them with chinook. The 45 groups where chinook were both caught and missed hold the 4,858 visits that were scored, 234 with chinook. The tuned rule admits 1,400 of them and chinook were caught on 14.1 % of those, against 1.1 % outside it; link's `default` admits 2,639, 7.2 % against 2.0 %.

## What the data supports

102 rules score within one standard error of the best (the region). The best is MAD ≥ 0.75 m³/s, gradient ≤ 9 %, a ≥ 3 m³/s river within 1,000 m, 1,222.2 held-out against 1,509.3 for no rule. The published region by part (`data/thresholds.csv`):

| part | link parameter | picked | region from | to | unit |
|---|---|---|---|---|---|
| size | rear_mad_min | 0.75 | 0.1 | 1 | m3/s |
| gradient | rear_gradient_max | 0.09 | 0.07 | 0.3 | fraction |
| exception_q | rear_river_discharge_min | 3 | 1 | 10 | m3/s |
| exception_d | rear_river_distance_max | 1,000 | 1,000 | 2,000 | m |

The best rule without each part, each as deviance behind the best with the standard error of that difference:

|   | best rule there | behind the best | SE | in the region |
|---|---|---|---|---|
| without a near-a-river allowance | MAD ≥ 0.1 m³/s, gradient ≤ 7 %, no near-a-river allowance | 177.6 | 78.9 | no |
| on channel width instead of MAD | channel width ≥ 4 m, gradient ≤ 9 %, a ≥ 3 m³/s river within 1,000 m | 56.9 | 41.2 | no |
| at link's `default` gradient, 5.49 % | MAD ≥ 1 m³/s, gradient ≤ 5.49 %, a ≥ 3 m³/s river within 1,000 m | 55.5 | 43.8 | no |

## Recommended, and why

The pick is the region rule with the fewest departures from link's `default`, ties to the lower score: MAD ≥ 0.75 m³/s, gradient ≤ 9 %, a ≥ 3 m³/s river within 1,000 m, 3 departures from `default` and 0.0 behind the best. From link's flow version of the rule (`default_tuned`: MAD ≥ 0.28 m³/s, gradient ≤ 5.49 %, no near-a-river allowance) the pick is MAD ≥ 0.28 m³/s, gradient ≤ 9 %, a ≥ 3 m³/s river within 1,000 m, 25.7 behind the best. At the stricter bar of 1.96 standard errors the pick is MAD ≥ 1 m³/s, gradient ≤ 5.49 %, a ≥ 3 m³/s river within 1,000 m, and from the flow start MAD ≥ 0.28 m³/s, gradient ≤ 5.49 %, a ≥ 3 m³/s river within 1,000 m. The near-a-river pair is published with scope `both`.

## What it draws

On link's segments in 136 watershed groups, link's `default` (`width>=1.5|g<=0.0549|cw channel_width>=15@D1000; mad discharge>=3@D1000 on wetland_flow`) draws 104,751 km and the tuned rule, under the `door` structure, 87,606 km (-16.4 %): 14,643 km gained, 12,262 of them through the near-a-river allowance, and 31,788 km lost. Weighted by grade, 52,369 km under `default` become 58,350. Across groups the change runs from -77.9 % (VICT) to 29.8 % (BELA), median -6.8 %; 48 of the 136 groups gain.

| direction | reason | km | of it, first-order streams |
|---|---|---|---|
| gained | exception (size fails, river within D) | 11,787 | 8,389 |
| gained | gradient between the two maxima | 1,568 | 3 |
| gained | connectivity or overlay | 530 | 124 |
| gained | size: tuned passes, width fails or NULL | 462 | 436 |
| gained | other (river-polygon branch or mixed) | 242 | 1 |
| gained | through-wetland line: tuned structure admits | 55 | 43 |
| lost | size: width passes, tuned fails, no exception | 25,642 | 371 |
| lost | through-wetland line: tuned structure drops | 6,029 | 78 |
| lost | connectivity or overlay | 117 | 66 |

The table counts each changed segment once, under one reason, with through-wetland lines and connectivity taken first, so its near-a-river row is less than the allowance's whole gain above.

On lines drawn through wetlands, link's `default` keeps 8,389 km of chinook rearing and the tuned rule, which puts them through the same test as a stream line, 2,521 km, with a median grade of 0.31 against 0.05 (the chinook article's bundle, `inst/vignette-data/chinook_rearing.rds`). The grade itself covers 761,552 accessible segments of 136 groups, 757,996 of them graded, against a reference rate of 0.16.

Floodplain hectares are withheld: no rows of `data/compare/floodplain.csv` for this key name this tuning run, so they cannot be told to be this rule's. Rows that do need a comparison and a promotion, and this generator does not yet print them.

The figures follow in #398; until then they are the article's, <https://newgraphenvironment.github.io/knowledge/articles/tuning-chinook-rearing.html>.

## Left open

45 groups had both outcomes, chinook caught and missed, against the 10 under which a fit is underpowered: a fit with power.

The timing table (`data/life_history_timing.csv`) holds 14 chinook rows, none of them for rearing:

| group | stage | start | end | source |
|---|---|---|---|---|
| BULK | emergence | 04-15 | 07-07 | gottesfeld_rabnett2007SkeenaFish |
| BULK | migration | 05-01 | 08-01 | gottesfeld_rabnett2007SkeenaFish |
| BULK | fry_migration | 07-15 | 09-07 | gottesfeld_rabnett2007SkeenaFish |
| BULK | incubation | 08-01 | 03-31 |  |
| BULK | spawning | 08-01 | 09-15 | gottesfeld_rabnett2007SkeenaFish |
| COTR | migration | 04-01 | 08-09 | candy_etal2002discussionpaper; fisheriesandoceanscanadaNuSEDSNewSalmon |
| COTR | spawning | 08-10 | 09-06 | fisheriesandoceanscanadaNuSEDSNewSalmon; candy_etal2002discussionpaper |
| MORR | emergence | 03-15 | 04-15 | bustard_schell2002ConservingMorice |
| MORR | outmigration | 04-15 | 07-15 | gottesfeld_rabnett2007SkeenaFish |
| MORR | migration | 05-01 | 09-30 | bustard_schell2002ConservingMorice |
| MORR | incubation | 09-01 | 04-15 |  |
| MORR | spawning | 09-01 | 10-07 | bustard_schell2002ConservingMorice |
| UFRA | migration | 04-01 | 08-10 | bradford_taylor2023Diversityfreshwater; cosewic2018COSEWICAssessment; fisheriesandoceanscanadaNuSEDSNewSalmon |
| UFRA | spawning | 08-11 | 09-05 | fisheriesandoceanscanadaNuSEDSNewSalmon; candy_etal2002discussionpaper |

Which season of flow a rearing rule should read: the timing table sets no rearing window, and the late-summer windows tried beside MAD on chinook rearing did not beat it (#226; `data/tune/flow_window/ch_rear_verdict.csv` and `research/chinook_window_flow.md`), so the rule stays on MAD. link's `default` holds a MAD floor of 0.5 m³/s from link 0.107.0 (the baselines register, #139), below the tuned 0.75, and at that version still sizes rearing by width; moving `default` to MAD is link's decision, taken deliberately. The figures this page lacks are #398; `README.md` lists every tuned key and links the pages generated so far.

## Specification

### The checks

In the register's order (`inst/method/checks.csv`), each with what it counts, its value, what that is set against and the way it points.

| check | counts | question | value | set against | direction |
|---|---|---|---|---|---|
| `default_region` | link's default rule | Is link's default rule one of the close calls, the rules within one standard error of the best? | 2.509 | 1 | towards changing link's default rule |
| `link_tuned_region` | link's default_tuned rule | Is link's flow version of the rule (default_tuned) one of the close calls? | 2.350 | 1 | towards changing link's default_tuned rule |
| `nested` | the choosing | Does choosing a rule from the records on four sets of groups score better on the fifth than link's default rule? | score 1,322.7, folds_won 4 | score 1,460.4, folds 5 | towards choosing from the records |
| `seeds_region` | any close call | On other random splits into sets, is the recommended rule a close call more often than link's default rule? | recommended 4, default 0 | 4 | towards the recommended rule |
| `seeds_exact` | the exact rule | On other random splits into sets, how often is the same rule recommended, all its parts at once? | 4 | 4 | reported |
| `boot_exact` | the exact rule | Over redraws of the groups, how often is the recommended rule the pick, all its parts at once? | 0.095 | 200 | reported |
| `curve_gate` | the curve | Does the curve fitted at the pick (detection for rearing, spawner evidence for spawning) score better on held-out groups than no rule, on the curve's own visits? | 1,167.6 | 1,502.6 | towards publishing the grade |
| `power` | the records | Are there enough watershed groups with both outcomes (the species caught and missed for rearing; spawner evidence found and not found for spawning)? | 45 | power 10, fit 5 | towards a fit with power |
| `smoke` | the trial run | Did the trial run on a handful of rules pass its gates before the grid was scored? | 4 | 4 | towards scoring the grid |
| `fdis_inside` | the rule on link's segments | On link's segments, is the catch rate higher inside the tuned rule's habitat than inside default's, and lower outside it? | inside 0.176, outside 0.011 | inside 0.142, outside 0.020 | towards the tuned rule |
| `bcfishobs_lift` | the rule on link's segments | Do observation records not from the electrofishing visits gather in the tuned rule's habitat more than in default's, per km drawn? | 0.629 | 0 | towards the tuned rule |

### Nested selection by fold

| fold | groups | rule picked | held-out, pick | held-out, default |
|---|---|---|---|---|
| 1 | 9 | MAD ≥ 0.75 m³/s, gradient ≤ 9 %, a ≥ 3 m³/s river within 1,000 m | 228.7 | 271.0 |
| 2 | 9 | MAD ≥ 1 m³/s, gradient ≤ 9 %, a ≥ 3 m³/s river within 2,000 m | 234.0 | 271.9 |
| 3 | 9 | MAD ≥ 0.5 m³/s, gradient ≤ 9 %, a ≥ 1 m³/s river within 1,000 m | 220.7 | 245.5 |
| 4 | 9 | MAD ≥ 0.75 m³/s, gradient ≤ 9 %, a ≥ 3 m³/s river within 1,000 m | 297.0 | 276.2 |
| 5 | 9 | MAD ≥ 0.5 m³/s, gradient ≤ 5.49 %, a ≥ 10 m³/s river within 1,000 m | 342.4 | 395.9 |

### The grade

The detection curve (`te(log_size,log_dist)=10.87; s(grad)=2.16; s(wsg)=36.13`, prior SD 2.5 on `segment_gradient`) scores 1,167.6 held-out on its own visits against 1,502.6 for no rule, so grades are published. The grade walks to a ≥ 3 m³/s river (walk `bank`), against the reference population `stream_branch` on edge types 1000, 1100, 2000, 2300.

### What it is not

- **Not a gradient limit on where chinook rear.** The close calls run from 7 % to 30 %: the records put the limit above link's 5.49 % but cannot place it within that span. 9 % is the pick because the best-scoring rule is also the one the choice lands on.
- **Not a bend in flow.** Chinook get gradually less common as streams get smaller; floors from 0.1 to 1 m³/s are close calls, and the floor is the cut that best separates held-out detection, not a flow where chinook stop.
- **Not tested off the stream lines.** River polygons share the stream gradient limit though no visit in one was scored; lines through wetlands meet the stream test; lakes keep their own condition.
- **Not a structure the checks chose.** The door on through-wetland lines, with the near-a-river pair on every line, was decided before the run: the rule was scored on stream visits with the allowance in force, so publishing the pair on through-wetland lines only would publish a rule the records never saw.
- **A rate per standard electrofishing visit**, not capacity or density.

### Provenance

Tuning run `20261103_0838`, on the evidence of `scripts/logs/habitat/20261103_evidence_build_ledger-derived_minimal.csv` (`data/fdis/derived_minimal`, md5s `c746c5829c605fb7711feba0ec9d4d93;6a2e28f1afb46a02c357ac044f8d09e3;2e0f0f419022da0f5ac51a3869486a80`), and link build `20261102_203300-60ab009d`: link 0.78.1 at `193cb8aa401376d4278b6c5ee5b24cb57deab8e3`, tokens `cut-min acc-v5 grad-seg q-fwapg`. Flow load: wet_db_load(): discharge/fwa/v1/segment_monthly, scenario historical last loaded from https://fresh-bc.s3.us-west-2.amazonaws.com/discharge/fwa/v1/manifest.json (built 2026-10-24T12:23:01Z, wet b4bbc50).

The generator refuses a summary whose tuning run, link build, evidence or rule is not the grade record's, a comparison or change table whose `tuned_rule` is not the summary's pick, a comparison whose `config_sha` is not the grade record's `link_sha`, and thresholds rows of another rule. The comparison tables carry no tuning run, so a comparison of the same rule on the same link commit from another tuning run cannot be told from this one.

| source | rows | md5 |
|---|---|---|
| `data/tune/CH_rear_summary.csv` | all | `0e1dd26ef8b9ef531812fd2926b59a92` |
| `data/tune/CH_rear_tune.csv` | all | `a2ef73eb0b4272b8ee4e1558dc294f0a` |
| `data/tune/CH_rear_honest.csv` | all | `bca78396ac0a7550bcc85a36ce229e44` |
| `data/tune/CH_rear_seeds.csv` | all | `1620949c3ed20ed58d966da4ce83408e` |
| `data/tune/CH_rear_smoke.csv` | all | `09ab455af9808341ebb6ebe1b40fbf27` |
| `data/tune/CH_rear_grades_record.csv` | all | `cafd6bb7d571ab427ac871f7c6a3db88` |
| `data/compare/CH_rear_compare.csv` | all | `f6fa2cdbf1b2fc5cc8e53561f479961f` |
| `data/compare/CH_rear_change.csv` | all | `49f0bd795129bfcca4e8812224e2c266` |
| `data/compare/CH_rear_checks.csv` | all | `dcf78338fc1285c38df188b7fd93c305` |
| `inst/method/checks.csv` | all | `ed487a6ed0d7e40effed38b74afbe2de` |
| `inst/method/settings.csv` | all | `ae2aeb8b966af6f543fb0466684dc6ec` |
| `R/tuning_report.R` | all | `03da83f093fc8f373d5b02a693d42a2e` |
| `R/checks_register.R` | all | `40000c532d0c2b9c2fd66112458fd739` |
| `R/rows_md5.R` | all | `6b6f03af4705a945a7e14ae305cd8ee8` |
| `data/thresholds.csv` | CH rear | `9713d24bf73b19160f7bfa5f600b116f` |
| `inst/method/baselines.csv` | CH rear | `705224ee2853021ebbd420b6d44005cc` |
| `data/compare/floodplain.csv` | all | `2633d66add63f3e145dd1d622f15e72b` |
| `vignettes/tuning-chinook-rearing.Rmd` | exists | `yes` |
| `data/life_history_timing.csv` | CH rows | `ee903be759e4cab67aaca35daad9f73f` |
| `data/literature_evidence.csv` | rows 12, 37, 40, 45, 50, 57, 120, 403, 412 | `312613d177deecf743e43228bf4fe389` |
| `data/tune/flow_window/ch_rear_verdict.csv` | all | `ff942ad2008dd214488a6fdffa1916ec` |
| `inst/vignette-data/chinook_rearing.rds` | all | `0d55d3afe8a76fa685f111564ad76ea3` |
| `research/tuning/blocks/chinook_rearing.yml` | all | `d1df2cd198a8ea7be643ad14a06950d9` |
