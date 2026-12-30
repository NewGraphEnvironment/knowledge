# Habitat literature: what the sources say about CH and BT thresholds

**Verified:** 2026-12-05, re-read against the 1,304 rows of `data/literature_evidence.csv` (#311; first written
2026-09-30); "Chinook's baselines" 2026-12-05 (#331), link's values in it 2026-12-19 (#462); "Bull trout rearing's baselines" 2026-12-29 (#544, then #547), when the table held 1,346 rows · **Issues:** #19 (this);
input to NewGraphEnvironment/link#284; #331 (chinook's baselines); #462; #544 and #547 (bull trout rearing's) · **Produced by:**
`data/literature_evidence.csv`, gated by `scripts/0280-literature-verify.R`: the 2026-12-01 run
(`scripts/logs/habitat/20261201_literature_verify.csv`) found each of the 1,244 quotes in its PDF (1,237 rows) or, for 7
abstract-only rows, in the Zotero item's abstract and passed the other 60 `none` rows; the 2026-12-05 run
(`20261205_literature_verify.csv`), after #331's corrections, found the same. The chinook section's retune is
`scripts/logs/habitat/20261205_baseline_repick-CH_rear.*` and `20261205_tune_*-ch-*`, bull trout's `20261228_baseline_repick-BT_rear.*` and
`20261228_tune_*-bt-*`. Sources are in the group library's `Fisheries/habitat_modelling` collection (`scripts/0270`)
and the `habitat_modelling` store.

**Scope.** This file's conclusions are about CH and BT, the two species link's parameters first needed sources for.
The evidence table itself has since grown to 17 species codes (CH 297 rows, BT 219, CO 174, ST 163, GR 145, RB 88, WCT 66
and fewer for the rest) and to temperature, flow, depth, velocity, fish length, groundwater, timing and passage
variables. What each of those says is in its own file: `thermal_requirements.md`, `flow_requirements.md`,
`access_gradients.md`, the bull trout, grayling and coho life history files (`bull_trout_forms.md`, `grayling_forms.md`
and `coho_spawning.md` with their siblings), `coho_upper_fraser.md` and the species' `*_tuned.md` files (`README.md` lists them).

The intrinsic-potential models behind several of these sources (Rebellato, Cooney & Holzer, Busch, Agrawal, Woll),
and how each sized streams, are in `ip_models.md` (#29). Their threshold rows here carry a `model_id`.

The table is the record; this file keeps the conclusions someone would otherwise re-derive from it. Every
statement below has a gated row (a verbatim quote found in the cited PDF) or a `none` row saying what was
searched. The gate checks those rows, not this prose: `0280` quote-checks this file's own text only for the files in
its `QUOTED_DEFAULT` list, which does not include it, so a sentence here is as right as its row's note.

## What these thresholds are

The channel-width and gradient thresholds in bcfishpass's `example_newgraph` parameters are ours.
They are the ones the province uses, and they are set on the inclusive side on purpose: they exist
to describe opportunities and navigate to sites for review across many watersheds, not to draw the
edge of habitat. This work tunes them against literature, observations, logic and statistics, and
that tuning is ongoing. A value with no literature source is not wrong for that reason; it has to
be judged by how well it screens.

## Where the modelled values come from

Most CH values in bcfishpass and link trace to one document, Rebellato et al. 2024 (Canadian Wildlife Federation),
Table 1 (p. 6). Tracing each value back through it:

| Parameter (CH) | Model value | What the sources support |
|---|---|---|
| `spawn_gradient_max` | 0.0449 | Rebellato gives 0–3 %, citing Busch 2013 and Cooney & Holzer 2006. Neither says 3 %: Busch scores 4–7 % at 0.05 and 0 above 7 %, and Cooney & Holzer exclude > 5 % (C-8) and rate > 7 % None (Table C-1). Montgomery 1999 puts the Chinook zone at < 1 %. |
| `spawn_channel_width_min` | 4 m | Uncited in Rebellato. There, modelled channel width (Thorley et al. 2021, our model) is "a surrogate for discharge" wherever modelled MAD was unavailable, i.e. outside the Fraser and the Bulkley: a screening device, not a habitat limit. The field measurements that bound it are Woll 2017 Table 16, "Channel size < 4m" = Not Suitable, and Cooney & Holzer, BF < 3.7 m = None. |
| `spawn_mad_min` | 0.46 m³/s | **No source.** Rebellato cites five works; none of them gives a discharge threshold. Bjornn & Reiser and Neuman & Newcombe were read through OCR. |
| `rear_gradient_max` | 0.0549 | Rebellato gives 0–5 %, citing Woll 2017 and Porter 2008. **Neither states 5 %.** Woll 2015 (Mat-Su) rates juvenile CH "No potential" above 5 %. Beamer 2013 found no non-natal juveniles above 6.5 %. |
| `rear_mad_min` | 0.28 m³/s | Agrawal et al. 2005, through Sheer et al. 2009 p. 13: ocean-type fall-run chinook on the northern California coast. Woll 2015 gives 0.5 m³/s for stream-type chinook in the Mat-Su (row 412), which we proposed and link's `default` holds since 0.107.0 (below); 0.28 is still bcfishpass's. |
| `rear_channel_width_min` | 1.5 m | **No source.** Uncited in Rebellato; like the spawning width, it is a discharge surrogate there. |
| `cluster_bridge_*` | 10 km, 5 % | Rebellato p. 7, rearing criterion 4, for CH, coho and steelhead: a design rule with no literature behind it. **Nothing for BT.** |
| `rear_lake_ha_min`, `rear_wetland_ha_min` | — | No source for CH or BT. Rebellato's ≥ 200 ha lake rule is for sockeye; its wetland rule is for coho. |

BT has no cited source anywhere in bcfishpass. Its access value, 25 %, is the provincial default (Norris &
Mount 2016 p. 6), which Porter et al. 2014 say rests on bull trout swimming ability. Sources on where bull trout are
found in steep reaches (Cannings & Ptolemy 1998, up to 30 %; the provincial guidebook, fish seen well above its 20 %
default) were added with #234 and are read in `access_gradients.md`, with Washington's manual, whose 20 % is its
own limit on where bull trout are expected to use. The first two are observations of where bull trout are, not tests
of passage.

## Chinook's baselines: what we proposed, and what the retune shows

*Checked 2026-12-05 (#331), on link v0.106.0 and the published tuning run (`20261103_0838`, link's minimal network);
link's values re-read at its tags v0.106.0 and v0.107.0 on 2026-12-19 (#462).*

**What link holds.** Among its limits for chinook, link's `default` holds six numbers for where it rears and spawns: a
steepest gradient, a narrowest channel and a smallest mean annual discharge (MAD) for each stage. (It also holds a
largest rearing MAD and the near-river exception below, which this check leaves alone.) bcfishpass's own configuration
in link held the same six at v0.106.0; since 0.107.0 it holds five of them, the rearing MAD differing (below). Most of
them trace to Rebellato et al.'s Table 1 (the table above), which cites sources that do not give them.

**What we asked.** Can each number rest on the literature we hold, and does starting the tuning from those numbers change
what it picks? A number's **standing** says what it rests on: `grounded` (a source gives it), `borrowed` (another model
uses it and no source we hold gives it) or `placeholder` (nothing better is known). Its **purpose** says whether it is
meant as a limit on where chinook live (`biological`) or as a screen that keeps the model to likely streams
(`screening`).

**What we proposed** (each a row of `inst/method/baselines.csv`, with every row of `data/literature_evidence.csv` it
rests on):

| stage | number | before link 0.107.0 | baseline | standing | the evidence, for and against |
|---|---|---|---|---|---|
| rearing | gradient max | 5.49 % | 5.49 % | grounded | for: 5 % in the Interior Columbia (row 12) and the Mat-Su (row 40); against: 6.5 % to 10 % in other tables and surveys (rows 45, 37, 401, 57, 50) |
| rearing | channel width min | 1.5 m | 1.5 m | placeholder | no source gives it, so it is a screen (rows 5, 69); against any floor: the smallest interior streams rate highest (row 43) |
| rearing | MAD min | 0.28 m³/s | **0.5 m³/s** | grounded | Woll 2015's stream-type Mat-Su chinook (row 412); 0.28 is an ocean-type California model (rows 118, 120) |
| spawning | gradient max | 4.49 % | 4.49 % | grounded | 1 % to 4 % in Bartz et al.'s capacity model (row 239); 5 % in the Interior Columbia (row 11) |
| spawning | channel width min | 4 m | 4 m | grounded | 4 m in Busch et al. (row 24) and Woll et al. 2017 (row 36); 3.6 m wetted in the Interior Columbia (row 16) |
| spawning | MAD min | 0.46 m³/s | 0.46 m³/s | borrowed | bcfishpass's value, printed in Rebellato's Table 1 (row 117), where none of the five sources it cites gives it; no source gives a spawning MAD minimum |

Only the rearing MAD changed, and link's `default` holds 0.5 m³/s since 0.107.0. Link writes a limit at the upper edge
of its class, so 5 % is held as 5.49 % and 4 % as 4.49 %. The 0.5 m³/s floor is Woll's juvenile summer table: mean
annual flow under 0.5 m³/s rates no rearing potential (row 412; the winter table the same, row 417). Woll's chinook are
nearly all stream-type, spending a year in fresh water; 0.28 m³/s comes from a model of ocean-type fall-run chinook on
the northern California coast. Woll's flows come from a regional regression on drainage area and precipitation, not from
wet's model, so the floor is a value carried from one flow model to another (#137). Where chinook were caught bears on
it too, though no register row cites it: on FDIS visits, after effort, chinook were caught under 0.5 m³/s at 0.14 to
0.61 times the average size class's rate (`chinook_stream_size.md`, #52).

**How the retune judged it.** The tuning scores every rule on a grid by how well it predicts chinook in groups it was
not fitted to (the score; lower is better). The rules the records cannot rank against the best, within one standard
error, are the region, and among them the tuning picks the one fewest parts from its starting rule. So a start never
moves a score or the region: it chooses only among rules the records cannot tell apart. The tuning reads two starts,
link's width rule and the same rule with a MAD floor in place of the width (the flow start), both without the near-river
exception link's `default` carries (a small stream counts as rearing within 1000 m of a large river, its `rear_river_*`
columns): the
tuning's grid counts parts from link's size and gradient alone (`R/tune_grid.R`).

**What it shows.** Retuned from the proposed start (a development run, and the same picks read offline from the saved
table on link's minimal network and on #92's full network), every rule scores as before, and:

| reading | pick from the width start | pick from the flow start, before link 0.107.0 | pick from the flow start, baseline |
|---|---|---|---|
| minimal network (published) | `mad>=0.75\|g<=0.09\|Q3@D1000`, the best | MAD 0.28: 25.7 behind (SE 27.4) | MAD 0.5: 7.6 behind (SE 17.7) |
| #92's full network | `mad>=0.75\|g<=0.11\|Q3@D1000`, the best | MAD 0.28: 24.8 behind (SE 26.9) | MAD 0.5: 6.5 behind (SE 17.5) |

The published pick does not move. The width start is three parts (size, gradient, exception) from every one of the 102
rules in the region, so none is nearer it than another and the tie goes to the best score. The flow start's pick moves
its MAD floor from 0.28 to 0.5 m³/s and sits nearer the best, still one part (the size) from it. Every start sits far
outside the region: the width start 238 behind (SE 95), the flow start on link's MAD floor before 0.107.0 199 (SE 85),
on the baseline's 213 (SE 84). The 102 rules in the region carry MAD floors from 0.1 to 1 m³/s (16 of them at 0.5) and
gradients from 7 % to 30 %, and every one of them carries a near-river exception, which no start holds. So the
literature's floor is one the records admit. It steers the flow start's pick and not the width start's, because link's
`default` sizes rearing by width; a `default` sized by MAD, as link's plan for discharge in every group
(NewGraphEnvironment/link#389) would make it, takes the flow start's place, and its MAD floor would then choose among
the region's rules. A pick from bcfishpass's values was the pick from link's `default` as the run read it, before
0.107.0, since they were the same numbers; bcfishpass's example parameter sets, which are different rules, are scored in
`parameter_sets.md`.

**Spawning, against bcfishpass's known spawning reaches.** The tuning has no spawning response for chinook, so the
spawning numbers are read against #323's scores (`parameter_sets.md`, "Spawning"; the 116 groups all four rule sets can
draw, stream lines). link's `default` spawns on its 4 m width floor, which captures 0.935 of the known spawning lines on
0.184 of the reachable length (score 0.752). The same rule on the 0.46 m³/s MAD scores 0.761, level with it. The best
rule keeps 0.46 m³/s and lifts the gradient to 30 % (0.775, better), but the score is level with `default` up to 11 % and
the known reaches are mapped reaches, not redds, so they do not show chinook spawning above the 7 % the literature
gives. No spawning number changes.

**What this is not.** It is not a change to the published table: link took the 0.5 m³/s floor into `default` in 0.107.0,
from this proposal (NewGraphEnvironment/link#588), and a promotion of the tuning waits on its own decision. It does not
settle the near-river exception's own size (`rear_river_discharge_min` 3 m³/s and `rear_river_channel_width_min` 15 m,
within 1000 m, in link's `default`), which a later piece of #139 takes. And it reports no size-matched use rate beside
the pick: #139 decided (2026-12-03) that the tuning's pick sets link's flow numbers, with link's use rate as a check,
and link's use rates cover bull trout, grayling, kokanee and rainbow, not chinook.

**The rows checked.** Each of the 42 rows a register row cites or names was read against its PDF (#331). Every quote is
verbatim on its page; the fields were corrected in place where they said more or less than the source:
- Woll 2015's chinook rows say stream-type (p. 35), as do its three chinook model-registry rows; its notes place the flow
  regression and the habitat mapping in Appendix B, as the PDF labels it (the main text calls it Appendix A).
- Porter et al. 2008's p. 67 rules (rows 42-44, 101, 108, 468-478) were fitted on the Interior Freshwater Ecoregion's FDIS data,
  not the Thompson's alone (pp. 15-16).
- Partridge & Platts' widths (rows 52, 53) are an average and a share, not limits; Gregersen's 2 % (row 47) is Tabor and
  Moore's central tendency in Lake Washington tributaries; Gregersen's 3.5 % (row 46) is the steepest reach sampled.
- Busch et al.'s 7 % (row 23) is about chinook generally; Montgomery's chinook zone (row 28) is almost all under 1 % and
  wholly under 3 %; Sheer's Bartz table (rows 237, 239) gives equations for three classes only; Cooney & Holzer's 3.8 m
  bankfull is steelhead's (row 58); and smaller fixes on rows 12, 57, 117 and 120.

## Bull trout rearing's baselines: what we propose, and what the retune shows

*Checked 2026-12-28 (#544), on link v0.117.1 and the published tuning run (`20261103_0838`, link's minimal network); seven more
sources sought 2026-12-29 (#547), which moved no value.*

**What link holds.** For where bull trout rear, link's `default` holds three numbers: streams no steeper than 10.49 %, at
least 1.5 m wide, and, where a group is sized by flow, with a mean annual discharge (MAD) of at least 0.021 m³/s. The
tuning starts from these numbers, and on the network we publish from, that start chose two parts of the published rule
(`baseline_anchoring.md`).

**What we asked.** Can each number rest on the literature, and does starting from better ones change what the tuning
picks? Standing and purpose mean what they do for chinook, above.

**What we propose** (each a row of `inst/method/baselines.csv`):

| number | link's | baseline | standing | the evidence, for and against |
|---|---|---|---|---|
| gradient max | 10.49 % | **15 %** | grounded | for: Isaak et al. cut their stream network at 15 % (row 95), and bull trout were found to 14.5 % in the Morice (row 190), 15.6 % in Montana (row 1312) and about 16 % in Idaho (row 1316); against, lower: two papers read Idaho's bull trout as rare or absent above 10 % (rows 1321, 1330), a fitted curve from the Northwest Territories nears zero at 10 % (row 1332), link's held-out test in BC, on bull trout and Dolly Varden together, did not take the step from 13.49 to 14.49 %, about 95 % of Isaak's juvenile sites are at 12 % or less (row 487), and adfluvial production in the Arrow Lakes tributaries is put at 7 % or less (row 1323); against, higher: 20 % in Washington's manual (row 1324) and sightings to 30 % (rows 98, 99, 1156) |
| channel width min | 1.5 m | 1.5 m | placeholder | bull trout were not found under 2 m wetted in Idaho's Boise basin (rows 105, 1317, 1319) and were less likely there in Montana (row 1315), but were found from 1.0 m in Montana and at 1.5 m near the Boise basin (rows 1314, 1320); the narrowest channel among 33 rearing sites in the Morice was 1.5 m (row 1311) |
| MAD min | 0.021 m³/s | 0.021 m³/s | placeholder | no source gives one (row 124); it is link's width floor restated as flow |

**Gradient.** link records no source for 10.49 %. The nearest is 10 %, which link's habit would write as 10.49 %: two papers
read two Idaho studies as bull trout rare or absent above it (rows 1321, 1330). Neither study states a limit. The
earlier plots no bull trout in its six reaches steeper than 10 % (row 1318); the later, which adds 35 patches to the earlier
one's 46, plots them in six reaches from about 11 to 16 % (row 1316). Isaak et al. left out reaches steeper than 15 % because under 1 % of
the species occurrences in their fish database were steeper (row 95). It is a line drawn to keep nearly every record, not a
test of where young bull trout stop: their own figure puts about 2 % of juvenile bull trout sites above it (row 487). They kept
the cut in 2022, on patches from the same network (row 1336), so it is the same evidence, not a second source. Their 2022 model has
occupancy falling as a patch steepens, but not to near zero at a mean slope of 10 % (row 1338).

Studies that compared reaches with and without bull trout do not agree. Steeper reaches held them less often in Montana's
Bitterroot streams, in Glacier National Park and in Alberta's Kakwa River (rows 1313, 1325, 1345). Gradient made no difference in the
two Boise basin papers (rows 1316, 1318), nor at 56 tributary sites in BC, on the North Thompson and two rivers above Williston
Reservoir, where temperature did (row 1333); those sites were picked as good bull trout habitat, so the test is a weak one. A 2010 review
lists five such studies, three of them among those above. The two it adds split the same way: fewer on steeper reaches in Watson and
Hillman's three-state survey, no relation in the other (row 1343). The review's own field data, on reaches averaging about 2 %, say
nothing about a steep limit (row 1341). In one Northwest Territories watershed, juvenile occupancy
peaked near 5 % and fell to near zero at 10 % (row 1332), though its author says the models did poorly at 8 to 10 %, and a later
model of the same watershed did not keep gradient (row 1327).

link's own test on eight groups held out from its calibration reads both ways (its `research/habitat_scoring.md`, step 5).
It counts bull trout and Dolly Varden records together, at any life stage. The two turned up in the streams added from 10.49
to 13.49 % at 0.60 to 0.71 of their rate in link's rearing habitat, above the test's bar of 0.5, but between 13.49 and 14.49 %
there were 8 records where about 25 were expected. Two of the groups are on the Babine, where the records are nearly all
Dolly Varden; without them the first two steps read 0.49 and 0.40, under the bar
(recomputed here from link's `bands.csv`). So for the two species together it
supports going past 10.49 % and stops short of 15 %, and for bull trout alone it does not settle either.

One of the steep sightings is uncertain: the 22.5 % (row 98) was read from map profiles of four Oregon streams, and the study
that drew them gives several figures. By eye it classed the sections with bull trout at 2 to 5 %, it puts the headwaters at 5 to 20 %,
and its elevations work out to a mean of 6 to 9 % over the bull trout water (row 1335).

We propose 15 % because bull trout were found between 10 and 16 % in the Morice, Montana and Idaho, so a 10 % limit would
leave out streams they use. The case for 10 % is that few are found above it. The owner weighed the 10 % reading of the
Idaho studies and kept 15 % (2026-12-28); the Northwest Territories curve and link's test were read after that.

**Size.** The sources of the 2 m figure measure the wetted stream, and link's width is the modelled channel, which is wider.
So 2 m wetted does not translate to a channel width, and we leave 1.5 m as the placeholder it was. The Morice record says
bull trout reared in a channel 1.5 m wide, not that they stop there. Porter et al.'s BC model rates channels under about 3 m
bankfull low, not empty (rows 108, 474). In the Kakwa bull trout were present more often in wider
streams and less abundant in them (row 1346). Presence was not related to width at the 56 BC sites, but the widths are not given, so
that says nothing of how narrow a stream can be (row 1334). For flow, the nearest thing to a limit is Isaak et al.'s summer flow of 0.0057 m³/s (rows 122, 1339), which is not a MAD.

**What it shows.** Changing the start changes no score. It chooses only among the rules the records cannot tell apart
(on the published network 241 of them, all sized by MAD, with gradients from 10.49 % to 30 %). Lower is better; "behind" is the distance from the best
score:

| reading | pick from link's numbers | pick from the proposed ones | best rule a pick may be |
|---|---|---|---|
| minimal network (published) | `mad>=0.35\|g<=0.1049\|none`, 65.3 behind (SE 73.7) | `mad>=0.15\|g<=0.15\|none`, 30.6 behind (SE 42.3) | `mad>=0.1\|g<=0.2\|none`, 0.7 behind |
| #92's full network | `mad>=0.1\|g<=0.3\|none`, 0.6 behind (SE 9.9) | `mad>=0.15\|g<=0.15\|none`, 39.8 behind (SE 43.2) | `mad>=0.1\|g<=0.3\|none`, 0.6 behind |

The width start and the flow start pick the same rule each time. On the network we publish from, the pick moves nearer the
best rule: a steeper limit and a lower flow floor, so it admits every stream the published rule does, and more. On the older
full network it moves further from the best. The start still chooses: on both networks the pick keeps the 15 % it began with.
On the published network it had kept the 10.49 % before. There neither start is among the rules the records accept (link's is 224.9
behind, SE 77.4; the proposed one 236.9, SE 81.9), because both size streams by width and every accepted rule reads flow. So the case for 15 % is the literature's,
not the tuning's.

**What this is not.** The published rule does not change. It stays at 0.35 m³/s and 10.49 % until the next full retune
(#491), which starts from 15 % only if link's build holds it first. It is not a finding that bull trout stop at 15 %. It says
nothing about spawning, which waits on redd evidence (#33), or about nearness to a large river. Where our own records caught bull trout is left
out of the case, because the tuning scores the same visits: catch reads lower above 10.49 % (`data/bt_rear_use_curve.csv`,
#28). Some of the records in link's test come from the same visits, so it is reported here and is not a source of the baseline.

**The rows checked.** The 19 rows the plan named were read against their PDFs, bar row 124, which
records a search and has none. Every quote stands. Notes or fields that said
more or less than their source, or that the new reading outdated, were corrected in place (rows 95, 99, 105, 106, 122, 124,
482, 487 and, beside them, 486). Rows 1311 to 1332 are new, from three papers filed for this (Rich et al. 2003, Dunham and Rieman 1999,
Rieman and McIntyre 1995) and six sources already held. Rows 1333 to 1346 are #547's: Parkinson and Haas 1996, Ziller 1992, Isaak et
al. 2022 and Al-Chokhachy et al. 2010, read whole, and Ripley et al. 2005, from its abstract. Rodtka et al. 2015's abstract says nothing of the three
values, and the paper was not had. Nor was Watson and Hillman 1997, whose abstract could not be filed; it is known here through Trotter
(row 99), the 2010 review (rows 1343, 1344) and Dunham and Chandler, who list it for the 2 m belief (row 106).

## Bull trout: what the literature does and does not give

Bull trout's life history, quoted from the `bull_trout` store, is in `bull_trout_forms.md` (forms and listed units),
`bull_trout_migration.md` (spawning runs and temperature), `bull_trout_redds.md` (redd sites and eggs) and
`bull_trout_juveniles.md` (fry and juveniles); this section holds the habitat thresholds.

- **Spawning gradient.** No review gives a numeric reach-scale maximum; they say "relatively low gradients"
  (McPhail & Baxter 1996). Reach-scale BC data does exist:
  - O'Brien 1999 (Duncan system, adfluvial): 1.3, 1.9 and 4 % section averages at reaches with redds;
  - Bustard & Schell 2002 (Morice): all spawning sites in reaches of 1–4 % and wider than 7 m;
  - Cope & Morris 2001 (Wigwam): 0.6–1.0 %.

  Gill 2006's "~1.0–1.5 %" is attributed to McPhail & Baxter, whose text gives no number.
- **Rearing gradient.** Morice rearing sites span 1–14.5 % (mean 3.2 %, n = 33; Bustard & Schell). Isaak 2015
  trimmed natal habitat at 15 %, with < 1 % of occurrences above it. Bitterroot streams with bull trout span 1–15.6 % (Rich
  2003). Porter 2008 found BT CPUE highest in steeper streams. At 56 BC sites, picked as good bull trout habitat, presence followed
  temperature, not gradient or width (Parkinson & Haas 1996).
- **Width.** "< 2 m wetted" is the lower limit in two independent lines: Hagen et al. 2015 p. 23 (expert, migratory
  spawners) and Dunham & Chandler 2001 (any bull trout, relaying Dunham & Rieman 1999). Hagen et al. 2020 p. 49 add that large-bodied
  migratory spawners have built redds in stream sections as small as 2 m wetted, a small share of a population's redds. Isaak 2015
  trimmed streams at about 1 m wetted, a summer-flow threshold applied to bull trout and cutthroat together.
- **Stream order.** Sources disagree by life history. Williston adfluvial spawning is in 5th- to 6th-order
  streams (Hagen & Weber 2019); the BC management plan says 3rd order and smaller.

## Corrections to earlier readings

- Roberge et al. 2002 print a CH juvenile bankfull width of 0.5 m. It is a transcription error: Porter et al. 2000
  Table 2 gives 20.2 m.
- Page corrections to link#284's review:
  - Cooney & Holzer's > 5 % exclusion is on C-8, not C-7;
  - Hagen 2015's 2 m sentence is on p. 23, not 22;
  - Hagen 2020's footnote 9 is on p. 31, not 30;
  - Trotter 2000's last-fish values are on p. 10, not 9.

## Timing

None of the six unsourced CH/BT windows in `data/life_history_timing.csv` (BULK and MORR incubation; BULK BT
migration and spawning) is stated exactly by any source in the store. The pieces that are stated, mostly start
dates, are timing rows in the evidence table. The BULK coho migration row's key was a truncation of
`officeofthewetsuweten2013WetsuwetenTitle`, which p. 24 supports ("early to mid-August").

## How a quote is verified

Quote and page are compared as exact token sequences: a number as written, a word, or any other single
character. Normalization is typography only (quote marks, dashes, invisible characters, ligatures, case). Details:
- A quote may not stop inside a number or a range.
- Table rows are matched as adjacent tokens on the `-layout` text.
- A scan with no text layer is OCR'd with `ocrmypdf`, and there is no fuzzy match.
- Every value must be stated by its own quote, with only the unit rescalings a unit can carry.

An earlier string-normalizing version passed 21 fabricated rows across two review rounds. See the #19 archive for
the enumeration that closed it.
