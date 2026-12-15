# Bull trout forms and listed units: what the documents say

**Verified:** 2026-12-06 · **Produced by:** the `bull_trout` store, searched with expectations written first
(`scripts/logs/rag/20261116_query_bull_trout_198.log`); each passage read on its page of the group library's PDF;
every quote checked by `scripts/0280-literature-verify.R`, which lists this file in `QUOTED` · **Status:** complete
for its topic; gaps at the end.

Each claim is a plain sentence followed by the passage that carries it, quoted verbatim with its citation key and
page; pages are the printed ones, except the two federal registry pages and the 2025 COSEWIC report (the library holds
prints of web pages) and the covers of the COSEWIC reports, where the page is the PDF's. Where a source reports
another study, the sentence names it, and every claim says where it was measured: a BC drainage, or Montana, Oregon,
Washington or Alberta. Numbers already in `data/literature_evidence.csv` are cited by data row (row N is file line N +
1), not restated.

Bull trout life history is read in four files: `bull_trout_forms.md` (forms and where the units are listed),
`bull_trout_migration.md` (spawning runs and water temperature), `bull_trout_redds.md` (redd sites and eggs) and
`bull_trout_juveniles.md` (fry and juveniles). They are not a source for habitat thresholds: spawning gradient and
channel size are `bt_spawning.md` and `habitat_literature.md`, and the tuned rules are `tuning/bull_trout_rearing.md` and `tuning/bull_trout_spawning.md`.

## In brief

- **Three forms inland, a fourth on the south coast.** Bull trout grow up in small, cold streams. A resident form
  stays there all its life, small and early maturing, usually cut off by falls, fast water or, in the south, warm water.
  A fluvial form moves down to a large river to grow, and an adfluvial form moves to a lake or reservoir; both come back
  to small streams to spawn, large and late maturing. In Canada a sea-run form occurs only on BC's south coast, in the
  southern genetic lineage. The forms often share a watershed and its spawning streams.
- **Five units in Canada, four of them in BC; two on Schedule 1.** COSEWIC splits Canada's bull trout into five
  designatable units. The South Coast and Western Arctic units are listed as Special Concern under the Species at Risk
  Act. COSEWIC moved the Pacific unit, the rest of BC's Pacific drainages, from Not at Risk to Special Concern in 2025.

## What are the forms, and do they mix?

**The three forms.** The reviews describe stream-resident, fluvial and adfluvial forms. The resident form spends its
whole life in small streams. The fluvial form lives in large rivers and the adfluvial form in lakes or reservoirs, and
both migrate to smaller streams to spawn.

> "Throughout much of its geographic distribution three life-history types are common: adfluvial, fluvial, and stream-resident populations. The adfluvial life-history involves migrations between lakes or reservoirs and spawning rivers or streams. The fluvial life-history form lives in large rivers and often migrates to smaller rivers or streams to spawn. In contrast, the stream resident form is non-migratory and spends its entire life in small streams." (mcphail_baxter1996reviewbull, p. 12)

A BC stock report on the Pine (Peace) and upper Kootenay watersheds opens, citing Rieman and McIntyre 1993, with the
migratory forms rearing in the natal tributary first and returning to it to spawn:

> "Migratory fish live in tributary streams for the first few years and then migrate either to larger rivers (fluvial form) or lakes (lacustrine or adfluvial form) to mature before returning to natal tributaries to spawn. Resident fish remain in small headwater streams throughout their entire life history" (pollard2001LifeHistory, p. 2)

**Where the resident form lives.** McPhail and Baxter place stream residents in headwater streams, usually cut off
from other populations by falls, fast water or, in the south, warm water. In the Arrow Lakes tributaries (BC), Ladell found the two patterns split at waterfalls.

> "Stream-resident bull trout usually are separated from other populations by some barrier (typically falls or velocity barriers and in the south by areas of high temperature). Consequently, stream-resident populations are associated with headwater streams in mountainous regions where cold water and velocity barriers are common." (mcphail_baxter1996reviewbull, p. 12)

> "Bull trout populations in the Arrow Lakes exhibit two distinct life history patterns depending on whether they live above or below waterfall barriers. Migratory populations utilize the lower reaches of tributaries for spawning and rearing but resident populations carry out their entire life history upstream of waterfall barriers." (ladell2003EcologyLife, p. ii)

In the Williston Reservoir watershed (BC, Peace), Hagen and Weber expect the resident form where migrants are cut
off or few:

> "In less productive tributaries of the Williston Reservoir that are somewhat or completely isolated by migration barriers or by distance from other populations of ... large-bodied, migratory fish, the stream resident life history may be favoured" (hagen_weber2019Limitingfactors, pp. 21–22)

