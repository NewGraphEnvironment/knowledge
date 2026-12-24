# Thermal requirements by species and life stage

**Verified:** 2026-12-18, the coho and chinook lethal limits from Brett 1952 on 2026-12-23 (#492) · **Issues:** #38 (this), #40 (Bear et al. 2005 and 2007), #47 (growing-season and
first-winter size thresholds, searched beyond the collection), #48 (#47's paywalled candidates, from abstracts where no
PDF could be had), #433 (re-verified), #444 (Fraser et al. 1983's coho degree-days); background in `stream_temperature.md`. Written for NewGraphEnvironment/link#21
(closed as not planned on 2026-12-11, its degree-day work moved to knowledge#51, open) and NewGraphEnvironment/wet#40 (closed) ·
**Produced by:** rows of `data/literature_evidence.csv` with `variable` `temperature`, `air_temperature`,
`degree_days` or `fish_length`, 300 of its 1,310 rows: data rows before 511 (earlier evidence, among them the IP
models' air-temperature proxies), 511–674 (#38), 1071–1102 (#40), 1103–1136 (#47), 1137–1145 (#48), 1151 (DFO
2025/013's August mean metric, no threshold, added 2026-11-10), 1307 (Fraser et al. 1983's coho degree-days, #444,
added 2026-12-21) and 1308–1310 (Brett 1952's lethal limits, #492, added 2026-12-23). Since 2026-10-15 those five rows
were added and none dropped or changed in value; a few were re-keyed or re-quoted. `scripts/0280-literature-verify.R` passed all 300
(log `scripts/logs/habitat/20261223_literature_verify.csv`), and checks this file's own quoted passages on every run
since 2026-12-21 (#459; `20261223_literature_verify_research.csv`). Sources: the group's `Fisheries/temperature` collection (55 of
its items had a PDF in the local library on 2026-12-18; `data/temperature_members.csv` lists 48 members the collection
build (`0270`) ensures, `data/temperature_additions.csv` 8 works #47 added and 7 #48 added) and the `temperature` store (55
documents, built 2026-12-04). #47's search log and the sources it dropped are in
`planning/archive/2026-10-issue-47-growing-season-thresholds/findings.md`.

**Status:** every species × cell of the gate's thermal grid has a value or a `none` row. The degree-day
cells are mostly `none`. No source found gives a growing-season degree-day requirement for a BC species: #38
read the collection's members that had a PDF then, #40 read Bear et al. 2005 and 2007, and
#47 searched beyond the collection (web search, forward citations of Coleman & Fausch 2007a/b, Quinn & Peterson
1996 and Holtby 1988, and the reference lists of the BC reports). McMahon et al. 2007 (bull trout and brook trout
growth at held temperatures), whose PDF was attached after #38, and Mayer et al. 2024 (a review of upper thermal
limits in Pacific salmon), which joined the collection later, have not been read for the table. The only
growing-season threshold anywhere is
Colorado River cutthroat's (Coleman & Fausch). What #47 found instead is first-winter **size**: the cutthroat
30–35 mm TL threshold that the BC reports apply to westslope cutthroat, coho size–survival relations, and
counter-evidence that size does not set first-winter survival everywhere (below).

## How to read the rows

```r
pkgload::load_all()   # from the repo root
x <- knw_literature_read("data/literature_evidence.csv",
                         species_code = c("BT", "WCT", "CH", "CO", "ST", "CRCT"),
                         variable = c("temperature", "degree_days"))
```

A temperature value is only comparable with a prediction of the same statistic, so read `metric` before
`value_*`:
- a daily maximum or mean, MWMT, 7DADM, MWAT, 7DEC or weekly, August or summer mean is a statistic of a stream
  record;
- `constant` is a laboratory exposure at a held temperature (a UILT, a growth optimum);
- `unstated` means the source gives a number without the statistic.

A degree-day row's `metric` names the window: `growing_season` (Coleman & Fausch 2007a, the window
`gsdd::gsdd()` computes), `to_hatch` or `to_emergence` (from fertilization), or `unstated` when a source's
window is none of these (its note gives the window). Its note gives the base temperature. A `fish_length` row
is a body length tied to first-winter survival, in mm; its `metric` is the length the source measured
(`total_length`, `fork_length`, `unstated`). Total and fork length differ by about 2 mm at fry size (30–35 mm TL
is 28–33 mm FL in Thorley & Branton 2022 p. 3), so compare like with like.

