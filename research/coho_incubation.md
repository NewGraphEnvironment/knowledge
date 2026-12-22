# Coho incubation: what the documents say

**Verified:** 2026-12-15 · **Produced by:** the `coho` store, searched with expectations written first
(`scripts/logs/rag/20261215_query_coho_287.log`); each passage read on its page of the group library's PDF;
every quote checked by `scripts/0280-literature-verify.R`, which lists this file in `QUOTED` · **Status:** complete
for its topic; gaps at the end.

Each claim is a plain sentence followed by the passage that carries it, quoted verbatim with its citation key and
page; pages are the printed ones. Where a source reports another study, the sentence names it, and every measured claim says where, BC first, or that the source does not say. Numbers already in
`data/literature_evidence.csv` are cited by data row (row N is file line N + 1), not restated.

Coho life history is read in six files: `coho_spawning.md` (spawning time and site choice), `coho_incubation.md`
(eggs and emergence), `coho_rearing.md` (fry and juveniles from spring to fall), `coho_overwintering.md` (winter),
`coho_smolts.md` (smolt age and migration) and `coho_interior_fraser.md` (the interior Fraser stock against coastal
coho). They are not a source for habitat thresholds: CO temperature limits are `thermal_requirements.md`, flow needs
`flow_requirements.md`, and the other values rows of `data/literature_evidence.csv`; the tuned rearing rule is
`coho_rearing_tuned.md`, and how far up the Fraser coho are recorded is `coho_upper_fraser.md`.

## In brief

- **Eggs spend the winter in the gravel.** In the Big Qualicum River (Vancouver Island) incubation, counted to fry
  migration, ran from December to May. The colder the water, the longer they take.
- **Fry come out in spring.** Fraser fry usually emerge from late April to late May; in the interior Fraser,
  emergence falls in the spring freshet.
- **Most eggs die before emergence.** Under average conditions a review puts survival to emergence at probably 15 to
  27 %; winter floods that move the gravel take a high share of the loss.
- **Fine sediment lowers survival** by cutting the flow of water and oxygen through the gravel and trapping fry. In
  Carnation Creek (Vancouver Island), coho egg loss was tied to peak winter discharge, and in the model of that
  creek's logging the change to coho came through warmer water and poorer habitat.

## How long do the eggs stay in the gravel?

Through the winter: months, set by temperature. Sandercock's review:

> "The length of time required for eggs to incubate in the gravel is largely dependent on temperature. The colder the temperature (down to almost freezing), the slower the developmental rate of the embryo and the longer the time to hatching." (sandercock1991LifeHistory, p. 414)

In the Big Qualicum River (east Vancouver Island), Fraser et al. 1983 reported how long the eggs incubated and the heat it
took. Sandercock relays both as time in the gravel, the total as spawning to emergence:

> "For coho of the Big Qualicum River, Fraser et al. (1983) found that the total heat requirement for incubation in gravel (spawning to emergence) was 1036 ± 138 degree (°C) days accumulated temperature units, which is the sum of the number of degrees (°C) over zero (of the incubation water) accumulated on a daily basis." (sandercock1991LifeHistory, p. 414)

> "The Big Qualicum River coho eggs and alevins were in the gravel ... from December until May for an average of 167 days (range 149-188 d)." (sandercock1991LifeHistory, p. 414)

Fraser et al.'s period, for both figures, runs from the median spawning date to the median date of fry migration
past a counting site (data row 1305). That is not emergence, so the row fills no to-emergence cell, and data rows 664 and 665
still record no coho degree-days to hatch or to emergence. Data row 1122 is Carnation Creek's model of emergence date from
February and March stream temperatures, and rows 1127 and 1138 tie earlier emergence there to warmer water.

Further south the time is shorter. In three Oregon coastal streams, Koski 1966, relayed by Sandercock:

> "Further south, in three Oregon coastal streams, Koski (1966) found that the average time from egg deposition to fry emergence was 110 days (range 104-115 d)." (sandercock1991LifeHistory, p. 414)

Hatching comes well before emergence. Sandercock gives times to hatch for Alaska and California, citing McPhail and
Lindsey 1970 and Shapovalov and Taft 1954:

> "McPhail and Lindsey (1970) gave a range of 42-56 days to hatching for Alaskan stocks, which is similar to the 48 days at 8.9°C and 38 days at 10.7°C for California stocks (Shapovalov and Taft 1954)." (sandercock1991LifeHistory, p. 414)

McMahon's US review, citing Shapovalov and Taft 1954 and Mason 1976a:

> "Incubation period varies inversely with temperature and usually lasts 35 to 50 days (Shapovalov and Taft 1954). Fry emerge 20 to 25 days after hatching (Mason 1976a)." (mcmahon1983Habitatsuitability, p. 2)

The interior Fraser status report gives a span of the same kind, without saying where it was measured:

> "Incubation takes 40-50 days depending on water temperature" (schweigert_etal2017COSEWICassessmenta, p. 13)

Hatch to emergence also turns on temperature, and less on oxygen:

> "The time from hatching, through yolk absorption, to fry emergence is also dependent on temperature and, to a lesser extent, on dissolved oxygen concentration." (sandercock1991LifeHistory, p. 414)

Incubation temperatures are data rows 564 and 567 (the review's criteria for spawning and incubation) and 589–596
(egg, alevin and fry survival and development against temperature, mostly from laboratory work).

## What do alevins do in the gravel?

They go deeper after hatching, live mostly on the yolk, and turn upward near emergence. Sandercock, citing Dill 1969,
a study of how alevins move through gravel, without saying where Dill worked:

> "In a study of intergravel movement of alevins, Dill (1969) found that, after hatching, the alevins moved a varying distance downward in the gravel, depending on gravel size." (sandercock1991LifeHistory, p. 414)

> "This downward movement would appear to be an adaptive mechanism to prevent premature emergence of alevins that are located close to the surface of the gravel bed. At this stage the larval fish have a well-defined yolk sac that is gradually absorbed." (sandercock1991LifeHistory, p. 414)

> "Towards the end of the incubation period, the alevins reverse their downward movement in the gravel and begin making excursions upward (Dill 1969)." (sandercock1991LifeHistory, p. 415)

> "The deeper the alevins are found in the gravel, the longer the time for emergence. At this stage of emergence, yolk sac absorption is virtually complete (Plate 19)." (sandercock1991LifeHistory, p. 415)

Buried deep, the eggs are out of reach of fish that eat them; the interior Fraser recovery assessment, citing two
studies of sockeye (Steen and Quinn 1999; Foote and Brown 2011), as its reference list shows:

> "The fertilized eggs are functionally immobile until the egg develops into an alevin. The eggs must remain buried deep in the gravel otherwise other predatory fishes, such as cottids, will eat them" (arbeider_etal2020InteriorFraser, p. 34)

## When do the fry emerge?

In spring. For the Fraser:

> "Juveniles emerge usually from late April to late May" (departmentoffisheriesandoceans1996Fraserriver, p. 6)

In the interior Fraser, emergence meets the spring freshet:

> "In the interior Fraser River watershed, fry emergence corresponds with periods of high discharge, and fry likely colonize flooded habitats created by the spring freshets." (interiorfrasercohorecoveryteamcanada_departmentoffisheriesandoceans2007Conservationstrategy, p. 32)

The interior Fraser status report gives a wider window, without saying where it was measured:

> "fry emerge from the gravel between March and July" (schweigert_etal2017COSEWICassessmenta, p. 13)

McMahon's US review gives a narrower one:

> "Coho fry emerge from the gravel from early March to mid-May." (mcmahon1983Habitatsuitability, p. 2)

In California, Shapovalov and Taft 1954 found shallow burial, clean gravel and warm water bring emergence on, and that
fry come out at night:

> "Shallow burial in clean, loose gravel, and relatively warm water temperatures all contributed to early emergence. They also found that the fry emerged primarily at night." (sandercock1991LifeHistory, p. 415)

In Oregon, Koski 1966 found a redd's fry emerge over weeks:

> "Emergence from the redds he sampled continued over a period of 10-47 days with a mean of 35 days. Emergence time was prolonged in those sites having a high proportion of fine sediments." (sandercock1991LifeHistory, p. 415)

Sandercock, citing Scrivener and Andersen 1982 without saying where they worked, sets late emergence in cold streams
against early emergence in warm ones:

> "In cold water systems, fry emerge later in the spring and, in so doing, may avoid spring freshets and the risk of being swept downstream; but they also have a shorter growing period (Scrivener and Andersen 1982)." (sandercock1991LifeHistory, p. 415)

## How many eggs survive to emergence?

Usually few. Sandercock's review gives a range by conditions, citing Neave 1949 (whose work he cites for the
Cowichan River, BC), Crone and Bond 1976 (Sashin Creek, Alaska) and Shapovalov and Taft 1954 (California):

> "Under very harsh conditions, no eggs will survive; under average conditions, probably 15%-27% will survive to emergence (Neave 1949; Crone and Bond 1976); and under very favourable conditions 65%-85% will survive (Shapovalov and Taft 1954)." (sandercock1991LifeHistory, p. 414)

