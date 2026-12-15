# Coho of the interior Fraser against coastal coho: what the documents say

**Verified:** 2026-12-15 · **Produced by:** the `coho` store, searched with expectations written first
(`scripts/logs/rag/20261215_query_coho_287.log`); each passage read on its page of the group library's PDF;
every quote checked by `scripts/0280-literature-verify.R`, which lists this file in `QUOTED` · **Status:** complete
for its topic; gaps at the end.

Pages are the printed ones, except those of the 2002 COSEWIC report and of DFO's listing-scenarios summary, which
have no printed numbers: their pages are the PDF's.

Each claim is a plain sentence followed by the passage that carries it, quoted verbatim with its citation key and
page; pages are the printed ones. Where a source reports another study, the sentence names it, and every claim says
where it was measured: a BC drainage first, then Washington, Oregon, California or Alaska. Numbers already in
`data/literature_evidence.csv` are cited by data row (row N is file line N + 1), not restated.

Coho life history is read in six files: `coho_spawning.md` (spawning time and site choice), `coho_incubation.md`
(eggs and emergence), `coho_rearing.md` (fry and juveniles from spring to fall), `coho_overwintering.md` (winter),
`coho_smolts.md` (smolt age and migration) and `coho_interior_fraser.md` (the interior Fraser stock against coastal
coho). They are not a source for habitat thresholds: CO temperature limits are `thermal_requirements.md`, flow needs
`flow_requirements.md`, and the other values rows of `data/literature_evidence.csv`; the tuned rearing rule is
`coho_rearing_tuned.md`, and how far up the Fraser coho are recorded is `coho_upper_fraser.md`.

## In brief

- **Interior Fraser coho are a genetic lineage of their own.** They are the coho of the Fraser above Hells Gate,
  the Thompson included. They came into the interior from the Columbia River after the ice, and the coho that shared
  that origin in the upper Columbia are gone. Five conservation units are recognized within them.
- **They travel far and spawn into winter.** Fish bound for the Thompson and the upper Fraser migrate 550 to 680 km up the
  Fraser and spawn into January. The assessments agree the timing fits interior winters, but differ on whether it is
  later or earlier than coastal spawning.
- **Most go to sea after one year in fresh water and return at three.** The share staying a second year is 7% in one
  scale sample and 12% in a larger one; jacks are almost absent.
- **Between them, the assessments name three causes of the decline of the 1990s:** fishing that stayed high as
  marine survival fell, poor marine survival itself, and freshwater habitat altered by land use. They weigh them
  differently.
- **COSEWIC listed them Endangered in 2002 and Threatened in 2016.** They were not listed under SARA in 2006, and DFO has set
  out scenarios for listing them as threatened.

## What sets interior Fraser coho apart?

**Genes.** In the interior Fraser and Thompson, Irvine et al. found coho strongly differentiated from lower Fraser
coho, and the most distinctive in surveys from Oregon to southeast Alaska:

> "Strong genetic differentiation between the coho salmon of the lower and interior Fraser River drainages is apparent at both neutral (microsatellite) loci and a potentially adaptive (MHC) locus (Fig. 2, Table 2)." (irvine_etal2000StockStatus, p. 6)

> "Fraser River interior coho salmon are the most genetically distinctive component of species diversity included in genetic surveys of populations from Oregon to southeast Alaska at both coding (potentially adaptive) and non-coding (neutral) loci." (irvine_etal2000StockStatus, p. 9)

**Origin.** The recovery potential assessment, citing Northcote and Larkin 1989, has interior Fraser coho colonizing
from a refuge in the lower Columbia; the related upper Columbia coho are extinct:

> "It was during this period that Coho Salmon (and other species) colonized the interior Fraser River watershed from a glacial refugium in the lower Columbia River watershed (Northcote and Larkin 1989)." (arbeider_etal2020InteriorFraser, p. 6)

> "The IFC are the only remaining representatives of this genetic group." (arbeider_etal2020InteriorFraser, p. 6)

**Body and behaviour.** Interior Fraser adults are smaller than most coho of their age; juveniles are more
streamlined and have more stamina than coastal juveniles (Taylor and McPhail 1985a, as Arbeider et al. cite it):

> "Interior Fraser coho are smaller than most similar aged coho documented by Sandercock (1991) and Weitkamp et al. (1995)." (committeeonthestatusofendangeredwildlifeincanada2002COSEWICassessment, p. 20)

> "Juvenile IFC are more fusiform and have greater stamina compared to coastal populations (Taylor and McPhail 1985a)." (arbeider_etal2020InteriorFraser, p. 6)

They stray more among streams than coastal coho, by the 2007 conservation strategy's reading of tagged hatchery fish:

