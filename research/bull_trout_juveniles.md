# Bull trout fry and juveniles: what the documents say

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

- **Juveniles live on the bed.** Fry hold in shallow, slow margins and side channels among cobble. In the Chowade
  River older juveniles used deeper, faster water with boulders and wood; in the Arrow Lakes tributaries juveniles,
  young-of-the-year among them, kept to shallow, slow margins over boulders. Both stay close to cover and the bottom.
  Migratory juveniles leave the natal stream mostly at age 2 or 3; residents stay.

## Where do young bull trout live, and when do they leave?

**Fry.** Fry live at the shallow, slow edges of streams, in side channels and among cobble. In the Chowade River
(Peace system, BC), Baxter measured where fry and juveniles held by day in summer. His fry were fish under 65 mm, his
juveniles fish over 70 mm.

> "Bull trout fry were defined as fish less than 65 mm, while juveniles were defined as fish over 70 mm." (baxter1997Summerdaytime, p. 7)

> "Fry generally preferred shallow, low bottom velocity areas with an abundance of cobble and boulder that provided cover" (baxter1997Summerdaytime, p. 11)

> "Depths between 10 and 18 cm were highly preferred, but preference declined rapidly as depths exceeded 18 cm and was 0 at depths greater than 40 cm" (baxter1997Summerdaytime, p. 11)

No fry was found away from cover, and no fry or juvenile was seen in the water column by day:

> "not a single fry was found away from some form of cover." (baxter1997Summerdaytime, p. 26)

> "In this study no rearing bull trout were observed in the water column during the daytime" (baxter1997Summerdaytime, p. 25)

In the Wigwam River (upper Kootenay, BC), the same shallow cobble margins hold the fry:

> "The association of bull trout fry with shallow (5 – 20 cm), low velocity (<0.3 m/s), cobble dominated stream margin habitat has been previously ... documented within the Wigwam River (Cope 1998)." (cope_morris2001WigwamRiver, pp. 29–30)

In the Flathead system (Montana):

> "Young-of-the-year bull trout were generally found in side channel areas and along the stream margins in Flathead tributaries." (fraley_shepard1989LifeHistory, p. 138)

In the laboratory (McPhail and Murray 1979), newly emerged fry kept to the bottom and did not fill their swim bladders
for three weeks; in Mackenzie Creek (Arrow Lakes, BC), once buoyant, fry move to the stream edge. McPhail and Baxter:

> "In the laboratory, newly-emerged fry did not fill their swim bladders until three weeks after emergence." (mcphail_baxter1996reviewbull, p. 10)

> "These newly-emerged fry were strongly bottom oriented and spent much of their time in the gravel" (mcphail_baxter1996reviewbull, p. 10)

> "In Mackenzie Creek, once neutral buoyancy is achieved the fry concentrate in shallow, low velocity areas along the stream edge." (mcphail_baxter1996reviewbull, p. 10)

**Older juveniles.** In the Chowade River (BC), older juveniles used deeper and faster water than fry, and boulder and
wood for cover:

> "Juveniles generally preferred areas with deeper water, faster bottom velocities, boulder as substrate, and an abundance of cover in the form of rootwads" (baxter1997Summerdaytime, p. 11)

> "Depths between 30 and 40 cm were preferred, with depths greater than 45 cm having 0 suitability in my study area" (baxter1997Summerdaytime, p. 11)

**Below the falls in the Arrow Lakes tributaries.** In the Arrow Lakes tributaries (BC), Ladell's juveniles of the
adfluvial populations, below the waterfalls, kept to shallow margins, over boulders, in the slowest water:

> "Juveniles from the adfluvial populations were found primarily along the stream margins. They utilized mainly shallow water (Figure 2.13) that had low bottom velocity." (ladell2003EcologyLife, p. 41)

> "Juveniles below the barrier were associated with all substrate sizes, but were strongly associated with boulders." (ladell2003EcologyLife, p. 57)

> "Below the barriers, juveniles preferred the slowest water velocities available." (ladell2003EcologyLife, p. 56)

Across his sites above and below the barriers, it was the smaller young-of-the-year that held in shallow water:

> "smaller young-of-the-year held in shallow water (Figure 2.13)" (ladell2003EcologyLife, p. 64)

In the Wigwam River (BC), the authors judge a boulder reach good for juveniles:

