# Habitat literature: what the sources say about CH and BT thresholds

**Verified:** 2026-12-05, re-read against the 1,304 rows of `data/literature_evidence.csv` (#311; first written
2026-09-30); each baseline section dated under its heading; consolidated 2026-12-30, nothing re-measured (#553); bull trout rearing's gradient revised 2027-01-01 (#571) ·
**Issues:** #19 (this; input to NewGraphEnvironment/link#284), #331, #462, #544, #547, #553, #571 · **Produced by:**
`data/literature_evidence.csv`, gated by `scripts/0280-literature-verify.R`: the 2026-12-29 run
(`scripts/logs/habitat/20261229_literature_verify.csv`, 1,346 rows) verified 814 quotes in the text, 340 table rows, 123
by OCR and 9 against an abstract, and passed the 60 `none` rows; only row notes have changed since. Retune logs:
`scripts/logs/habitat/20261205_baseline_repick-CH_rear.*` and `20261205_tune_*-ch-*` (chinook), and
`20270101_baseline_repick-BT_rear.*`, with `20261228_baseline_repick-BT_rear.*` and `20261228_tune_*-bt-*` for the
15 % proposal (bull trout). Sources: the group library's
`Fisheries/habitat_modelling` collection (`scripts/0270`) and `habitat_modelling` store.

**Scope.** This file's conclusions are about CH and BT, the first two species link needed sources for. The evidence
table has grown to 17 species codes and many more variables, some read in other files (`README.md` lists them). The
intrinsic-potential models behind several cited sources are in `ip_models.md` (#29).

The table is the record; this file keeps what would otherwise be re-derived. Every statement below has a gated row (a
verbatim quote found in the cited PDF or abstract) or a `none` row saying what was searched. The gate checks those rows,
not this prose (this file is not in `0280`'s `QUOTED_DEFAULT` list), so a sentence here is as right as its row's note.

## What these thresholds are

The channel-width and gradient thresholds in bcfishpass's `example_newgraph` parameters are ours.
They are the ones the province uses, and they are set on the inclusive side on purpose: they exist
to describe opportunities and navigate to sites for review across many watersheds, not to draw the
edge of habitat. This work tunes them against literature, observations, logic and statistics, and
that tuning is ongoing. A value with no literature source is not wrong for that reason; it has to
be judged by how well it screens.

## Where the modelled values come from

Most CH values in bcfishpass and link trace to one document, Rebellato et al. 2024 (Canadian Wildlife Federation), Table
1 (p. 6). Traced back:

| Parameter (CH) | Model value | What the sources support |
|---|---|---|
| `spawn_gradient_max` | 0.0449 | Rebellato gives 0–3 %, citing Busch 2013 and Cooney & Holzer 2006. Neither says 3 %: Busch scores 4–7 % at 0.05 and 0 above 7 %, and Cooney & Holzer exclude > 5 % (C-8) and rate > 7 % None (Table C-1). Montgomery 1999 puts almost all of the Chinook zone at < 1 %. |
| `spawn_channel_width_min` | 4 m | Uncited in Rebellato. There, modelled channel width (Thorley et al. 2021, our model) is "a surrogate for discharge" wherever modelled MAD was unavailable, i.e. outside the Fraser and the Bulkley: a screening device, not a habitat limit. The field measurements that bound it are Woll 2017 Table 16, "Channel size < 4m" = Not Suitable, and Cooney & Holzer, BF < 3.7 m = None. |
| `spawn_mad_min` | 0.46 m³/s | **No source.** Rebellato cites five works; none of them gives a discharge threshold. Bjornn & Reiser and Neuman & Newcombe were read through OCR. |
| `rear_gradient_max` | 0.0549 | Rebellato gives 0–5 %, citing Woll 2017 and Porter 2008. **Neither states 5 %.** Woll 2015 (Mat-Su) rates juvenile CH "No potential" above 5 %. Beamer 2013 found no non-natal juveniles above 6.5 %. |
| `rear_mad_min` | 0.28 m³/s | Agrawal et al. 2005, through Sheer et al. 2009 p. 13: ocean-type fall-run chinook on the northern California coast. Woll 2015 gives 0.5 m³/s for stream-type chinook in the Mat-Su (row 412), which we proposed and link's `default` holds since 0.107.0 (below); 0.28 is still bcfishpass's. |
| `rear_channel_width_min` | 1.5 m | **No source.** Uncited in Rebellato; like the spawning width, it is a discharge surrogate there. |
| `cluster_bridge_*` | 10 km, 5 % | Rebellato p. 7, rearing criterion 4, for CH, coho and steelhead: a design rule with no literature behind it. **Nothing for BT.** |
| `rear_lake_ha_min`, `rear_wetland_ha_min` | — | No source for CH or BT. Rebellato's ≥ 200 ha lake rule is for sockeye; its wetland rule is for coho. |

BT has no cited source anywhere in bcfishpass. Its access value, 25 %, is the provincial default (Norris & Mount 2016 p.
6), which Porter et al. 2014 say rests on bull trout swimming ability. Sources on bull trout in steep reaches, added
with #234, are read in `access_gradients.md`: observations (up to 30 %), not tests of passage, and Washington's manual's
20 % limit on expected use.

## Chinook's baselines: what we proposed, and what the retune shows

*Checked 2026-12-05 (#331), on link v0.106.0 and the published tuning run (`20261103_0838`, link's minimal network);
link's values re-read at its tags v0.106.0 and v0.107.0 on 2026-12-19 (#462).*

**What link holds.** Among its limits for chinook, link's `default` holds six on where they rear and spawn: for each
stage a steepest gradient, a narrowest channel and a smallest mean annual discharge (MAD). (Its largest rearing MAD, and
its near-river exception, which counts a small stream as rearing within 1000 m of a large river, are left alone here.)
bcfishpass's configuration in link held the same six at v0.106.0, and all but the rearing MAD since 0.107.0.

**What we asked.** Can each number rest on the literature we hold, and does tuning from those numbers change the pick? A
number's **standing** says what it rests on: `grounded` (a source gives it), `borrowed` (another model uses it and no
source we hold gives it), `judgement` (professional judgement; no literature source gives the figure) or `placeholder`
(nothing better is known). Its **purpose** says whether it is a limit on where
chinook live (`biological`) or a screen for likely streams (`screening`).

**What we proposed** (rows of `inst/method/baselines.csv`):

| stage | number | before link 0.107.0 | baseline | standing | the evidence, for and against |
|---|---|---|---|---|---|
| rearing | gradient max | 5.49 % | 5.49 % | grounded | for: 5 % in the Interior Columbia (row 12) and the Mat-Su (row 40); against: 6.5 % to 10 % in other tables and surveys (rows 45, 37, 401, 57, 50) |
| rearing | channel width min | 1.5 m | 1.5 m | placeholder | no source gives it, so it is a screen (rows 5, 69); against any floor: the smallest interior streams rate highest (row 43) |
| rearing | MAD min | 0.28 m³/s | **0.5 m³/s** | grounded | Woll 2015's stream-type Mat-Su chinook (row 412); 0.28 is an ocean-type California model (rows 118, 120) |
| spawning | gradient max | 4.49 % | 4.49 % | grounded | 1 % to 4 % in Bartz et al.'s capacity model (row 239); 5 % in the Interior Columbia (row 11) |
| spawning | channel width min | 4 m | 4 m | grounded | 4 m in Busch et al. (row 24) and Woll et al. 2017 (row 36); 3.6 m wetted in the Interior Columbia (row 16) |
| spawning | MAD min | 0.46 m³/s | 0.46 m³/s | borrowed | bcfishpass's value, printed in Rebellato's Table 1 (row 117), where none of the five sources it cites gives it; no source gives a spawning MAD minimum |

Only the rearing MAD changed; link's `default` holds 0.5 m³/s since 0.107.0, from this proposal
(NewGraphEnvironment/link#588). Link writes a limit at the upper edge of its class, so 5 % is 5.49 %. Woll's juvenile
tables, summer and winter, rate a mean annual flow under 0.5 m³/s as no rearing potential (rows 412, 417), for chinook
nearly all stream-type (a year in fresh water). Woll's flows are a regional regression, not wet's model, so the floor is
carried across flow models (#137). Catch bears on it too, though no register row cites it: on FDIS visits, after effort,
chinook were caught under 0.5 m³/s at 0.14 to 0.61 times the average size class's rate (`chinook_stream_size.md`, #52).

**How the retune judged it.** The tuning scores every grid rule by how well it predicts chinook in groups it was not
fitted to (the score; lower is better). The rules within one standard error of the best, which the records cannot rank,
are the region, and the tuning picks the one fewest parts from its starting rule: a start moves no score and no region.
Its two starts, link's width rule and the flow start (the same rule, a MAD floor in place of the width), leave out the
near-river exception, since the grid counts parts from link's size and gradient alone (`R/tune_grid.R`).

**What it shows.** Retuned from the proposed start (a development run, and the same picks read offline from the saved
table on link's minimal network and #92's full network), the published pick does not move. The flow start's pick moves
its MAD floor from 0.28 to 0.5 m³/s, nearer the best and still one part (the size) from it (picks and distances:
`baseline_anchoring.md`). The width start is three parts (size, gradient, exception) from all 102 rules in the region,
so the tie goes to the best score. Those rules have MAD floors from 0.1 to 1 m³/s (16 at 0.5), so the records admit the
literature's floor. Their gradients run from 7 to 30 % and every one carries a near-river exception, which no start
holds, so every start sits far outside them (the flow start on link's MAD floor before 0.107.0, 199 behind, SE 85). The
literature's floor steers only the flow start's pick, because link's `default` sizes rearing by width. A `default` sized
by MAD, as link's plan for discharge in every group would make it (NewGraphEnvironment/link#389), takes the flow start's
place, and its floor would choose among the region's rules. Before 0.107.0 a pick from bcfishpass's values was the pick
from link's `default` as run (the same numbers); bcfishpass's example parameter sets, different rules, are scored in
`parameter_sets.md`.

**Spawning, against bcfishpass's known spawning reaches.** The tuning has no spawning response for chinook, so spawning
numbers are read against #323's scores (`parameter_sets.md`, "Spawning"; the 116 groups all four rule sets can draw,
stream lines). link's `default`, on its 4 m width floor, captures 0.935 of the known spawning lines on 0.184 of the
reachable length (score 0.752); the same rule on the 0.46 m³/s MAD scores 0.761, level. The best rule keeps 0.46 m³/s
and lifts the gradient to 30 % (0.775, better), but the score is level with `default` up to 11 %, and the known reaches
are mapped, not redds, so they do not show chinook spawning above the literature's 7 %. No spawning number changes.

**What this is not.** It changes no published table; a tuning promotion waits on its own decision. It does not settle
the near-river exception's size (`rear_river_discharge_min` 3 m³/s and `rear_river_channel_width_min` 15 m in link's
`default`), left to a later piece of #139. It reports no size-matched use rate beside the pick: #139 decided
(2026-12-03) that the tuning's pick sets link's flow numbers, with link's use rate as a check, and link's use rates
cover bull trout, grayling, kokanee and rainbow, not chinook.

**The rows checked.** All 42 rows the register cites or names were read against their PDFs (#331): every quote is
verbatim on its page, and fields were corrected to match their source.

## Bull trout rearing's baselines: what the register holds, and what the retune shows

*Checked 2026-12-28 (#544), on link v0.117.1 and the published tuning run (`20261103_0838`, link's minimal network);
seven more sources sought 2026-12-29 (#547), which moved no value; link's gradient re-read at v0.128.0 on 2027-01-01
(#571).*

**What link holds.** For bull trout rearing, link's `default` holds gradient at most 13.49 % (10.49 % before link
0.128.0), width at least 1.5 m and, in a group sized by flow, MAD at least 0.021 m³/s. The published run tuned from
10.49 %, and on the published network that start chose two parts of the published rule (`baseline_anchoring.md`).

**What we asked.** The chinook questions; standing and purpose mean what they do there.

**What the register holds** (rows of `inst/method/baselines.csv`):

| number | before link 0.128.0 | baseline | standing | the evidence, for and against |
|---|---|---|---|---|
| gradient max | 10.49 % | **13.49 %** | judgement | no literature source gives it: professional judgement from field experience with bull trout in British Columbia, taken with link's held-out test (below). For a steeper limit: Isaak et al. cut their stream network at 15 % (row 95), bull trout were found to 14.5 % in the Morice (row 190), 15.6 % in Montana (row 1312) and about 16 % in Idaho (row 1316), Washington's manual gives 20 % (row 1324) and there are sightings to 30 % (rows 98, 99, 1156). For a lower one: two papers read Idaho's bull trout as rare or absent above 10 % (rows 1321, 1330), a fitted curve from the Northwest Territories nears zero at 10 % (row 1332), about 95 % of Isaak's juvenile sites are at 12 % or less (row 487), and adfluvial production in the Arrow Lakes tributaries is put at 7 % or less (row 1323) |
| channel width min | 1.5 m | 1.5 m | placeholder | bull trout were not found under 2 m wetted in Idaho's Boise basin (rows 105, 1317, 1319) and were less likely there in Montana (row 1315), but were found from 1.0 m in Montana and at 1.5 m near the Boise basin (rows 1314, 1320); the narrowest channel among 33 rearing sites in the Morice was 1.5 m (row 1311) |
| MAD min | 0.021 m³/s | 0.021 m³/s | placeholder | no source gives one (row 124); it is link's width floor restated as flow |

**Gradient.** link recorded no source for 10.49 %. The nearest is 10 % (10.49 % as link writes it), two papers' reading
of two Idaho studies as bull trout rare or absent above it; neither study states a limit. The earlier plots no bull
trout in its six reaches steeper than 10 % (row 1318); the later, adding 35 patches to the earlier one's 46, plots them
in six reaches from about 11 to 16 % (row 1316). Morice rearing sites span 1 to 14.5 % (mean 3.2 %, n = 33; Bustard &
Schell, row 190) and Bitterroot streams with bull trout 1 to 15.6 % (Rich 2003, row 1312); Porter et al. (2008) found
bull trout catch per effort highest in steeper streams. Isaak et al. (2015) drew the 15 % line in natal habitat to keep
nearly every record (under 1 % of species occurrences in their fish database were steeper, row 95), not to test where
young bull trout stop: their own figure puts about 2 % of juvenile sites above it (row 487). Their 2022 reuse of it, on
patches from the same network, is not a second source (row 1336), and their 2022 model has occupancy falling as a patch
steepens, but not to near zero at a mean slope of 10 % (row 1338).

Studies comparing reaches with and without bull trout disagree. Steeper reaches held them less often in Montana's
Bitterroot, Glacier National Park and Alberta's Kakwa River (rows 1313, 1325, 1345; Kakwa from its abstract). Gradient
made no difference in the two Boise basin studies (rows 1316, 1318) or at 56 BC tributary sites, where temperature did
(row 1333), a weak test since the sites were picked as good bull trout habitat. Of five such studies in a 2010 review,
three are above; Watson and Hillman's three-state survey found fewer on steeper reaches and the other no relation (row
1343). The review's own field data, on reaches averaging about 2 %, say nothing about a steep limit (row 1341). In one
Northwest Territories watershed, juvenile occupancy peaked near 5 % and fell to near zero at 10 % (row 1332), though its
author says the models did poorly at 8 to 10 %, and a later model there did not keep gradient (row 1327).

link's own test on eight groups held out from its calibration (its `research/habitat_scoring.md`, step 5) counts bull
trout and Dolly Varden records together, at any life stage. In the streams added from 10.49 to 13.49 % they turned up at
0.60 to 0.71 of their rate in link's rearing habitat, above the test's bar of 0.5, but from 13.49 to 14.49 % there were
8 records where about 25 were expected. Without the two Babine groups, where the records are nearly all Dolly Varden,
the first two steps read 0.49 and 0.40, under the bar (recomputed from link's `bands.csv`). So for the two species
together it supports 13.49 % and not 14.49 %; for bull trout alone it does not settle going past 10.49 %. link's
reading of what the change adds is in its `research/habitat_baselines.md`.

link first read the figure off fish records (its `research/habitat_thresholds.md`): 0.1349 is the 95th percentile,
0.131 snapped up, of the segment gradients of 3,988 pooled bull trout and Dolly Varden records on accessible segments.
Bull trout records alone (2,443) gave 0.1249.

One steep sighting is uncertain: the 22.5 % (row 98) was read from map profiles of four Oregon streams, and the study
that drew them also classes the sections with bull trout at 2 to 5 % by eye, puts the headwaters at 5 to 20 %, and gives
elevations implying a mean of 6 to 9 % over the bull trout water (row 1335).

**Proposed, and what was adopted.** On 2026-12-28 we proposed 15 %, because bull trout were found between 10 and 16 %
in the Morice, Montana and Idaho; the owner weighed the 10 % reading of the Idaho studies and kept 15 %, before the
Northwest Territories curve and link's test were read. It was not adopted: on 2026-12-31 the owner set 13.49 % in link,
on professional judgement and that test. The case for about 10 % is that few are found above it.

**Size.** The 2 m figure's sources measure the wetted stream; link's is the wider modelled channel, so 2 m wetted gives
no channel width and 1.5 m stays a placeholder. The Morice record says bull trout reared in a 1.5 m channel, not that
they stop there. Porter et al.'s BC model rates channels under about 3 m bankfull low, not empty (rows 108, 474). In the
Kakwa bull trout were present more often in wider streams and less abundant in them (row 1346, from the abstract). At
the 56 BC sites presence was not related to width, but with no widths given, that says nothing of how narrow a stream
can be (row 1334). For flow, the nearest thing to a limit is Isaak et al.'s summer flow of 0.0057 m³/s (rows 122,
1339), not a MAD.

**What it shows.** The start chooses only among the region's rules (on the published network 241, all sized by MAD,
gradients 10.49 to 30 %). From either link's old numbers or the register's, the width and flow starts pick the same rule
(picks and distances: `baseline_anchoring.md`, `tuning/bull_trout_rearing.md`). On the published network the register's
numbers move the pick from MAD 0.35 m³/s and 10.49 % to the same floor and 13.49 %, nearer the best; the new pick admits
every stream the published rule does, and more. On the older full network the pick moves further from the best. On both
networks it keeps the register's 13.49 %. On the published network neither link's width rule nor the register's is
accepted by the records, since every accepted rule reads flow. So the gradient rests on judgement and link's test, not
on the tuning.

**What this is not.** The published rule stays at 0.35 m³/s and 10.49 % until the next full retune (#491), which starts
from link's `default` at the build it scores, so from 13.49 % on link 0.128.0 or later. It is no finding that bull trout
stop at 13.49 %, and says nothing about spawning, which waits on redd evidence (#33), or nearness to a large river. The
start is not independent of the tuning: the records link read the figure from, and those its test counts, include catches
from visits the tuning scores.
For that reason our own catch records are otherwise left out of the case: catch reads lower above 10.49 %
(`data/bt_rear_use_curve.csv`, #28).

**The rows checked.** #544 read the 19 rows its plan named against their PDFs, bar row 124 (a recorded search), and
added rows 1311 to 1332; every quote stood. #547 added rows 1333 to 1346 from Parkinson and Haas 1996, Ziller 1992,
Isaak et al. 2022 and Al-Chokhachy et al. 2010, read whole, and Ripley et al. 2005, from its abstract. Not had: Rodtka
et al. 2015, whose abstract says nothing of the three values, and Watson and Hillman 1997, known here through others
(rows 99, 106, 1343, 1344).

## Bull trout: what the literature does and does not give

Life history is in `bull_trout_forms.md`, `bull_trout_migration.md`, `bull_trout_redds.md` and
`bull_trout_juveniles.md`; rearing thresholds are above.

- **Spawning gradient.** No review gives a numeric reach-scale maximum; they say "relatively low gradients"
  (McPhail & Baxter 1996). Reach-scale BC data exist:
  - O'Brien 1999 (Duncan system, adfluvial): 1.3, 1.9 and 4 % section averages at reaches with redds;
  - Bustard & Schell 2002 (Morice): all spawning sites in reaches of 1–4 % and wider than 7 m;
  - Cope & Morris 2001 (Wigwam): 0.6–1.0 %.

  Gill 2006's "~1.0–1.5 %" is attributed to McPhail & Baxter, whose text gives no number.
- **Width.** For migratory spawners, 2 m wetted is the lower limit in Hagen et al. 2015 p. 23 (expert); Hagen et al.
  2020 p. 49, the same lead author and so one line of evidence, add that large-bodied migratory spawners have built
  redds in stream sections as small as 2 m wetted, a small share of a population's redds. Isaak 2015 trimmed streams at
  about 1 m wetted, a summer-flow threshold applied to bull trout and cutthroat together.
- **Stream order.** Sources disagree by life history. Williston adfluvial spawning is in 5th- to 6th-order
  streams (Hagen & Weber 2019); the BC management plan says 3rd order and smaller.

## Corrections to earlier readings

Roberge et al. 2002 print a CH juvenile bankfull width of 0.5 m. It is a transcription error: Porter et al. 2000 Table 2
gives 20.2 m.

## Timing

As of #19's search (2026-09-29, not repeated), no source in the store stated exactly any of the six unsourced CH/BT
windows in `data/life_history_timing.csv` (BULK and MORR incubation; BULK BT migration and spawning). The stated pieces,
mostly start dates, are timing evidence rows.

## How a quote is verified

The header of `scripts/0280-literature-verify.R`, and the comments above its token and unit-rescaling code, say how; a
table row's tokens must be adjacent (the header says only "close together"). An earlier string-normalizing version
passed 21 fabricated rows across two review rounds; the #19 archive enumerates what closed it.