> "Information on the recovery of tagged hatchery fish from non-natal streams suggests that Interior Fraser Coho have a lower level of fidelity (i.e. more straying) to individual spawning streams than occurs in most coastal coho salmon." (interiorfrasercohorecoveryteamcanada_departmentoffisheriesandoceans2007Conservationstrategy, p. 13)

## How are they divided?

Into five conservation units: the North, South and Lower Thompson, the Fraser Canyon, and the Middle (or
Middle/Upper) Fraser above the Thompson confluence. The 2002 COSEWIC report proposed five subpopulations; the 2016
report, citing Holtby and Ciruna 2007, gives the five units and keeps one designatable unit, judging the evidence for
local adaptation within them too thin:

> "Within the interior Fraser, there appear to be at least five separate subpopulations (North Thompson, South Thompson, lower Thompson/Nicola, Fraser canyon, and upper Fraser) which should perhaps be considered as separate conservation/management units." (committeeonthestatusofendangeredwildlifeincanada2002COSEWICassessment, p. 15)

> "Holtby and Ciruna (2007) reviewed the available genetic and ecological data for all Coho Salmon populations within British Columbia and identified five groupings within the Interior Fraser River watershed that are genetically distinct and display ecological differences and so could be considered for separate conservation units (CU) for management." (schweigert_etal2017COSEWICassessmenta, p. 8)

> "However, the evidence supporting local adaptation within these units is based on minor differences in spawn timing of less than 1 week on average (Holtby and Ciruna 2007), and is insufficient to justify recognition as separate DUs within the Interior Fraser region." (schweigert_etal2017COSEWICassessmenta, p. 8)

## Where in the interior do they live?

Through the Fraser above Hells Gate, the Thompson the best known of it: about a quarter of the coho range in Canada,
with slightly more than half the spawners in the North and South Thompson. How far up the Fraser they are recorded is
`coho_upper_fraser.md`.

> "Interior Fraser Coho (IFC) are the Designatable Unit (DU) of Coho Salmon (Oncorhynchus kisutch) that spawns in the Fraser River watershed upriver from Hells Gate in British Columbia." (fisheriesandoceanscanada2019RecoveryPotential, p. 2)

> "Interior Fraser coho occupy a significant proportion (~25%) of the range of coho salmon within Canada." (committeeonthestatusofendangeredwildlifeincanada2002COSEWICassessment, p. 5)

> "Slightly more than half of recent estimates of the total population of 24 000 occur within the North and South Thompson watersheds." (committeeonthestatusofendangeredwildlifeincanada2002COSEWICassessment, p. 6)

## How far do they migrate?

Adults bound for the Thompson and the upper Fraser travel 550 km and more from the sea. Sandercock's distances:

> "In British Columbia, the long migration stocks travel about 510 km in the Skeena River; and, in the Fraser River system, they migrate 550 km in the South Thompson, 570 km in the North Thompson; and 680 km to the tributaries of the upper Fraser River." (sandercock1991LifeHistory, p. 405)

At sea, upper Fraser coho (above Hope) tend more than lower Fraser coho to go straight to the outer coast, by coded
wire tags:

> "3) they may migrate immediately to the outside marine waters off the west coast of Vancouver Island and off the central coast of B.C. The CWT data indicate that the upper Fraser coho stocks (above Hope, B.C.) tend to follow the last migratory pattern more than do the lower Fraser coho stocks." (departmentoffisheriesandoceans1996Fraserriver, p. 6)

The smolts' trip down the Fraser is in `coho_smolts.md`.

## When do they return and spawn, against coastal coho?

**Entering the river.** Interior Fraser coho pass the lower Fraser from late August to late October. DFO in 1996,
from Native net catches between Hope and North Bend, found the Thompson stocks in the same window as lower Fraser
coho but weighted to its early part:

> "Interior Fraser coho enter the lower Fraser River in late August and almost all appear to have entered the Fraser canyon area by late October." (irvine_etal2000StockStatus, p. 17)

> "The Thompson River stocks return to the Fraser River during the same period as the lower Fraser coho (late August to late December, Fig. 4), based on the Native net catches between Hope and North Bend (Fig. 1). However, the return timing of this stock group tends to be skewed toward the earlier part of the run." (departmentoffisheriesandoceans1996Fraserriver, p. 8)

**Spawning.** Thompson coho spawn from late October to January, lower Fraser coho into late February, by DFO's 1996
account. The 2016 COSEWIC report puts the interior Fraser peak in mid-November:

> "Most of the spawning generally occurs from late October to January, and the returning adults are almost entirely three year olds." (departmentoffisheriesandoceans1996Fraserriver, p. 8)

