# Bull trout spawning: the tuned rule beside link's `default`

**Verified:** 2026-11-03, the date of tuning run `20261103_0838`, on link build `20261102_203300-60ab009d` (link 0.78.1, `193cb8aa`) · **Issues:** #33, #57, #65, #73, #120, #145, #211, #232, #413; the record of #57 and #73 is archived at `planning/archive/2026-10-issue-73-rebuild-evidence-retune-bank/bull_trout_tuned.md` · **Produced by:** `data-raw/tuning_reports.R` from the tables under "Provenance" · **Status:** generated from the published tables; nothing on this page is applied in link.

This page is generated. Edit its prose in `research/tuning/blocks/bull_trout_spawning.yml` and run `KEYS=BT_spawn Rscript data-raw/tuning_reports.R`; never edit the page. The method is the methodology article, <https://newgraphenvironment.github.io/knowledge/articles/tuning-method.html>.

## In plain words

link draws bull trout spawning where a stream is at least 2 m wide and no steeper than 5.49 %, with no allowance for small streams near a river. We asked which rule of stream size, gradient and nearness to a river best predicts where a bull trout caught by electrofishing carried spawner evidence (a fish coded spawning or spent, or mature in August to October), scoring every rule of a grid on watershed groups it was not fitted to. link's rule is not among the close calls: it scores 15.1 behind the best, 1.7 standard errors. Every close call allows a gradient of at least 11 %, and all but 1 carry the near-a-river allowance. The rule chosen is also the best: channel width ≥ 2 m, gradient ≤ 25 %, a ≥ 1 m³/s river within 500 m, keeping link's width floor. It draws 65.0 % more spawning than `default` and drops none. Read it as weak: the records are spawner codes on fish caught by electrofishing, not redds, they do not separate in raw rates, and at the stricter bar under "Recommended" the pick is `default` itself.

|   | link's default | tuned |
|---|---|---|
| Stream size | channel width ≥ 2 m | channel width ≥ 2 m |
| Gradient | gradient ≤ 5.49 % | gradient ≤ 25 % |
| Near a river | no near-a-river allowance | a ≥ 1 m³/s river within 500 m |
| Held-out score (lower is better) | 428.5 | 413.3 |
| Stream km drawn (door) | 134,200 | 221,448 |

## Life history and prior

Bull trout spawn in late summer and fall in cold streams, migratory fish travelling up from rivers and lakes, and the sources put their spawning reaches on low gradients. Cope and Morris (2001) surveyed Wigwam River sites holding redds at 0.6 and 1.0 % (row 85); O'Brien (1999) found redds in a Houston Creek section averaging 1.3 % (row 80), and redds directly below a falls in a creek averaging 4 %, in habitat he would have rated poor (row 82); and Bustard and Schell (2002), citing Bustard's earlier surveys, put every spawning site in the Morice's Gosnell Creek and Thautil River at 1 to 4 % (row 188), in reaches over 7 m of channel width (row 189). These are gradients where spawning was found, not limits, and a search of the bull trout sources found no reach-scale limit (row 70); none of the rows cited here sets a value for nearness to a river. On size, Hagen et al. (2015) surveyed no stream under 2 m wetted width for spawning, which in their experience is the limit migratory spawners use (row 86). The expectation, then, is a size floor at or above link's and a gradient limit no steeper than its 5.49 %. `research/bt_spawning.md` reads the spawner evidence by gradient class, and `research/bull_trout_redds.md` and `research/bull_trout_migration.md` are the background on redds and the spawning run.

The baselines register (`inst/method/baselines.csv`) holds no row for bull trout spawning.

Where link's values appear on this page: `default` and `default_tuned` are link 0.78.1's, the build the tuning scored; a baselines row is link's `default` at the version it names, or `proposed`, in no release.

## Evidence

604 electrofishing visits in 50 watershed groups were in the tuning's population, each a visit that caught bull trout and maturity-coded at least one of its fish; 111 of them carried spawner evidence. The 22 groups where spawner evidence was both found and not found hold the 513 visits that were scored, 108 with spawner evidence. The tuned rule admits 451 of them and spawner evidence was found on 21.1 % of those, against 21.0 % outside it; link's `default` admits 307, 17.9 % against 25.7 %.

