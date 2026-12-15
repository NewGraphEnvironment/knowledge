# Arctic grayling migration and winter habitat: what the documents say

**Verified:** 2026-12-06 · **Produced by:** the grayling documents of the group library, and the BC and Alaska
originals filed for the grayling habitat work (the Parsnip telemetry, habitat and fry reports, the Omineca, Osilinka,
Ingenika and Nation fry surveys, Adsett Creek, the juvenile distribution study, the Omineca summary, the Trans Alaska
Pipeline overview and the Little Smoky River thesis), read in their PDF text; every quote checked by
`scripts/0280-literature-verify.R`, which lists this file in `QUOTED` · **Status:** complete for its topic; gaps at
the end.

Each claim is a plain sentence followed by the passage that carries it, quoted verbatim with its citation key and
page; pages are the printed ones, except the summary of Stuart and Chislett 1979 (the Sukunka report) and the abstract
of Tack 1980 (Alaska), which carry no page number, so a quote from either gives the PDF's. Where a source reports
another study, the sentence names it, and every claim says where it was measured: a BC drainage (the Williston
Reservoir watershed of the upper Peace, the Sukunka, a Pine River tributary beside the Williston watershed, or Adsett
Creek in the Liard), or the Northwest Territories, Alberta or Alaska, or range-wide where a review states it so.
Habitat values are the evidence table's grayling rows in `data/literature_evidence.csv`, and this file does not weigh
them; where a quote prints a depth, width, gradient or velocity, the sentence says whether it is a limit or only where
fish were found.

Arctic grayling life history is read in six files: `grayling_forms.md` (forms, and what limits them),
`grayling_movements.md` (migration and winter habitat), `grayling_spawning.md` (spawning time and places),
`grayling_spawning_sites.md` (gravel, homing and eggs), `grayling_fry.md` (fry and drift) and `grayling_summer.md`
(juveniles and adults in summer). They are not a source for habitat thresholds: gradient, channel width, discharge,
depth, velocity and substrate values are the evidence table's grayling rows, and the habitat reading is
`grayling_habitat.md`.

## In brief

- **Three habitats a year.** Adults move between overwintering water, spring spawning sites and summer feeding
  reaches. In the Parsnip they winter in the Parsnip mainstem, move up the tributaries around ice-out in late April
  and May, feed through the summer, and move back to the mainstem from September to November.
- **Winter in big water.** Grayling overwinter in larger rivers, lakes, deep pools or spring-fed water. In the
  Parsnip, tagged fish wintered spread along the mainstem, many in shallow, faster water. The flooding of the Peace,
  Finlay and Parsnip mainstems under Williston Reservoir took much of this habitat and is the likeliest reason grayling
  were lost from the reservoir's direct tributaries (the Williston and Upper Peace core areas; the passages are in
  `grayling_forms.md`).

## When do they migrate?

**The annual cycle.** Across the range, Hagen et al. 2026 give Northcote's (1993) model:

> "Northcote (1993) presented a conceptual model of Arctic Grayling life history, which is based on a cycle of potentially complex migratory behaviour involving alternation between three major habitat categories: 1) summer feeding habitat, 2) overwinter refuge, and 3) suitable spawning habitat." (hagen_etal2026futureArctic, p. 5)

In the Parsnip, Cowie and Blackman's summary of the 1995 to 2007 studies has Table and Anzac fish of age 1 and older
moving into the Parsnip, and adults returning to the smaller rivers to spawn, with the Parsnip their route and winter
water:

> "Overall results of the beach seining efforts, in conjunction with telemetry and other surveys, have indicated that Table and Anzac river fish are moving into the Parsnip River for the age classes of 1+ and older. Once the grayling reach spawning age, they are returning to either of the smaller systems, and at times using both, with the Parsnip used by adults to migrate between and for overwintering." (cowie_blackman2012OverviewSummary, p. 6)

**The Parsnip, by acoustic telemetry.** Martins et al. tagged grayling across the Parsnip River watershed. They found
three phases, the second a spring migration into the middle reaches of four tributaries, which they read as a
spawning migration:

> "Arctic Grayling in the Parsnip River watershed showed three distinct life phases: 1) an overwintering period spent in the Parsnip River mainstem; 2) a spring spawning migration into the middle reaches of the Anzac, Table, Hominka, and Missinka Rivers; and 3) a summer feeding migration in which they may disperse wide across the watershed in search of suitable feeding habitats." (martins_etal2022SpatialEcology, p. 3)