Redds measured one by one vary from none to most. In California and Oregon:

> "Briggs (1953) examined 22 California coho redds and found that the average egg-to-fry survival was 74.3%; Koski (1966) sampled 21 coho redds in three Oregon coastal streams and found that survival ... ranged from 0% to 78% with a mean of 27.1 %" (sandercock1991LifeHistory, pp. 414-415)

Neave put coho's higher survival, compared with other salmonids, down to better sites with stable flow and less
crowding:

> "Neave (1949) observed that the high ... survivals achieved by coho in comparison with other salmonids was due to the selection of better spawning sites in areas of good flow stability and to less crowding." (sandercock1991LifeHistory, p. 415)

DFO's Coho Response Team gives a figure for natural spawning beside hatchery fry releases, with no source or place:

> "For a fry release, about 90% of the eggs taken would survive to be released as fry, compared to 10-20% survival for natural spawning." (regionalcohoresponseteam1998CohoSalmon, p. 51)

For the interior Fraser there are no measurements:

> "There are no data to accurately estimate egg to emergent fry survival rates in a region where, typically, autumn droughts are followed by severe winter freezing conditions." (interiorfrasercohorecoveryteamcanada_departmentoffisheriesandoceans2007Conservationstrategy, p. 64)

## What lowers survival?

Floods that move the gravel, fine sediment, low flows that dry or freeze the redds, and predators and disease.

**Floods and scour.** Sandercock:

> "Winter flooding, with the disruptive effects of gravel movement, accounts for a high proportion of the loss. However, low flows, freezing of gravel, heavy silt loads, bird and insect predators, and infections, such as those by the fungus Saprolegnia, all take their toll." (sandercock1991LifeHistory, p. 414)

In Carnation Creek, on the west coast of Vancouver Island, Holtby and Scrivener modelled coho egg survival on the peak
winter discharge during incubation, and suggest the link could reflect scour (Holtby and Healey 1986) and poorer
gravel where the eggs lie (Scrivener and Brownlee 1989):

> "The relationship between egg mortality and peak discharge could reflect the role of peak discharge events in gravel scour (Holtby and Healey 1986) and the inverse relationship between peak discharge and gravel quality of the stream bed at the depth where coho salmon eggs incubate (Scrivener and Brownlee 1989)." (holtby_scrivener1989Observedsimulated, p. 68)

**Low water and ice.** For coho in general, the interior Fraser reviews list these threats to eggs (Decker and
Irvine's sentence is COSEWIC 2002's, word for word):

> "Low or high flows, freezing temperatures, siltation, predation, and disease can reduce egg survival." (decker_irvine2013PreCOSEWICAssessment, p. 5)

> "Natural fluctuation in flow can cause dewatering, freezing, and hypoxia, which may limit egg and alevin survival." (arbeider_etal2020InteriorFraser, p. 63)

The interior risk, that falling winter flows dewater and freeze redds spawned too early, is quoted in
`coho_interior_fraser.md`.

**Fine sediment.** Fines in the gravel cut survival and can hold fry in. McMahon's US review, citing field studies,
Koski 1966's in Oregon among them, and laboratory work:

> "An inverse relationship between percent fines < 3.3 mm and emergence of fry has been well established in field (Koski 1966; Hall and Lantz 1969; Cloern 1976) and laboratory (Phillips et al. 1975) experiments." (mcmahon1983Habitatsuitability, p. 4)

Sandercock, citing Koski 1966, Phillips et al. 1975 (a laboratory study, as McMahon notes) and Tagart 1984, a study the
review does not place:

> "If the gravel is heavily compacted or loaded with fine sediment and sand, the fry may not be able to get out of the gravel" (sandercock1991LifeHistory, p. 415)

> "Where the gravel/sand mixture was 70% sand (particle size <3.3 mm), survival to emergence was only 8% (Phillips et al. 1975)." (sandercock1991LifeHistory, p. 415)

> "Tagart (1984) suggested that the high proportion of fines in the gravel effectively reduced the dissolved oxygen levels available and resulted in smaller emergent fry." (sandercock1991LifeHistory, p. 415)

McMahon names oxygen as what the gravel supplies, and, citing Mason 1976a and four other studies, what follows when
gravel permeability, water velocity or oxygen concentration, alone or together, bring the oxygen in the gravel below
saturation:

> "Survival and emergence of embryos and alevins is greatly influenced by D.O. supply within the redd (Mason 1976a)." (mcmahon1983Habitatsuitability, p. 5)