## What the data supports

97 rules score within one standard error of the best (the region). The best is channel width ≥ 2 m, gradient ≤ 25 %, a ≥ 1 m³/s river within 500 m, 413.3 held-out against 424.6 for no rule. The published region by part (`data/thresholds.csv`):

| part | link parameter | picked | region from | to | unit |
|---|---|---|---|---|---|
| size | spawn_channel_width_min | 2 | 1.5 | 2 | m |
| gradient | spawn_gradient_max | 0.25 | 0.11 | 0.3 | fraction |
| exception_q | spawn_river_discharge_min | 1 | 1 | 50 | m3/s |
| exception_d | spawn_river_distance_max | 500 | 100 | 5,000 | m |

The best rule without each part, each as deviance behind the best with the standard error of that difference:

|   | best rule there | behind the best | SE | in the region |
|---|---|---|---|---|
| without a near-a-river allowance | channel width ≥ 2 m, gradient ≤ 13 %, no near-a-river allowance | 4.2 | 4.1 | no |
| on MAD instead of channel width | MAD ≥ 1 m³/s, gradient ≤ 13 %, a ≥ 1 m³/s river within 1,000 m | 4.2 | 7.3 | yes |
| at link's `default` gradient, 5.49 % | MAD ≥ 1 m³/s, gradient ≤ 5.49 %, a ≥ 3 m³/s river within 2,000 m | 13.1 | 8.7 | no |

## Recommended, and why

The pick is the region rule with the fewest departures from link's `default`, ties to the lower score: channel width ≥ 2 m, gradient ≤ 25 %, a ≥ 1 m³/s river within 500 m, 2 departures from `default` and 0.0 behind the best. From link's flow version of the rule (`default_tuned`: MAD ≥ 0.043 m³/s, gradient ≤ 5.49 %, no near-a-river allowance) the pick is channel width ≥ 1.5 m, gradient ≤ 13 %, no near-a-river allowance, 4.8 behind the best. At the stricter bar of 1.96 standard errors the pick is channel width ≥ 2 m, gradient ≤ 5.49 %, no near-a-river allowance, and from the flow start MAD ≥ 0.041 m³/s, gradient ≤ 5.49 %, no near-a-river allowance. The near-a-river pair is published with scope `both`.

## What it draws

On link's segments in 158 watershed groups, link's `default` (`width>=2|g<=0.0549|none`) draws 134,200 km and the tuned rule, under the `door` structure, 221,448 km (65.0 %): 87,248 km gained, 41,390 of them through the near-a-river allowance, and 0 km lost. Weighted by grade, 79,026 km under `default` become 117,982. Across groups the change runs from 14.3 % (BLAR) to 150.6 % (UNRS), median 72.4 %; 158 of the 158 groups gain.

| direction | reason | km | of it, first-order streams |
|---|---|---|---|
| gained | gradient between the two maxima | 45,305 | 545 |
| gained | exception (size fails, river within D) | 41,361 | 28,886 |
| gained | other (river-polygon branch or mixed) | 582 | 3 |

The table counts each changed segment once, under one reason, with through-wetland lines and connectivity taken first, so its near-a-river row is less than the allowance's whole gain above.

Floodplain hectares are withheld: no rows of `data/compare/floodplain.csv` for this key name this tuning run, so they cannot be told to be this rule's. Rows that do need a comparison and a promotion, and this generator does not yet print them.

The figures follow in #398.

## Left open

22 groups had both outcomes, spawner evidence found and not found, against the 10 under which a fit is underpowered: a fit with power.

The timing table (`data/life_history_timing.csv`) holds 6 bull trout rows, among them spawning:

| group | stage | start | end | source |
|---|---|---|---|---|
| BULK | migration | 07-15 | 09-01 |  |
| BULK | incubation | 09-01 | 04-30 |  |
| BULK | spawning | 09-01 | 10-15 |  |
| MORR | migration | 06-01 | 09-01 | bustard_schell2002ConservingMorice |
| MORR | incubation | 08-23 | 04-30 |  |
| MORR | spawning | 08-23 | 09-15 | bustard_schell2002ConservingMorice |