**Size.** Resident adults are small and migratory adults large. In the Liard system (the review names no finer place), McPhail
and Baxter, citing Craig and Bruce 1982:

> "most stream-resident populations are dwarfed. For example, in the Liard system, stream-resident adults average about 200 mm and rarely exceed 300 mm; whereas, adults in larger tributaries and in the mainstem average about 400 mm, and often exceed 600 mm" (mcphail_baxter1996reviewbull, p. 12)

Rieman and McIntyre (a range-wide review, citing Goetz 1989 and others) give the same contrast:

> "Resident adults range from 150 to 300 millimeters in length ... while migratory fish commonly exceed 600 millimeters" (rieman_mcintyre1993Demographichabitat, p. 2)

In the Arrow Lakes tributaries (BC), mature residents above the falls were far shorter than adfluvial broodstock from
the same lakes. Ladell warns that the broodstock came from many Arrow Lakes tributaries, so it stands in for the
migrants of his study streams.

> "The average length of males and females combined was 186.2 ± 9.2 mm." (ladell2003EcologyLife, p. 86)

> "Fork lengths of a total of 260 mature adfluvial bull trout collected as broodstock for the Hill Creek Hatchery averaged 591.9 ± 5.0 mm for both sexes." (ladell2003EcologyLife, p. 86)

> "The body sizes of these fish are to be taken as a surrogate for body size of migratory bull trout populations from St. Leon and Burton Creeks." (ladell2003EcologyLife, p. 103)

> "as above-barrier and stream resident bull trout showed lower growth rates, reduced body sizes and younger ages at maturity compared to below-barrier fish." (ladell2003EcologyLife, p. 108)

The BC management plan gives sizes by form: for residents a range it does not tie to BC (it cites Goetz 1989 and
McPhail and Baxter 1996), for adfluvial fish BC's lakes and reservoirs, and for fluvial fish BC populations, some as large as
adfluvial ones:

> "Mature, stream resident Bull Trout may be up to eight years of age and range in size from 115-300 mm" (b_c_ministryofwaterlandandresourcestewardship2023ManagementPlan, p. 13)

> "In large lake and reservoir environments in B.C., adfluvial Bull Trout can reach sizes of up to 970 mm and 13.6 kg and live to 14 years" (b_c_ministryofwaterlandandresourcestewardship2023ManagementPlan, p. 13)

> "Most fluvial populations in B.C. are comprised of smaller individuals (means of 380 to 480 mm ... but populations in the Stikine, Liard, Peace, upper Fraser ... and upper Kootenay rivers can be as large as adfluvial populations" (b_c_ministryofwaterlandandresourcestewardship2023ManagementPlan, p. 13)

**Age at maturity.** Migratory fish mature later than residents. McPhail and Baxter, citing Robinson and McCart 1974
and Craig and Bruce 1982 for the first passage:

> "stream-resident fish tend to mature one or two years earlier than migratory populations in the same region" (mcphail_baxter1996reviewbull, p. 13)

> "In habitats where bull trout achieve sizes in excess of 400 mm, sexual maturity usually is reached in their fifth summer (4+)" (mcphail_baxter1996reviewbull, p. 15)

> "Most information indicates bull trout mature when they are between 5 and 7 years of age" (rieman_mcintyre1993Demographichabitat, p. 3)

In the North and Middle Forks of the Flathead (Montana, adfluvial), most spawners were six or seven; Fraley and
Shepard add, citing Leathe and Enk 1985, that most Swan system spawners were five or six:

> "Most bull trout spawners in the North and Middle Forks were six or seven years of age (Table 3) whereas most spawners in the Swan system were five or six years old" (fraley_shepard1989LifeHistory, p. 137)

**Migration.** The fluvial and adfluvial forms make the same kind of spawning run, out of a river or a lake in summer.

> "The adfluvial life-history form shows a similar migration pattern to the fluvial form: in the summer (during periods of maximum water temperature and low flows) adults migrate out of lakes into spawning streams" (mcphail_baxter1996reviewbull, p. 16)

The runs can be long. In the upper Kootenay (BC), one radio-tagged fish:

> "migrated 204 km upstream from its over-wintering location in Lake Koocanusa to reach its spawning grounds in the White River. After spawning, this same fish made a post-spawning migration of 208 km downstream to over-winter in Lake Koocanusa." (westover_heidt2004UpperKootenay, p. 19)

**Do the forms mix?** The BC management plan says they often share a watershed.

> "Different life history forms often co-occur in the same watershed although some spatial segregation may occur." (b_c_ministryofwaterlandandresourcestewardship2023ManagementPlan, p. 13)

In the upper Kootenay (BC), fish tagged in the river turned out to be both fluvial and adfluvial, and they spawned in
many of the same tributaries.

