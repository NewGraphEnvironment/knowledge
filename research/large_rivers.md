# Large rivers: where young chinook, coho, steelhead, westslope cutthroat and bull trout are caught

**Verified:** 2026-12-30 · **Issues:** #549 (chinook, coho and steelhead), #564 (westslope cutthroat and bull trout), #301 (the
review map they inform), #491 (the next retune), and `link`'s flow-limit issue (NewGraphEnvironment/link#690), where three
limits were cleared · **Produced by:** `data-raw/large_river_use.R` → `data/large_river_use.csv` and the log
`scripts/logs/habitat/20261230_large_river_use.txt`; `data-raw/large_river_records.R` → the log
`scripts/logs/habitat/20261230_large_river_records.txt`. The first reads the published evidence build, the second the
database's fish observations

**The answer.** `link`'s tuned build left chinook rearing out of streams above 100 m³/s mean annual discharge (MAD), coho
above 40 and steelhead above 60, until the three limits were cleared in link 0.120.0 (2026-12-28). The records support that for
chinook and coho: their young were caught above the limit on 9 and 15 rivers, and no comparison shows clearly less use
of those rivers than of smaller ones. Our electrofishing records cannot say for steelhead. Two reports on
the Bulkley and Morice rivers can, for those rivers: young steelhead rear in both main stems.

Westslope cutthroat and bull trout were asked about later, for the rivers the review map draws. **Young cutthroat were caught on the
Elk River at four places where it carries 45 to 55 m³/s,** one of them the pond above Elko Dam. That contradicts, on one river, the
limit of 40 m³/s `link` still holds them to outside the review map; other rivers hardly test it. Bull trout have no limit. Fish in
their first year were caught on the Elk where it carries 32 to 45 m³/s, and a few of 70 to 132 mm on the Pine, but reports say the
young rear mostly in smaller streams.

| species | limit (m³/s) | visits above it | caught on | rivers, groups with a catch | do the records support having cleared the limit? |
|---|---:|---:|---:|---|---|
| chinook | 100 | 172 | 61 (35 %) | 9 rivers, 8 groups | yes |
| coho | 40 | 224 | 95 (42 %) | 15 rivers, 13 groups | yes |
| steelhead | 60 | 177 | 0 | none | our visits do not say; reports say yes for the Bulkley and Morice |
| westslope cutthroat | 40 | 99 | 9 (9 %) | 1 river, 1 group | not cleared: contradicted on the Elk River, hardly tested elsewhere |
| bull trout | none | 173 above 100 | 45 (26 %) | 3 rivers, 4 groups; 43 of the 45 on the Iskut | there is no limit |

Visits are to unregulated rivers: no reservoir and no upstream regulation of 10 % or more is recorded for them. A river is
one Atlas stream line, so the Fraser in two watershed groups is one river.

**What this is not.** It is not a finding that the whole channel of a large river is rearing habitat. Electrofishing
samples the margins, so a catch shows use of the margin. It does not change any published threshold, pick or grade.

## Where the limits come from

The first three are the upper ends of ranges in one table of one report (Rebellato et al. 2024, Table 1, p. 6;
`data/literature_evidence.csv` rows 119, 333 and 341). Chinook's cites Agrawal et al. 2005, whose discharge curve is a
figure with no value stated in the text; coho's and steelhead's name no origin. None came from fish records of ours, and
the tuning never scored one.

Cutthroat's 40 m³/s has no row in our evidence table. `link` took it from bcfishpass's example parameter file, and we do not know
what it rests on there. At link 0.121.0 it stands in `default` and `default_tuned`, and is open only in `default_tuned_review`, which
the review map draws. Bull trout's rearing has no upper flow in any of the three.

## What was counted

An electrofishing visit counts when it is in the species' range with no natural barrier below it, was on a stream or a river
(not a lake or wetland), and fished 10 to 10,000 m². A visit that did not catch the species but caught a fish nobody could
identify is left out. That is the population the published rules were tuned on, with one change: visits on rivers wide enough
to be mapped as polygons are kept. The tuning leaves those out, and every unregulated visit above a limit is on one. So **no
published rule was ever scored on an unregulated river above these limits**: the tuning's own population holds none for any
of the four species with a limit, and none for bull trout above 100 m³/s.

