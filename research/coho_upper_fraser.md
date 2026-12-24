# Coho in the upper Fraser: how far up the records reach, and what each rests on

**Verified:** 2026-12-22 for the record counts, our eDNA, the FRAN, NAZR and Stuart system records and the NuSEDS
comparison; 2026-12-24 for the rule and link's range (its `main` at 0.115.1); 2026-11-27 for the rest · **Issues:** #284
(the first 31 records and the `coho` store), #289 (our eDNA, and the checked records), #285 (the Pacific Salmon
Foundation's reading), #506 (the rule for link's range); relates #228 (salmon records per stream) ·
**Produced by:** `data-raw/coho_upper_fraser_records.R` (log `scripts/logs/coho/20261222_coho_upper_fraser_records.*`,
52 records), each record's source read in the `coho` store's documents; every quote checked by
`scripts/0280-literature-verify.R`, which lists this file in `QUOTED` · **Status:** complete for the 52 records; gaps
at the end.

Pages are the printed ones, except the Westworth inventory's, which has no printed numbers: its page is the PDF's.

## In brief

- **Coho are confirmed by survey through the Nechako system and no further up the Fraser.** Every one of the 14
  survey records lies at or below the Nechako confluence: the Fraser near Quesnel, Ahbau Creek, the West Road
  (Blackwater) and the Nazko, the Nechako mainstem and Greer Creek, Dahl Creek on the Chilako, and the Francois Lake
  group. None is in the Stuart system: the report behind its one survey record, Ocock Lake in 1976, lists no coho.
- **Above the Nechako confluence there are two coho records, and neither rests on a survey.** The Bowron River's is a 2004
  entry carried from a draft recovery strategy, and DFO itself calls coho there unconfirmed. Willow River's (Slade
  Creek, 1995) comes from a community advisor's quarterly report.
- **Our own eDNA found no coho, and mostly cannot say they were absent.** In 2025 our crews filtered 21 water samples in
  this area. None detected coho, but the lab reported its control for only two of them, both on the Nechako's
  tributaries. So the other 19, and all 14 above the Nechako confluence, are untested rather than negative.
- **A group now joins link's `default` coho range here on surveys in two or more years, or on one survey confirmed by a
  photo, a genetic or an eDNA sample, and a group already in it stays.** By that rule NAZR is to come in, on DFO's
  Nazko River records of 1999 and 2001. FRAN stays out, on one unconfirmed survey, and BOWR and WILL stay in with no
  survey behind them.

## How the records were judged

The records are every coho record in the Fraser drainage upstream of the Quesnel River's mouth: the Province's
fish observations as bcfishobs places them, the published FDIS electrofishing evidence, DFO's NuSEDS escapement
records, and our own eDNA samples. Each of the first three kinds is given one of four verdicts from its own source:

- **survey**: a field survey caught, measured or counted the fish, and its report or its field record says so. Where
  only a citation of the report is held, with neither the report nor a field record, the verdict adds that the report
  is not held.
- **compilation**: the record is carried from a summary, a map, a stream file or a personal communication, with no
  survey behind it in the source.
- **doubtful**: its source, place or date conflicts with other sources, or it has none.
- **no observation**: the record holds no sighting at all.

Of those 31 records, 14 are surveys, 13 compilations, 3 doubtful and 1 holds no observation.

An eDNA sample is water filtered for the DNA fish shed. It gets one of three verdicts, by the lab's rule that a species
is present at 4 or more positive droplets summed over a sample's wells:

- **detection**: 4 or more.
- **negative**: fewer, and the lab's amplification control passed, which shows the reaction could have found coho.
- **untested**: fewer, and the control was not reported or failed. Nothing shows the reaction worked, so the zero says
  nothing about coho. Our published 2025 report prints these as not detected and gives the same caution.

Of the 21 samples, none is a detection, 2 are negatives and 19 are untested.

## What DFO says about the upper limit

The documents agree that coho reach the Nechako and that anything above it is unconfirmed. Irvine et al. (2001) list
where coho are confirmed outside the Thompson: "Coho are confirmed in the Seton, Bridge, Chilcotin, Westroad, and
Nechako rivers, and are suspected of being in the several other non-Thompson systems." (irvine_etal20012001Stock,
p. 12). Decker and Irvine (2013) put the limit in the same place and name the Bowron as unconfirmed: "Within the
Middle/Upper Fraser CU, Coho Salmon occur at least as far upstream as the Nechako River system, have been recorded in
a number of other major Fraser tributaries downstream of the Nechako (e.g., Quesnel, Chilcotin, West Road
(Blackwater); Figure 1), and may also occur in tributaries upstream of the Nechako (e.g., Bowron River), but their
presence has not been confirmed." (decker_irvine2013PreCOSEWICAssessment, p. 21).