> "it was estimated from radio telemetry data that 20% of the radio tagged fish were adfluvial and over-wintered in Lake Koocanusa. The remaining 80% of the tagged bull trout displayed a fluvial life history form" (westover_heidt2004UpperKootenay, p. i)

> "Both life history forms spawned in many of the same systems, but clearly utilized different areas for over-wintering. The use of similar spawning areas suggests a degree of genetic mixing occurs between the adfluvial and fluvial bull trout populations found in the upper Kootenay watershed." (westover_heidt2004UpperKootenay, p. i)

In the Metolius River and Lake Billy Chinook (Oregon), most fish appeared adfluvial, but some were fluvial and some
appear to have switched:

> "Most bull trout in the Metolius River Basin and Lake Billy Chinook appeared to demonstrate an adfluvial life history pattern." (DistributionlifehistoryabundanceharvesthabitatlimitingfactorsbulltroutMetoliusRiverLakeBillyChinookOregon198394, p. 20)

> "However, a portion of the population demonstrated a fluvial life history pattern in which juvenile bull trout migrated from tributary streams to the Metolius River, where they remained to rear." (DistributionlifehistoryabundanceharvesthabitatlimitingfactorsbulltroutMetoliusRiverLakeBillyChinookOregon198394, p. 20)

> "Other bull trout appear to have changed life history patterns." (DistributionlifehistoryabundanceharvesthabitatlimitingfactorsbulltroutMetoliusRiverLakeBillyChinookOregon198394, p. 20)

Migratory and resident fish can spawn in the same stream. McPhail and Baxter, citing McPhail and Murray 1979 for
Mackenzie Creek (upper Arrow Lakes, BC), say the extent of interbreeding is not known:

> "some lacustrine bull trout ascend Mackenzie Creek over barriers that stop rainbow trout, and spawn in a portion of the creek occupied by a stream-resident form" (mcphail_baxter1996reviewbull, p. 13)

> "How much genetic mixing between different life-history forms occurs in such areas is unknown" (mcphail_baxter1996reviewbull, p. 13)

Rieman and McIntyre, citing Jakober 1992 (Montana), say the forms live together, and that whether they are one
population or two is unknown:

> "Resident and migratory forms live together (Jakober 1992), but we do not know if they represent a single population or separate populations." (rieman_mcintyre1993Demographichabitat, p. 2)

In one upper Kootenay spawning stream (Line Creek, BC), Pollard reads a single small older male as possibly both forms,
or as males maturing early:

> "A small older male (240 mm, 6 yr.), in addition to the larger females, observed in Line Cr. might suggest two different life histories are occurring in this population; migratory and resident (or precious maturation of males)." (pollard2001LifeHistory, p. 9)

## How are the forms split across BC, and which units are listed?

**A fourth, sea-run form only on the south coast.** Interior bull trout take the three forms; the coastal lineage adds
limited movement into salt water.

Hagen and Decker, citing McPhail 2007 for the sea-run form:

> "In interior regions of western North America, the three general life history forms of bull trout are stream resident, fluvial, and adfluvial. For bull trout of the coastal evolutionary lineage, limited movements into saltwater also occur (anadromy), although few details of these movements are known" (hagen_decker2011StatusBull, p. 3)

The federal registry places the sea-run form, within Canada, on BC's south coast, and COSEWIC ties it to the southern
genetic lineage:

> "The first three forms are common throughout the Canadian range, but the anadromous form is restricted to the south coast of British Columbia." (speciesregistrycanada2020BullTrout, p. 6)

> "Genetic Lineage 1 contains the only anadromous (sea-going) Bull Trout" (post_etal2012COSEWICassessment, p. 17)

**Some populations have done well in reservoirs; impoundment may have cost fluvial ones.** Hagen and Decker, citing
Hagen 2008:

> "Some bull trout populations in BC have adapted well to living in large reservoirs, and in some cases where kokanee have been introduced as a prey fish base growth and survival may be greater than in pre-existing riverine conditions" (hagen_decker2011StatusBull, p. 7)

> "in a number of cases in BC, river impoundment has resulted in the replacement of hundreds of kilometers of diverse tributary stream habitat within a large river basin with a single, monomorphic reservoir environment, and this is likely to have resulted in breakdown of population structure and perhaps the loss of populations and genetic diversity (e.g. loss of fluvial form) as well" (hagen_decker2011StatusBull, p. 7)

**Where bull trout are absent.** The BC plan, citing McPhail 2007 and Hagen and Decker 2011:

> "Bull Trout are notably absent from most small coastal watersheds and from three adjacent, warm water drainages in the southern interior: the Kettle, Okanagan, and Similkameen" (b_c_ministryofwaterlandandresourcestewardship2023ManagementPlan, p. 14)

