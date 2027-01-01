# Bull trout rearing: the tuned rule beside link's `default`

**Verified:** 2026-11-03, the date of tuning run `20261103_0838`, on link build `20261102_203300-60ab009d` (link 0.78.1, `193cb8aa`) · **Issues:** #28, #57, #65, #73, #120, #145, #211, #232, #413, #544, #547, #571; the record of #57 and #73 is archived at `planning/archive/2026-10-issue-73-rebuild-evidence-retune-bank/bull_trout_tuned.md` · **Produced by:** `data-raw/tuning_reports.R` from the tables under "Provenance" · **Status:** generated from the published tables; nothing on this page is applied in link.

This page is generated. Edit its prose in `research/tuning/blocks/bull_trout_rearing.yml` and run `KEYS=BT_rear Rscript data-raw/tuning_reports.R`; never edit the page. The method is the methodology article, <https://newgraphenvironment.github.io/knowledge/articles/tuning-method.html>.

## In plain words

link 0.78.1, the build the tuning scored, draws bull trout rearing where a stream is at least 1.5 m wide and no steeper than 10.49 %, with no allowance for small streams near a river. We asked which rule of stream size, gradient and nearness to a river best predicts where bull trout of any size were caught by electrofishing, scoring every rule of a grid on watershed groups it was not fitted to. That build's rule is not among the close calls: it scores 224.9 behind the best, 2.9 standard errors. Every close call reads mean annual discharge (MAD) instead of width. The rule chosen changes only that: MAD ≥ 0.35 m³/s, gradient ≤ 10.49 %, no near-a-river allowance, keeping that build's gradient limit. It is a close call with the fewest changes from `default`, not the best rule (MAD ≥ 0.1 m³/s, gradient ≤ 20 %, a ≥ 20 m³/s river within 100 m), which it trails by 65.3. It draws 43.1 % less rearing than `default`, and most of what it drops (95,611 of 108,307 km) is streams wide enough for link's floor that carry too little flow for the tuned one.

|   | link's default | tuned |
|---|---|---|
| Stream size | channel width ≥ 1.5 m | MAD ≥ 0.35 m³/s |
| Gradient | gradient ≤ 10.49 % | gradient ≤ 10.49 % |
| Near a river | no near-a-river allowance | no near-a-river allowance |
| Held-out score (lower is better) | 6,296.6 | 6,137.0 |
| Stream km drawn (door) | 248,016 | 141,049 |

## Life history and prior

Juvenile bull trout rear in cold tributaries, often small and steep ones; resident fish stay in the headwaters, and migratory fish move to larger rivers or lakes when they leave. The sources find rearing on gradients steeper than that build's limit. Isaak et al. (2015) trim reaches steeper than 15 % from their model of bull trout and cutthroat natal habitat, because the species were rarely found there (row 95); Trotter (2000) read reach gradients up to 22.5 % for the last-fish reaches of four Oregon headwater streams where bull trout were the uppermost fish, a place he expects resident fish (row 98); and Bustard and Schell (2002) found juveniles rearing at 1 to 14.5 % across the Morice's Thautil River and Gosnell Creek (row 190). Not every source points that way: two papers read Idaho's bull trout as rare or absent on reaches steeper than about that limit, and one fitted curve nears zero there (`research/habitat_literature.md`, "Bull trout rearing's baselines"). On size, Isaak et al. also trim streams whose summer flow approximates a wetted width of 1 m or less (row 107), and Dunham and Chandler (2001), summarising an earlier Boise basin study, report occurrence very unlikely in streams under 2 m wetted width (row 105). A search of the bull trout sources found no floor in mean annual discharge (row 124): Isaak's is a summer flow. A wetted width is not link's modelled channel width, so those sizes guide rather than compare. The expectation, then, is a gradient limit above that build's 10.49 % and a size floor near a stream 1 to 2 m wide when wetted, against that build's `default` of channel width ≥ 1.5 m, gradient ≤ 10.49 %, no near-a-river allowance. The background, the life history forms and the juvenile accounts, is `research/bull_trout_forms.md` and `research/bull_trout_juveniles.md`.

The baselines register (`inst/method/baselines.csv`) holds 3 rows for bull trout rearing, each the value we stand behind for a part of link's `default`:

| part | value | unit | link version | purpose | standing | sources |
|---|---|---|---|---|---|---|
| rear_gradient_max | 0.1349 | fraction | 0.128.0 | biological | judgement | literature_evidence:95; literature_evidence:190; literature_evidence:1312 |
| rear_channel_width_min | 1.5 | m | 0.117.1 | screening | placeholder | literature_evidence:107; literature_evidence:105; literature_evidence:1311; start |
| rear_mad_min | 0.021 | m3/s | 0.117.1 | screening | placeholder | start |