The recovery potential assessment repeats it: "Coho Salmon are known to occur as far upstream as the Nechako River
in the Upper Middle Fraser subpopulation area, but there are several major Upper Middle Fraser watersheds where Coho
Salmon presence is probable but has not been confirmed." (arbeider_etal2020InteriorFraser, p. 25). Its map caption
adds two Stuart system streams that no record here holds: "Coho Salmon have been observed in some of these systems,
such as Westroad River and tributaries, Nechako River, Kuzkwa River, Kazchek Creek, and Bowron River (unconfirmed)"
(arbeider_etal2020InteriorFraser, p. 28). Kuzkwa River lies in LTRE and Kazchek Creek in MIDR.

DFO's earlier recovery strategy reads the other way on the Bowron: "Anecdotal information suggests the occasional
presence of coho salmon in the Stuart River and coho salmon are known to be present in the Bowron River drainage."
(interiorfrasercohorecoveryteamcanada_departmentoffisheriesandoceans2007Conservationstrategy, p. 24). It cites no survey
for either, and the two later documents call the Bowron unconfirmed.

## The records, by place

These are the 31 records from others; our eDNA samples have their own table below. Record ids are the log's (`obs:` the Province's observation key, `fdis:` the visit, `nuseds:` the population). Rows
are grouped by the tributary they lie on, in order up the Fraser from the Quesnel's mouth (the Fraser itself, the
Cottonwood, the West Road, Naver Creek, the Nechako, the Willow, the Bowron); within a tributary they are not in
network order.

| record | group | place | date | source | verdict |
|---|---|---|---|---|---|
| `obs:c1262aeb8a` | COTR | Fraser River | 1996-06 | Upper Fraser River EEM cycle one interpretive report | survey, report not held |
| `obs:83623c516c` | COTR | Swift River | 1986 | Quesnel River Hatchery manager, personal communication | compilation |
| `obs:c51f92359e` | COTR | Swift River | 2004 | 2004 draft recovery strategy | compilation |
| `nuseds:2487` | | Swift River | 2000 | NuSEDS: not inspected | no observation |
| `obs:94e4f8d30d` | COTR | Ahbau Creek | 2014-09-16 | FDIS, Ahbau Creek Compensation 2014 (Triton) | survey |
| `fdis:172649_1_1` | COTR | Ahbau Creek | 2014-09-16 | FDIS extract: one coho, measured | survey (the same event) |
| `nuseds:287` | | Ahbau Creek | 2001 | NuSEDS: 6 spawners, a peak live count expanded | survey |
| `obs:2a6ba27160` | BLAR | Baezaeko River | 1989 | DFO fishery officer, stream files and personal communication | compilation |
| `obs:354c34e58c` | BLAR | West Road River | 1994 | a reference titled only Untitled | compilation |
| `obs:d8994c8816` | BLAR | West Road River | 1994 | a reference titled only Untitled | compilation |
| `obs:75f445dfc9` | BLAR | West Road River | 1995 | SISS map, source not indicated | compilation |
| `obs:93f8af4399` | BLAR | West Road River | 2004 | 2001 stock status assessment; 2004 draft recovery strategy | compilation |
| `nuseds:45985` | | West Road River | 1996–2001 | NuSEDS: 100 spawners in 1996, present in 1999, none seen in 2001 | survey |
| `nuseds:44756` | | Nazko River | 1999–2001 | NuSEDS: present in 1999, 6 spawners in 2001 | survey |
| `obs:2739278381` | COTR | Naver Creek | 1994 | DFO fishery officer, 1989; a reference titled only Untitled, 1994 | compilation |
| `obs:c3caf22396` | LCHL | Nechako River | 1984 (recorded 1986) | reconnaissance sampling for juvenile salmonids in the upper Fraser, 1984; DFO fisheries officer, personal communication, 1986 | survey, report not held |
| `obs:f1f6bf3008` | LCHL | Nechako River | 2004 | 2001 stock status assessment; 2004 draft recovery strategy | compilation |
| `obs:2cd410cabc` | LCHL | Dahl Creek | 1996 | Westworth, Brusnyk & Associates' Chilako–Nechako inventory | survey |
| `obs:75afbf2f4b` | LCHL | Dahl Creek | 1996 | the same inventory | survey (the same survey) |
| `obs:ce739e353a` | CHES | unnamed stream | 1994 | draft report on hydrology and water use for salmon streams in the upper Fraser | compilation |
| `obs:bb1787d1bf` | NECR | Greer Creek | 1978-08-25 | RAB database survey, no reference | survey, report not named |
| `obs:8bdec2064b` | NECR | Greer Creek | 1986 | DFO fisheries officer, personal communication | compilation |
| `obs:50524cd88f` | NECR | Micks Creek | none | RAB database, no reference and no date | doubtful |
| `obs:02652e805d` | NECR | Nechako River | 2010-07-15 | FDIS, Nechako Fry Emergence Project 2010 (Triton) | survey |
| `nuseds:1812` | | Nechako River | 2004 | NuSEDS: present, method unknown | survey |
| `obs:026afad5a5` | FRAN | unnamed stream | 2018-07-26 | FDIS, 200 FSR Culvert Replacement Inventory 2018 (Marlim): coho fry | survey |
| `obs:785aff6b11` | FRAN | unnamed stream | 2018-07-26 | the same site and date under a second collection id | survey (the same event) |
| `obs:d578bf599c` | STUR | Stuart River | 2004 | 2004 draft recovery strategy | compilation |
| `obs:7a98d34717` | STUL | Ocock Lake | 1976-06-16 | a reconnaissance survey of Ocock Lake (lakes database) | doubtful: its report lists no coho |
| `obs:ad92d4930e` | WILL | Slade Creek | 1995 | Community Advisors' quarterly reports, 1995 | compilation |
| `obs:59bce25800` | BOWR | Bowron River | 2004 | 2004 draft recovery strategy | doubtful |