**Five designatable units.** COSEWIC split Canada's bull trout into five units by genetic lineage and biogeographic
zone:

> "this report recognizes five DUs for Bull Trout in Canada" (post_etal2012COSEWICassessment, p. 18)

Four of the five lie wholly or partly in BC.

The South Coast unit (DU1, Genetic Lineage 1):

> "range includes the Skagit River, Squamish River, Ryan River, Ure Creek, Lillooet River, Pitt Lake/River, Lower Fraser River (below Hell's Gate Canyon), Chilliwack Lake, Phelix Creek, Birkenhead Lake, and Chehalis Lake" (post_etal2012COSEWICassessment, p. 23)

The Western Arctic unit (DU2, Genetic Lineage 2) is the Mackenzie drainage, which in BC is the Peace and the Liard:

> "range includes Mackenzie River drainages including the Liard, Peace and Athabasca River basins." (post_etal2012COSEWICassessment, p. 23)

The Upper Yukon Watershed unit (DU3, Genetic Lineage 2):

> "range includes the upper Yukon River basin." (post_etal2012COSEWICassessment, p. 23)

> "This large freshwater fish is found in the upper Yukon River drainage in northern British Columbia and southern Yukon" (cosewic2025COSEWICassessment, p. 7)

The Pacific unit (DU5, Genetic Lineage 2) is the rest of BC's Pacific drainages:

> "range includes the Upper Columbia, Fraser above Hell's Gate Canyon, Homathko, Klinaklini, Skeena, Nass, Iskut-Stikine and Taku rivers." (post_etal2012COSEWICassessment, p. 24)

**Their status.** COSEWIC assessed the South Coast and Western Arctic units as Special Concern in 2012, the Upper Yukon
unit as Data Deficient, and the Pacific unit as Not at Risk:

> "South Coast British Columbia populations - SPECIAL CONCERN" (post_etal2012COSEWICassessment, p. 1)

> "Western Arctic populations - SPECIAL CONCERN" (post_etal2012COSEWICassessment, p. 1)

> "Upper Yukon Watershed populations - DATA DEFICIENT" (post_etal2012COSEWICassessment, p. 1)

> "Pacific populations - NOT AT RISK" (post_etal2012COSEWICassessment, p. 1)

The 2025 reassessment kept the two units at Special Concern and the Upper Yukon unit Data Deficient:

> "South Coast British Columbia population - Special Concern" (cosewic2025COSEWICassessment, p. 1)

> "Western Arctic population - Special Concern" (cosewic2025COSEWICassessment, p. 1)

> "Upper Yukon Watershed population - Data Deficient" (cosewic2025COSEWICassessment, p. 1)

It described the South Coast unit as five river systems that hold the sea-run form, and the Western Arctic unit as
spread across four jurisdictions:

> "This large freshwater fish is found in five river systems in southwestern British Columbia. It exhibits considerable diversity in life history traits, including a unique anadromous form that migrates to the sea." (cosewic2025COSEWICassessment, p. 5)

> "This large freshwater fish is distributed throughout northeastern British Columbia, southern Yukon, southwestern Northwest Territories, and parts of Alberta." (cosewic2025COSEWICassessment, p. 6)

It moved the Pacific unit up from Not at Risk:

> "Designated Not at Risk in November 2012. Status re-examined and designated Special Concern in May 2025." (cosewic2025COSEWICassessment, p. 8)

Under the Species at Risk Act, the South Coast and Western Arctic units are on Schedule 1 as Special Concern. Both
registry pages give the same status:

> "Status on Schedule 1 Special Concern" (speciesatriskpublicregistry2026BullTrout, p. 2)

> "Status on Schedule 1 Special Concern" (speciesregistrycanada2020BullTrout, p. 2)

## What the documents read here do not settle

- **Forms by place.** No source read gives the share of BC populations by form. Hagen and Decker 2011's Appendix 4
  names the forms core area by core area, in a table, which this file does not quote.
- **The sea-run form.** Only reviews and the federal documents mention it; no study of it was read.
- **What the store cannot see.** Ten scans hold no text for any store build (#217), so a search never returns them. The
  restricted EcoCat reports and the Metolius 1996 report are not in the collection (#209).

## How the quotes are checked

`scripts/0280-literature-verify.R` lists this file in `QUOTED` and checks each quote as it checks the evidence
table's: the citation key resolves to one item in the group library, and the passage's words occur in that item's PDF
text, or in an OCR of the page images where the citation says `OCR`. The file is read as GitHub renders it
(cmark-gfm). The gate proves the words are in the source; the meaning of each sentence around them was audited by
hand.