`quote_source` `abstract` marks a row resting on a publisher's abstract because the paper could not be had (#48).
The gate checks the quote against the abstract the Zotero item holds, and refuses it once the item has a PDF. Such
a row says only what the abstract says: its length type is usually `unstated`, and it has no page. Drop it with
`x[x$quote_source != "abstract", ]` where only the papers themselves will do.

`kind` separates what a number is: `param` (a value a model or standard sets, such as the Iacarella and
Isaak thresholds), `expert` (a criterion or recommendation), `lab` (a laboratory or hatchery measurement:
a lethal limit, CTmax, survival or growth at a held temperature, including a growth optimum the source itself
measured, a development time in degree-days), `dist` and `max_obs` (where fish were found), `pref` (a preference,
or an optimum a source states or reviews). Air-temperature rows (the IP models'
proxies: Agrawal, Lindley, Boughton & Goslin, Weiss) are a separate variable and never stand in for a water
limit.

## Degree-days

| species | window | value | source | note |
|---|---|---|---|---|
| WCT | to_emergence | 575–600 | Thorley et al. 2022 p. 30 (Kootenay Trout Hatchery, pers. comm.) | hatchery-reared; base and start not stated |
| BT | to_hatch | 350 CTU | McPhail & Baxter 1996 p. 9 (Gould 1987) | base not stated |
| CH | to_hatch | 900–1,000 TU | Raleigh et al. 1986 p. 4 (Seymour 1956) | base 0 °C |
| CRCT | to_emergence | 570–600 | Coleman & Fausch 2007a p. 1234, citing the 2007 laboratory study | Colorado River cutthroat |
| CRCT | growing_season | < 800 unsuitable; 800–900 probably sustains recruitment in some years; 900–1,200 best | Coleman & Fausch 2007a p. 1231 | field, greenback and Colorado River cutthroat |
| CRCT | growing_season | > 900 for consistent recruitment | Coleman & Fausch 2007 p. 652 | laboratory regimes of 666, 763, 974 |
| BT | unstated (egg deposition to onset of winter) | ≥ 1,600 | Mochnacz 2021 p. 98 | the author's inference; the post-emergence 800 is from Arctic char, not bull trout |
| ST | unstated (base 7 °C) | 450 to smolt | Riley et al. 1998 p. 5 | Mid-Fraser model parameter; a smolting rule, not a first-winter one |
| CO | unstated (median spawning to median fry migration past a counting site) | 1,036 ± 138 | Fraser et al. 1983 p. 65, Table 33 p. 66 | Big Qualicum River, BC; base 0 °C; Sandercock 1991 relays it as spawning to emergence |

**No source read** gives degree-days to emergence for BT, CH or ST, to hatch for WCT, CO or ST, or a
growing-season degree-day requirement for any BC species (#38 read the members that had a PDF then; #47 searched
beyond them). CO's one total, the row above, runs to fry migration, not to the emergence Sandercock relays it as. Several give days to hatch or emerge at a stated temperature (Bjornn & Reiser 1991 p. 106–107, Roberge et al. 2002
p. 64, McPhail & Baxter 1996 p. 9). Their products were not computed: the table holds what a source prints.
The `none` rows say what was searched.

Bear et al. 2005 and 2007, the likeliest unread source of WCT degree-days after #38, measured 60-day growth
and survival of juveniles held at constant temperatures. Neither gives degree-days, so the WCT to-hatch and
growing-season cells stay `none`.

Mochnacz (2021 p. 115) adds counter-evidence for transferring a cutthroat floor to bull trout: every stream in
his Northwest Territories watershed holds self-sustaining juvenile bull trout, and several accumulate 800 or
fewer thermal units from hatch to the onset of winter (data row 1118).

The WCT documents borrow the cutthroat growing-season values. Thorley et al. 2022 reads age-0 fish under
30 mm as poor overwinter survival, citing Coleman & Fausch. The Hill et al. 2024 and 2025 memos compute GSDD
with Coleman & Fausch's start and end rules and each call it "a useful predictor of age-0 rainbow and westslope
cutthroat trout size at the beginning of winter" (hill_etal2025Spatialstream, p. 3). Neither states a WCT threshold. The two Teck Harmer Creek reports
(2022) fit Elk Valley WCT data: Thorley & Branton relate fork length at the onset of winter to GSDD and energetic
status at the onset of winter to egg-to-age-1 survival, and say GSDD explains 34 % of Harmer Creek's reduced
recruitment (data rows 1111–1113); Hocking et al. find Elk Valley fry slightly larger than the Colorado relation
predicts (data row 1116). Those are relations, not thresholds. So any WCT GSDD threshold is
a transfer from Colorado's native cutthroat (greenback and Colorado River cutthroat, filed as `CRCT` because
greenback has no code), and should be labelled one.