Where link's values appear on this page: `default` and `default_tuned` are link 0.78.1's, the build the tuning scored; a baselines row is link's `default` at the version it names, or `proposed`, in no release.

## Evidence

11,805 electrofishing visits in 123 watershed groups were in the tuning's population, 1,282 of them with bull trout. The 76 groups where bull trout were both caught and missed hold the 9,344 visits that were scored, 1,281 with bull trout. The tuned rule admits 2,496 of them and bull trout were caught on 26.4 % of those, against 9.1 % outside it; link's `default` admits 6,024, 17.3 % against 7.2 %.

## What the data supports

241 rules score within one standard error of the best (the region). The best is MAD ≥ 0.1 m³/s, gradient ≤ 20 %, a ≥ 20 m³/s river within 100 m, 6,071.7 held-out against 6,421.2 for no rule. The published region by part (`data/thresholds.csv`):

| part | link parameter | picked | region from | to | unit |
|---|---|---|---|---|---|
| size | rear_mad_min | 0.35 | 0.1 | 0.5 | m3/s |
| gradient | rear_gradient_max | 0.1049 | 0.1049 | 0.3 | fraction |
| exception_q | rear_river_discharge_min | none | 1 | 50 | m3/s |
| exception_d | rear_river_distance_max | none | 100 | 500 | m |

The best rule without each part, each as deviance behind the best with the standard error of that difference:

|   | best rule there | behind the best | SE | in the region |
|---|---|---|---|---|
| without a near-a-river allowance | MAD ≥ 0.1 m³/s, gradient ≤ 20 %, no near-a-river allowance | 0.7 | 9.9 | yes |
| on channel width instead of MAD | channel width ≥ 3 m, gradient ≤ 20 %, no near-a-river allowance | 76.5 | 45.2 | no |
| at link's `default` gradient, 10.49 % | MAD ≥ 0.1 m³/s, gradient ≤ 10.49 %, a ≥ 20 m³/s river within 100 m | 46.2 | 26.0 | no |

## Recommended, and why

The pick is the region rule with the fewest departures from link's `default`, ties to the lower score: MAD ≥ 0.35 m³/s, gradient ≤ 10.49 %, no near-a-river allowance, 1 departure from `default` and 65.3 behind the best. From link's flow version of the rule (`default_tuned`: MAD ≥ 0.043 m³/s, gradient ≤ 13.49 %, no near-a-river allowance) the pick is MAD ≥ 0.35 m³/s, gradient ≤ 10.49 %, no near-a-river allowance, 65.3 behind the best. At the stricter bar of 1.96 standard errors the pick is MAD ≥ 0.1 m³/s, gradient ≤ 10.49 %, no near-a-river allowance, and from the flow start MAD ≥ 0.1 m³/s, gradient ≤ 10.49 %, no near-a-river allowance.

## What it draws

On link's segments in 158 watershed groups, link's `default` (`width>=1.5|g<=0.1049|none`) draws 248,016 km and the tuned rule, under the `door` structure, 141,049 km (-43.1 %): 1,340 km gained and 108,307 km lost. Weighted by grade, 108,826 km under `default` become 74,699. Across groups the change runs from -73.2 % (GUIC) to -4.0 % (REVL), median -43.6 %; 0 of the 158 groups gain.

| direction | reason | km | of it, first-order streams |
|---|---|---|---|
| gained | size: tuned passes, width fails or NULL | 1,193 | 1,106 |
| gained | connectivity or overlay | 105 | 53 |
| gained | through-wetland line: tuned structure admits | 42 | 35 |
| lost | size: width passes, tuned fails, no exception | 95,611 | 1,191 |
| lost | through-wetland line: tuned structure drops | 12,223 | 100 |
| lost | connectivity or overlay | 473 | 247 |

The table counts each changed segment once, under one reason, with through-wetland lines and connectivity taken first.

Floodplain hectares are withheld: no rows of `data/compare/floodplain.csv` for this key name this tuning run, so they cannot be told to be this rule's. Rows that do need a comparison and a promotion, and this generator does not yet print them.

The figures follow in #398.

## Left open

76 groups had both outcomes, bull trout caught and missed, against the 10 under which a fit is underpowered: a fit with power.

The timing table (`data/life_history_timing.csv`) holds 6 bull trout rows, none of them for rearing:

| group | stage | start | end | source |
|---|---|---|---|---|
| BULK | migration | 07-15 | 09-01 |  |
| BULK | incubation | 09-01 | 04-30 |  |
| BULK | spawning | 09-01 | 10-15 |  |
| MORR | migration | 06-01 | 09-01 | bustard_schell2002ConservingMorice |
| MORR | incubation | 08-23 | 04-30 |  |
| MORR | spawning | 08-23 | 09-15 | bustard_schell2002ConservingMorice |

