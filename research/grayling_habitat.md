# What the literature and grayling capture records say about link's grayling `default`

**Verified:** 2026-11-26 (the evidence); 2026-12-04 (the proposed baseline and its retune); 2026-12-06 (the workbook
records, read again on the fixed effort read); 2026-12-07 (the workbook effort read per pass, #386); 2026-12-15 (the
workbook records with fish seen and not caught left out, #403); 2026-12-19 (link's values, read at its tags v0.106.0
and v0.107.0, #462) · **Issues:** #140, #280, #139, #281, #346, #359 (fold), #386, #403, #462 · **Produced by:**
`data/literature_evidence.csv`'s GR rows (audited for meaning, `planning/archive/2026-11-issue-140-grayling-evidence/`),
the six life history files from `research/grayling_forms.md` (`research/README.md` lists them), `data-raw/grayling_use.R`
(`data/gr_use.csv`, log `scripts/logs/habitat/20261126_grayling_use.txt`), `data-raw/grayling_segments.R` (log
`scripts/logs/habitat/20261126_grayling_segments.txt`), `data-raw/grayling_workbook_use.R` (`data/gr_use_workbook.csv`,
log `scripts/logs/habitat/20261215_grayling_workbook.txt`); the baseline: `inst/method/baselines.csv`,
`data-raw/baseline_repick.R` and `scripts/0320-tune-run.R`'s `START=register` (logs `scripts/logs/habitat/20261204_*`)
· **Status:** evidence gathered; the baseline proposed to link (#280) is link's `default` since 0.107.0.

## In brief

Before link 0.107.0, link's `default` called a stream rearing habitat for Arctic grayling when it was no steeper than
3.49 %, at least 1.5 m wide and carried a mean annual discharge (MAD) of at least 0.021 m³/s, and spawning habitat at
2.49 %, 4 m and 0.2 m³/s, numbers set to get the work started. Since 0.107.0 it holds the baseline below: rearing to
5.49 % and spawning from 3 m, the other four values unchanged. Grayling spawn in spring, in tributaries and mainstem
rivers (`research/grayling_spawning.md`), and their fry rear first in slow, shallow margins
(`research/grayling_fry.md`); where juveniles and adults summer and winter differs from study to study
(`research/grayling_summer.md`, `research/grayling_movements.md`).

- **Gradient.** No source gives a gradient limit, though some tie steeper reaches to less use or less spawning. The
  gradients given are of rivers, reaches and map segments where grayling were found, mostly under 2 %, with sites
  scored as holding juveniles on segments up to 6.96 %. In the capture records the catch rate does not fall at 2.49 % or
  3.49 %: up to 5.49 % no class was caught detectably less often than 1-2 %, and at 5.49–8 % grayling were caught on 2
  of 152 visits.
- **Channel width.** No source gives a minimum. Grayling were found at sites from about 1 m wide, and juveniles in
  Alaska appeared to select channels 1-8 m wide; a 3 m constructed channel drew spawners. The catch rate is low under
  2 m, where few visits caught fish of any kind.
- **MAD.** No source gives a MAD limit; the flows given are of other kinds, from below detection to about 400 m³/s. The
  catch rate is lowest under 0.021 m³/s, where few visits caught fish of any kind; among visits that caught some fish
  it is not lower.

Most visits that caught grayling, nearly all the length of Hagen et al.'s critical-habitat segments, and most of the
grayling sites the fish data submission workbooks add are in large rivers that link's stream rules leave to its river
branch. The small-stream thresholds are where the evidence is thinnest.

## The baseline we proposed, which link holds since 0.107.0

We proposed two changes and kept link's other four values, and link took both in 0.107.0. Rearing streams run to 5.49 %
rather than 3.49 %, the one change the evidence carries firmly: the catch rate holds to 5.49 % and falls at 5.49-8 %,
and sites holding grayling sit on segments to 6.96 %. Spawning streams start at 3 m wide rather than 4 m, a placeholder
resting on one constructed channel. The spawning gradient stays, grounded in sources that place spawning on low
gradients and in Hagen et al.'s spawning segments; the rearing width and both MAD floors stay as placeholders, because
nothing gives a better number. Each value is a row of the baselines register (`inst/method/baselines.csv`):

| stage | part | before link 0.107.0 | baseline | in link | rests on | purpose | standing |
|---|---|---|---|---|---|---|---|
| rearing | gradient max | 3.49 % | 5.49 % | 0.107.0 | catch rate by gradient class (`gr_use`); sites to 6.96 % (row 1263); reviews call rearing habitat low gradient (rows 1194-1197) and one medium (row 1193), against it | biological | grounded |
| rearing | channel width min | 1.5 m | 1.5 m | 0.104.0 | juveniles at sites from about 1 m wetted (row 1272) and selecting 1-8 m channels (row 1215); the low catch rate under 2 m goes with few visits catching any fish | screening | placeholder |
| rearing | MAD min | 0.021 m³/s | 0.021 m³/s | 0.104.0 | no source gives a MAD limit; the low catch rate under 0.021 m³/s goes with few visits catching any fish | screening | placeholder |
| spawning | gradient max | 2.49 % | 2.49 % | 0.104.0 | spawning streams of medium (row 1190) and low gradient (1191, 1192), less severe gradient (1255); 99.7 % of the km of Hagen et al.'s spawning segments | biological | grounded |
| spawning | channel width min | 4 m | 3 m | 0.107.0 | one constructed channel averaging 3.0 m drew spawners (row 1203) | biological | placeholder |
| spawning | MAD min | 0.2 m³/s | 0.2 m³/s | 0.104.0 | peak-spawning flows of 0.21 and 0.25 m³/s in that channel (1224, 1225), spawning flows from 0.096 m³/s (1223); none a MAD | biological | placeholder |

Row numbers are data rows of `data/literature_evidence.csv`. "In link" is the link version that already holds a value,
which `tests/testthat/test-baselines-register.R` holds the register to.

### What the retune says

The tuning keeps every rule whose held-out score is within one standard error (SE) of the best, a set the data cannot
rank, and picks the one closest to its start, link's `default`; so the start chooses among equals. Retuned from the
proposed start on the published run's evidence (link's minimal network), no score or pick moved, and picked again from
#92's saved full-network table, none moved there either. What changed is where the start sits: on the published tables
the proposed `default` is itself the pick, where link's `default` before 0.107.0 is outside the region; on #92's it is
still outside. Each distance below is behind the best-scoring rule, in held-out deviance, with its SE; the flow start is
link's MAD floor with `default`'s gradient.

| reading | start | `default` | `default` in the region | pick (behind / SE) | pick from the flow start (behind / SE) | picks at 1.96 SE |
|---|---|---|---|---|---|---|
| published (minimal network) | before link 0.107.0 | `width>=1.5\|g<=0.0349\|none` | no (14.4 / 11.8) | `width>=1.5\|g<=0.0549\|none` (9.3 / 10.9) | `width>=2\|g<=0.0549\|none` (3.9 / 5.3) | the two starts before link 0.107.0 |
| published (minimal network) | baseline | `width>=1.5\|g<=0.0549\|none` | yes (9.3 / 10.9) | the same | the same | the baseline's two starts |
| #92's (full network) | before link 0.107.0 | `width>=1.5\|g<=0.0349\|none` | no (19.3 / 6.7) | `width>=2\|g<=0.0549\|none` (5.7 / 10.4) | `mad>=0.021\|g<=0.0549\|none` (11.6 / 13.9) | `width>=1.5\|g<=0.0549\|none`, `mad>=0.021\|g<=0.0549\|none` |
| #92's (full network) | baseline | `width>=1.5\|g<=0.0549\|none` | no (10.0 / 5.5) | the same | the same | the same |

At 1.96 SE the region holds each start on the published tables, so the picks there are the starts. The best-scoring
rules, two tied on each reading, are `width>=2|g<=0.0549|Q50@D500` (published) and `width>=1|g<=0.0549|Q50@D500`
(#92's): from either start the pick sits two parts from them (size and the near-river exception), and the flow pick one
part on the published tables and two on #92's (`research/baseline_anchoring.md`). The proposed start moves the gradient to where every one-SE pick
already was, so the retune says nothing about the width floor or the exception. Nor is it an independent check of the rearing gradient, which rests partly on the
capture records the tuning scores (decided at #280's plan gate). Spawning is not retuned: the tuning reads spawner
evidence for bull trout alone, so `GR_spawn` is `no_response`.

`0320 START=register` (DEV only) replaces `default`'s values with the register's, keeps the published grid and logs the
register's md5 (`20261204_tune_run-gr-dev-proposed.txt`). A control run with no `START` reproduced all 7,740 rules'
scores exactly (`20261204_tune_table_compare-gr-control.txt`), and the proposed run's scores equal it.
`data-raw/baseline_repick.R` gives the same picks from a saved table, first checking that it gives back the table's own
(`20261204_baseline_repick-GR_rear.*`).

## Where grayling were caught

The tables count the tuning's own grayling rearing population (`.tune_population()`): 1,580 FDIS electrofishing visits
in 45 watershed groups, 229 with grayling, by segment gradient, channel width (`cw_deploy`, the width link reads where
nobody measured) and MAD (`mad_pick`, wet's flow). A rate ratio compares how often grayling were caught in a class with
a reference class, after allowing for the area fished, the data set, the era and the watershed group: 0.5 means half
as often. It comes from the bull trout use curve's model (`scripts/0291`), whose complementary log-log link makes a
class multiply the catch rate whatever the effort; the interval is the middle 95 % of 200 refits on streams drawn with
replacement. A class with fewer than 30 visits or 10 catches is underpowered.

Of the 1,231 visits in grayling's range that caught grayling, 882 sit in double-line rivers by the tuning's
river-polygon test (711 on main flow, 56 on side channels, 117 on connectors, two of those outside any polygon). The
tuning leaves river polygons out, as link's stream rules do, so only 229 are scored, and the tables describe small and
mid-sized streams.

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

The catch rate does not fall across link's spawning limit (2.49 %) or its rearing limit before 0.107.0 (3.49 %): every
class up to 5.49 % has an interval that holds 1. The 54 visits over 8 % caught 5, too few to read.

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

Grayling were caught about a quarter to a third as often under 2 m as at 4–8 m, and about 0.6 times as often at
2–4 m. Fewer visits caught any fish at all in those channels (any-fish ratios 0.15–0.47); among visits that caught some
fish, no width class caught grayling less often than 4–8 m by more than its interval allows (`data/gr_use.csv`,
`gr_caught_given_fish`).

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

Below 0.021 m³/s grayling were caught about a third as often as at 0.2–0.5 m³/s, but few visits there caught any fish
(any-fish ratio 0.143), and among those that did, grayling were caught about as often (0.939, 0.333–2.085). From 0.021
to 5 m³/s every interval holds 1; the four visits over 5 m³/s caught none, since larger rivers are river polygons, which the population leaves out.

Channels under 2 m, MAD under 0.021 m³/s and gradients of 5.49–8 % stay low under a logit link and with river-polygon
visits added back, though with river polygons the classes from 2 to 5.49 % read somewhat lower (0.62–0.78). Code 2 of link's grayling access is set by grayling records upstream, so it is never
used; access enters only as the tuning's barrier test. Summer electrofishing samples rearing, not spawning: 1,357 of
the 1,580 visits were fished in July to September, and the 175 in May and June caught grayling on 11.

## What the fish data submission workbooks add

`0250` keeps 386 workbook sites that caught grayling, 897 fish in 22 reports, nearly all in the Upper Peace (308),
the Lower Peace, the Pine and the Halfway, as a presence species with no size class; 1,544 measured electrofished
grayling were dropped as already in FDIS. The rest were caught mostly by boat electrofishing (236 sites), angling and
methods recorded only by code (`RS`, `TN`). The tuning's reader takes effort from every backpack electrofishing row,
each pass once, and withholds it where a pass's rows disagree on seconds, length or area (#346, #386): 20 of the 25
backpack sites carry an effort and 15 the fished area it needs to score a visit. Boat
electrofishing never scores: its seconds over a large-river reach do not compare with a wadeable site's (#345's plan
gate). Grayling only seen are not kept (#403): snorkel report 48876's two sites (200 and 2 fish) left, and 58778:3
reads 1 caught where its form's total of 2 holds one seen.

`data-raw/grayling_workbook_use.R` places each site on the published build's link segments, with its own Freshwater
Atlas line's edge type, flow and width, and follows this file's population:

| step | sites | fish |
|---|---|---|
| workbook sites with grayling | 386 | 897 |
| on a Freshwater Atlas stream | 384 | 895 |
| on a link segment | 313 | 783 |
| in grayling's range | 313 | 783 |
| on a stream-branch edge type | 13 | 103 |
| not in a river polygon, wetland or lake | 13 | 103 |
| no natural barrier downstream | 10 | 27 |

298 of the 313 sites on a segment lie in double-line rivers, 243 on rivers of 5 m³/s or more; the 71 with no segment
lie on side channels and connectors. The 10 stream sites fall in the classes where FDIS's grayling were caught (eight
at or under 3.49 %, all but one at or over 0.021 m³/s), and 5 carry the fished area the reader needs, though no tuning
reads the workbook tables yet; one lies within 50 m of an FDIS visit on the same stream in the same month. They change nothing above or in
the proposed baseline. `0250` keeps a site only where a kept species was caught, and these are only the sites where a grayling was, so
they are presences without the workbook visits that missed grayling, so they sit in their own table, `data/gr_use_workbook.csv`, with raw counts and no model.

## Hagen et al.'s critical-habitat segments

Hagen et al. 2026 map 85 critical-habitat segments for grayling in six Williston core areas, each with the life stages
seen there (each Atlas line counted once, connectors left out). Read against the 1,726 km of Freshwater Atlas lines
they follow, outside lakes and the reservoir, they are large rivers: 93 % of their length lies in river polygons, the
median MAD is 30 m³/s and the median width about 57 m, and over 99 % is under 2.49 % on the Atlas line's own gradient.
The fry segments look the same (median MAD 37 m³/s), as do the spawning ones (24 m³/s). They show where the
Williston's grayling live and are protected, not where small-stream rearing stops.

## What the literature says about each value

`data/literature_evidence.csv` holds 115 grayling rows from #140 (data rows 1190-1304), each a verbatim quote checked by
`scripts/0280-literature-verify.R` and audited for meaning against its page, cited below by data row. Most say where
grayling were found, not where they could not live.

### Gradient (rearing 5.49 %, 3.49 % before link 0.107.0; spawning 2.49 %)

No source gives a gradient limit. The reviews call grayling habitat "medium", "low" or "relatively low" gradient (1190,
1193-1195, 1197), one sentence passed from Hagen et al. 2015 to Stamford et al. 2017 to Hagen et al. 2026 (1194, 1195,
1197), and Stamford et al. relay a Williston study as placing fry rearing in low-gradient middle reaches (1196), though
that study's report found gradient a poor predictor at the watershed scale (1264) and its juvenile sites lay on
segments up to 6.96 % (1263).

Some sources tie steeper reaches to less use: in Adsett Creek habitat for yearlings and older became marginal upstream
with rapidly increasing gradient and the loss of riparian cover after a fire (1266); steeper boulder and cobble reaches
limit spawning in the Table and Anzac (Cowie and Blackman 2003, p. 9, citing Blackman et al. 2001); in the Atigun most
spawning lay where gradient and scour are less severe (1255); and steep canyons are suggested as why grayling are
absent east of the Williston Reservoir (Hawkshaw and Shrimpton 2014, p. 25). Others point the other way: in Adsett
Creek yearlings and older were densest, per unit of habitat, in the steep sections (1267), and Stamford et al. judge
pools in clear reaches of moderate gradient a key need of Williston adults (`research/grayling_summer.md`).

The values are of Williston rivers and reaches where fry and juveniles were caught: 0.1 % on the Osilinka (1258),
0.2 % on the Omineca (1259), 0.3 % on the Parsnip (1262), under 0.5 % and 1-2 % on the Table (1260, 1261). Site by site,
Hawkshaw and Shrimpton's 27 sites scored as holding juveniles (one grayling of any size) lie on segments of 0 to 6.96 %
(mean 1.22 %), against 0 to 12.55 % at the 30 without (1263); most of their watersheds had maximum gradients under
2.6 %, one possible reason a watershed's gradient predicted nothing (1264). For spawning, the only value is the
Osilinka reach inferred from fry (1257). Overwintering fish in Alberta's Little Smoky held reaches of 0.08-0.33 % (1201,
1268, 1269).

### Channel width (rearing 1.5 m; spawning 3 m, 4 m before link 0.107.0)

No source gives a minimum. In Alaska juveniles appeared to select channels 1-8 m wide and against those wider than
14 m (1215, 1216), and adults used channels averaging 10 m (1216's note): preferences, not limits. The Northwest
Territories review's class for spawning and rearing is about 10 m wide (1202, 1214). In the Williston the sites scored
as holding juveniles were 0.96 to 43 m wetted (1272), fry and yearlings were seined in the 60-70 m Parsnip (1271), and
yearlings favoured the turbid Parsnip over its clear tributaries (1273); other sources place juveniles and fry in small
tributaries or possibly mainstem margins, with no width (1217, 1218, 1274). For spawning, a constructed 3.0 m channel drew
spawners (1203), and apart from the review's class every other source calls spawning streams small, names rivers, or both, with no width (1204-1213,
1270).

### MAD (rearing 0.021 m³/s, spawning 0.2 m³/s)

No source gives a MAD limit. Where fry were caught, two give a river's mean daily flow: the Table's 12.9 m³/s, an
estimate its author suggested could be low, and the Parsnip's 142 m³/s over 1985-1995 (1278, 1279), beside partial-year
means of the Ingenika and Nation, 75.5 and 104.4 m³/s (1280, 1281). Other flows: 0.21 and 0.25 m³/s on the day of peak
spawning in the constructed channel (1224, 1225); Adsett Creek's 1.5 m³/s mean through peak spawning (1276); 0.096 to
33.90 m³/s across 34 spawning location-years (1223); and about 400 m³/s in the Fond du Lac River, where eggs were found
(1226). In Interior Alaska many bog streams that go dry in late summer are used for spawning (1228). Adsett Creek, where
fry reared through the summer, measured from below detection to about 2.2 m³/s (1277), and Sukunka pools holding
two-year-olds carried 1-15 and 21-65 m³/s at sampling (1229, 1230).

### Stream order (no link value; a size proxy)

Hawkshaw and Shrimpton found juveniles absent below fourth order and both present and absent at fourth order and above;
order alone predicted presence poorly (1231). Stamford et al. relay the study as placing fry rearing in "e.g. 4th order
and larger" tributaries (1232) and grayling that "appear more limited to cooler fifth order streams" (1233, citing Hawkshaw and Shrimpton 2014 and Ballard and
Shrimpton 2009), though neither original has a fifth-order statement. Outside the Williston, grayling apparently spawned in Adsett Creek, a
second-order stream, and their fry reared there (1283, 1284).

## What this is not

No source sets a gradient, width or flow value as a limit for grayling: the values are where grayling were found, with
a review's class and widths fish selected, many of them large Williston rivers. The capture records are summer
electrofishing on small and mid-sized streams, with most grayling captures on river polygons outside them and none
aimed at spawning, and the workbooks add 10 sites on those streams. The proposed baseline rests on that, and it is
thinnest where link needs it most.