> "Springtime movements are sudden and wide-ranging, with individuals beginning to push into the middle tributaries around ice-out and freshet in April and May." (martins_etal2022SpatialEcology, p. 32)

> "Summer distribution patterns persist until October, at which time Arctic Grayling begin congregating in the Parsnip River mainstem once more, reaching an approximately winter distribution by November." (martins_etal2022SpatialEcology, p. 32)

**The Parsnip, by radio telemetry.** Blackman's earlier radio telemetry of Table and Anzac adults gives a similar
calendar. Most fish set out for the spawning areas in late April or early May, at break-up, and moved 9 to 71 km:

> "The majority (13 of 18) of the grayling started moving towards spawning areas (Fig. 4), in late April or early May" (blackman2002RadioTelemetry, p. 9)

> "The late April movement coincided with rising water temperatures, increased flows, and spring break up" (blackman2002RadioTelemetry, p. 9)

> "The average movement from overwintering areas to spawning areas (March 25 to June 13) was 33 km with a minimum movement of 9 km and a maximum of 71 km" (blackman2002RadioTelemetry, p. 9)

After spawning, eight of the eighteen presumed spawners went back to where they had been tagged the summer before,
mostly in July:

> "Eight of the eighteen fish that were assumed to have spawned returned to the summer feeding locations where they had been tagged the previous year. These movements were primarily in July" (blackman2002RadioTelemetry, p. 9)

In the fall of tagging, the three surviving Table fish had reached their winter water by 19 September and the fifteen
surviving Anzac fish by 6 November, with no flight between 24 September and 6 November; the next year they started
moving by early October:

> "The three, tagged Table River grayling that returned to the river in spring, moved to overwintering areas by September 19th soon after being implanted with the radio tags." (blackman2002RadioTelemetry, p. 9)

> "had moved to overwintering areas by November 6th, 1996. (No flights were conducted between September 24 and November 6.)" (blackman2002RadioTelemetry, p. 9)

> "Grayling started moving to overwintering areas by early October." (blackman2002RadioTelemetry, p. ii)

**The cue in spring.** Across the range, Stamford et al. 2017, citing Armstrong 1986, Northcote 1993 and Butcher et
al. 1981, say spawners arrive as the water reaches about 4 °C:

> "Mature adult Arctic Grayling migrate in spring to spawning locations and arrive there when water temperature reaches about 4oC" (stamford_etal2017FWCPArctic, p. 10)

In the Parsnip, Blackman's tagged fish set out at break-up, when the water rose above zero, and the estimated start of
spawning fell at 4 °C:

> "Fish started to migrate to spawning areas at spring break up around April 30 when water temperatures rose above zero" (blackman2002RadioTelemetry, p. 16)

> "The initiation of the estimated spawning period does coincide with 4oC water temperatures" (blackman2002RadioTelemetry, p. 16)

In Adsett Creek (Liard, BC), the onset of flow probably cued the run into the creek, but no single factor appeared to
govern it:

> "While the onset of flow in Adsett Creek probably cued immigration, no single physical parameter appeared responsible for regulating ascent." (stewart_etal1982Ecologicalstudies, p. 31, OCR)

In interior and Arctic Alaska, Tack suggests the run is probably triggered by the first warming to 1 °C:

> "The prespawning migration is probably stimulated by the first rise of water temperature to 1°C in the spring." (tack1980Migrationsdistributions, p. 3)

In the Mackenzie valley (Northwest Territories), spawners move into small tributaries during or just after the ice
breaks up (Jessop et al. 1974 and Stein et al. 1973b, reported by Stewart et al.):

> "Fish that spawn in the Mackenzie River valley generally migrate from lakes and larger rivers into small, clear, fast-flowing" (stewart_etal2007Fishlife, p. 11)

> "tributaries during (Jessop et al. 1974), or just after (Stein et al. 1973b), the breakup of river ice." (stewart_etal2007Fishlife, p. 12)

**Summer.** Across the range, Hagen et al. 2026, citing Tack 1980, Armstrong 1986, Ridder 1994 and Blackman 2002a,
have subadults joining the adults' migrations from their second or third year, usually upstream to summer feeding
water:

> "Beginning in their second or third year of life, many subadult grayling join adults in making migrations from overwintering locations (usually in an upstream direction) to summer feeding habitat" (hagen_etal2026futureArctic, p. 6)

In the Anzac, the tagged adults did not reach their furthest upstream point until August (Blackman's habitat report,
citing the telemetry):

> "Upstream movement of grayling was confirmed by radio telemetry work conducted at the same time as this study (Blackman 2002b) which showed that adult grayling in the Anzac River did not reach their furthest upstream distribution until August." (blackman20041997Arctic, p. 13)

In Adsett Creek, spent spawners stayed in the creek for the summer:

> "Following reproduction, spent grayling dispersed throughout the stream to recuperate and oversummer." (stewart_etal1982Ecologicalstudies, p. 31, OCR)

**Fall.** In the Northwest Territories review, whole populations leave small lakes and streams for larger rivers or
lakes, at times that vary with local conditions:

> "In fall, entire populations of grayling migrate out of small headwater lakes and small streams to overwinter in larger rivers or lakes" (stewart_etal2007Fishlife, p. 21)

> "The timing of these migrations varies from early summer through December depending upon the local conditions" (stewart_etal2007Fishlife, p. 22)

In Adsett Creek, grayling of every age left the creek in the month before freeze-up, as the water cooled:

> "Up to 30 days prior to freeze up (late September to mid-October), grayling of all age classes emigrated from Adsett Creek as water temperatures markedly decreased." (stewart_etal1982Ecologicalstudies, p. 89, OCR)

In the Little Smoky River (Alberta), radio-tagged grayling moved downstream in the fall, mostly before 19 October, as
the water cooled and flows fell:

> "... appears that most of the fall migration occurred by October 19 with fish moving downstream between August 31 and October 19, 1993." (stanislawski1997FallWinter, p. 35, OCR)

> "In general, Arctic grayling in the Little Smoky River migrated downstream in fall as water temperatures and flows were decreasing." (stanislawski1997FallWinter, p. 43, OCR)

In the Sukunka (Peace system, BC), Stuart and Chislett saw no large seasonal movements of juveniles between the
tributaries and the river:

> "There were no large seasonal movements of juveniles between the tributaries and the Sukunka River" (stuart_chislett1979AspectsLife, p. 3, OCR)

## Where do they spend the winter?

**In the Parsnip, the mainstem.** Blackman's tagged adults wintered spread along the Parsnip mainstem, not gathered at
any one place, and many in shallow, faster water; only one wintered in the Table or Anzac, though deep pools there were
plenty:

> "There were no large concentrations of tagged fish at any one location during the winter, as had been expected. Rather, the fish were spread out along the Parsnip River (Fig. 3)." (blackman2002RadioTelemetry, p. 9)

> "Surprisingly, many of these grayling overwintered in shallow, higher velocity areas associated with riffles, side channels, islands or mid channel bars." (blackman2002RadioTelemetry, p. 17)

> "Only one fish remained in the tagging streams despite the presence of numerous deep pools and debris cover." (blackman2002RadioTelemetry, p. 13)

He judged that winter habitat may not be limiting:

> "Given the wide variety of areas utilised and the mobility of these fish during the winter, lack of overwintering habitat may not be a critical factor." (blackman2002RadioTelemetry, p. 18)

Martins et al.'s acoustic telemetry found the wintering fish gathered near the tributary mouths:

> "Overwintering assemblages of Arctic Grayling in the Parsnip River mainstem are concentrated in the reaches near the confluences of the four study tributaries" (martins_etal2022SpatialEcology, p. 32)

Across the Williston watershed, Hagen et al. 2026 assume wintering habitat overlaps juvenile habitat, and Ballard and
Shrimpton say little is known of winter movement and habitat in the Omineca region:

> "Overwinter habitats are also assumed to overlap with juvenile critical habitats (Section 3)." (hagen_etal2026futureArctic, p. 26)

> "Sampling effort has been focused in the summer months and very little is known about overwintering movements and habitat use." (ballard_shrimpton2009Summaryreport, p. 60)

**Small BC streams.** In the Sukunka (BC), some two-year-olds wintered in deep tributary pools:

> "Under-ice sampling showed some two year olds remain in the deep tributary pools overwinter" (stuart_chislett1979AspectsLife, p. 3)

