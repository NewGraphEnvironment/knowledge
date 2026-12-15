# Bull trout redd sites and eggs: what the documents say

**Verified:** 2026-12-06 · **Produced by:** the `bull_trout` store, searched with expectations written first
(`scripts/logs/rag/20261116_query_bull_trout_198.log`); each passage read on its page of the group library's PDF;
every quote checked by `scripts/0280-literature-verify.R`, which lists this file in `QUOTED` · **Status:** complete
for its topic; gaps at the end.

Each claim is a plain sentence followed by the passage that carries it, quoted verbatim with its citation key and
page; pages are the printed ones. Where a source reports another study, the sentence names it, and every claim says
where it was measured: a BC drainage, or Montana, Oregon, Washington or Alberta. Numbers already in
`data/literature_evidence.csv` are cited by data row (row N is file line N + 1), not restated.

Bull trout life history is read in four files: `bull_trout_forms.md` (forms and where the units are listed),
`bull_trout_migration.md` (spawning runs and water temperature), `bull_trout_redds.md` (redd sites and eggs) and
`bull_trout_juveniles.md` (fry and juveniles). They are not a source for habitat thresholds: spawning gradient and
channel size are `bt_spawning.md` and `habitat_literature.md`, and the tuned rules are `tuning/bull_trout_rearing.md` and `tuning/bull_trout_spawning.md`.

## In brief

- **Redds go where groundwater comes up.** Within the spawning streams, fish choose reaches fed by upwelling
  groundwater (the Swan basin in Montana, the Chowade River in BC). They spawn on gravel near cover in a small share
  of the stream length, and the same sites are used year after year. In the Chowade, eggs at the chosen sites survived
  better and stayed warmer than eggs nearby.
- **Eggs winter in the gravel.** They hatch in winter or early spring, and fry emerge in spring.

## Where do they build redds?

Spawning gradient and channel width are not restated here: `bt_spawning.md` weighs them against fish records, and
`habitat_literature.md` (Bull trout: what the literature does and does not give) holds the thresholds. The evidence
rows are:
- spawning gradient: data rows 72–85, 188, 500, 506 and 507;
- channel width and stream size: rows 86–94, 189, 490 and 496;
- depth and velocity at redds: rows 497, 498, 876, 877, 881–883, 886, 887, 889 and 890;
- substrate: rows 166, 167, 491 and 499;
- groundwater: rows 675–686;
- valley width: rows 502 and 505.

**Groundwater, chosen at the reach.** The strongest evidence that bull trout pick spawning places by groundwater
comes from the Swan River basin in northwestern Montana, where migratory fish spawn in the Swan's tributaries. Redds
sat mostly in alluvial valley segments held in at their downstream end by a knickpoint, and those segments carried the
upwelling.

> "Among all valley segment types, bull trout redds were primarily found in these bounded alluvial valley segments, which possessed complex patterns of hyporheic exchange and extensive upwelling zones." (baxter_hauer2000Geomorphologyhyporheic, p. 1470)

> "Of the redds observed, 88.5% were located in bounded alluvial valley segments, whereas 8% were found in unbounded alluvial floodplain segments and only 3.5% were observed in confined valley segments." (baxter_hauer2000Geomorphologyhyporheic, p. 1475)

**And at the redd, the bed where water goes down.** The choice reverses between scales. Fish chose reaches where
groundwater came up, but within those reaches they built redds where stream water went down into the bed.

> "Bull trout used stream reaches for spawning that were strongly influenced by upwelling. However, within these selected reaches, bull trout redds were primarily located in transitional bedforms that possessed strong localized downwelling and high intragravel flow rates." (baxter_hauer2000Geomorphologyhyporheic, p. 1470)

> "The median distance from redds to the nearest downwelling piezometer was only 2.1 m, while the median distance to the nearest upwelling piezometer was 14.6 m." (baxter_hauer2000Geomorphologyhyporheic, p. 1476)

In the Swan basin, low gradient went with spawning reaches but did not pick them out:

> "We found that low stream gradient was a character of both bounded and unbounded alluvial valley segments. Consequently, it was not a direct indicator of spawning reach selection. Rather, bull trout used reaches with hyporheic groundwater discharge that also possessed low stream gradient as a covariate." (baxter_hauer2000Geomorphologyhyporheic, p. 1478)

Across the basin's spawning tributaries, redd counts rose with the extent of these segments and fell with
logging-road density:

> "Bull trout redd numbers were positively correlated with the extent of alluvial valley segments bounded by knickpoints and negatively correlated with the density of logging roads in spawning tributary catchments." (baxter_etal1999GeomorphologyLogging, p. 854)

**The BC case.** In the Chowade River (Peace system, a fluvial population), spawning sites had groundwater coming up,
and places not used had stream water going down, though the two looked alike.

> "In general, sites that were selected for spawning were areas of groundwater discharge (upwelling), while areas that were not selected for spawning were areas of surface water recharge (down welling)." (baxter1997AspectsReproductive, p. 78)

> "Spawning sites were strongly associated with groundwater discharge, while adjacent areas with similar microhabitat characteristics, but no influx of groundwater, were not used for spawning." (baxter1997AspectsReproductive, p. 82)

Eggs planted at the chosen sites survived better and stayed warmer than eggs planted nearby where fish did not spawn:

> "demonstrated that egg to alevin survival was significantly higher at selected sites than randomly available sites." (baxter1997AspectsReproductive, p. ii)

> "The cumulative water temperature profiles between the non-selected and the selected sites were different (Figure 20): the selected sites had consistently higher temperatures" (baxter1997AspectsReproductive, p. 78)

> "in the winter when the egg capsules were pulled, the locations where bull trout had spawned were the only ice free areas on the river." (baxter1997AspectsReproductive, p. 82)

In the Flathead system (Montana), spawners chose gravel, low compaction and low gradient, and groundwater and cover also
counted:

> "Bull trout spawners selected areas in the stream channel characterized by gravel substrates, low compaction and low gradient (Table 4). Groundwater influence and proximity to cover also were important factors influencing spawning site selection." (fraley_shepard1989LifeHistory, p. 137)

McPhail and Baxter's review sets groundwater against stream size: in larger streams redds sit below aggrading areas
and near groundwater, in smaller streams in pockets of gravel.

> "In larger streams the redds are often sited downstream of aggrading areas (Graham et al. 1981) and are associated with ground water sources (Heimer 1965); whereas, in smaller streams the redds are associated with pockets of suitable gravel (McPhail and Murray 1979; Allan 1987)." (mcphail_baxter1996reviewbull, p. 5)

**Substrate, cover, depth and redd size.** At the Chowade River in 1995, redds were large, on large gravel, near cover
that was mostly undercut bank. In 1994, a survey Baxter calls incomplete, they sat close to logjam cover.

> "In 1995, mean water depth at the redd sites was 56.5 cm, and redds averaged 2.53 m long by 1.25 m wide (Table 18)." (baxter1997AspectsReproductive, p. 75)

> "Most redds were located fairly close to cover ... (average of 3.87 m), primarily in the form of undercut banks (Table 18)." (baxter1997AspectsReproductive, p. 75)

> "Substrate at the redd sites consisted, on average, of large gravel" (baxter1997AspectsReproductive, p. 75)

> "redds were located close (5.4 m) to logjam cover" (baxter1997AspectsReproductive, p. 75)

Baxter compared these with Bustard and Royea's measurements in the Kemess Creek watershed, also in the Peace system:

> "mean depth of redds as 0.31 m, and a mean distance to cover as 5.4 m. They also report the mean diameter of spawning substrates as averaging between 2-4 cm." (baxter1997AspectsReproductive, p. 81)

The review gives the range across studies:

> "Water depth over the redds varies from less than 10 cm to over 1.0 m, and the redds are relatively large (up to about 1.5 X 2 m, Brown 1984; Fraley and Shepard 1989)." (mcphail_baxter1996reviewbull, p. 5)

The Swan basin study adds that the alluvial segments carry the gravel as well as the groundwater:

> "In addition to habitat influenced by groundwater discharge, these segments contain large, stable expanses of well-sorted gravel and cobble." (baxter_hauer2000Geomorphologyhyporheic, p. 1478)

**Where in the stream and the watershed.** Spawning is packed into a small share of the stream length open to it. In
the Chowade River (BC):

> "Despite the apparent abundance of suitable habitat throughout this 70 km long river, most spawning is concentrated in a stretch of less than 500 m." (baxter1997AspectsReproductive, p. 81)

In the Flathead system (Montana):

> "Bull trout from Flathead Lake spawned in only 28 percent of the 750 km of available stream habitat" (fraley_shepard1989LifeHistory, p. 137)

