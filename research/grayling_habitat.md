# What the literature and grayling capture records say about link's grayling `default`

**Verified:** 2026-11-26 (the evidence); 2026-12-04 (the proposed baseline and its retune, and the FISS workbook
records); 2026-12-06 (the workbook records' effort) · **Issues:** #140 (this evidence), #280 (the proposed baseline and
its retune), #139 (the baseline review), #281 (the FISS workbook records) and #346 (their effort) · **Produced by:** `data/literature_evidence.csv`'s GR rows
(audited for meaning, `planning/archive/2026-11-issue-140-grayling-evidence/`), the six life history files from `research/grayling_forms.md` (`research/README.md` lists them), `data-raw/grayling_use.R`
(`data/gr_use.csv`, log `scripts/logs/habitat/20261126_grayling_use.txt`), `data-raw/grayling_segments.R` (log
`scripts/logs/habitat/20261126_grayling_segments.txt`), `data-raw/grayling_workbook_use.R` (`data/gr_use_workbook.csv`, log
`scripts/logs/habitat/20261206_grayling_workbook.txt`); the baseline: `inst/method/baselines.csv`, `data-raw/baseline_repick.R`
and `scripts/0320-tune-run.R`'s `START=register` (logs `scripts/logs/habitat/20261204_*`) · **Status:** evidence
gathered; a baseline proposed to link (#280), not yet adopted.

## In plain words

link calls a stream rearing habitat for Arctic grayling when it is no steeper than 3.49 %, at least 1.5 m wide and
carries a mean annual discharge (MAD) of at least 0.021 m³/s, and spawning habitat at 2.49 %, 4 m and 0.2 m³/s. Those
numbers were set to get the work started. This file gathers what can stand behind them, and its section "The
baseline we propose" (#280) reads a baseline from it.

What grayling are expected to do, from the life history: they spawn in spring, in tributaries and in mainstem rivers
(`research/grayling_spawning.md`), and their fry rear first in slow, shallow water at the margins
(`research/grayling_fry.md`). Where juveniles and adults spend the summer, and where they winter, differs from study
to study; `research/grayling_summer.md` and `research/grayling_movements.md` set the studies out.

What the evidence says about link's six numbers:
- **Gradient.** No source gives a gradient value as a limit, though some tie steeper reaches to less use or less
  spawning. The gradients given are of rivers, reaches and map segments where grayling were found, mostly under 2 %,
  with sites scored as holding juveniles on segments up to 6.96 %. The catch rate in the capture records does not fall at 2.49 % or
  3.49 %: up to 5.49 % no class was caught detectably less often than 1-2 % (though with river-polygon visits kept
  the classes from 2 to 5.49 % read somewhat lower), and at 5.49–8 % grayling were caught on 2 of 152 visits; too few
  steeper streams were fished to say more.
- **Channel width.** No source gives a minimum. Grayling were found at sites from about 1 m wide (sites a Williston
  study scored as holding juveniles, by one grayling of any size), and juveniles in Alaska appeared to select
  channels 1-8 m wide. Sources call spawning streams small, name large rivers, or both, and a 3 m
  constructed channel drew spawners. The catch rate is low under 2 m, and as low on streams with no modelled width, where few
  visits caught fish of any kind.
- **MAD.** No source gives a MAD limit. The flows given are of other kinds (on the day of spawning, a river's mean
  daily flow, the flow through a sampled pool), from below detection to about 400 m³/s. The catch rate is lowest under
  0.021 m³/s, where few visits caught fish of any kind; among visits that caught some fish it is not lower.

Most visits that caught grayling, nearly all the length of Hagen et al.'s critical-habitat segments, and most of the
grayling sites the Province's fish data submission workbooks add to FDIS are in large rivers that link's stream rules leave to its
river branch. The small-stream thresholds are where the evidence is
thinnest.

## The baseline we propose, and what the retune says

### In plain words

We propose two changes to link's grayling `default` and keep its other four values. Rearing streams run to 5.49 %
rather than 3.49 %, the one change the evidence carries firmly: the catch rate holds to 5.49 % and falls at 5.49-8 %,
and sites holding grayling sit on segments to 6.96 %. Spawning streams start at 3 m wide rather than 4
m. That rests on one constructed channel 3 m wide that drew spawners, so it is a placeholder: no source gives a
minimum. The spawning gradient (2.49 %) stays, grounded in sources that place spawning on low gradients and in Hagen
et al.'s spawning segments. The rearing width and both MAD floors stay as placeholders, because nothing gives a better
number. Each value is a row of the baselines register (`inst/method/baselines.csv`), with what it rests on, whether it
is a biological limit or a screening choice, and its standing.

The tuning keeps every rule whose held-out score is within one standard error (SE) of the best, a set the data cannot
rank, and picks the one closest to its start, link's `default`. So the start chooses among equals, and a better start
should choose less. We retuned grayling rearing from the proposed start on the published run's evidence (link's minimal
network): no score moved and no pick moved. On #92's tables (the full network, published until 2026-11-04) we picked
again from the saved scores, which a start does not change, and no pick moved there either. What changed is where the
start sits. On the published tables the proposed `default` is itself the pick, one of the rules the data cannot
tell from the best, where link's current one is not. On #92's tables it is still outside them.

