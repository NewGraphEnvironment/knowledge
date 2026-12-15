# Coho smolt age and migration: what the documents say

**Verified:** 2026-12-15 · **Produced by:** the `coho` store, searched with expectations written first
(`scripts/logs/rag/20261215_query_coho_287.log`); each passage read on its page of the group library's PDF;
every quote checked by `scripts/0280-literature-verify.R`, which lists this file in `QUOTED` · **Status:** complete
for its topic; gaps at the end.

Each claim is a plain sentence followed by the passage that carries it, quoted verbatim with its citation key and
page; pages are the printed ones. Where a source reports another study, the sentence names it, and every claim says
where it was measured, BC first, or that the source does not say. Numbers already in
`data/literature_evidence.csv` are cited by data row (row N is file line N + 1), not restated.

Coho life history is read in six files: `coho_spawning.md` (spawning time and site choice), `coho_incubation.md`
(eggs and emergence), `coho_rearing.md` (fry and juveniles from spring to fall), `coho_overwintering.md` (winter),
`coho_smolts.md` (smolt age and migration) and `coho_interior_fraser.md` (the interior Fraser stock against coastal
coho). They are not a source for habitat thresholds: CO temperature limits are `thermal_requirements.md`, flow needs
`flow_requirements.md`, and the other values rows of `data/literature_evidence.csv`; the tuned rearing rule is
`coho_rearing_tuned.md`, and how far up the Fraser coho are recorded is `coho_upper_fraser.md`.

## In brief

- **Most coho go to sea after one winter in fresh water.** In BC, fish that stay a second winter are a small share
  of most stocks, though Carnation Creek on Vancouver Island is an exception. Across western North America smolt age
  rises with latitude, and where juveniles grow slowly they may stay longer.
- **Smolts leave in spring, mostly at night.** In southern BC the run's midpoint falls in May; from the main study pond
  on the Coldwater River (Nicola system, Thompson drainage) it peaked in May and June 1986 with the river's peak flow.
  At Carnation Creek, April warmth predicted the date, and in Holtby and Scrivener's model of the years after logging,
  earlier emigration went with fewer returning adults.
- **Most return in their third year, after sixteen months at sea.** Jacks are males that return after four to six
  months; smolts that leave early and large tend to produce more of them.
- **How many smolts a stream produces follows its length.** Within that, smolt numbers follow pools and ponds in western
  Washington streams; the loss of beaver ponds was the largest source of lost smolt capacity in the Stillaguamish basin;
  and low-gradient side channels of the Cowichan River in BC yielded far more smolts per area than the Big Qualicum.

## How long do coho stay in fresh water before going to sea?

Most coho spend one winter in fresh water and migrate the next spring; some stay two to four winters. Sandercock's
review:

> "Throughout a large part of their range in North America coho typically spend one winter in fresh water after emergence from the gravel and migrate downstream as yearling (age 1.)" (sandercock1991LifeHistory, p. 424)

> "In some river systems, coho may stay two, three, or even four winters in fresh water before migrating to sea" (sandercock1991LifeHistory, p. 424)

**In BC, older smolts are few.** Sandercock reads the share from adult ages, citing Foerster 1955:

> "with age 1.1 fish comprising 95% of the stock in British Columbia (Foerster 1955)" (sandercock1991LifeHistory, p. 405)

Carnation Creek, on the west coast of Vancouver Island, is the BC exception, Sandercock citing Andersen and Narver
1975. Further north, two-year-olds are common:

> "An atypical example for British Columbia is the coho stock of Carnation Creek on the west coast of Vancouver Island; in one year (1974) the incidence of two-year-old ... was 58.4%, and the average of the three previous years was still high at 46.0% (Andersen and Narver 1975)." (sandercock1991LifeHistory, p. 424)

> "The occurrence of a high proportion of two-year-olds is much more common in the north. For example, the Taku River had a 54% incidence of two-year-olds (Meehan and Siniff 1962)" (sandercock1991LifeHistory, p. 424)

**Age rises with latitude.** Bradford et al. assembled smolt counts from streams across western North America; north
of 48°N, smolt age rose with latitude:

> "For streams north of 48°N, where variation in smolt age was observed, we found a positive relation between age and latitude" (bradford_etal1997EmpiricalReview, p. 53)

**Growth sets the age.** Bradford et al., citing Holtby 1988, presume a shorter growing season in the north keeps
juveniles from reaching smolt size in a year; Sandercock says the same of conditions that slow growth:

> "Presumably it is due to the shorter growing season in northern rivers, which prevents juveniles from reaching sufficient size" (bradford_etal1997EmpiricalReview, p. 55)