Where the gradient limit belongs. The close calls run from 10.49 % to 30 %, and the best rule sits at 20 %: the records cannot tell those limits apart, and Isaak's cut and the steepest reaches Trotter and Bustard and Schell report are all above the scored build's. The baselines register holds 13.49 %, link's `default` from link 0.128.0, on professional judgement from field experience with bull trout in British Columbia, taken with link's held-out check against fish records (#571). link first read that figure off bull trout and Dolly Varden records, which include catches from visits this tuning scores. Started from it, the tuning would pick MAD ≥ 0.35 m³/s, gradient ≤ 13.49 %, no near-a-river allowance: the published flow floor at that steeper limit (`research/baseline_anchoring.md`). The published rule stays as it is until the next full retune (#491). The check on link's segments points away: inside the tuned rule's habitat the catch rate is higher than inside `default`'s, and outside it, where the streams the rule drops now sit, it is higher than outside `default`'s too, so those streams still hold bull trout (`fdis_inside`, under "The checks"). The timing table sets no bull trout rearing window, and the rule reads mean annual discharge, not a season's flow. #28's gradient use curve on link's earlier build (`research/habitat_weights.md`) is history this page does not restate.

## Specification

### The checks

In the register's order (`inst/method/checks.csv`), each with what it counts, its value, what that is set against and the way it points.

| check | counts | question | value | set against | direction |
|---|---|---|---|---|---|
| `default_region` | link's default rule | Is link's default rule one of the close calls, the rules within one standard error of the best? | 2.906 | 1 | towards changing link's default rule |
| `link_tuned_region` | link's default_tuned rule | Is link's flow version of the rule (default_tuned) one of the close calls? | 1.687 | 1 | towards changing link's default_tuned rule |
| `nested` | the choosing | Does choosing a rule from the records on four sets of groups score better on the fifth than link's default rule? | score 6,174.9, folds_won 4 | score 6,296.6, folds 5 | towards choosing from the records |
| `seeds_region` | any close call | On other random splits into sets, is the recommended rule a close call more often than link's default rule? | recommended 4, default 0 | 4 | towards the recommended rule |
| `seeds_exact` | the exact rule | On other random splits into sets, how often is the same rule recommended, all its parts at once? | 2 | 4 | reported |
| `boot_exact` | the exact rule | Over redraws of the groups, how often is the recommended rule the pick, all its parts at once? | 0.050 | 200 | reported |
| `curve_gate` | the curve | Does the curve fitted at the pick (detection for rearing, spawner evidence for spawning) score better on held-out groups than no rule, on the curve's own visits? | 6,031.8 | 6,414.8 | towards publishing the grade |
| `power` | the records | Are there enough watershed groups with both outcomes (the species caught and missed for rearing; spawner evidence found and not found for spawning)? | 76 | power 10, fit 5 | towards a fit with power |
| `smoke` | the trial run | Did the trial run on a handful of rules pass its gates before the grid was scored? | 4 | 4 | towards scoring the grid |
| `fdis_inside` | the rule on link's segments | On link's segments, is the catch rate higher inside the tuned rule's habitat than inside default's, and lower outside it? | inside 0.214, outside 0.080 | inside 0.169, outside 0.063 | away from the tuned rule |
| `bcfishobs_lift` | the rule on link's segments | Do observation records not from the electrofishing visits gather in the tuned rule's habitat more than in default's, per km drawn? | 2.638 | 0 | towards the tuned rule |

### Nested selection by fold

| fold | groups | rule picked | held-out, pick | held-out, default |
|---|---|---|---|---|
| 1 | 15 | MAD ≥ 0.1 m³/s, gradient ≤ 25 %, no near-a-river allowance | 1,499.8 | 1,581.7 |
| 2 | 15 | MAD ≥ 0.5 m³/s, gradient ≤ 10.49 %, no near-a-river allowance | 1,293.3 | 1,320.8 |
| 3 | 16 | MAD ≥ 0.1 m³/s, gradient ≤ 25 %, no near-a-river allowance | 1,141.4 | 1,149.4 |
| 4 | 15 | MAD ≥ 0.35 m³/s, gradient ≤ 10.49 %, no near-a-river allowance | 1,205.2 | 1,201.8 |
| 5 | 15 | MAD ≥ 0.35 m³/s, gradient ≤ 10.49 %, no near-a-river allowance | 1,035.1 | 1,042.9 |

### The grade

The detection curve (`te(log_size,log_dist)=18.67; s(grad)=3.46; s(wsg)=61.74`, prior SD 2.5 on `segment_gradient`) scores 6,031.8 held-out on its own visits against 6,414.8 for no rule, so grades are published. The grade walks to a ≥ 10 m³/s river (walk `bank`), against the reference population `stream_branch` on edge types 1000, 1100, 2000, 2300.

### What it is not

- **Not a finding that link 0.78.1's gradient limit is right.** The pick keeps 10.49 % because it is the close call with the fewest changes; every close call's limit is that or steeper, up to 30 %.
- **Not a lower bound on bull trout streams.** Floors from 0.1 to 0.5 m³/s are close calls, and bull trout were caught on 9.1 % of the scored visits outside the tuned rule; the pick's floor is one close call among those, not a flow where bull trout stop.
- **Not evidence for or against a near-a-river allowance.** Most close calls carry one, and the best rule without one is 0.7 behind the best, itself a close call: the records cannot tell the two apart.
- **Not tested off the stream lines.** Every scored visit is on the stream branch, none in a river polygon, a large wetland or a lake, though the comparison draws the rule on some of those lines (the change table above).
- **A rate per standard electrofishing visit**, not capacity or density.

### Provenance

Tuning run `20261103_0838`, on the evidence of `scripts/logs/habitat/20261103_evidence_build_ledger-derived_minimal.csv` (`data/fdis/derived_minimal`, md5s `c746c5829c605fb7711feba0ec9d4d93;6a2e28f1afb46a02c357ac044f8d09e3;2e0f0f419022da0f5ac51a3869486a80`), and link build `20261102_203300-60ab009d`: link 0.78.1 at `193cb8aa401376d4278b6c5ee5b24cb57deab8e3`, tokens `cut-min acc-v5 grad-seg q-fwapg`. Flow load: wet_db_load(): discharge/fwa/v1/segment_monthly, scenario historical last loaded from https://fresh-bc.s3.us-west-2.amazonaws.com/discharge/fwa/v1/manifest.json (built 2026-10-24T12:23:01Z, wet b4bbc50).

The generator refuses a summary whose tuning run, link build, evidence or rule is not the grade record's, a comparison or change table whose `tuned_rule` is not the summary's pick, a comparison whose `config_sha` is not the grade record's `link_sha`, and thresholds rows of another rule. The comparison tables carry no tuning run, so a comparison of the same rule on the same link commit from another tuning run cannot be told from this one.

| source | rows | md5 |
|---|---|---|
| `data/tune/BT_rear_summary.csv` | all | `27187f110da8e6d993d07fec3ca56c80` |
| `data/tune/BT_rear_tune.csv` | all | `fbd30c39b0c2828e020621dffb3ff150` |
| `data/tune/BT_rear_honest.csv` | all | `ab83c99857954b28ccc2f2331ea5e518` |
| `data/tune/BT_rear_seeds.csv` | all | `d6e53a0194bf62c7fc4a3bed2c6d782a` |
| `data/tune/BT_rear_smoke.csv` | all | `265525c9035251146f07861083d10f74` |
| `data/tune/BT_rear_grades_record.csv` | all | `853514d739a86f2f52a369b4b78373ad` |
| `data/compare/BT_rear_compare.csv` | all | `2b754b193aeaa91042917383eacb1e2b` |
| `data/compare/BT_rear_change.csv` | all | `e8ae334ceca212c56d5702a201cf16ac` |
| `data/compare/BT_rear_checks.csv` | all | `d299cf0e967f6fe62b97fe9d997aed7c` |
| `inst/method/checks.csv` | all | `ed487a6ed0d7e40effed38b74afbe2de` |
| `inst/method/settings.csv` | all | `ae2aeb8b966af6f543fb0466684dc6ec` |
| `R/tuning_report.R` | all | `3b087461b853f80e82f2cbaa9fdf94fd` |
| `R/checks_register.R` | all | `40000c532d0c2b9c2fd66112458fd739` |
| `R/rows_md5.R` | all | `6b6f03af4705a945a7e14ae305cd8ee8` |
| `data/thresholds.csv` | BT rear | `12a92fe0227da7d86dcc45befa28e46d` |
| `inst/method/baselines.csv` | BT rear | `f85f8daf36682013e75cddd54b79840c` |
| `data/compare/floodplain.csv` | all | `2633d66add63f3e145dd1d622f15e72b` |
| `vignettes/tuning-bull-trout-rearing.Rmd` | exists | `no` |
| `data/life_history_timing.csv` | BT rows | `126f30384d69b3d45aba981c1a78bb8a` |
| `data/literature_evidence.csv` | rows 95, 98, 105, 107, 124, 190 | `c25fab89b694f58072d7fff65178b2eb` |
| `scripts/logs/habitat/20270101_baseline_repick-BT_rear.csv` | all | `d839254d36f68c37fadf34c1acc496ca` |
| `research/tuning/blocks/bull_trout_rearing.yml` | all | `d32213c8e9a4b4806d7d3da635d5be39` |