In Adsett Creek (Liard, BC), the authors suggest that juveniles' wintering in small tributaries such as Adsett Creek is
related to the conditions before freeze-up and is not obligatory; winter sampling of similar small tributaries found only underyearlings and yearlings (EVS 1982d,
reported by Stewart et al. 1982):

> "suggest that the propensity to overwinter in small tributaries such as Adsett Creek is related to physical conditions which preceed freeze up, and that overwintering in such habitat is not obligatory." (stewart_etal1982Ecologicalstudies, p. 90, OCR)

> "tributaries similar in size to (and including) Adsett Creek were utilized only by overwintering underyearling and yearling grayling" (stewart_etal1982Ecologicalstudies, p. 90, OCR)

**The Little Smoky River (Alberta).** Radio-tagged grayling had no fixed winter grounds; they moved into deep pools
and glides with cover as the water cooled in October, then to the edges of the new ice, and most wintered where the
mean gradient was 0.17 to 0.18 % (where fish wintered, not a limit; the evidence table's grayling rows):

> "Arctic grayling overwintering grounds were not located in specific or restricted areas of the Little Smoky River." (stanislawski1997FallWinter, p. 37, OCR)

> "the fish were observed using more deep pools and glides with cover in the form of logs, log jams, beaver caches, and bridges" (stanislawski1997FallWinter, p. 37, OCR)

> "By October 26, the fish were moving out of deep pools and glides and started to utilize the edges of surface ice as cover." (stanislawski1997FallWinter, p. 37, OCR)

> "most fish overwintered in water with a mean gradient in the 0.17-0.18% range" (stanislawski1997FallWinter, p. 42, OCR)

> "In general, overwintering grounds were not restricted in the Little Smoky River as they are in Alaskan streams (Krueger 1981)." (stanislawski1997FallWinter, p. 42, OCR)

**Deep pools, across the range.** Cannings and Ptolemy, in the habitat account that opens with Northcote's (1995)
summary of the literature:

> "Large deep pools are required for overwintering and holding water." (cannings_ptolemy1998RareFreshwater, p. 48)

**Elsewhere, spring-fed water.** In the Northwest Territories and Alaska, grayling winter in deep lakes and large
rivers, and the use of spring-fed reaches may be relatively common (McCart 1974, Jessop and Lilley 1975 and
N. Mochnacz, reported by Stewart et al.; the Cache Creek depth is where fish wintered, not a limit):

> "The use of spring-fed tributaries by grayling for overwintering and perhaps spawning may be relatively common" (stewart_etal2007Fishlife, p. 22)

> "Areas fed by perennial springs are used by adult grayling overwintering in Cache Creek, NT (Feb. 21-23, 1974, depth 0.5-1.5 m, 2-8°C Jessop and Lilley 1975)" (stewart_etal2007Fishlife, p. 22)

> "Deep lakes and large rapid runoff rivers serve as overwintering habitat in the Tanana River drainage." (tack1980Migrationsdistributions, p. 3)

In Alaskan streams north of the Yukon River, Den Beste and McCart judged winter habitat the likelier limit on
numbers:

> "It appears that some other factor, most likely overwintering habitat, is probably limiting the number of fish in most areas." (denbeste_mccart1984Overviewstudies, p. 34)

## What the documents read here do not settle

- **Winter habitat of fry and juveniles in BC.** The Sukunka study infers, from fry in ice-covered cobble riffles in
  November and yearlings moving downstream in June, that fry may winter in the cobbles of frozen side channels (its
  summary) or in the tributary (its discussion), and winter sampling of tributaries the size of Adsett Creek (Adsett
  among them) along the Alaska Highway gas pipeline found them used only by underyearlings and yearlings; no BC study
  follows fry or juveniles through a winter. The Williston syntheses assume, not show, that juvenile and winter habitats
  overlap. Adult winter habitat in the Williston watershed rests on one winter of Parsnip radio telemetry and the later
  acoustic telemetry. The Sukunka passages are in `grayling_fry.md`.
- **Primary studies cited only through reviews.** They are listed in `grayling_forms.md`.

## How the quotes are checked

`scripts/0280-literature-verify.R` lists this file in `QUOTED` and checks each quote as it checks the evidence
table's: the citation key resolves to one item in the group library, and the passage's words occur in that item's PDF
text, or in an OCR of the page images where the citation says `OCR`. The file is read as GitHub renders it
(cmark-gfm). The gate proves the words are in the source; the meaning of each sentence around them is audited by hand.