> "In the more southerly part of their range, where temperatures and food availability are better, coho reach migrant size ... in about fifteen months. However, in areas where conditions are less conducive to growth, they may require an additional one or two years to reach this size." (sandercock1991LifeHistory, p. 423)

At Carnation Creek, the share of fingerlings that smolted after one winter rose with their size the fall before.
It also rose as main-channel habitat got worse after logging, and Holtby and Scrivener suspect more of the smolts
then came from off-channel habitat on the valley floor:

> "The proportion of sub-yearling fingerlings that smolted increased with the mean size of the fingerlings in the preceding fall, possibly a reflection of a size-threshold that must be obtained before smolting occurs. The proportion that smolted also increased as habitat quality fell." (holtby_scrivener1989Observedsimulated, p. 70)

> "We suspect that as the quality of winter habitat in the main channel (indexed by HQiw) fell after logging, an increasing proportion of smolt production was originating from the off-channel habitat on the valley floor." (holtby_scrivener1989Observedsimulated, p. 70)

On the Coldwater River (Nicola system, interior BC), coho grew faster in off-channel ponds than in the river
(`coho_rearing.md`), and Swales and Levings suggest pond fish may smolt earlier:

> "coho of a given age may smoltify earlier in the ponds than in the river." (swales_levings1989RoleOffChannela, p. 239)

For the interior Fraser, Arbeider et al. suggest the share that stays two years may depend on the spring freshet
and the off-channel habitat it connects. The interior Fraser shares by age are in `coho_interior_fraser.md`.

> "A small proportion of juveniles may spend two years in fresh water, and for IFC this proportion appears to be affected by the magnitude of the spring freshets connectivity to off-channel rearing habitats." (arbeider_etal2020InteriorFraser, p. 8)

## How big are smolts?

Around 10 cm. Sandercock, citing Gribanov 1948 on Kamchatkan coho, reports that a fork length of 10 cm seemed to be a
threshold for going to sea:

> "Gribanov (1948) observed that a fork length of 10 cm seemed to be a threshold for smoltification." (sandercock1991LifeHistory, p. 424)

In Waddell Creek, California, Sandercock citing Shapovalov and Taft 1954:

> "Shapovalov and Taft (1954) found that coho from Waddell Creek, California, migrated at an average length of 11.5 cm (range 7.5-16.5 cm)." (sandercock1991LifeHistory, p. 424)

At Carnation Creek, a two-year-old smolt's size followed its size the fall before:

> "The sizes of the 2-yr-old smolts were proportions of the sizes of the yearlings in the preceding fall." (holtby_scrivener1989Observedsimulated, p. 71)

Across western North America, longer streams tended to produce larger yearling smolts:

> "Longer streams tended to produce larger age-1 smolts (Figure 5)." (bradford_etal1997EmpiricalReview, p. 53)

In the West Fork Smith River (Oregon), smolt length rose with degree-days accumulated from January 1 to capture (data
row 1134), which the authors read mainly as an index of the date the smolt left. Fall size and winter survival are
`coho_overwintering.md`.

## When do smolts migrate, and what sets the time?

In spring. Sandercock, citing Shapovalov and Taft 1954, lists the factors:

> "The migration of coho downstream towards the sea begins in spring. Factors that tend to affect the time of migration include: the size of the fish, flow conditions, water temperature, dissolved oxygen levels, day length, and the availability of food (Shapovalov and Taft 1954)." (sandercock1991LifeHistory, p. 422)

**BC dates.** On the Big Qualicum River (Fraser et al. 1983), at Carnation Creek (Andersen and
Narver 1975) and at Lakelse Lake in the Skeena system (Foerster 1952), Sandercock citing each:

> "the migration duration averaged 119 ± 28 days and that the midpoint of the migration occurred on 26 May" (sandercock1991LifeHistory, p. 423)

> "Andersen and Narver (1975) found that the midpoint for two-year-old smolts migrating out of Carnation Creek on the west coast of Vancouver Island was reached on 9 May." (sandercock1991LifeHistory, p. 423)

> "In northern British Columbia, at Lakelse Lake, the coho outmigration in 1952 took place between 13 May and 14 June (Foerster 1952)." (sandercock1991LifeHistory, p. 423)

Sandercock, citing Drucker 1972, puts the migration later the further north:

> "Drucker observed that, in general, the higher the latitude the later the migration" (sandercock1991LifeHistory, p. 423)

**In the interior.** From the main study pond on the Coldwater River, in 1986, smolts left in late spring with the
river's peak flow and warming water:

> "Smolt outmigration from the main study pond occurred in late spring with peak outmigration in May and June coinciding with peak river discharge and increasing water temperatures in the main river and pond." (swales_levings1989RoleOffChannela, p. 232)

Interior Fraser smolts travel down the Fraser in spring and early summer, taking 10 to 16 days to reach the lower
river (Chittenden et al. 2010, as the COSEWIC report cites it). Most juvenile Fraser coho reach the Strait of Georgia
in May and June (Healey 1978 and Whitehouse and Levings 1989, as DFO 1996 cites them):

> "After one year in freshwater, juvenile Coho Salmon from the Interior Fraser migrate down the Fraser River in the spring and early summer and enter the Strait of Georgia. Tagging indicates that it takes from 10-16 days to migrate from the interior to the lower Fraser River (Chittenden et al. 2010)." (schweigert_etal2017COSEWICassessmenta, p. 13)

> "Most juvenile Fraser River coho enter the Strait of Georgia in May and June (Healey 1978, Whitehouse and Levings 1989), usually in their second year of life." (departmentoffisheriesandoceans1996Fraserriver, p. 6)

**Temperature.** At Carnation Creek, the median emigration date of both smolt ages was predicted from April's
accumulated warmth. In Holtby and Scrivener's model of the years after logging, earlier emigration with warmer Aprils
went with fewer returning adults, while earlier fry emergence went with more:

> "Sub-model 10 predicts the median date of smolt emigration for both smolt age groups from the Celsius thermal summations for April" (holtby_scrivener1989Observedsimulated, p. 71)

> "Further partitioning the temperature effect indicated that earlier fry emergence associated with increased temperatures during February and March was associated with an increase of 23.3 % in escapements while earlier smolt emigration associated with increased temperatures in April was associated with a decrease of 31.8 %." (holtby_scrivener1989Observedsimulated, p. 75)

**Flow.** In Klamath River tributaries (California), smolts left as flow rose where flows are natural, but as flow
fell in the irrigated Scott and Shasta rivers:

> "In tributaries with naturally regulated flows, our smolt migration model indicated that there is an increased likelihood of emigrating during periods of increasing discharge" (manhard_etal2018Estimatingfreshwater, p. 72)

> "Conversely, in the artificially regulated Scott and Shasta Rivers, our smolt migration models indicated that emigration probability increases dramatically during and following periods of decreasing discharge" (manhard_etal2018Estimatingfreshwater, p. 72)

**At night.** On the Taku River, Sandercock citing Meehan and Siniff 1962:

> "As indicated earlier, the bulk of the seaward migration takes place at night. Meehan and Siniff (1962) found that on the Taku River (British Columbia) the peak migration occurred daily between 2300 h and 0300 h." (sandercock1991LifeHistory, p. 423)

## How long do they stay at sea, and what are jacks?

Most coho return in their third year after about sixteen months at sea; jacks are males that return after four to
six months. Sandercock's review:

> "Throughout their normal range, the majority of coho mature in their third year of life, having spent about four to six months in incubation and up to fifteen months rearing in fresh water, followed by a sixteen-month growing period in sea water." (sandercock1991LifeHistory, p. 405)

> "Some of the males mature precociously and return to spawn after only four to six months in sea water and are referred to as" (sandercock1991LifeHistory, p. 405)

Smolts that leave early and large tend to produce many jacks, Sandercock citing Bilton et al. 1984. At Carnation
Creek jacks were a large share of the return (Andersen and Narver 1975):

> "It has been well demonstrated by Bilton et al. (1984) that coho that migrate earlier than average, and at a size larger than average, tend to produce a high rate of jack returns." (sandercock1991LifeHistory, p. 406)

> "Andersen and Narver (1975) also observed a high rate (32%) for jack returns in a wild coho population in Carnation Creek, British Columbia." (sandercock1991LifeHistory, p. 406)

Interior Fraser coho return almost all at three years with very few jacks: `coho_interior_fraser.md`.

## How many smolts does a stream produce?

**Stream length first.** Across streams in western North America, mean smolt numbers followed stream length; the
long-term flow regime showed no detectable effect:

> "We found that coho salmon smolt abundance was mostly correlated with stream length, suggesting that in a very general sense smolt production is likely limited by the availability of physical habitat." (bradford_etal1997EmpiricalReview, p. 54)

> "However, our analysis suggests that the long-term average discharge regime of a stream does not produce a detectable impact on the average production of coho salmon smolts." (bradford_etal1997EmpiricalReview, p. 55)

Smolts per kilometre were highest in the middle latitudes of the range:

> "indicated smolt production was lowest and least variable at the edges of the latitudinal range, and highest and most variable in the middle latitudes (Figure 2)." (bradford_etal1997EmpiricalReview, p. 52)

**BC streams.** Sandercock gives the Big Qualicum River's yield per area, citing Lister and Walker 1966, and
low-gradient side channels of the Cowichan River (Vancouver Island) that yielded far more, both counted per 100 square
metres of stream, citing Armstrong and Argue 1977:

> "Lister and Walker (1966) determined that in the Big Qualicum River, 19.1 smolts were produced per 100 ... of wetted stream area measured at low flow." (sandercock1991LifeHistory, p. 417)

> "Armstrong and Argue (1977), in their assessment of some ... side channels of the Cowichan River that appeared to be rich in insect fauna, found that there were 125-141 smolts produced per 100" (sandercock1991LifeHistory, p. 417)

On the Coldwater River (interior BC), Swales and Levings cite a preliminary estimate for the whole river (Wightman
1979):

> "estimated from preliminary sampling to be around 30 000 or 300 smolts per kilometre of river (Wightman 1979)" (swales_levings1989RoleOffChannela, p. 241)

In northern BC (the Lachmach, Babine and Toboggan Creek systems), Donas and Saimoto, citing Holtby et al. 1999, say
more spawners do not bring proportionately more smolts:

> "the number of smolts produced per spawner decreases when escapements are high (Holtby et al. 1999)" (donas_saimoto1999UpperBulkley, p. 79)

**Slow water.** In western Washington streams, smolt density followed pool and pond density, and fell with steeper
valleys, more roads and steeper streams:

> "we found that pool and pond densities served as good predictors of smolt density" (sharma_hilborn2001Empiricalrelationships, p. 1453)

> "We also found that lower valley slopes, lower road densities, and lower stream gradients were correlated with higher smolt density." (sharma_hilborn2001Empiricalrelationships, p. 1453)

In the Stillaguamish River basin (Washington), the loss of beaver ponds cost the most smolt production capacity:

> "found that the greatest reduction in coho salmon smolt production capacity originated from the extensive loss of beaver ponds." (pollock_etal2004ImportanceBeaver, p. 749)

Where winter habitat is short, adding it raised smolt numbers in two Oregon coast streams: `coho_overwintering.md`.

**Summer heat and winter floods.** In the Scott River (Klamath basin, California), adding summer temperature and
winter discharge to spawner numbers raised the share of the variation in smolt numbers the model explained:

> "the estimated R2 of the smolt abundance model improved from 0.48 to 0.96 with the inclusion of temperature during the summer and discharge during the winter." (manhard_etal2018Estimatingfreshwater, p. 70)

## What the documents read here do not settle

- **Smolt size in BC streams.** Sandercock lists smolt lengths for Carnation Creek, the Cowichan and Big Qualicum
  rivers and Cultus Lake, but the PDF's text reads smolts as smelts there, so they are not quoted. No held document
  measures smolt size in an interior BC stream.
- **Interior smolts by stream.** The only interior trap record read here is the Coldwater River main study pond's, in
  1986, and the only interior yield the Coldwater's preliminary estimate.
- **Held without a PDF:** Holtby 1988 (the growing-season explanation Bradford et al. cite for northern smolt age)
  and Beechie et al. 1994 (the share of production from tributaries).
- **Read and not quoted:**
  - ebersole_etal2009ModelingStream, cited by data row 1134;
  - pess_etal2011InfluencesBody, Lake Washington smolts leaving in spring;
  - quinn_peterson1996influencehabitat, fall size against smolt survival, which is `coho_overwintering.md`;
  - rosenfeld_etal2008EffectsSide, which found smolt production not significantly different between stream-type and
    pond-type side channels in BC and the Pacific Northwest, on limited and variable data;
  - solazzi_etal2000Effectsincreasing, nickelson_etal1992SeasonalChanges, peterson1982PopulationCharacteristics and
    ebersole_etal2006JuvenileCoho, on smolt numbers and size against winter habitat and fall size, quoted in
    `coho_overwintering.md`;
  - reeves_etal1989Identificationphysical, on the habitat that limits smolt production; its habitat classes are quoted
    in `coho_rearing.md`.

## How the quotes are checked

`scripts/0280-literature-verify.R` lists this file in `QUOTED` and checks each quote as it checks the evidence
table's: the citation key resolves to one item in the group library, and the passage's words occur in that item's PDF
text, or in an OCR of the page images where the citation says `OCR`. The file is read as GitHub renders it
(cmark-gfm). The gate proves the words are in the source; the meaning of each sentence around them was audited by
hand.