Spawners use the same sites year after year. The review, citing Baxter's Chowade work:

> "the choice of the same site by different females in different years (Baxter 1995) suggests that redd site selection is precise." (mcphail_baxter1996reviewbull, p. 6)

The Swan basin spawning tributaries are small by stream order. The BC stream-order rows (data rows 88–93) run from
third order and smaller (the BC plan) to the fifth- and sixth-order streams of Williston adfluvial spawning.

> "Migratory bull trout in the Swan basin spawn in second- to fourth-order streams from August through October." (baxter_hauer2000Geomorphologyhyporheic, p. 1471)

## How long do the eggs stay in the gravel?

Eggs spend the winter in the gravel. In the Flathead system (Montana), eggs laid by early October hatched in January,
and fry came out in spring:

> "After deposition by early October, bull trout embryos incubated in the redd for several months before hatching in January. The alevins then remained in the gravel and absorbed the yolk sac, with the first fry appearing in electrofishing samples in mid April. Emergence occurred approximately 200 days after egg deposition." (fraley_shepard1989LifeHistory, p. 138)

In Coal Creek, a North Fork Flathead tributary, Fraley and Shepard, reporting Weaver and White 1985, give the time from
laying to emergence and the survival to emergence:

> "incubation and development phase for bull trout embryos and alevins (223 days in Coal Creek)" (fraley_shepard1989LifeHistory, p. 141)

> "Survival to emergence in Coal Creek averaged 53 percent." (fraley_shepard1989LifeHistory, p. 138)

Development is slower in colder water. McPhail and Baxter, citing McPhail and Murray 1979 on Mackenzie Creek eggs
(Arrow Lakes, BC) in the laboratory:

> "Mackenzie Creek bull trout eggs hatched in 51 days at 10°C, and in 126 days at 2°C; however, the lower temperature produced significantly better survival than the high temperature." (mcphail_baxter1996reviewbull, p. 9)

> "In the laboratory, bull trout emerged from the gravel approximately three weeks after hatching (McPhail and Murray 1979)." (mcphail_baxter1996reviewbull, p. 10)

Alevins may stay in the gravel after the yolk is gone. Rieman and McIntyre, citing Weaver and White 1985 and McPhail
and Murray 1979:

> "Hatching occurs in late winter or early spring (Weaver and White 1985); the alevins may stay within the gravel for an extended period after they absorb the yolk, feeding and growing there (McPhail and Murray 1979)." (rieman_mcintyre1993Demographichabitat, p. 2)

In the Chowade River (BC), egg capsules dug up in late March still held alevins with yolk:

> "The egg capsules were retrieved from the river on March 23, 1996." (baxter1997AspectsReproductive, p. 72)

> "The retrieved alevins were not feeding and still had a large yolk sac." (baxter1997AspectsReproductive, p. 75)

Emergence timing in southeastern BC and northern Montana is data row 179; the hatch at 350 CTU is row 534; incubation
temperatures are rows 150 and 510. The Swan basin authors tie groundwater to the egg stage:

> "Reaches influenced by groundwater discharge possess relatively stable thermal and flow regimes that may be important for bull trout egg incubation, emergence success, and the survival of juvenile bull trout." (baxter_hauer2000Geomorphologyhyporheic, p. 1479)

## What the documents read here do not settle

- **Redd sites beyond two basins.** The groundwater measurements are from the Chowade River (BC) and the Swan basin
  (Montana). The Williston and Kootenay redd-count series were not read for site-scale habitat. No source in the
  collection measures dissolved oxygen in redds.
- **Read and not quoted:**
  - baxter1997GeomorphologyLandUse, the thesis behind Baxter and Hauer 2000, whose paper is quoted;
  - baxterBullTrout, the Chowade egg-to-fry report. The thesis is quoted, and the two differ on how long the alevins
    had left before absorbing the yolk;
  - baxterChowadeRiver.
- **What the store cannot see.** The scans with no text and the reports missing from the collection are listed in
  `bull_trout_forms.md`.

## How the quotes are checked

`scripts/0280-literature-verify.R` lists this file in `QUOTED` and checks each quote as it checks the evidence
table's: the citation key resolves to one item in the group library, and the passage's words occur in that item's PDF
text, or in an OCR of the page images where the citation says `OCR`. The file is read as GitHub renders it
(cmark-gfm). The gate proves the words are in the source; the meaning of each sentence around them was audited by
hand.