MAD is modelled natural flow. Below a large dam it is not the flow the fish meet, so visits to regulated rivers are counted
apart (last section) and take no part in the answer.

## What the visits show

Share of visits that caught the species, by river size:

| river size (m³/s) | chinook | river size (m³/s) | coho | river size (m³/s) | steelhead |
|---|---:|---|---:|---|---:|
| up to 1 | 3.0 % of 6,556 | up to 1 | 17.8 % of 5,001 | up to 1 | 0.4 % of 4,501 |
| 1–10 | 7.1 % of 1,628 | 1–10 | 28.4 % of 1,512 | 1–10 | 4.3 % of 1,497 |
| 10–30 | 8.8 % of 454 | 10–30 | 31.1 % of 440 | 10–30 | 3.2 % of 464 |
| 30–100 | 10.0 % of 150 | 30–40 | 46.0 % of 87 | 30–60 | 14.8 % of 128 |
| **100–200** | 16.2 % of 68 | **40–80** | 55.4 % of 56 | **60–120** | 0 of 15 |
| **over 200** | 48.1 % of 104 | **over 80** | 38.1 % of 168 | **over 120** | 0 of 162 |

Classes in bold are above the limit. These shares mix river size with where and how crews fished, which the next table
separates.

**Comparing like with like.** A group with many chinook raises the share of whatever river sizes were fished there, and a
visit that fished more ground catches more. So each comparison below is made within watershed groups that hold visits on both
sides of the limit, and allows for the area fished, the data set and the period. A ratio of 1 means the species was caught
at the same rate above the limit as below it; 2 means twice the rate. The interval comes from redrawing the rivers 200
times, because many visits to one river are one river's evidence.

| catch rate above the limit, against below it | chinook | coho |
|---|---:|---:|
| every visit | 1.6 (0.76 to 35) | 1.1 (0.65 to 2.5) |
| visits on mapped river polygons only | 1.6 (0.75 to 13) | 0.97 (0.58 to 2.9) |
| without the Lower Iskut | 4.2 (0.91 to 41) | 1.3 (0.59 to 3.7) |
| without the Kitlope | 1.8 (0.73 to 36) | 1.7 (0.90 to 3.3) |

- **No reading shows clearly less use above the limit.** Every interval holds 1. In the first row the lower ends say that a
  rate a quarter lower for chinook, or a third lower for coho, cannot be ruled out; the limits stood for a rate of zero.
- **The upper ends are wide** because few rivers inform them: 13 above chinook's limit and 20 above coho's.
- **The second row is the closest comparison:** large river margins against smaller rivers' margins.
- **Class by class against 10–30 m³/s,** over every group, the answer is the same but less certain. Coho at 40–80 m³/s were
  caught at 3.8 times the rate (1.2 to 8.3) and over 80 at 0.85 times (0.40 to 5.2). Chinook at 100–200 m³/s were caught at
  0.74 times the rate (0.17 to 42) and over 200 at 1.2 times (0.24 with no upper end), on 8 and 5 rivers, which says nearly
  nothing.

**The fish were young.** Of the 550 chinook measured above the limit, 457 were under 70 mm and the longest was 98 mm. Of the
1,545 coho, 1,386 were under 70 mm and the longest was 123 mm. Fish were measured one by one on 18 of the 61 visits with
chinook and 39 of the 95 with coho. Crews also recorded an age on 11 of the chinook visits, none over 1+, and on 29 of the
coho visits, none over 2+.

**Most of the visits are in two groups.** For chinook and for coho the Iskut River in the Lower Iskut holds 83, and the
Kitlope and Tezwa rivers in the Kitlope hold 50 and 51. The rest are spread thinly, but they show the same: outside those two
groups chinook were caught on 19 of 39 visits, on 6 rivers, and coho on 44 of 90, on 12.

## Steelhead: why no catch is not an absence

How the counts would be read was set before any ratio was fitted, though after the counts above each limit were known. To
support clearing a limit, a species had to be caught above it on 10 visits, 5 rivers and 3 groups, mostly as young fish:
chinook and coho were. To speak against clearing it, there had to be 30 visits without a catch in 3 groups where the species
could have been recorded. Steelhead meet neither.