Notes on single records:

- **The 2004 entries** (`obs:c51f92359e`, `obs:93f8af4399`, `obs:f1f6bf3008`, `obs:d578bf599c`, `obs:59bce25800`)
  cite the consultative draft of the national recovery strategy for Interior Fraser coho, which is not public. Two
  also cite Irvine et al.'s 2001 stock status assessment. Each is dated 1 January 2004, the draft's year, not a survey
  date. The West Road and Nechako entries agree with surveys. Neither the Swift River entry nor the Stuart River entry has a survey of its own system beside it. The
  Swift River entry lies on a Fraser side channel at the Cottonwood's mouth, which carries the Fraser's watershed
  code. The Bowron entry is doubtful,
  because DFO's own later assessments (2013 and 2020, quoted above) still call coho there unconfirmed.
- **Dahl Creek.** The inventory caught coho in the creek's lowest reach: "Also numerous coho salmon ranging in size
  from 67 to 85 mm were sampled." (westworthassociatesenvironmentalltd_20011996Reconnaissance, p. 40). The Province
  dates both records December 1998, the report's date; the sampling was in 1996.
- **The 2018 FRAN fry** are one event filed twice, by the consultant that made it, under two collection ids (EcoCat
  57613 and 59215; read 2026-12-22). Three minnow traps were set at 245 km of the road on 26 July and lifted the next
  day. One held two fish recorded as coho fry, 55 to 60 mm, and the crew scooped up six more fry of about 25 mm. The
  identification is the crew's, in the field: the form gives no method for it, and neither submission holds a photo or a
  genetic sample. The crew recorded rainbow trout parr at other sites, so it did tell the two apart. The report filed
  with one of them was written before the trapping. The FDIS extracts hold neither collection because they hold
  electrofishing only and these fish were trapped.
- **The Nazko River counts** (read 2026-12-22) are one bank walk between 27 August and 22 October 1999, coho marked
  present beside a spawner count of 0, reliability low; and one inspection on 1 November 2001, 6 spawners from a peak live count expanded.
  No inspection record was found behind either: two web searches, eight DFO research documents of 2000 and 2001, the
  D6-08 stock status report, the Federal Science Library and EcoCat were searched. Earlier, DFO's summary for the West Road
  River, whose counts take in the Nazko's, gives no coho in 1960, 1961, 1964 to 1985 and 1987
  (imhof_sutherland1996FishHabitat, appendices 3-3 and 3-4), without saying when in the year anyone looked.