> "Boulder dominated substrate however, provides excellent juvenile rearing habitat and an abundance of boulder pocket pools and velocity refuge." (cope_morris2001WigwamRiver, p. 24)

In the Flathead drainage (Montana), Fraley and Shepard, reporting Pratt 1984, found larger juveniles near cover:

> "Juveniles 100 mm or longer also remained near cover, including larger instream debris." (fraley_shepard1989LifeHistory, p. 138)

Rieman and McIntyre's review gives the general picture, citing Fraley and Shepard, Oliver, Pratt, Shepard and others,
and Hoelscher and Bjornn:

> "Juvenile fish are found in close association with the bottom of the channel, often using substrate for cover (Fraley and Shepard 1989;Oliver 1979;Pratt 1984;Shepard and others 1984b)." (rieman_mcintyre1993Demographichabitat, p. 5)

> "Young-of-the-year bull trout use side channels, stream margins, and other areas of low velocity. Older fish use pools (Hoelscher and Bjornn 1989; Pratt 1984)" (rieman_mcintyre1993Demographichabitat, p. 6)

The rearing velocity values from reviews are data rows 878–880, 884, 888 and 891–893.

**How long migratory juveniles stay in the natal stream.** Most leave after one to three years. In the Flathead system
(Montana):

> "Most juvenile bull trout in the Flathead drainage remained in the tributaries for one to three years before emigrating to the river system." (fraley_shepard1989LifeHistory, p. 138)

> "about half (49%) were age II, a third (32%) age III" (fraley_shepard1989LifeHistory, p. 139)

> "Emigration of juveniles from the tributaries into the Flathead River system took place largely from June through August (Table 7)" (fraley_shepard1989LifeHistory, p. 139)

In the Arrow Lakes tributaries (BC, adfluvial), Ladell, citing McPhail and Murray 1979 and Ladell 1999:

> "Bull trout juveniles feed and grow in the Arrow Lakes' tributaries for up to 3 years. There may be some migration by fry to the lake in the late spring, but typically juveniles move to the lake at 2 or 3 years of age" (ladell2003EcologyLife, p. 7)

In the upper Kootenay (BC), fish of intermediate size were scarce in the Line Creek natal streams. Pollard reads that as
fish leaving to rear in the upper Elk River:

> "A similar absence of intermediate sized fish was observed for Line and S. Line populations" (pollard2001LifeHistory, p. 10)

> "to rear after 130 mm or after 3 years of age not to return until 5-6 years of age (or >350 mm)." (pollard2001LifeHistory, p. 10)

In the Pine River (Peace system, BC), Pollard suggests the tributaries hold a wider range of ages:

> "these findings suggest that the tributaries sampled in the Pine system may provide rearing habitat for a wider range of age classes than those sampled in the U. Kootenay system." (pollard2001LifeHistory, p. 10)

At Packsaddle Creek, a Kinbasket Reservoir tributary (BC), detections suggest juveniles leave at about age 2+, with the
spring freshet and the fall rains:

> "Detections suggest that the timing of outmigration of juvenile Bull Trout from Packsaddle Creek coincides with the peak flows of spring freshet (May-June) and fall rains (Sept-Oct; Section 4.1.1) towards the end of the growth season." (kang_warnock2020KinbasketReservoir, p. i)

> "suggests that outmigration from Packsaddle Creek occurs at age 2+ years" (kang_warnock2020KinbasketReservoir, p. i)

McPhail and Baxter's review gives the same ages for both migratory forms (data row 109 states that juveniles of fluvial
populations rear in small streams for at least two years):

> "Most juveniles emigrate from the spawning areas in their third summer, although some migrate as fry, and some in their fourth summer (Oliver 1979; Pratt 1992; Sexauer 1994)." (mcphail_baxter1996reviewbull, p. 16)

> "The majority of migrants to lakes are 2+ (Chisholm et al. 1989)." (mcphail_baxter1996reviewbull, p. 16)

Size at leaving is less often stated. The review gives growth in the stream and the smallest fish usually found in
lakes and rivers:

> "Initially, growth in bull trout is rapid and, by the end of their first summer, most populations reach a mean size of about 60-70 mm." (mcphail_baxter1996reviewbull, p. 15)