- **One group could have shown them.** Of the 13 groups with visits above 60 m³/s, only the Lower Iskut caught steelhead at
  any river size, and there on 2 of its 40 visits at or below 60 m³/s. Its 78 visits above the limit are all on one river, and 16
  more there are left out because a fish was caught that nobody identified.
- **Crews may have written rainbow trout.** Steelhead and rainbow trout are one species and their young look alike. Rainbow
  trout were caught on 35 of the 177 visits, most of those measured under 70 mm.

## The Bulkley and Morice rivers

The review map draws these two, and our visits hardly touch them: one is on either river above 40 m³/s, with no fished area
and no catch. The Bulkley carries 112 to 188 m³/s along the 165 km below the Morice's mouth, above all three limits. The
Morice carries 67 to 98 m³/s from Morice Lake to its mouth, above coho's and steelhead's but not chinook's. The fish
submission workbooks this repo reads cover neither river.

**Two reports describe young chinook and steelhead rearing in both main stems, and coho in the Morice's side channels**
(found by searching the report stores `coho`, `flow`, `temperature`, `bull_trout` and `habitat_modelling` for the two
rivers):

- **Chinook.** "Chinook fry rearing occurs almost exclusively in the Nanika, Morice and Bulkley rivers."
  (bustard_schell2002ConservingMorice, p. 32). For the Bulkley from the Telkwa River up to Walcott: "The edge areas along the
  Bulkley River may be the best habitats for chinook, supporting the highest juvenile densities during low escapement years."
  (bustard_schell2002ConservingMorice, p. 37)
- **Steelhead.** "Steelhead parr were found throughout mainstem and side channel habitats" (bustard_schell2002ConservingMorice,
  p. 73) of the Morice. Boat electrofishing in the fall of 1982 found that "the mainstem Bulkley River was utilized
  extensively by larger steelhead parr compared to the upper Morice" (bustard_schell2002ConservingMorice, p. 73). A second
  report gives "up to 200 parr/km in the lower Bulkley River, 83 parr/km in the Kispiox River, and 4 to 10 parr/km in the
  Morice River" (gottesfeld_rabnett2007SkeenaFish, p. 95).
- **Coho.** "Most of the coho rearing in the Morice River was estimated to occur in the extensive side channel section
  extending from Gosnell Creek down to Fenton Creek." (bustard_schell2002ConservingMorice, p. 49). The report calls these
  estimates rough, and puts most of the watershed's coho rearing in the tributaries. For the Bulkley the report
  only infers it: coho fry from the Morice "disperse downstream and probably rear in the Bulkley River"
  (bustard_schell2002ConservingMorice, p. 49).

The surveys behind these statements run from the 1970s to about 2000. The second report cites the first and several of the same
surveys, so the two are not independent findings.

**The Province's fish observations do not settle steelhead either.** In 1999 a survey for juvenile steelhead worked 29 places on
the Bulkley above the limits. It recorded rainbow trout at 28 of them, chinook at 29, coho at 14 and steelhead at none.
Elsewhere, mostly around the Sustut River, it recorded steelhead at 3 of its 32 places. It gives no life stage on the Bulkley.
The first report draws on the same survey. The 11 records of steelhead fry at the Morice's mouth (1983 to 1988) are releases of
stocked fish, so they say nothing about where young steelhead rear.

## Westslope cutthroat: the Elk River

The review map draws cutthroat in the Elk River group alone, in the southeast of the province. The Elk carries more than 40 m³/s over
85 km of its channel, from near Sparwood down past Fernie to Lake Koocanusa. What visits to the group's larger rivers caught, every
visit the export places there and how many of them the counts on this page use:

| river (m³/s) | visits | of them counted | caught cutthroat | fish measured | under 70 mm | 70–149 mm | longer |
|---|---:|---:|---:|---:|---:|---:|---:|
| **Elk (over 40)** | 38 | 28 | 10 | 20 | 6 | 13 | 1 |
| Elk (32–34) | 2 | 2 | 1 | 2 | 1 | 1 | 0 |
| Elk (10–30) | 16 | 10 | 10 | 47 | 26 | 19 | 2 |
| Fording (10) | 4 | 4 | 4 | 32 | 6 | 23 | 3 |
| Wigwam (over 10) | 8 | 7 | 5 | 18 | 11 | 7 | 0 |
| Flathead (over 10) | 5 | 0 | 0 | | | | |
| an unnamed line (over 10) | 1 | 0 | 0 | | | | |