> "lower Fraser coho spawn over a greatly extended period, from late October to late February." (departmentoffisheriesandoceans1996Fraserriver, p. 7)

> "Interior Fraser Coho Salmon tend to spawn relatively late, with spawning activity peaking in mid-November, and often extending into January." (schweigert_etal2017COSEWICassessmenta, p. 13)

**Against coastal coho, the assessments differ.** Decker and Irvine reason that interior stream flows drop through
fall and winter, so early redds risk drying and freezing, and interior coho have likely adapted by spawning later. The 2016
COSEWIC report, citing Irvine, says the same. The 2020 recovery potential assessment, with the same reason, says
slightly earlier:

> "Whereas average discharge is higher in winter compared to summer in coastal streams, Interior Fraser streams generally experience declining hydrographs during the fall and winter as temperatures drop below freezing at higher elevations. This creates a risk of redds dewatering and freezing if spawning occurs too early. Interior Fraser Coho have likely adapted to these conditions by spawning later in the fall and winter, and in lake-headed streams where temperatures and discharge are relatively stable." (decker_irvine2013PreCOSEWICAssessment, p. 5)

> "Interior Fraser Coho are smaller than fish from other populations and have also evolved a somewhat later spawn timing to coincide with interior winter hydrology whereas coastal population spawn timing is driven by fall freshets (Irvine pers. comm. 2014)." (schweigert_etal2017COSEWICassessmenta, p. 8)

> "The IFC have smaller body size than fish from other populations and have also evolved a slightly earlier spawn timing to coincide with interior winter hydrology." (arbeider_etal2020InteriorFraser, p. 6)

DFO's 2019 advice sets the interior's snowmelt freshet against rain-fed coastal streams:

> "IFC reside in the river systems of the BC interior where hydrological regimes are highly influenced by temperature extremes, snowpack and associated melt-water supply. This results in a different timing for spring freshet events when compared to rain-dominated coastal streams." (fisheriesandoceanscanada2019RecoveryPotential, p. 2)

## How long do they stay in fresh water?

Most one year, then one winter at sea, returning at three. The two scale samples differ on the share
staying longer. The 2002 COSEWIC report (2,274 adults, from Irvine et al. 1999a, repeated by Decker and Irvine and the
2016 report) gives 7% with almost no jacks; the 2020 recovery potential assessment (7,261 fish, DFO's unpublished
data) gives 12%:

> "Most (93%) interior Fraser coho went to sea in their second year" (committeeonthestatusofendangeredwildlifeincanada2002COSEWICassessment, p. 20)

> "with a small proportion (7%) remaining in freshwater for one or two more years (n= 2274 adult coho aged with scale analysis). Almost all fish from this sample returned to freshwater after the normal 1 winter at sea; only 2 fish were aged as jacks and 6 as having spent more than 1 winter at sea." (committeeonthestatusofendangeredwildlifeincanada2002COSEWICassessment, p. 20)

> "Based on a 7,261 fish sample aged from scales, 88% went to sea in their second year (i.e. 1 year old fish), 12% reared in fresh water for an additional one year, and less than 1% were aged as either jacks (precocious mature males) or older than 4 years (DFO Fraser Stock Assessment unpublished data)." (arbeider_etal2020InteriorFraser, p. 8)

What may set the share staying a second year, and when the smolts leave, is in `coho_smolts.md`.

## Why did they decline, and how do the assessments weigh the causes?

Between them they name fishing, marine survival and freshwater habitat, and they differ on which weighed most.

**DFO, 1996**, for Fraser coho as a whole:

> "The apparent decline in the abundance of wild Fraser coho is largely attributed to excessive exploitation rates, habitat loss and decreased marine survival of smolts." (departmentoffisheriesandoceans1996Fraserriver, p. 3)

**Irvine et al., 2000**, for the Thompson: habitat played a role, but high fishing in years of low survival
mattered more. Among their land-use concerns are valley bottoms logged and then farmed:

> "A quantitative analysis of land use patterns in Thompson basin watersheds suggests that habitat alteration caused by human activities played a role in the decline of the aggregate although high exploitations during years of low survival were a more significant factor." (irvine_etal2000StockStatus, p. 17)

> "In the Thompson watershed many valley bottoms were initially logged, and subsequently used for agriculture (mainly livestock, dairy, and animal feed crops) for at least 50 years (Burt and Wallis 1997)." (irvine_etal2000StockStatus, p. 15)

**COSEWIC, 2002:** fishing first, because harvest was not cut as marine survival fell, with habitat a part:

> "The main reason for the decline in numbers of interior Fraser coho salmon is excessive fishing that resulted when harvest rates were not reduced quickly in response to climate-driven declines in marine survival. Freshwater habitat degradation also played a role -- coho declines were related to the intensity of human disturbance in the watershed." (committeeonthestatusofendangeredwildlifeincanada2002COSEWICassessment, p. 7)