Whether spawner codes can place spawning habitat at all. The tuned rule admits 451 of the 513 scored visits, and spawner evidence sits on them at the rate it sits on the rest; the held-out score is what prefers it. The fold picks of nested selection all keep the width floor and split on the gradient limit (the table under "Nested selection by fold"); nested selection beats `default` on 3 of 5 folds; and no other split of the groups into sets recommends this exact rule (0 of 4). The rule reads no season: the timing table's spawning windows above are not part of it.

## Specification

### The checks

In the register's order (`inst/method/checks.csv`), each with what it counts, its value, what that is set against and the way it points.

| check | counts | question | value | set against | direction |
|---|---|---|---|---|---|
| `default_region` | link's default rule | Is link's default rule one of the close calls, the rules within one standard error of the best? | 1.729 | 1 | towards changing link's default rule |
| `link_tuned_region` | link's default_tuned rule | Is link's flow version of the rule (default_tuned) one of the close calls? | 1.858 | 1 | towards changing link's default_tuned rule |
| `nested` | the choosing | Does choosing a rule from the records on four sets of groups score better on the fifth than link's default rule? | score 420.1, folds_won 3 | score 428.5, folds 5 | towards choosing from the records |
| `seeds_region` | any close call | On other random splits into sets, is the recommended rule a close call more often than link's default rule? | recommended 4, default 0 | 4 | towards the recommended rule |
| `seeds_exact` | the exact rule | On other random splits into sets, how often is the same rule recommended, all its parts at once? | 0 | 4 | reported |
| `boot_exact` | the exact rule | Over redraws of the groups, how often is the recommended rule the pick, all its parts at once? | 0.240 | 200 | reported |
| `curve_gate` | the curve | Does the curve fitted at the pick (detection for rearing, spawner evidence for spawning) score better on held-out groups than no rule, on the curve's own visits? | 400.4 | 403.9 | towards publishing the grade |
| `power` | the records | Are there enough watershed groups with both outcomes (the species caught and missed for rearing; spawner evidence found and not found for spawning)? | 22 | power 10, fit 5 | towards a fit with power |
| `smoke` | the trial run | Did the trial run on a handful of rules pass its gates before the grid was scored? | 4 | 4 | towards scoring the grid |
| `fdis_inside` | the rule on link's segments | On link's segments, is the catch rate higher inside the tuned rule's habitat than inside default's, and lower outside it? | — | — | not run for this stage |
| `bcfishobs_lift` | the rule on link's segments | Do observation records not from the electrofishing visits gather in the tuned rule's habitat more than in default's, per km drawn? | -0.725 | 0 | away from the tuned rule |

### Nested selection by fold

| fold | groups | rule picked | held-out, pick | held-out, default |
|---|---|---|---|---|
| 1 | 4 | channel width ≥ 2 m, gradient ≤ 25 %, a ≥ 1 m³/s river within 500 m | 88.1 | 88.9 |
| 2 | 4 | channel width ≥ 2 m, gradient ≤ 13 %, no near-a-river allowance | 60.9 | 66.0 |
| 3 | 5 | channel width ≥ 2 m, gradient ≤ 13 %, a ≥ 1 m³/s river within 500 m | 68.9 | 71.9 |
| 4 | 4 | channel width ≥ 2 m, gradient ≤ 13 %, no near-a-river allowance | 74.0 | 73.9 |
| 5 | 5 | channel width ≥ 2 m, gradient ≤ 13 %, no near-a-river allowance | 128.2 | 127.8 |

### The grade

The spawner-evidence curve (`te(log_size,log_dist)=3.02; s(grad)=1.00; s(wsg)=12.34`, prior SD 2.5 on `segment_gradient`) scores 400.4 held-out on its own visits against 403.9 for no rule, so grades are published. The grade walks to a ≥ 1 m³/s river (walk `bank`), against the reference population `stream_branch` on edge types 1000, 1100, 2000, 2300.

### What it is not

- **Not where bull trout spawn.** The response is spawner codes on fish caught by electrofishing, where they were caught, not redds; the sources above describe spawning sites, and they sit on gradients link's limit already holds.
- **Not a spawning gradient limit.** The close calls run from 11 % to 30 %; the pick's 25 % is the best rule's, not a gradient where spawning stops.
- **Not backed by the presence records.** The observation records that are not electrofishing visits (presence of any life stage, not spawners) sit less densely, per km drawn, on the tuned rule's habitat than on `default`'s (`bcfishobs_lift`, under "The checks").
- **Not tested off the stream lines.** Every scored visit is on the stream branch, none in a river polygon, a large wetland or a lake, though the comparison draws the rule on some of those lines (the change table above).
- **A rate per visit**, not a count of spawners.

