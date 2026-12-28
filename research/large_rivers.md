# Large rivers: chinook, coho and steelhead young above link's upper flow limits

**Verified:** 2026-12-28 · **Issues:** #549 (this), #301 (the review map it informs), #491 (the next retune), and
`link`'s flow-limit issue (NewGraphEnvironment/link#690), where the limits were cleared · **Produced by:**
`data-raw/large_river_use.R` → `data/large_river_use.csv` and the log
`scripts/logs/habitat/20261228_large_river_use.txt`; `data-raw/large_river_records.R` → the log
`scripts/logs/habitat/20261228_large_river_records.txt`. The first reads the published evidence build, the second the
database's fish observations

**The answer.** `link`'s tuned build left chinook rearing out of streams above 100 m³/s mean annual discharge (MAD), coho
above 40 and steelhead above 60, until the three limits were cleared in link 0.120.0 (2026-12-28). The records support that for
chinook and coho: their young were caught above the limit on 9 and 15 rivers, and no comparison shows clearly less use
of those rivers than of smaller ones. Our electrofishing records cannot say for steelhead. Two reports on
the Bulkley and Morice rivers can, for those rivers: young steelhead rear in both main stems.

| species | limit (m³/s) | visits above it | caught on | rivers, groups with a catch | do the records support having cleared the limit? |
|---|---:|---:|---:|---|---|
| chinook | 100 | 172 | 61 (35 %) | 9 rivers, 8 groups | yes |
| coho | 40 | 224 | 95 (42 %) | 15 rivers, 13 groups | yes |
| steelhead | 60 | 177 | 0 | none | our visits do not say; reports say yes for the Bulkley and Morice |

Visits are to unregulated rivers: no reservoir and no upstream regulation of 10 % or more is recorded for them. A river is
one Atlas stream line, so the Fraser in two watershed groups is one river.

**What this is not.** It is not a finding that the whole channel of a large river is rearing habitat. Electrofishing
samples the margins, so a catch shows use of the margin. It does not change any published threshold, pick or grade.

## Where the limits come from

All three are the upper ends of ranges in one table of one report (Rebellato et al. 2024, Table 1, p. 6;
`data/literature_evidence.csv` rows 119, 333 and 341). Chinook's cites Agrawal et al. 2005, whose discharge curve is a
figure with no value stated in the text; coho's and steelhead's name no origin. None came from fish records of ours, and
the tuning never scored one.

## What was counted

An electrofishing visit counts when it is in the species' range with no natural barrier below it, was on a stream or a river (not
a lake or wetland), and fished 10 to 10,000 m². A visit that did not catch the species but caught a fish nobody could identify is
left out. That is the population the published rules were tuned on, with one change: visits
on rivers wide enough to be mapped as polygons are kept. The tuning leaves those out, and every unregulated visit above a limit is on
one. So **no published rule was ever scored on an unregulated river above these limits**: the tuning's own population holds
none for any of the three species.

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
chinook and 39 of the 95 with coho. Crews also recorded an age on 11 of the chinook visits, none over 1+, and on 29 of the coho visits, none
over 2+.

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

## What we recommend

- **Chinook: leave the limit cleared.** The map can say that young chinook are caught on rivers above 100 m³/s, along the margins.
- **Coho: leave the limit cleared.** The map can say the same above 40 m³/s, and that on the Morice coho are reported mostly in side
  channels, so the line drawn along the main channel stands for the river, not for where in it they are.
- **Steelhead: leave the limit cleared; on the Bulkley and Morice the reports support it.** On other large rivers the map should say that our
  records neither support nor oppose rearing there.
- **At the next retune, an upper limit cannot be scored as the tuning stands.** Three things are in the way. The tuning
  leaves out rivers mapped as polygons, which is every unregulated visit above the limits. Its rules have a lower size limit and
  no upper one. And steelhead have no catch on an unregulated river above 60 m³/s to score. The first two can be changed for
  chinook and coho, whose limit would then rest largely on the Iskut and the Kitlope.

## Limits

- **Margins, not channels.** Nothing here measures the middle of a large river.
- **A catch rate, not a count of fish.** A visit that caught one chinook and one that caught fifty count the same.
- **Regulated rivers are out of the answer.** Above the limits they hold 673 chinook visits (537 with a catch, 486 of
  them from one year on the Nechako River), 575 coho visits (185) and 223 steelhead visits (105, all on the Bridge River
  below its dam). They show young of all three species living in channels of that size, at a flow the model does not know.
- **Visits with no fished area are left out:** 24 above chinook's limit, 46 above coho's and 40 above steelhead's. They
  caught chinook 9 times, coho 18 times and steelhead never, so leaving them out hides nothing.
- **Visits without the species but with an unidentified fish are left out,** since the fish could have been the species: on
  unregulated rivers 11 above chinook's limit, 11 above coho's and 17 above steelhead's. Counted as no catch they would make
  chinook 61 of 183 and coho 95 of 235.
- **Placement.** A visit is on the river its crew's stream code names, where the code can be checked: 14 of the chinook visits
  above the limit, 43 of the coho and 12 of the steelhead. No code names another stream. The rest sit on the nearest stream, up
  to 189 m away, so a few could be from a creek at its mouth. On the checked visits alone chinook were caught on 7 of 14, on 4
  rivers, and coho on 34 of 43, on 8.
- **Two flow loads.** The visits carry the flow of the published evidence build; the two rivers' ranges were read from the
  database's load of 2026-12-27. No limit falls inside either river's range near a record.