A visit is not counted mostly because no usable fished area was recorded: it cannot give a rate, but a catch on one is still a catch. Of the
10 catches above 40 m³/s, 9 are counted. One more visit there, in July 2007, recorded cutthroat without saying which species. Nine of the
table's visits, six of them on the Elk and none with a cutthroat measured, carry no flow of their own and are placed by where on the river they are.

- **Nearly all the fish measured above 40 m³/s were young.** 19 of the 20 were 109 mm or shorter. In the Wigwam, which joins the lower
  Elk, the few cutthroat aged two and three averaged 136.5 and 184 mm (cope_morris2001WigwamRiver, p. 14).
- **Most of the 28 counted visits are in one pond.** 21 are about 24 km above the mouth, in the kilometre above Elko Dam, and caught
  cutthroat 5 times. The dam "impounds approximately a kilometer of the Elk River above its falls" (hagen2008Impactsdam, p. 33).
- **On the open river the evidence is 7 counted visits, 4 with cutthroat,** at three places about 27, 51 and 90 km up. Young fish were
  measured at all three.
- **One report found them in a side channel, another gives the main stem to adults.** In 2019 a side channel near Fernie was "holding an
  estimated 200+ juvenile Westslope cutthroat trout and mountain whitefish" (elkriveralliance2020ElkRiver, p. 55). A study of the upper
  Fording describes "tributaries, side-channels and headwater habitats that serve as juvenile nurseries and mainstem river habitats
  that serve as adult rearing and over-wintering habitats" (cope_etal2016UpperFording, p. 211), and says that similar patterns have been
  found in the Elk.
- **The Province's records add mostly to the pond.** They name young cutthroat 15 times above 40 m³/s, from 2007 to 2020. 11 are from
  salvages in the pond, when crews move fish out of a work site: 3 of those are catches counted above, and the 4 of 2020 look like one
  salvage filed twice. Of the other 4, 3 are visits already in the table and one, from July 2007, gives no species. Four of the nine
  counted catches were themselves made on salvages, three of them in the pond.

**Other rivers above 40 m³/s hardly test it.** Cutthroat were caught on none of the other 71 visits. 51 of those are on the Slocan,
Duncan, Lardeau and Illecillewaet, in three groups where no counted visit caught cutthroat below a natural barrier. Two visits there left
out for lying more than 200 m from their stream did, one of them 10 fish of 35 to 50 mm on a side channel near the Duncan. 11 are on the Kettle,
in a group where cutthroat were caught on only 4 of 206 visits to smaller streams. The other 9 are on the Kootenay, in two groups where
they were caught on 106 of 267, so those visits could have shown them and did not. Another 17 there have no fished area, and caught none.

**What that says of the limit.** The test set for the first three species asked for catches on 10 visits, 5 rivers and 3 groups before
the records support clearing a limit. Cutthroat, with 9 visits on one river, do not meet it. Read to the letter, that test would even
count the records as speaking against, because 39 visits in 4 groups that hold cutthroat caught none. We do not read it that way: 19 of
the 39 are on the Elk, where a third of the visits did catch them. The limit says no rearing at all above 40 m³/s, and the Elk
contradicts it.

## Bull trout: the map's large rivers

The map draws bull trout in all five of its groups. By river, every visit the export places on one carrying more than 10 m³/s, and how
many of them the counts on this page use:

| river | group | visits | of them counted | caught bull trout | fish measured | under 70 mm | 70–149 mm | longer |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| **Elk** | Elk River | 56 | 40 | 10 | 21 | 11 | 1 | 9 |
| Fording | Elk River | 4 | 4 | 2 | 14 | 9 | 3 | 2 |
| Wigwam | Elk River | 8 | 7 | 7 | 200 | 170 | 28 | 2 |
| Flathead | Elk River | 5 | 0 | 1 | 0 | | | |
| **Pine** | Pine | 81 | 34 | 20 | 23 | 0 | 7 | 16 |
| Sukunka | Pine | 10 | 2 | 2 | 5 | 0 | 0 | 5 |
| Burnt | Pine | 1 | 0 | 1 | 5 | 0 | 5 | 0 |
| Murray | Pine | 1 | 0 | 1 | 1 | 0 | 0 | 1 |
| Bulkley, above the Morice | Bulkley | 6 | 1 | 0 | | | | |
| **Morice** | Morice | 1 | 0 | 0 | | | | |
| **Bridge,** mostly regulated | Seton | 169 | 115 | 18 | 36 | 14 | 7 | 15 |
| Seton, mostly regulated | Seton | 26 | 8 | 2 | 0 | | | |
| Cayoosh Creek | Seton | 1 | 0 | 0 | | | | |
| **Fraser,** regulated | Seton | 1 | 0 | 0 | | | | |
| four visits to unnamed lines | Elk River, Seton | 4 | 0 | 0 | | | | |