## First-winter size

The fish-size form of the growing-season question: how big an age-0 fish must be at the onset of winter.

| species | length | value | source | note |
|---|---|---|---|---|
| CRCT | total_length | ≥ 30–35 mm at onset of winter | Coleman & Fausch 2007a p. 1241 | proposed; if the threshold "can be validated and generalized among streams" (coleman_fausch2007ColdSummera, p. 1241), the number of age-0 fish reaching it might index recruitment; field and laboratory (data row 1103) |
| CRCT | unstated | ≥ 30–35 mm | Coleman & Fausch 2007 p. 651 | laboratory paper (data row 1104) |
| CRCT | fork_length | ≥ 28–33 mm | Thorley & Branton 2022 p. 3 | the report's FL conversion of the above (data row 1109) |
| CRCT | unstated | 30 mm, applied to WCT fry | Thorley et al. 2022 p. 30 | age-0 fish "less than 30 mm, suggesting poor overwintering survival" (thorley_etal2022UpperFording, p. 30); data row 1110 |
| CRCT | fork_length | > ~30 mm for > 90 % survival | Hocking et al. 2022 p. 51 | the report's logistic fit to three laboratory means (data row 1114) |
| CO | fork_length | survival highest > 90 mm | Ebersole et al. 2006 p. 1690 | top length class, Oregon (data row 1131); the model explains 8.7 % of deviance (data row 1130) |
| CO | fork_length | 80 mm | Ebersole et al. 2009 p. 569 | a threshold the model assumed, which then explained little (data row 1132) |
| RB | unstated | all mortality < 90 mm, colder site only | Meyer & Griffith 1997, **abstract** | caged fish, Henrys Fork, Idaho; the edge of a size class, and no size effect at the warmer site (data rows 1139–1140) |

Relations with no threshold: Carnation Creek coho winter survival rises with fall fork length (Holtby &
Scrivener 1989 eq. 18, p. 70; Hartman & Scrivener 1990 Fig. 72, p. 88; data rows 1123, 1126), and the authors
suggest "over-winter survival is an asymptotic function of size" (holtby_scrivener1989Observedsimulated, p. 71), in data
row 1124. Counter-evidence: Ebersole et al. 2009 found fall fork length, with other condition indices, "also
relatively uninformative in coho salmon overwinter survival models" (ebersole_etal2009ModelingStream, p. 564), in data
row 1133; Quinn & Peterson 1996 found the size effect in one winter of two
(data rows 1135–1136); Coleman & Fausch's own laboratory size dependence held only in the colder regimes (data
row 1105). Abstract only: coho survival estimates in a northern California stream rose from about 21 % at 55 mm FL
to about 84 % at 106 mm, which the authors say may reflect movement or tagging mortality as well as winter
mortality (Brakensiek & Hankin 2007, data row 1141), and Holtby 1988, the primary behind the Carnation Creek
model, reports larger fall fingerlings after logging, associated with better overwinter survival, and a growing
season lengthened by earlier emergence (data rows 1137–1138). For caged rainbow trout, all mortality at the colder
of two sites was in fish under 90 mm, and size made no significant difference at the warmer (Meyer & Griffith 1997,
data rows 1139–1140); Smith & Griffith 1994 is held only as Quinn & Peterson's paraphrase, which ties the larger
fish's better survival to warmer water and rocky cover (data row 1145), so its 100 mm October cutoff is not in the
table. For stream-type Chinook the evidence is against an absolute size floor: survival in a Yukon tributary
did not depend on fish size (Bradford et al. 2001, abstract, data row 1142), and across 15 Snake River
populations mean length added nothing once site was modelled, while a fish's length relative to its population
predicted survival to Lower Granite Dam (Zabel & Achord 2004 pp. 795–803, data rows 1143–1144); the authors
caution that this does not rule out absolute size mattering at a later life stage. No source found gives a size threshold for BT, CH or ST. Not yet read:
Connolly & Petersen 2003 (age-0 steelhead) has neither an open PDF nor a CrossRef abstract; #48 holds the rest as
abstracts until the papers can be had.

## Temperature limits