### Provenance

Tuning run `20261103_0838`, on the evidence of `scripts/logs/habitat/20261103_evidence_build_ledger-derived_minimal.csv` (`data/fdis/derived_minimal`, md5s `c746c5829c605fb7711feba0ec9d4d93;6a2e28f1afb46a02c357ac044f8d09e3;2e0f0f419022da0f5ac51a3869486a80`), and link build `20261102_203300-60ab009d`: link 0.78.1 at `193cb8aa401376d4278b6c5ee5b24cb57deab8e3`, tokens `cut-min acc-v5 grad-seg q-fwapg`. Flow load: wet_db_load(): discharge/fwa/v1/segment_monthly, scenario historical last loaded from https://fresh-bc.s3.us-west-2.amazonaws.com/discharge/fwa/v1/manifest.json (built 2026-10-24T12:23:01Z, wet b4bbc50).

The generator refuses a summary whose tuning run, link build, evidence or rule is not the grade record's, a comparison or change table whose `tuned_rule` is not the summary's pick, a comparison whose `config_sha` is not the grade record's `link_sha`, and thresholds rows of another rule. The comparison tables carry no tuning run, so a comparison of the same rule on the same link commit from another tuning run cannot be told from this one.

| source | rows | md5 |
|---|---|---|
| `data/tune/BT_spawn_summary.csv` | all | `95fe9852e6e7f3e15b20ba800ce85403` |
| `data/tune/BT_spawn_tune.csv` | all | `43ae7eefd559982442f397c04feb4508` |
| `data/tune/BT_spawn_honest.csv` | all | `0eb6a58bb483cd4b82f89e05e604f297` |
| `data/tune/BT_spawn_seeds.csv` | all | `b2e1e489745be798e3ca5894b5d2c665` |
| `data/tune/BT_spawn_smoke.csv` | all | `88157d7be62035ca35d66999a7eabb99` |
| `data/tune/BT_spawn_grades_record.csv` | all | `2e1d82c5ccb0791065fe6462b2025a85` |
| `data/compare/BT_spawn_compare.csv` | all | `d781bbe67e62c95572284095836e1d86` |
| `data/compare/BT_spawn_change.csv` | all | `61bf49d1c57e9550a3ff9cebaa0e60e8` |
| `data/compare/BT_spawn_checks.csv` | all | `35ccc80936baabd39b4a867dac3d1c2b` |
| `inst/method/checks.csv` | all | `ed487a6ed0d7e40effed38b74afbe2de` |
| `inst/method/settings.csv` | all | `7cc8de811ca4b8dd0e4b480f0b656833` |
| `R/tuning_report.R` | all | `389061c51d954d1e32a4dd9e141d286e` |
| `R/checks_register.R` | all | `40000c532d0c2b9c2fd66112458fd739` |
| `R/rows_md5.R` | all | `6b6f03af4705a945a7e14ae305cd8ee8` |
| `data/thresholds.csv` | BT spawn | `0dea4fd6f5c1d4269994ffee176aebac` |
| `inst/method/baselines.csv` | header (no rows) | `65d26f4fbe3faa76b8f8210be6a2f7d5` |
| `data/compare/floodplain.csv` | all | `2633d66add63f3e145dd1d622f15e72b` |
| `vignettes/tuning-bull-trout-spawning.Rmd` | exists | `no` |
| `data/life_history_timing.csv` | BT rows | `126f30384d69b3d45aba981c1a78bb8a` |
| `data/literature_evidence.csv` | rows 70, 80, 82, 85, 86, 188, 189 | `73c59bf46f84a76f892ab81fbf33879a` |
| `data/compare/BT_spawn_checks.csv` | all | `35ccc80936baabd39b4a867dac3d1c2b` |
| `research/tuning/blocks/bull_trout_spawning.yml` | all | `4abdeab8309c94edebe9f81746a90eae` |