Two visits to the Nanika, in the Morice group, are not in the table, because no counted or kept visit there gives a flow to use. The river
carries about 30 m³/s, and each visit caught three char recorded as bull trout or Dolly Varden, of 49 to 185 mm. There is no visit at all to the Bulkley below the
Morice's mouth.

- **Some of the Elk's were in their first year.** By the end of their first summer "most populations reach a mean size of about
  60-70 mm" (mcphail_baxter1996reviewbull, p. 15). On two visits in 2010, about 90 and 108 km above the mouth, where the river carries 45
  and 32 m³/s, 9 of the 10 fish measured were under 70 mm. In the pond above Elko Dam 21 counted visits caught bull trout once, and the five
  measured were 282 mm or longer.
- **The Pine holds bull trout, few of them measured as young.** They were caught on 20 of its 81 visits, 18 of the 20 on visits with no
  usable area. Of the 23 fish measured 7 were 70 to 132 mm, and the rest 266 mm or longer.
- **On the Bridge the flow is not the one shown.** Dams hold it back, and the model gives the natural flow. The 14 fish under 70 mm
  were caught in a channel of that size, at a flow the model does not know.
- **Reports put the young mostly in smaller streams.** "Typically, juvenile bull trout rear in small streams for at least two years (and
  often longer) before migrating to mainstem rivers and their larger tributaries." (mcphail_baxter1996reviewbull, p. 13). In the Morice
  watershed they were found "in low densities in stream sections below bull trout spawning areas in Morice tributaries"
  (bustard_schell2002ConservingMorice, p. 105). Of the Elk near Lake Koocanusa: "The lower Elk River is likely not an important spawning and
  rearing stream for bull trout, given its size and proximity to the reservoir" (hagen2008Impactsdam, p. 33).
- **The Province's records do not say.** They hold bull trout on all four main stems read, the Elk, Pine, Bulkley and Morice, and
  not one gives a life stage.

**On unregulated rivers across the province, the catches on the largest are nearly all on one river.** Share of visits that caught bull trout, by river
size: 8.4 % of 10,153 up to 1 m³/s, 27.8 % of 2,486 at 1–10, 17.5 % of 481 at 10–30, 18.6 % of 371 at 30–100, 2 of 57 at 100–200 and 43 of
116 above 200. As in the tuning, a catch counts Dolly Varden, or a char recorded as either, where `link` pools them with bull trout. That
matters only on small streams: 270 of the 855 catches up to 1 m³/s recorded no bull trout, and none above 100 m³/s. All 43 above 200 m³/s
are on the Iskut. Of the 45 visits above 100 m³/s that caught bull trout, one measured a fish (77 mm). So the records show bull trout
along the Iskut's margins, not what they do on large rivers in general, and we give no ratio.

**How this was read, and searched.** These counts were known before it was written down how they would be read, as for the first three
species. For both species the report stores `westslope_cutthroat`, `bull_trout`, `habitat_modelling`, `pine` and `fraser` were searched, by
question and by scanning for passages that name the Elk, Pine, Bulkley, Morice, Fraser or Bridge river with one of the species and a young
stage. We found nothing there on young of either species in the main stems of the Pine, Fraser or Bridge.

## What we recommend

- **Chinook: leave the limit cleared.** The map can say that young chinook are caught on rivers above 100 m³/s, along the
  margins.
- **Coho: leave the limit cleared.** The map can say the same above 40 m³/s, and that on the Morice coho are reported mostly
  in side channels, so the line drawn along the main channel stands for the river, not for where in it they are.