**COSEWIC, 2016**, citing Decker et al. 2014: poor marine survival first, with freshwater threats continuing:

> "The trend in marine survival suggests that reduced productivity of Interior Fraser Coho Salmon is primarily a result of poor marine survival as opposed to reduced freshwater survival of smolts (Decker et al. 2014)." (schweigert_etal2017COSEWICassessmenta, p. 19)

> "There are a number of threats to the freshwater habitat related to invasive species, drought, increased water temperatures, land use, and increased urbanization." (schweigert_etal2017COSEWICassessmenta, p. iii)

**DFO, 2014 and 2019**, mark a fall in productivity after 1993, but start the earlier period in different years. The
2019 advice names smolt-to-adult survival a major driver, and ranks catchment changes, linear development and
farm and forestry effluents the top human threats:

> "Two distinct periods of productivity were evident in the observed data: a higher productivity period during 1978-1993 and a lower productivity period during 1994-2012." (fisheriesandoceanscanada2014AssessmentInterior, p. 2)

> "Productivity was considerably higher during 1987-1993 ... lowered smolt-to-adult survival was a major driver that reduced average productivity since return year 1994." (fisheriesandoceanscanada2019RecoveryPotential, p. 2)

> "The three highest ranked anthropogenic threats to IFC include modifications to catchment surfaces, linear development, and agricultural and forestry effluents." (fisheriesandoceanscanada2019RecoveryPotential, p. 2)

## How have they been listed?

Endangered by COSEWIC in 2002, not listed under SARA in 2006, and Threatened by COSEWIC in 2016; DFO's 2019 advice
and its management scenarios address a listing as threatened:

> "Designated Endangered in May 2002. Status re-examined and designated Threatened in November 2016." (schweigert_etal2017COSEWICassessmenta, p. iii)

> "In 2006 the federal Cabinet decided not to list the population under the Species at Risk Act (SARA)" (schweigert_etal2017COSEWICassessmenta, p. 36)

> "DFO Science was asked to complete a Recovery Potential Assessment (RPA) to provide science advice to inform the potential addition of Interior Fraser population of Coho to Schedule 1 of the Species at Risk Act (SARA)." (fisheriesandoceanscanada2019RecoveryPotential, p. 1)

> "This is a summary of the Fisheries and Oceans Canada (DFO) management scenarios for the potential listing of the Interior Fraser River population of coho salmon (hereafter IFR Coho) as threatened under the Species at Risk Act (SARA)." (fisheriesandoceanscanada2026SpeciesRisk, p. 1)

Outside SARA, DFO's summary has them managed as a major fish stock under the Fisheries Act, above its limit
reference point:

> "IFR Coho are prescribed as a major fish stock and subject to the Fish Stocks provisions under Fisheries Act." (fisheriesandoceanscanada2026SpeciesRisk, p. 2)

> "IFR Coho is above its LRP so a plan to rebuild the stock is not currently required." (fisheriesandoceanscanada2026SpeciesRisk, p. 2)

## What the documents read here do not settle

- **Spawn timing against coastal coho.** The assessments disagree on its direction, and none read here sets a
  measured interior run beside a coastal one; the 1996 overview gives the Thompson and lower Fraser windows from net
  catches.
- **The share staying two years in fresh water** differs between the two scale samples, and neither is broken down
  by conservation unit.
- **The weight of each cause of the decline** moves between assessments; the freshwater share is argued from land
  use across Thompson streams (Bradford and Irvine 2000, cited by Irvine et al. and both COSEWIC reports), which is
  held as an abstract only.
- **Held and not read for this file:** irvine_etal20012001Stock (the 2001 stock assessment), irvineInteriorFraser,
  folkes_etal2005Scientificadvice (allowable harm), decker_etal2014AssessmentInterior (the research document behind
  DFO's 2014 advice), fisheriesandoceanscanada2013ProceedingsPacific and fisheriesandoceanscanada2021ProceedingsPacific
  (the records of the 2013 and 2019 reviews), regionalcohoresponseteam1998CohoSalmon and
  bradford_wood2004reviewbiological. The store surfaced some of them; the passages quoted here come from the
  assessments that summarize them.

## How the quotes are checked

`scripts/0280-literature-verify.R` lists this file in `QUOTED` and checks each quote as it checks the evidence
table's: the citation key resolves to one item in the group library, and the passage's words occur in that item's PDF
text, or in an OCR of the page images where the citation says `OCR`. The file is read as GitHub renders it
(cmark-gfm). The gate proves the words are in the source; the meaning of each sentence around them was audited by
hand.