The thermal grid asks, per species, for an upper and a lower water-temperature limit for spawning,
incubation and rearing. A `range` fills both. Every cell has at least one value. CO rearing lower is Brett 1952's
lower lethal temperature, which depends on the water the fish came from: 6.4 °C from 23 °C water and 0.2 °C from 5 °C
water (data rows 1309 and 1310). Row 672, the `none` row that stood for the cell until #492, records what #38's search found.

Values a BC model would most likely use:

| species | stage | value | metric | source |
|---|---|---|---|---|
| CH, CO | rearing | 24 °C | `7dec` | Iacarella et al. 2024 (BC anadromous streams; lab IT-Dmax) |
| CH, CO, ST | spawning, incubation | 13 °C / 10 °C | `7dadm` / `weekly_mean` | Richter & Kolmes 2005 Table 1 (upper optimal criteria) |
| CH, CO, ST | rearing | 16 °C / 15 °C | `7dadm` / `weekly_mean` | Richter & Kolmes 2005 Table 1 |
| BT | rearing | 11 °C | `mwat` | Hagen & Weber 2019 p. 25 (BC threshold, Parkinson et al. 2012) |
| BT | rearing | 11 °C | `august_mean` | Isaak et al. 2015 (cold-water habitat) |
| BT | rearing | 20.9 °C | `constant` | Selong et al. 2001 (UILT, age-0) |
| BT | spawning | 9–10 °C at onset as temperatures fall | `unstated` | rows 149, 492, 508 (row 546 gives 9 °C onset without saying falling) |
| WCT | rearing | 19.6 °C | `constant` | Bear et al. 2007 p. 1115 (60-d UUILT, juveniles; the 2005 report's survival curve gives the same, its LD50 regression 19.7 °C) |
| WCT | rearing | 13.6 °C optimum | `constant` | Bear et al. 2007 p. 1117, 2005 p. 11 (peak growth, satiation ration) |
| WCT | rearing | 13–15 °C | `daily_max` | Bear et al. 2007 p. 1113 (suitable habitat; the lower end is stored) |
| WCT | rearing | 16 °C / 20 °C | `daily_mean` / `daily_max` | Bear et al. 2005 p. 17 (maximum growth / survival) |
| WCT | spawning, incubation | 6–10 °C | `unstated` | DFO 2019 Table 2 (critical habitat) |
| WCT | rearing | 4–15 °C | `unstated` | DFO 2019 Table 2 |

Conventions a reader needs:
- **A stage-less BT limit is under `rearing`.** Rieman & McIntyre's 15 °C, Hagen & Weber's 15–16 °C and
  11 °C MWAT, O'Connor's 11 and 13 °C, and the USFWS 2010 2–15 °C critical-habitat range name no stage. They
  are filed as summer stream limits, and each note says no stage is named.
- **A span stored as a single limit holds its lower end**, for recommendations (Hicks's 14–17 °C 7-DAM for
  juvenile coho rearing; a 13.5–14.5 °C single daily maximum) and measured onsets (Burck's 23.8–25.5 °C; Hagen
  & Weber's 15–16 °C distribution limit) alike. The note gives the span.
- **Richter & Kolmes Table 1 holds for CH, CO and ST.** It has no species column. pp. 38–39 discuss each
  criterion for each species.

## Left out, and why

- **From Bear et al. 2005 and 2007** (#40): rainbow trout values Bear cites from other studies only for comparison
  (Hokanson et al. 1977's 17.2 °C optimum and 25.6 °C 7-d UUILT, Kaya 1978's 26.2 °C); cutthroat scope-for-activity
  values (Dwyer & Kramer 1975, 15 °C; Hickman & Raleigh 1982, 12–15 °C), which are species-level like Hasnain's
  (and Hickman & Raleigh is in the library to read directly); the 12–16 °C over which the report expects the two
  species to compete equally, and the paper's finding of a rainbow advantage if temperatures "exceeded 22°C for even
  short periods" (bear_etal2007ComparativeThermal, p. 1119, OCR), which is competition, not a limit;
  survival percentages at single test temperatures; and the hybrid hatching failure. The report and the paper
  publish the same fitted growth and survival curves (identical coefficients), so the survival-curve UUILTs
  (19.6, 24.3 °C) and the optima are one estimate twice; the report's LD50-regression UUILTs (19.7, 24.2 °C) pool
  all its experiments and are its own, and the two 7-d UUILTs differ in method. Rainbow trout values from both are coded `RB`, never `ST`.
- **Hasnain et al.** (key thermal metrics for Canadian fishes) says every estimate comes from adults, so its
  lethal and growth values are not rearing values. Its cutthroat values are species-level, not westslope.
- **OCR-garbled Bjornn & Reiser 1991 cells:** coho spawning 4.4–9.4 and incubation 4.4–13.3 °C, steelhead
  spawning 3.9–9.4 °C, coho lower lethal 1.7 °C, and Chinook upper lethal 26.2 °C. The coho spawning span is
  in the table through Richter & Kolmes p. 33. The coho 1.7 °C is Brett 1952's, for fish from 10 °C water, and his own
  table garbles it too; it is in row 1309's note. The Chinook 26.2 °C is for 1,000 minutes, and Brett's own limit, for
  10,000, is 25.1 °C (row 1308).
- **Values with no stage:** McCullough's distribution limits, and Chinook, coho and steelhead lethal limits in
  Richter & Kolmes pp. 28–36 and Roberge et al. 2002 p. 65. **Resident rainbow trout** values are not steelhead (Bear et al.'s are filed as `RB`).
- Draft notes with every source read: `planning/archive/2026-10-issue-38-*/draft-{tc,ps}-notes.md`.

## What was delivered, and what each value compares with

The two issues this file was written for are closed. wet ships `wet_temp_gsdd()`, which computes GSDD with
`gsdd::gsdd()` on station records (gaps filled by `wet_temp_fill()`); it applies no threshold. link's `default`
(0.112.2) models no temperature, so no value here is in a habitat build. Degree-days against age-0 length, from FDIS
lengths and station temperatures, is knowledge#51 (open).

- **GSDD.** `gsdd::gsdd()` computes the Coleman & Fausch window, the `growing_season` metric here. The only thresholds
  on that window are cutthroat ones (800, 900 and 900–1,200 degree-days) from Colorado's greenback and Colorado River
  cutthroat, filed as `CRCT`; #47's wider search found no other. Thorley & Branton 2022 and Hocking et al. 2022 are the
  BC precedent for applying them to WCT, and Hocking et al. found Elk Valley fry slightly larger than the Colorado
  relation predicts. 800 does not carry to bull trout as a floor: Mochnacz 2021 reports self-sustaining northern
  populations at or below it.
- **Weigert Creek (693.5 °C-days).** New Graph's 2022 Elk fish-passage report gives this total for the part of the
  growing season in which its logger was in the stream, and says the season may have started before the logger did.
  Beside 800 it reads as a lower bound on the season's total. It is not a count from spawning, so it does not compare
  with the 575–600 to emergence.
- **WCT emergence in the field.** Compare degree-days from WCT spawning (5 °C daily mean and 7 °C daily maximum,
  Cope et al. 2016 via Thorley 2022 p. 30) with the 575–600 to emergence. The source does not say when the hatchery
  count starts; counting from spawning onset is the nearest field equivalent. Cite Thorley et al. 2022 for WCT
  emergence, and Coleman & Fausch only for the cutthroat transfer. Where fry were measured, the size form is the
  more direct test: 30–35 mm TL (28–33 mm FL) at the onset of winter, a Colorado value the Elk Valley reports apply
  to WCT.
- **Segment temperature.** A value compares only with a prediction of the same statistic. The Hill models predict
  weekly means, so `weekly_mean` and `mwat` rows compare directly; a `7dadm`, `7dec` or `daily_max` limit needs a
  daily maximum they do not produce. For BT rearing, 11 °C MWAT and 11 °C August mean (Isaak) are the BC and regional criteria.
  For CH, CO and ST the Richter & Kolmes Table 1 weekly means are 15 °C rearing and 10 °C spawning and incubation, and
  Cooney & Holzer give 22 °C weekly mean for CH and ST. Iacarella's 24 °C 7DEC needs a 7DEC product (their own BC
  model): 7DEC is "the median value between 7DADM and MWAT" (iacarella_etal2024Projectingexceedance, p. 1220), so a
  weekly mean compared with it under-calls exceedance.
- **WCT rearing.** Bear et al. 2005 recommend a maximum daily mean below 16 °C for growth (a weekly mean below 16 °C
  does not show that every daily mean was), and both daily-maximum criteria (13–15 °C, 20 °C) need a daily maximum.
  The 19.6 °C 60-d UUILT is a held-temperature limit; the paper (p. 1118, citing other studies) notes that fish allowed
  to recover at lower temperatures each day can survive brief exposure above such a limit, and lists the untested
  fluctuating regime as a limitation of its own study.
- **No degree-day threshold gates a segment for any BC species,** and #47's wider search did not find one. A GSDD layer
  can rank segments; a cutoff would come from cutthroat in Colorado.