- **Steelhead: leave the limit cleared; on the Bulkley and Morice the reports support it.** On other large rivers the map
  should say that our records neither support nor oppose rearing there.
- **Westslope cutthroat: the 40 m³/s limit is contradicted on the Elk River and hardly tested elsewhere.** Whether to open it is `link`'s
  decision. The map can say that young cutthroat are caught along the margins of the Elk River where it carries 45 to 55 m³/s, at four
  places, one of them the pond above Elko Dam, and that our records hardly test other rivers that size.
- **Bull trout: no limit to judge.** The map can say that bull trout in their first year have been caught on the Elk River where it carries
  32 to 45 m³/s, that a few of 70 to 132 mm have been caught on the Pine, that reports put most of the young in smaller streams, and that
  our records hold one visit each to the Morice and the Fraser in the Seton group and none to the lower Bulkley.
- **At the next retune, an upper limit cannot be scored as the tuning stands.** Three things are in the way. The tuning
  leaves out rivers mapped as polygons, which is every unregulated visit above the limits. Its rules have a lower size limit
  and no upper one. And steelhead have no catch on an unregulated river above 60 m³/s to score. The first two can be changed
  for chinook and coho, whose limit would then rest largely on the Iskut and the Kitlope. Cutthroat's would rest on the Elk
  alone.

## Limits

- **Margins, not channels.** Nothing here measures the middle of a large river.
- **A catch rate, not a count of fish.** A visit that caught one chinook and one that caught fifty count the same.
- **Regulated rivers are out of the answer.** Above the limits they hold 673 chinook visits (537 with a catch, 486 of them
  from one year on the Nechako River), 575 coho visits (185) and 223 steelhead visits (105, all on the Bridge River below its
  dam). They show young of all three species living in channels of that size, at a flow the model does not know. Above 40
  m³/s they hold 693 cutthroat visits, none with a catch, and above 100 m³/s 1,479 bull trout visits, 210 with
  a catch, 160 of those on the Columbia River in the Revelstoke group. Of the 661 bull trout measured on them 627 were 150 mm or longer,
  and the 14 under 70 mm were all on the Bridge.
- **The Elk is counted as unregulated.** The dam records behind that flag record no reservoir at Elko Dam, but the 21 counted visits just above
  it are to a pond.
- **Visits to unregulated rivers with no fished area are left out:** 24 above chinook's limit, 46 above coho's and 40 above steelhead's. They
  caught chinook 9 times, coho 18 times and steelhead never, so leaving them out hides nothing. For cutthroat it is 24
  visits, one of them a catch on the Elk, and for bull trout above 100 m³/s 35, with 3 catches.
- **Visits with neither a fished area nor a fishing time are in no count here.** They were dropped when the evidence was built, for every
  species. The two river tables of the map's groups hold them, bar the two on the Nanika, on the flow of the nearest visit that was kept.
- **203 more visits to the Kettle above 40 m³/s are left out for their area.** All are of 2010, caught no cutthroat and
  record an area of 1 m², which reads as a point sample or a placeholder. Counted, they would make cutthroat 9 of 302.
- **Visits without the species but with an unidentified fish are left out,** since the fish could have been the species: on
  unregulated rivers 11 above chinook's limit, 11 above coho's and 17 above steelhead's. Counted as no catch they would make
  chinook 61 of 183 and coho 95 of 235. For bull trout there are 11 above 100 m³/s, and for cutthroat none with a usable area.
- **Placement.** A visit is on the river its crew's stream code names, where the code can be checked: 14 of the chinook
  visits above the limit, 43 of the coho and 12 of the steelhead. No code names another stream. The rest sit on the nearest
  stream, up to 189 m away, so a few could be from a creek at its mouth. On the checked visits alone chinook were caught on 7
  of 14, on 4 rivers, and coho on 34 of 43, on 8. For cutthroat the code names the river on 19 of the 99 visits above 40
  m³/s, 7 of the 9 catches among them. For bull trout above 100 m³/s it does on 16 of 173, none of them a catch.
- **Two flow loads.** The visits carry the flow of the published evidence build; the ranges along the Bulkley, Morice, Elk and Pine
  were read from the database's load of 2026-12-27. No record changes side of a limit between the two loads: the Elk crosses
  cutthroat's 40 m³/s in one step, from 36 to 45, where Michel Creek joins it.
  