> "It is unusual to find individuals smaller than 200 mm in lakes, reservoirs or larger rivers" (mcphail_baxter1996reviewbull, p. 15)

Some juveniles move up into tributaries rather than down. In the Skagit system (southwestern BC), McPhail and Baxter,
citing McPhail and Keeley (in preparation):

> "In the Skagit system, bull trout spawn in the main river but juveniles (especially 2+ and 3+) move into tributary streams and remain there until they reach about 300 mm in length (McPhail and Keeley in prep.)." (mcphail_baxter1996reviewbull, p. 11)

**Residents.** Resident bull trout stay in headwater streams all their lives (`bull_trout_forms.md`), where they keep to deep pools
and cover:

> "In these headwater streams, resident bull trout are associated with deep pools and in-stream cover. Also, most stream-resident populations are dwarfed." (mcphail_baxter1996reviewbull, p. 12)

Above the waterfalls in the Arrow Lakes tributaries (BC), Ladell found residents using the same kind of water as
migratory juveniles below, with logjams for cover instead of boulders:

> "However, bull trout utilized similar habitats irrespective of whether they were above or below barriers, and appeared to maintain positions in shallow, low velocity areas of the stream. Daytime cover associated with above-barrier fish was typically logjams or other instream woody debris, while below-barrier cover usually consisted of large boulder substrates." (ladell2003EcologyLife, p. ii)

> "The smallest sexually mature adult sampled from above the barrier was 155 mm, and the largest was 245 mm (Figure 3.4)." (ladell2003EcologyLife, p. 103)

**Density, cover and temperature.** Cope and Morris measured juvenile density in the Wigwam River (BC), at sites chosen
for good fry catches, and cite Goetz 1989 for a density that marks critical rearing areas:

> "Mean density of juvenile bull trout (ages 0+ to 2+) was estimated to be 17.2 fish/100m2 with a range of 0 to 26.9 fish/100m2" (cope_morris2001WigwamRiver, p. 11)

> "Site selection was biased towards electrofishing sample sites which favored high bull trout fry capture success" (cope_morris2001WigwamRiver, p. 28)

> "Areas with juvenile bull trout densities greater than 1.5 fish/100m2 have been cited as critical rearing areas (Goetz 1989)" (cope_morris2001WigwamRiver, p. 28)

In the Flathead drainage (Montana), Fraley and Shepard give snorkel counts, and report Shepard et al. 1984a relating
juvenile density to unembedded rock in tributaries of the Swan River:

> "Snorkeling estimates of juvenile bull trout densities in Flathead drainage tributaries averaged 1.5 fish/100 m2 of stream surface area (range: 0.1-7.1)." (fraley_shepard1989LifeHistory, p. 138)

> "found a significant relationship (r2 = 0.40, P < .01) between substrate score (a measure of unimbedded instream rock cover) and juvenile bull trout" (fraley_shepard1989LifeHistory, p. 141)

In Washington, summer maximum temperature was, of the habitat variables modelled, the most likely to explain where
juveniles occurred:

> "Model selection analysis using logistic regression indicated that summer maximum temperature was the most likely factor to explain patterns of occurrence for juvenile bull trout (Table 4)." (dunham_chandler2001Modelspredict, p. 15)

## What the documents read here do not settle

- **Size at leaving the natal stream.** Only the upper Kootenay length gaps and the Skagit statement stand for BC.
  Fraley and Shepard give mean lengths at annulus for North Fork Flathead tributaries (Montana) on p. 139; the PDF's
  text layer misreads one of them, so they are not quoted here.
- **Winter juvenile habitat.** The sources read describe summer daytime habitat.
- **Read and not quoted:**
  - prince2009SubadultBull, subadults after the natal stream;
  - the 2016–2018 Kinbasket interim reports, superseded by kang_warnock2020KinbasketReservoir.
- **What the store cannot see.** The scans with no text and the reports missing from the collection are listed in
  `bull_trout_forms.md`.

## How the quotes are checked

`scripts/0280-literature-verify.R` lists this file in `QUOTED` and checks each quote as it checks the evidence
table's: the citation key resolves to one item in the group library, and the passage's words occur in that item's PDF
text, or in an OCR of the page images where the citation says `OCR`. The file is read as GitHub renders it
(cmark-gfm). The gate proves the words are in the source; the meaning of each sentence around them was audited by
hand.