- **Ocock Lake.** The survey's own report (burns_stratis1976ReconnaissanceSurvey, EcoCat 21147; read 2026-12-22)
  records no coho. Its species checklist leaves coho blank (PDF p. 6) and its catch sheet (PDF p. 14) lists mountain
  whitefish, rainbow trout, two suckers, squawfish, redside shiner, peamouth and one ling. The Province's layer gives
  that survey 11 species, three of which, coho, cutthroat and Dolly Varden, are not in the report. Why is not known.
  It is a lake record, which bcfishobs places 1.26 km from a mapped stream.
- **Kuzkwa River and Kazchek Creek** (looked for 2026-12-22). No source was found behind DFO's 2020 caption. A 1997
  DFO-commissioned profile of the Stuart and Takla streams lists sockeye and chinook, and no coho, for each
  (hickey_etal1997SalmonWatershed, pp. 40 and 59), and a 1995 analysis of salmon in the Fort St. James district names no coho at all
  (EcoCat 51881). Eleven stream inventories from 1974 to 2007 name none there either, though many are scans read by
  text recognition, so a handwritten word could be missed. The Province's layer holds other species on both and no coho.
- **Willow River.** The Slade Creek record lands on Tregillus Creek, the stream Slade Creek flows into.

## Our eDNA, 2025

The University of Northern British Columbia's lab ran these samples for coho. They were filtered between 12 September
and 10 October 2025 at 19 places.

| group | where | streams | samples | negative | untested | rainbow trout in the same water |
|---|---|---|---|---|---|---|
| MORK | above the Nechako's mouth | Snowshoe, Driscoll and Hankins creeks | 4 | 0 | 4 | not tested |
| UFRA | above | Swift and Teepee creeks | 3 | 0 | 3 | detected in 2, 1 not tested |
| WILL | above | tributaries of Stony Lake and the Willow River | 3 | 0 | 3 | detected in 3 |
| TABR | 4 above, 2 below | Tabor and Bittner creeks, a tributary of the Fraser | 6 | 0 | 6 | detected in 5, 1 not tested |
| NECR | the Nechako | Clear Creek, tributaries of the Nechako | 5 | 2 | 3 | detected in 4, not detected in 1 |

- **The two negatives** (`edna:F61126`, `edna:F61127`) are the downstream and upstream samples at one crossing of a
  Nechako tributary. One of them had a single positive droplet, below the lab's 4.
- **A rainbow trout detection does not make a coho zero a negative.** It shows the sample held readable DNA, not that
  the coho reaction worked, so it is shown and never used.