What the retune cannot show:
- **Width and the near-river exception.** The best rules on both readings carry a near-river exception (a river of
  50 m³/s within 500 m). The pick from either start sits two parts from them, the width floor and the exception, as
  it did before; the pick from the flow start sits one part from them (the exception) on the published tables and two
  on #92's.
  The proposed start moves the gradient to where every one-SE pick already was, so it says nothing about the width
  floor or the exception.
- **Independence.** The rearing gradient rests partly on the capture records the tuning scores. That use was decided
  at #280's plan gate, and it means the retune agreeing with that gradient is no independent check of it.
- **Spawning.** Spawning is not retuned. The tuning's spawning response is spawner evidence read from the maturity of
  the fish caught, which it reads for bull trout alone, so grayling spawning has no response (`GR_spawn` is
  `no_response`), and the three spawning values rest on the literature and Hagen et al.'s segments alone.

### The register's rows

| stage | part | link now | proposed | in link | rests on | purpose | standing |
|---|---|---|---|---|---|---|---|
| rearing | gradient max | 3.49 % | 5.49 % | proposed | catch rate by gradient class (`gr_use`); sites to 6.96 % (row 1263); reviews call rearing habitat low gradient (rows 1194-1197) and one medium (row 1193), against it | biological | grounded |
| rearing | channel width min | 1.5 m | 1.5 m | 0.104.0 | juveniles at sites from about 1 m wetted (row 1272) and selecting 1-8 m channels (row 1215); the low catch rate under 2 m goes with few visits catching any fish | screening | placeholder |
| rearing | MAD min | 0.021 m³/s | 0.021 m³/s | 0.104.0 | no source gives a MAD limit; the low catch rate under 0.021 m³/s goes with few visits catching any fish | screening | placeholder |
| spawning | gradient max | 2.49 % | 2.49 % | 0.104.0 | spawning streams of medium (row 1190) and low gradient (1191, 1192), less severe gradient (1255); 99.7 % of the km of Hagen et al.'s spawning segments | biological | grounded |
| spawning | channel width min | 4 m | 3 m | proposed | one constructed channel averaging 3.0 m drew spawners (row 1203) | biological | placeholder |
| spawning | MAD min | 0.2 m³/s | 0.2 m³/s | 0.104.0 | peak-spawning flows of 0.21 and 0.25 m³/s in that channel (1224, 1225), spawning flows from 0.096 m³/s (1223); none a MAD | biological | placeholder |

Row numbers are data rows of `data/literature_evidence.csv`. "In link" is the link version that already holds a value,
which `tests/testthat/test-baselines-register.R` holds the register to; a `proposed` value becomes a version once link
adopts it.

### The retune, before and after

Each distance is behind the best-scoring rule, in held-out deviance, with its SE. The flow start is link's MAD floor
with `default`'s gradient.