> "acting alone or in combination, reduces the intragravel ... supply below saturation, hypoxial stress occurs, resulting in delayed hatching and emergence, smaller size of emerging fry, and increased incidence of developmental abnormalities" (mcmahon1983Habitatsuitability, p. 5)

Winter floods can carry the silt in. Sandercock, citing Neave and Wickett 1953:

> "Winter storms often cause excessive siltation that may smother eggs and inhibit intergravel movement of alevins (Neave and Wickett 1953)." (sandercock1991LifeHistory, p. 410)

**Logging, as the sources state it.** The interior Fraser recovery assessment, citing Wise et al. 2004 on logging and
sedimentation and Chapman 1988 and Meehan 1992 on what fine sediment does to eggs, names fine sediment from logging as
a threat:

> "It is well established that logging practices may destabilize sediments and increase sedimentation in adjacent and downstream fish habitat with the additional increased risk of landslides that can affect connectivity (Wise et al. 2004)." (arbeider_etal2020InteriorFraser, p. 54)

> "Fine sediments have more direct impacts than coarse, primarily by reducing egg survival through decreasing oxygen circulation, intrusion of fine sediments and preventing fry from emerging from redds (Chapman 1988, Meehan 1992)." (arbeider_etal2020InteriorFraser, p. 54)

In Carnation Creek, logged during the study, Holtby and Scrivener's direct estimate of logging effects differed by
species. More fines in the gravel lowered chum incubation survival; for coho the effect came through warmer water and
poorer habitat:

> "The decrease in chum salmon escapements resulted from earlier fry migration that was associated with increased spring temperatures and from poorer incubation survivals associated with increases of fines in the spawning gravels (Table 4)." (holtby_scrivener1989Observedsimulated, p. 75)

> "For coho salmon, the temperature changes observed after logging were associated with a 3.6 % decrease in escapements (Table 5). Further partitioning the temperature effect indicated that earlier fry emergence associated with increased temperatures during February and March was associated with an increase of 23.3 % in escapements while earlier smolt emigration associated with increased temperatures in April was associated with a decrease of 31.8 %." (holtby_scrivener1989Observedsimulated, p. 75)

The paper notes that the two temperature effects are not additive:

> "Note that the temperature effects are not additive because of the nonlinearities embodied in several of the sub-models." (holtby_scrivener1989Observedsimulated, p. 75)

> "The reductions in habitat quality that were observed after logging reduced escapements by 8.4 %." (holtby_scrivener1989Observedsimulated, p. 75)

**Crowding.** Where spawners crowd, spawning efficiency falls, Semko thought probably because eggs already laid are dug
up. Sandercock, citing Semko 1954 in Kamchatka:

> "Semko (1954) observed that spawning efficiency is decreased when there is a high density of spawners on the grounds, probably not as a result of congested deposition of eggs but because previously deposited eggs were dug up and lost." (sandercock1991LifeHistory, p. 410)

## What the documents read here do not settle

- **Incubation in the interior.** No document read gives time to hatch, time to emergence or egg survival measured in
  an interior Fraser stream; the interior status documents relay coastal and US figures, and the recovery team says
  there are no data. The Coho Response Team's natural-spawning figure names no place.
- **Degree-days to emergence.** No document read measures coho degree-days to emergence: Sandercock's
  spawning-to-emergence total is Fraser et al.'s, which runs to fry migration past a counting site (data row 1305),
  and data rows 664 and 665 record none.
- **Fines measured in BC for coho.** The fine-sediment figures are from Oregon, the laboratory and a study the
  review does not place (Tagart 1984), and the Carnation Creek gravel effect was estimated for chum.
- **Works held without a PDF that bear on it:** Holtby 1988, on earlier emergence after logging at Carnation Creek
  (data row 1138 quotes its abstract).
- **Read and not quoted:**
  - fisheriesandoceanscanada2019RecoveryPotential, which repeats Arbeider et al.'s incubation and emergence
    paragraphs;
  - irvineInteriorFraser, which says only that fry emerge the following spring;
    committeeonthestatusofendangeredwildlifeincanada2002COSEWICassessment, which says the same and is the source of
    Decker and Irvine's egg-threat sentence;
  - mull_wilzbach2007SelectionSpawning, which cites the fines literature without measuring survival.

## How the quotes are checked

`scripts/0280-literature-verify.R` lists this file in `QUOTED` and checks each quote as it checks the evidence
table's: the citation key resolves to one item in the group library, and the passage's words occur in that item's PDF
text, or in an OCR of the page images where the citation says `OCR`. The file is read as GitHub renders it
(cmark-gfm). The gate proves the words are in the source; the meaning of each sentence around them was audited by
hand.
