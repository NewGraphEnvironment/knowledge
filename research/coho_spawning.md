# Coho spawning: what the documents say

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

- **Coho come back in fall and spawn late.** In BC adults usually enter their rivers in September and October.
  Fraser coho spawn from late October to late February, and interior Fraser spawning peaks in mid-November and often
  runs into January, sometimes under ice.
- **Freshets bring them in.** Adults often gather at stream mouths and generally move up on rising flows. At low
  flow, interior Fraser spawners are often seen in the mainstems.
- **Small streams, riffle heads and groundwater.** Coho spawn in coastal streams and small tributaries of larger
  rivers, often at the heads of riffles and in side channels. Interior Fraser coho pick sites with groundwater.
- **The female digs several nests in a row,** moving upstream, and may guard the redd until she is too weak.
- **All adults die after spawning.**

## When do coho return and spawn?

In BC adults arrive in fall and spawn in late fall and winter.

**Return.** Sandercock's review, citing Fraser et al. 1983 for BC and Shapovalov and Taft 1954 for California, gives
the timing of the run, with a later one in California:

> "in British Columbia the normal timing is September/October (Fraser et al. 1983), whereas in California spawning migrations may be delayed until November/December (Shapovalov and Taft 1954)." (sandercock1991LifeHistory, p. 402)

When interior Fraser coho enter the lower Fraser is quoted in `coho_interior_fraser.md`.

Interior fish can spend months in the large rivers before reaching their spawning streams. At Louis Creek, a North
Thompson tributary, in 2000:

> "Jaw tagged coho examined at Louis Creek in January had been captured at the Yale and Siska fishwheels in the last week of September, indicating interior Fraser coho may spend 3 months in larger rivers before arriving at their spawning grounds." (irvine_etal20012001Stock, p. 15)

**Spawning.** Across the range, most populations spawn from November to January; in North America the season runs
from October to March, the very late spawning often in smaller, shorter streams (Rounsefell and Kelez 1940, relayed
by Sandercock):

> "The spawning season for most coho populations is between November and January." (sandercock1991LifeHistory, p. 409)

> "In North America, coho also spawn over an extended period from October to March, with the very late spawning often occurring in the smaller, shorter streams (Rounsefell and Kelez 1940)." (sandercock1991LifeHistory, p. 410)

> "In the Cowichan River, British Columbia, spawning occurs in the November-December period (Neave 1949)" (sandercock1991LifeHistory, p. 410)

Fraser coho spawn over a long season. DFO's upper Fraser is the stocks above Hope, the Thompson among them; they may
spawn under ice. At Louis Creek, a North Thompson tributary, coho were still arriving after the creek froze in the
2000 run, so spawning would have been under the ice:

> "Fraser coho spawn from late October to late February, depending on the stock." (departmentoffisheriesandoceans1996Fraserriver, p. 6)

> "coho in the upper Fraser may spawn under ice" (departmentoffisheriesandoceans1996Fraserriver, p. 7)

> "After Louis Creek was covered by ice, coho were counted through the fence into January 2001 and spawning would have occurred under the ice." (irvine_etal20012001Stock, p. 15)

The interior Fraser spawning peak in mid-November, and Decker and Irvine's reading of late spawning as an answer to
winter flows that fall as the cold sets in, are quoted in `coho_interior_fraser.md`.

Spawning temperatures are data rows 563, 566, 588, 608–611, 627 and 645, and row 629 for BC observations. Row 303
is an August air temperature mask in an intrinsic potential model (north-central California coast).

## How do adults get into the streams?

On freshets. Adults often wait at the mouth and generally move up when the flow rises; in the interior Fraser, where
water is low they tend to spawn lower down, in the mainstems.

**Freshets and flow.** In Carnation Creek, on the west coast of Vancouver Island, Holtby et al. 1984 (relayed by
Sandercock) tied the timing of entry to autumn freshets:

> "Holtby et al. (1984) observed that coho returning to Carnation Creek on the west coast of Vancouver Island moved into the stream on a continual basis, provided that autumn freshets were sustained. ... When the initial freshet was delayed until late October, 70% of the escapement entered the stream over several days." (sandercock1991LifeHistory, p. 403)

Sandercock gathers the same cue from studies in BC, Oregon and California:

> "Coho generally begin their upstream migration when there is a large increase in flow, particularly when combined with a high tide. This was observed by Neave (1943) in the Cowichan River, British Columbia; Sumner (1953) in Sand Creek, Oregon; Shapovalov and Taft (1954) in Waddell and Scott creeks, California; and Fraser et al. (1983) in the Big Qualicum River, British Columbia." (sandercock1991LifeHistory, p. 403)

On the Big Qualicum, Fraser et al. 1983 saw, in some years, secondary peaks of migration on steady or falling flows, and
suggested migration may turn on more than flow:

> "The latter authors noted that in some years there were secondary peaks in coho migration during stable or decreasing discharge periods and that migration may be related to factors other than flow." (sandercock1991LifeHistory, p. 403)

Sandercock, naming no study or place:

> "If conditions (flow, temperature, etc.) in the stream are unsuitable, the fish will often mill about in the vicinity of the stream mouth, sometimes waiting weeks or even, in the case of early-timing fish, months for conditions to change." (sandercock1991LifeHistory, p. 403)

The depth and velocity that let adults pass are data rows 692 and 693.

**Low water in the interior.** In the upper North Thompson, in years when low water or beaver dams make the small
tributaries and the upper reaches of larger creeks hard to reach, spawning tends to occur in the lowest reaches of the
larger rivers and in the mainstem:

> "In years where access to smaller tributaries and upstream areas of larger creeks is poor due to low water or beaver activity, coho salmon spawning tends to occur in the lowermost reaches of the larger rivers (e.g. Blue and Albreda rivers) and in aggregations in the mainstem North Thompson from Blue River upstream" (interiorfrasercohorecoveryteamcanada_departmentoffisheriesandoceans2007Conservationstrategy, p. 16)

In the upper Bulkley River (Skeena system), Donas and Saimoto write that low fall water and beaver dams may keep
adults from spawning habitat, and Donas and Newman 2008 suggest low flows in late fall 2006 may have limited how many
spawners entered. Low September flows there, which impair adults reaching spawning areas, are data row 865.

> "Adult coho may be deterred or prevented from accessing suitable spawning habitat in the Upper Bulkley system due to the low water levels and the presence of beaver dams in the fall." (donas_saimoto1999UpperBulkley, p. 84)

> "one potentially being due to low flows in the Upper Bulkley in late fall 2006 which may have limited the coho spawner migration into the system" (donas_newman2008BulkleyRiver, p. 55)

**Barriers.** In the upper Bulkley, the falls hold coho back from habitat above:

> "Good habitat present upstream of Bulkley falls is not utilized by coho due to limited access." (donas_saimoto1999UpperBulkley, p. 83)

On Little Park Creek, Washington, a year after a fish passage improvement was finished, more than 90 % of coho
spawning was above it; Roni et al.'s review, citing Beamer et al. 1998:

> "Monitoring data from a fish passage improvement project on Little Park Creek, Washington indicated that more than 90% of the coho salmon spawning occurred above the fish passage improvement project 1 year after completion (Beamer et al. 1998)." (roni_etal2002ReviewStreama, p. 5)

**How far.** How far the interior Fraser and Skeena stocks travel is quoted in `coho_interior_fraser.md`.

## Where do they spawn?

In streams of every size, mostly coastal streams and the tributaries of larger rivers, often at riffle heads and in
side channels.

The evidence rows with values bearing on spawning habitat are:
- gradient: data rows 247 and 248 (southeast Alaska), 327 and 328 (BC);
- channel width and depth: rows 249 and 250 (southeast Alaska), 330 (BC) and 449 (Nushagak and Kvichak, Alaska);
- stream size by discharge: row 329 (BC);
- depth and velocity at redds: rows 700 and 722 (reviews, region not stated), 769 and 770 (Washington), 1033 and
  1034 (region not stated);
- substrate: rows 251 (southeast Alaska), 450 and 451 (Nushagak and Kvichak, Alaska).

**Stream size.** Sandercock, citing Rounsefell and Kelez 1940:

> "Throughout their range, coho spawn in streams along the coast and in small tributaries of larger rivers (Rounsefell and Kelez 1940)." (sandercock1991LifeHistory, p. 404)

In the Fraser:

> "Coho spawning habitat is very diverse. ranging from large rivers to small headwater streams and drainage ditches." (departmentoffisheriesandoceans1996Fraserriver, p. 6)

McMahon's US review, citing Scott and Crossman 1973, sets coho against chinook in the large rivers:

> "Spawning occurs primarily in moderate-sized coastal streams and tributaries of larger rivers. Coho do not utilize main channels of large rivers for spawning as heavily as do chinook (0. tshawytscha) ..." (mcmahon1983Habitatsuitability, p. 2)

Burner's redds in the upper Toutle and Green rivers (Washington), relayed by Sandercock, were mostly in very small
streams:

> "The coho mostly selected small streams where the flow was 5.0-6.8 m3/min and the stream width did not exceed 1 m." (sandercock1991LifeHistory, p. 412)

**Riffle heads and side channels.** Decker and Irvine's interior Fraser review says, of coho in general, in a
sentence it takes word for word from COSEWIC's 2002 status report, that spawning clusters at riffle heads and in side
channels:

> "The distribution of spawning habitat for Coho Salmon is usually clumped within watersheds, often at the heads of riffles in small streams, and in side channels of larger rivers." (decker_irvine2013PreCOSEWICAssessment, p. 5)

For the interior Fraser, the recovery team adds that spawners are commonly seen in the mainstems at low flow:

> "However, Interior Fraser Coho are commonly observed spawning in mainstems of larger rivers during periods of low flow, presumably when tributary and side-channel habitats are less accessible." (interiorfrasercohorecoveryteamcanada_departmentoffisheriesandoceans2007Conservationstrategy, p. 31)

Interior coho regularly spawn in few of the streams open to them:

> "Although there is spawning area accessible to coho salmon in 274 streams in the interior Fraser River watershed (Appendix 2), they regularly spawn in only 75 of those streams." (interiorfrasercohorecoveryteamcanada_departmentoffisheriesandoceans2007Conservationstrategy, p. 32)

The head of a riffle is where water moves through the gravel. Sandercock, citing Shapovalov and Taft 1954 (California):

> "The female generally selects a redd site at the head of a riffle area where there is good circulation of oxygenated water through the gravel (Shapovalov and Taft 1954)." (sandercock1991LifeHistory, p. 412)

**Gravel.** DFO's Coho Response Team, in its general statement of coho habitat needs, describes ideal spawning
gravel as stable through freshets:

> "Ideal spawning gravel for coho is stable and remains in the channel following freshet flows." (regionalcohoresponseteam1998CohoSalmon, p. 59)

**Site choice measured.** The one study in the store that measures why coho pick one site over another is in
Freshwater Creek, northern California. Within habitat already deep and coarse enough, coho chose gravel–pebble
substrate at pool and run tails, near other redds:

> "the probability of a site's being used for spawning was best modeled as a positive function of the gravel–pebble fraction of the substrate, location at a pool or run tail, and the presence of existing redds in close proximity to the site." (mull_wilzbach2007SelectionSpawning, p. 1343)

They read the pool and run tails as places where water goes down into the bed, though their measure of it did not
differ between used and unused sites:

> "Although the difference in VHG between selected and unused sites was not significant, we believe that coho salmon in California are likely to prefer sites with a potential for downwelling." (mull_wilzbach2007SelectionSpawning, p. 1351)

**Groundwater.** In the interior Fraser, McRae et al. 2012 found coho choose sites with groundwater, and Decker and
Irvine, citing the recovery team (IFCRT 2006), add that mainstem spawners in rivers such as the North Thompson often
gather in side channels and other sites with abundant groundwater:

> "McRae et al. (2012) found that Interior Fraser Coho select spawning micro-sites with groundwater influence, presumably because groundwater moderates ambient stream temperatures." (decker_irvine2013PreCOSEWICAssessment, p. 5)

> "For example, Coho Salmon spawning in the mainstems of larger streams such as the North Thompson River are often concentrated in side channels and other sites with abundant groundwater (IFCRT 2006)." (decker_irvine2013PreCOSEWICAssessment, p. 5)

**Restored habitat.** In East Fork Lobster Creek, Oregon, after channel-spanning gabions were built to trap gravel,
56 % of coho adults spawned within 5 m of them. Roni et al.'s review, citing House 1996:

> "Following treatment, 60% of steelhead and 56% of coho salmon adults in East Fork Lobster Creek spawned within 5 m of structures" (roni_etal2002ReviewStreama, p. 10)

## How does the female build a redd?

She digs a series of nests moving upstream and spawns in each with a dominant male. Sandercock's account draws on
Burner 1951 (Washington), Briggs 1953 (California) and McPhail and Lindsey 1970:

> "This digging activity may last as long as five days, during which time the female will dig several nests in succession. The males do not participate in the digging." (sandercock1991LifeHistory, p. 410)

> "At this point the dominant male swims closely alongside the female, and with mouths agape, both bodies quiver, and the sperm and eggs are deposited simultaneously (McPhail and Lindsey 1970). ... Accessory males, and, in many cases, jacks, rush in alongside the female or the dominant male and deposit sperm as well." (sandercock1991LifeHistory, p. 411)

> "Successive spawnings take place in a series of nests, each slightly upstream of the earlier one." (sandercock1991LifeHistory, p. 411)

The redd is the whole patch she disturbs; the nests are the separate egg pockets in it:

> "By definition, the whole area disturbed by a female is described as a redd, whereas the sites of separate egg depositions within the redd are called nests." (sandercock1991LifeHistory, p. 412)

## What happens to the adults after spawning?

They die. After spawning the female may keep making digging motions for 10 days until she dies, though nests dug after
spawning are shallow and nonfunctional, and may guard the redd until too weak. Sandercock, citing Burner 1951 and Briggs
1953:

> "The spawned-out female may continue to go through digging motions for 10 days until she dies, but nests dug after spawning is complete are shallow and nonfunctional (Burner 1951). She also may continue to guard the redd site until too weak to do so (Briggs 1953)." (sandercock1991LifeHistory, p. 411)

> "All Coho Salmon die after spawning." (decker_irvine2013PreCOSEWICAssessment, p. 2)

## What the documents read here do not settle

- **Measured site choice in BC.** The one study in the store that compares used and unused spawning sites is from
  northern California. The interior Fraser groundwater finding is McRae et al. 2012, relayed by Decker and Irvine;
  McRae et al. is not in the store.
- **Spawning dates by stream in BC.** The documents give dates for the Cowichan River and for the Fraser by stock
  group; the only interior Fraser stream with dates is Louis Creek in the 2000 run, and none read here gives dates for
  the Skeena or Bulkley.
- **Values not in the evidence table.** Examples, not a complete list: Sandercock's spawning temperatures for
  Kamchatka and California, Burner's flow and width for Washington redds, and the Coho Response Team's gravel sizes
  and share of fines (p. 59).
- **Read and not quoted:**
  - arbeider_etal2020InteriorFraser, which repeats Decker and Irvine 2013's spawning habitat paragraphs, and
    fisheriesandoceanscanada2019RecoveryPotential, which restates their interior flow and groundwater part;
    committeeonthestatusofendangeredwildlifeincanada2002COSEWICassessment, whose habitat paragraph is the source of
    Decker and Irvine's riffle-head, nest and egg-threat sentences; irvineInteriorFraser, which says only that adults
    spawn in fall and early winter and die;
  - anderson_etal2013Dispersaltributary, whose description of a coho redd (citing Esteve 2005) is an assumption in
    the methods of its Cedar River, Washington, study, not an observation;
  - decker_irvine2013PreCOSEWICAssessment's nest depth and gravel size (COSEWIC 2002's sentence), cited to Sandercock
    1991, whose review gives no 30 cm depth and whose 15 cm is Burner's figure for Washington redds;
  - pess_etal2002Landscapecharacteristics, adult coho abundance in Snohomish basin (Washington) index reaches
    against landscape and land use, not how coho choose a site;
  - sheffieldREARINGCOHO (southeast Alaska), whose spawning notes are incidental to rearing surveys;
  - zoellick_etalAdultCoho, redds in restored Oregon side channels.

## How the quotes are checked

`scripts/0280-literature-verify.R` lists this file in `QUOTED` and checks each quote as it checks the evidence
table's: the citation key resolves to one item in the group library, and the passage's words occur in that item's PDF
text, or in an OCR of the page images where the citation says `OCR`. The file is read as GitHub renders it
(cmark-gfm). The gate proves the words are in the source; the meaning of each sentence around them was audited by
hand.