| reading | start | `default` | `default` in the region | pick (behind / SE) | pick from the flow start (behind / SE) | picks at 1.96 SE |
|---|---|---|---|---|---|---|
| published (minimal network) | link's | `width>=1.5\|g<=0.0349\|none` | no (14.4 / 11.8) | `width>=1.5\|g<=0.0549\|none` (9.3 / 10.9) | `width>=2\|g<=0.0549\|none` (3.9 / 5.3) | link's two starts |
| published (minimal network) | proposed | `width>=1.5\|g<=0.0549\|none` | yes (9.3 / 10.9) | the same | the same | the proposed two starts |
| #92's (full network) | link's | `width>=1.5\|g<=0.0349\|none` | no (19.3 / 6.7) | `width>=2\|g<=0.0549\|none` (5.7 / 10.4) | `mad>=0.021\|g<=0.0549\|none` (11.6 / 13.9) | `width>=1.5\|g<=0.0549\|none`, `mad>=0.021\|g<=0.0549\|none` |
| #92's (full network) | proposed | `width>=1.5\|g<=0.0549\|none` | no (10.0 / 5.5) | the same | the same | the same |

At 1.96 SE the region is wider. On the published tables it then holds each start itself, so the picks there are the
starts: link's 3.49 % rules before, the proposed 5.49 % rules after. The best-scoring rules, two tied on each reading,
are `width>=2|g<=0.0549|Q50@D500` (published) and `width>=1|g<=0.0549|Q50@D500` (#92's). From either start the pick
sits two parts from the best (size and exception) on both readings. The flow pick sits one part from it (the exception)
on the published tables and two on #92's (`research/baseline_anchoring.md`).

### How it was run

- `scripts/0320-tune-run.R` with `START=register` replaces link's `default` values with the register's rows for the
  species it holds. It adds link's current values as extra steps on each replaced key's ladders and refuses a key whose
  grid's rules are not those of the grid from link's `default`, so the scores are the published start's. It runs only
  as `DEV=1` into a named `DEV_DIR`, on the published run's evidence (`EVIDENCE_DIR=data/fdis/derived_minimal`), with
  link's thresholds read at the build's commit. Its log names each replaced value and the register's md5
  (`20261204_tune_run-gr-dev-proposed.txt`).
- A control run, the same with no `START`, reproduced the published table: every one of the 7,740 rules' held-out
  deviance, distance to the best and SE differ by 0, with the same region and picks
  (`data-raw/tune_table_compare.R`, `20261204_tune_table_compare-gr-control.txt`). The proposed run's scores equal the
  control's (`…-gr-proposed-vs-control.txt`).
- Neither the scores nor the region depend on the start, so the after can also be computed from a saved table:
  `data-raw/baseline_repick.R` recounts each rule's departures from the register's values and picks again
  (`knw_tune_repick()`, `knw_tune_anchor()`). It first repicks from the table's own start and stops unless that gives
  back the table's picks. On the published table it gives the DEV run's picks, and it gives #92's reading its after
  from the table at `5500b94a` (`20261204_baseline_repick-GR_rear.*`). The anchoring logs of both DEV runs are
  `20261204_tune_anchor_check-gr-{control,proposed}.*`.

## Where grayling were caught

### What was counted

The tuning scores a rule by how well it separates electrofishing visits that caught grayling from those that did
not. These tables count the same visits: the tuning's own grayling rearing population (`.tune_population()`), 1,580
FDIS visits in 45 watershed groups, 229 of them with grayling. Each table holds one of the three things link's rule
tests: the segment's gradient, its channel width (`cw_deploy`, the width link reads where nobody measured) and its
mean annual discharge (`mad_pick`, wet's flow).

A rate ratio compares how often grayling were caught in a class with a reference class, after allowing for the area
fished, the data set, the era and the watershed group: 0.5 means half as often. It comes from the same model the
bull trout use curve used (`scripts/0291`): a complementary log-log link, under which a class multiplies the catch
rate whatever the effort. The interval is the middle 95 % of 200 refits on streams drawn with replacement, because
repeat visits to one stream are not independent. A class with fewer than 30 visits or 10 catches is marked
underpowered.

### Most grayling were caught where the tuning does not look

Of the 1,231 visits in grayling's range that caught grayling, 882 sit in a double-line river by the tuning's own
river-polygon test (by edge type: 711 on main flow inside the river, 56 on its side channels and 117 on connectors, two
of which lie outside any river polygon). The tuning's population leaves river polygons
out, as link's stream rules do, so only 229 of the 1,231 are scored. The tables below describe small and mid-sized
streams; the river polygons where most grayling were caught are not in them.

### Gradient

| gradient | visits | with grayling | rate ratio (95 % interval) |
|---|---|---|---|
| <= 0.5 % | 158 | 33 | 1.162 (0.705–1.778) |
| 0.5-1 % | 151 | 29 | 0.951 (0.584–1.583) |
| 1-2 % (reference) | 385 | 78 | 1 |
| 2-2.49 % | 134 | 19 | 0.869 (0.479–1.417) |
| 2.49-3.49 % | 251 | 35 | 1.102 (0.701–1.601) |
| 3.49-5.49 % | 295 | 28 | 0.811 (0.485–1.282) |
| 5.49-8 % | 152 | 2 | 0.124 (0.000–0.312), underpowered |
| 8-12 % | 49 | 5 | 1.084 (0.296–3.426), underpowered |
| > 12 % | 5 | 0 | none caught |

The catch rate does not fall across link's spawning limit (2.49 %) or its rearing limit (3.49 %): every class up to
5.49 % has an interval that holds 1. At 5.49–8 % grayling were caught on 2 of 152 visits; the 54 steeper visits caught
5, too few to read. The tuning's picks
move `default`'s gradient limit to 5.49 % on both networks (`research/baseline_anchoring.md`), and these counts are
the same visits seen class by class.

### Channel width

| width (m) | visits | with grayling | rate ratio (95 % interval) |
|---|---|---|---|
| < 1.5 | 88 | 6 | 0.345 (0.113–0.721), underpowered |
| 1.5-2 | 106 | 7 | 0.260 (0.069–0.480), underpowered |
| 2-4 | 478 | 64 | 0.621 (0.416–0.907) |
| 4-8 (reference) | 481 | 105 | 1 |
| 8-15 | 195 | 35 | 0.913 (0.567–1.548) |
| 15-30 | 11 | 2 | 0.667 (0.000–3.316), underpowered |
| >= 30 | 4 | 0 | none caught |
| no width | 217 | 10 | 0.253 (0.093–0.495) |

Grayling were caught about a quarter to a third as often in channels under 2 m as in channels of 4–8 m, and about
0.6 times as often at 2–4 m. Fewer visits caught any fish at all in those small channels (any-fish ratios 0.15–0.47
against 4–8 m); among visits that caught some fish, no width class caught grayling less often than 4–8 m by more than its interval
allows (`data/gr_use.csv`, response `gr_caught_given_fish`). The small channels' low rate goes with their low catch of
any fish.

### Mean annual discharge

| MAD (m³/s) | visits | with grayling | rate ratio (95 % interval) |
|---|---|---|---|
| < 0.021 | 445 | 28 | 0.314 (0.143–0.550) |
| 0.021-0.05 | 244 | 40 | 0.671 (0.341–1.237) |
| 0.05-0.2 | 400 | 75 | 0.782 (0.474–1.454) |
| 0.2-0.5 (reference) | 241 | 49 | 1 |
| 0.5-1 | 139 | 18 | 0.729 (0.339–1.333) |
| 1-5 | 107 | 19 | 0.867 (0.462–1.767) |
| 5-20 | 2 | 0 | none caught |
| >= 20 | 2 | 0 | none caught |

Below link's rearing floor (0.021 m³/s) grayling were caught about a third as often as at 0.2–0.5 m³/s. Few visits
there caught fish of any kind (any-fish ratio 0.143), and among visits that caught some fish, grayling were caught
about as often as at 0.2–0.5 m³/s (0.939, 0.333–2.085). From 0.021 to 5 m³/s every class's interval holds 1; the four
visits over 5 m³/s caught none, because larger rivers are river polygons, which the scored population leaves out.

### How firm these are

The pattern holds under a logit link and with river-polygon visits added back (the log's sensitivity table): channels
under 2 m, MAD under 0.021 m³/s and gradients of 5.49–8 % stay low. With river polygons added, the classes from 2 to
5.49 % read somewhat lower (0.62–0.78 against 1–2 %). Two limits apply to all of them. Code 2 of link's grayling access is set by
grayling records upstream, so it is never used here; access enters only as the tuning's barrier test. And summer
electrofishing samples rearing, not spawning: 1,357 of the 1,580 visits were fished in July to September, and the 175
in May and June caught grayling on 11. The tables say nothing about where grayling spawn.

## What the fish data submission workbooks add

### In plain words

The tables above count the Province's electrofishing export (FDIS). Consultants also submit their catches in Fish Data
Submission workbooks, which cover later years and every method, and some are from the Upper Peace, where grayling are
best studied. Until #281 the workbooks' grayling were not kept.

`0250` keeps 388 of the workbook sites that record grayling, 1,100 fish, in 23 reports, nearly all in the Upper Peace
(308 sites), the Lower Peace, the Pine and the Halfway. Most of the workbooks' other grayling records are surveys FDIS
already holds: 1,544 measured electrofished grayling were dropped as already in FDIS and are not counted again. The rest were caught mostly by boat electrofishing (236
sites), angling and methods the workbooks record only by code (`RS`, `TN`). Most electrofished sites record their
seconds and fished length and width, which the tuning's reader takes from every backpack electrofishing row (#346): 24 of
the 25 backpack sites carry an effort it reads and 17 the fished area it needs to score a visit.

Placed on link's segments, 300 of the 315 sites on a segment (all in grayling's range) lie in double-line rivers, 245
of them on rivers carrying 5 m³/s or more: the Peace and its large tributaries. Most of the 71 sites with no segment
lie on river side channels and connectors too. Only 10 sites reach the small and mid-sized streams the
tables above describe, and they fall in the classes where FDIS's grayling were
caught (eight at or under 3.49 % gradient, all but one at or over 0.021 m³/s), and 5 carry the fished area the
tuning's reader needs to score them, though no tuning reads the workbook tables yet.
They change nothing in the tables above or in
the proposed baseline (#280). What they add is more of the picture this file already draws: where grayling are most
studied, they were caught in large rivers.

`0250` keeps a workbook site only where a species it keeps was caught, and these are only the sites where a grayling
was, so they are grayling presences without the workbook visits that missed grayling, which the forms do hold. They
cannot set a catch rate, and they are kept in their own table, `data/gr_use_workbook.csv`, beside `data/gr_use.csv`'s visits, with raw counts and no model.

### How they were counted

`scripts/0250` keeps grayling from the workbooks as a presence species: its counts with no size class, since no length
classes are defined for grayling (`data/fiss_evidence.csv`, `species_group` `GR`). Its dedupe against FDIS drops a
workbook site's electrofished fish where the site is an FDIS survey (same date and zone, within 50 m, a fish of the same
species and length), as it does for every species. `data-raw/grayling_workbook_use.R` counts what is left by method and
group, and places each site on the published build's link segments at the blue line and measure the workbook site was
snapped to, taking its edge type, flow and width from its own Freshwater Atlas line as an FDIS visit's are. It then
follows this file's population: in grayling's range, on a stream-branch edge type, not in a river polygon, a wetland or
a lake, and no natural barrier downstream.

| step | sites | fish |
|---|---|---|
| workbook sites with grayling | 388 | 1,100 |
| on a Freshwater Atlas stream | 386 | 1,098 |
| on a link segment | 315 | 986 |
| in grayling's range | 315 | 986 |
| on a stream-branch edge type | 13 | 104 |
| not in a river polygon, wetland or lake | 13 | 104 |
| no natural barrier downstream | 10 | 28 |

The 71 sites with no link segment lie on side channels and connectors (edge types 1350, 1450 and 1100) where the
published minimal network holds no segment at the site's measure. Boat electrofishing never scores: its seconds over a
large-river reach do not compare with a wadeable site's, so its effort is not read (decided at #345's plan gate). One of the 10 stream sites lies within 50 m of an FDIS
visit on the same stream in the same month, a visit already counted above. A MAD class on a river polygon need not be the
river's size, since a connector line carries its tributary's flow, and 51 river-polygon sites read under 0.2 m³/s; the
log gives the river-polygon sites by MAD class only to show where they sit.

## Hagen et al.'s critical-habitat segments

Hagen et al. 2026 map 85 critical-habitat segments for grayling in six Williston core areas, each with the life
stages seen there; some segments redraw reaches others already hold, so each Atlas line is counted once, and the
connector lines that carry a tributary's flow across a river are left out. Read against the Freshwater Atlas lines
they follow (1,726 km, outside lakes and the reservoir), they are large rivers: 93 % of their
length lies in river polygons, the median MAD is 30 m³/s and the median width about 57 m, and over 99 % of the length
is under 2.49 % gradient (the Atlas line's own gradient, which the tuning uses as its gradient sensitivity). The
segments where fry were recorded look the same (median MAD 37 m³/s, over 99 % under 2.49 %), as do those named as
spawning habitat (24 m³/s). They show where the
Williston's grayling live and are protected, mostly in rivers link's stream rules leave to the river branch; they do
not show where small-stream rearing stops.

## What the literature says about each of link's values

The evidence table (`data/literature_evidence.csv`) holds 115 grayling rows from #140, data rows 1190-1304, each a
verbatim quote checked by `scripts/0280-literature-verify.R` and audited for meaning against its page. Rows are cited
below by data row. Most say where grayling were found, not where they could not live; each row's `kind` says which.

### Gradient (rearing 3.49 %, spawning 2.49 %)

No source gives a gradient limit. The reviews describe grayling habitat as "medium", "low" or "relatively low"
gradient (1190, 1193-1195, 1197), one sentence passed from Hagen et al. 2015 to Stamford et al. 2017 to Hagen et al. 2026 (1194, 1195,
1197), and Stamford et al. relay a Williston study as placing fry rearing in low-gradient middle reaches (1196), though
at the watershed scale that study's report found gradient a poor predictor (1264), and its sites with juveniles lay
on segments up to 6.96 % (1263).

Some sources tie steeper reaches to less use or less spawning. In Adsett Creek, habitat for yearlings and older became
marginal upstream with rapidly increasing gradient and the loss of riparian cover after a fire (1266). Steeper boulder
and cobble reaches limit spawning in the Table and Anzac (Cowie and Blackman 2003, p. 9, citing Blackman et al. 2001;
`research/grayling_spawning.md`). In the Atigun most spawning lay in lakes, side channels and tributaries where
gradient and scour are less severe (1255). Hawkshaw and Shrimpton relay the suggestion that steep canyons are why
grayling are absent from the watersheds east of the Williston Reservoir (Hawkshaw and Shrimpton 2014, p. 25). Others
point the other way: in Adsett Creek yearlings and older were densest, per unit of habitat, in the steep sections, which the
authors suggest grayling preferred (1267); Stamford et al. judge that pools in clear reaches of moderate gradient appear to be a key need of Williston adults, and Hagen and
Stamford observe fewer adults in Parsnip streams with long low-gradient meanders (both in
`research/grayling_summer.md`).

The values are of rivers and reaches where fry and juveniles were caught in the Williston watershed: 0.1 % on the
Osilinka (1258), 0.2 % on the Omineca (1259), 0.3 % on the Parsnip (1262), under 0.5 % and 1-2 % on the Table (1260,
1261). The one rearing set given site by site is Hawkshaw and Shrimpton's: the map segments holding the 27 sites they
scored as holding juveniles (one grayling of any size) run from 0 to 6.96 % (mean 1.22 %), against 0 to 12.55 % at the 30 without (1263). A watershed's gradient did
not predict whether juveniles were there, but most of the watersheds had maximum gradients under 2.6 %, which the
authors offer as one possible reason the test found nothing (1264). For spawning, the only value is the Osilinka reach the authors call a
spawning and rearing area, inferred from fry (1257). Overwintering fish in Alberta's Little Smoky held reaches of
0.08-0.33 % (1201, 1268, 1269).

### Channel width (rearing 1.5 m, spawning 4 m)

No source gives a minimum. In Alaska juveniles appeared to select channels 1-8 m wide and to select against channels
wider than 14 m (1215, 1216), and adults in the same streams used channels averaging 10 m and selected against those
under 6 m (1216's note): preferences, not limits. The Northwest Territories review's habitat class for spawning and
rearing is about 10 m wide (1202, 1214). In the Williston watershed the sites scored as holding juveniles (one grayling of any size) were 0.96 to 43 m
wetted (1272),
fry and yearlings were seined in the 60-70 m Parsnip (1271), and yearlings favoured the larger, turbid Parsnip over its
clear tributaries (1273); other sources place juveniles and fry in small tributaries, or possibly along mainstem
margins, with no width (1217, 1218, 1274). For spawning, a constructed 3.0 m channel drew spawners (1203), and apart
from the review's class every other source calls spawning streams small, names rivers, or both, with no width
(1204-1213, 1270).

### MAD (rearing 0.021 m³/s, spawning 0.2 m³/s)

No source gives a MAD limit. Two give a river's mean daily flow where fry were caught: the Table's 12.9 m³/s, an
estimate its author suggested could be low, and the Parsnip's 142 m³/s over 1985-1995 (1278, 1279), beside
partial-year means of the Ingenika and Nation, 75.5 and 104.4 m³/s (1280, 1281). Among the other flows given: on the
day of peak spawning in a constructed channel, 0.21 and 0.25 m³/s (1224, 1225); Adsett Creek's mean through peak
spawning, 1.5 m³/s (1276); spawning streams' flows across 34 location-years, 0.096 to 33.90 m³/s (1223); and about
400 m³/s in the Fond du Lac River, where eggs were found (1226). In Interior Alaska even many bog streams that go dry
in late summer are used for spawning (1228). Adsett Creek, where fry reared through the summer, measured from below
detection to about 2.2 m³/s (1277), and the Sukunka pools that held two-year-old juveniles carried 1-15 and 21-65 m³/s
at sampling (1229, 1230).

### Stream order (no link value; a size proxy)

At the watershed scale, Hawkshaw and Shrimpton found juveniles absent from study streams below fourth order and both
present and absent at fourth order and above; order alone predicted presence poorly (1231). Stamford et al. relay the
study as placing the fry rearing areas, around which they say populations appear centred, in "e.g. 4th order and
larger" tributaries (1232) and, elsewhere, as
grayling that "appear more limited to cooler fifth order streams" (1233, citing Hawkshaw and Shrimpton 2014 and
Ballard and Shrimpton 2009); neither original has a fifth-order statement. Outside the Williston, grayling apparently
spawned in Adsett Creek, a second-order stream, and their fry reared there through the summer (1283, 1284).

## What this is not

The evidence is the proposed baseline's basis, and it is thin where link needs it most. No source sets a gradient, width or flow value as a limit for grayling: the values are where grayling were found,
with a review's class and widths fish selected, many of them large Williston rivers and the rest sites and reaches
across BC, the Northwest Territories, Alaska, Alberta, Saskatchewan and Montana. The capture records are summer
electrofishing on small and mid-sized streams, with most grayling captures on river polygons outside them, few spring
visits (175 in May and June) and none aimed at spawning. The FISS workbook records (#281) add 10 grayling sites on
those streams, 5 with the fished area the tuning's reader needs to score them, and no tuning reads them yet.