- **None of the samples lies in BOWR, NAZR, FRAN, STUL, LTRE or MIDR.**
- The 2026 samples are run for coho at every upper Fraser crossing we sampled. Their results are not in yet (#505), and none
  lies in those six groups either. Whether one lies in WILL, CHES or STUR is not recorded.

## The Pacific Salmon Foundation's reading of the NuSEDS populations

The Foundation publishes a cleaned version of NuSEDS (`research/nuseds_psf.md`). It keeps every record of Ahbau Creek,
the Nazko River and the West Road River unchanged. It rates the quality of the 2001 counts at Ahbau Creek and the Nazko
(6 spawners each) medium-low, the 1999 records of the Nazko and the West Road low, and the West Road's 100 spawners of
1996 unknown. The Nechako River's
2004 record and the Swift River's are absent there because neither has a number, which casts no doubt on the coho seen in
the Nechako.

## The rule for link's coho range

**In the upper Fraser, a watershed group comes into link's `default` coho range on surveys in two or more years, or on one
survey confirmed by a photo, a genetic or an eDNA sample. A group already in the range stays.** The project's owner
decided it on 2026-12-24 (#506). A year counts when a record judged a survey above marks coho present in it; for a DFO
count, its presence mark decides. So one record can hold several years, as DFO's counts for a river do, and a year marked
none observed does not count. The rule covers coho in the groups upstream of the Quesnel River's mouth and nothing else:
every other species and group keeps the calls link has already made.

Two survey years guard against a single misidentified or misplaced fish, which is the doubt a lone record leaves this
far inland. Keeping a group that is already in is a choice, not a finding: DFO calls coho in the Bowron unconfirmed, which is
not the same as absent, and nothing here shows either.

The seven groups in question:

| group | in link's range now | what it rests on | under the rule | why |
|---|---|---|---|---|
| BOWR | yes | one doubtful 2004 entry, and a sentence of DFO's recovery strategy that names no survey | stays in | already in; no survey |
| WILL | yes | one compilation, a community advisor's 1995 report | stays in | already in; no survey |
| NAZR | no | DFO's Nazko River records: coho present in 1999, 6 spawners in 2001 | **comes in** | surveys in two years |
| FRAN | no | one survey, coho fry at one site in 2018, named in the field only | stays out | one survey, not confirmed |
| CHES | no | one compilation, an unnamed stream from a 1994 draft report | stays out | no survey placed there |
| STUR | no | one compilation, the 2004 entry | stays out | no survey |
| STUL | no | the 1976 Ocock Lake record, whose own report lists no coho | stays out | no survey |

- **NAZR passes on weak records.** DFO's 1999 entry marks coho present beside a spawner count of 0, with low reliability,
  and no inspection record was found behind either year. DFO classes that entry as presence-absence, so its presence
  mark decides. The 0 still counts against it: of the 3,059 NuSEDS records with a count of 0, 2,972 are marked none
  observed and 84 present. The owner kept NAZR in knowing of the 0 (2026-12-24). NuSEDS does not say which group a count
  was made in, but 370 of the Nazko River's 371 named stream lines lie in NAZR.
- **The four other groups in the range with records here have surveys in two or more years:** BLAR (the West Road River,
  1996 and 1999), COTR (2001 and 2014), LCHL (1984 and 1996) and NECR (1978 and 2010). COTR's third survey is known only by
  its report's date, 1996, so it is not counted. The West Road's 1999 entry has the same 0 as the Nazko's.
- **EUCL stays out on how the West Road counts are read.** DFO does not say where on the river it made them. They are
  read as BLAR's, because coho must pass the river's lower 151 km, in BLAR, to reach the rest, in EUCL. If both the 1996
  and 1999 counts were made in EUCL, it would have surveys in two years and come in.
- **The Nechako's 2004 count changes no answer.** DFO does not say where on that river it was made either. It is one
  year, and no group on the river needs just one more: LCHL and NECR pass without it, and CHES and LNRS have no other.
- **LTRE and MIDR stay out.** DFO's 2020 map names coho seen in Kuzkwa River (LTRE) and Kazchek Creek (MIDR), with no
  source found behind either.

The change to NAZR is proposed to link as NewGraphEnvironment/link#669 and is not made here.

### What link does today

link supports a mark by one record dated 1950 or later, releases and known errors left out. That test flagged the unmarked
groups with records, and the owner then decided those from their number of sites, their dates and the barriers below
them. On 2026-11-01 CHES, FRAN and STUR were kept out because coho are unusual this far inland and one record could be
a misidentification or a misplacement, and STUL because its record sits above a mapped falls. The submissions behind
the FRAN record had not been read then. They have been since (#289), and the call stands. link's test reads the
Province's observations and link's own, not NuSEDS, so it cannot see the Nazko counts, and it never flagged
NAZR for coho.

### What would change an answer

- **FRAN** comes in on a photo, a genetic or eDNA sample, or a survey in another year that confirms coho. None of our 2026
  eDNA sites lies there.
- **CHES, STUR and STUL** have no survey placed in them yet, so each needs surveys in two years, or one that is confirmed.
- **An eDNA detection** (4 or more droplets) confirms a survey of the same group. The rule does not say whether a
  detection is enough in a group with no survey, so one there goes back to the owner.
- **An eDNA negative** takes no group out. Even with a passed control it speaks for the water at one crossing on one
  day, and a few crossings do not show that coho are absent from a group.

## Gaps

- Three survey records rest on a citation or a bare database entry, with neither the report nor a field record held: the 1984
  reconnaissance sampling (a paper copy at the UNBC archive), the 1996 Upper Fraser EEM report and the RAB Greer Creek
  survey. Three more rest on FDIS field records whose reports are not held: Triton's 2014
  Ahbau report (two records, one event) and Triton's 2010 fry emergence report, which is on the
  Nechako Fisheries Conservation Program's site but was not retrieved.
- The 2004 draft recovery strategy is not public.
- The lab's amplification control was not reported for 19 of our 21 eDNA samples, and the 2026 results are not in
  (#505).
- The inspection logs behind NuSEDS' Nazko, West Road, Nechako and Ahbau entries were not found. DFO's Fraser stock
  assessment office would hold them, and whatever its 2020 caption rests on for Kuzkwa River and Kazchek Creek.
