# Coho spawning: what the documents say

**Verified:** 2026-12-15 · **Produced by:** the `coho` store, searched with expectations written first
(`scripts/logs/rag/20261215_query_coho_287.log`); each passage read on its page of the group library's PDF;
every quote checked by `scripts/0280-literature-verify.R`, which lists this file in `QUOTED` · **Status:** complete
for its topic; gaps at the end.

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

- **Coho come back in fall and spawn late.** In BC adults usually enter their rivers in September and October.
  Fraser coho spawn from late October to late February, and interior Fraser spawning peaks in mid-November and runs
  into January, sometimes under ice.
- **Freshets bring them in.** Adults gather at stream mouths and move up on rising flows. In the interior Fraser, low
  fall water keeps them out of small tributaries and pushes spawning into the mainstems.
- **Small streams, riffle heads and groundwater.** Coho spawn in coastal streams and small tributaries of larger
  rivers, often at the heads of riffles and in side channels. Interior Fraser coho pick sites with groundwater.
- **The female digs several nests in a row,** moving upstream, and guards the redd until she is too weak.
- **All adults die after spawning.**

## When do coho return and spawn?

In BC adults arrive in fall and spawn in late fall and winter; the interior Fraser stock spawns late in that span.

**Return.** Sandercock's review, citing Fraser et al. 1983, gives the BC timing of the run, with a later one in
California:

> "in British Columbia the normal timing is September/October (Fraser et al. 1983), whereas in California spawning migrations may be delayed until November/December (Shapovalov and Taft 1954)." (sandercock1991LifeHistory, p. 402)

Interior Fraser coho enter the lower Fraser from late August, and almost all have reached the Fraser Canyon by late
October:

> "Interior Fraser coho enter the lower Fraser River in late August and almost all appear to have entered the Fraser canyon area by late October." (irvine_etal2000StockStatus, p. 17)

Interior fish can spend months in the large rivers before reaching their spawning streams. At Louis Creek, a North
Thompson tributary, in 2000:

> "Jaw tagged coho examined at Louis Creek in January had been captured at the Yale and Siska fishwheels in the last week of September, indicating interior Fraser coho may spend 3 months in larger rivers before arriving at their spawning grounds." (irvine_etal20012001Stock, p. 15)

**Spawning.** Across the range, most populations spawn from November to January, with late spawning in small streams:

> "The spawning season for most coho populations is between November and January." (sandercock1991LifeHistory, p. 409)

> "In North America, coho also spawn over an extended period from October to March, with the very late spawning often occurring in the smaller, shorter streams (Rounsefell and Kelez 1940)." (sandercock1991LifeHistory, p. 410)

> "In the Cowichan River, British Columbia, spawning occurs in the November-December period (Neave 1949)" (sandercock1991LifeHistory, p. 410)

Fraser coho spawn over a long season, and those of the upper Fraser may spawn under ice:

> "Fraser coho spawn from late October to late February, depending on the stock." (departmentoffisheriesandoceans1996Fraserriver, p. 6)

> "coho in the upper Fraser may spawn under ice and often under turbid" (departmentoffisheriesandoceans1996Fraserriver, p. 7)

> "After Louis Creek was covered by ice, coho were counted through the fence into January 2001 and spawning would have occurred under the ice." (irvine_etal20012001Stock, p. 15)

Interior Fraser spawning peaks in mid-November:

> "Interior Fraser Coho tend to spawn relatively late, with spawning activity peaking in mid-November, and often extending into January." (decker_irvine2013PreCOSEWICAssessment, p. 2)

Decker and Irvine read the late spawning as an answer to interior winters, when flows fall as the cold sets in:

> "This creates a risk of redds dewatering and freezing if spawning occurs too early. Interior Fraser Coho have likely adapted to these conditions by spawning later in the fall and winter, and in lake-headed streams where temperatures and discharge are relatively stable." (decker_irvine2013PreCOSEWICAssessment, p. 5)

Spawning temperatures are data rows 563, 566, 588, 608–611, 627 and 645, and row 629 for BC observations.

## How do adults get into the streams?

On freshets. Adults wait at the mouth and move up when the flow rises; where water is low they spawn lower down, in
the mainstems.

**Freshets and flow.** In Carnation Creek, on the west coast of Vancouver Island, Holtby et al. 1984 (relayed by
Sandercock) tied the timing of entry to autumn freshets:

> "Holtby et al. (1984) observed that coho returning to Carnation Creek on the west coast of Vancouver Island moved into the stream on a continual basis, provided that autumn freshets were sustained. In years when freshets were infrequent, the migration was pulsed. When the initial freshet was delayed until late October, 70% of the escapement entered the stream over several days." (sandercock1991LifeHistory, p. 403)

Sandercock gathers the same cue from the Cowichan and Big Qualicum rivers (BC), Oregon and California:

> "Coho generally begin their upstream migration when there is a large increase in flow, particularly when combined with a high tide." (sandercock1991LifeHistory, p. 403)

On the Big Qualicum, Fraser et al. 1983 found flow is not the only cue:

> "The latter authors noted that in some years there were secondary peaks in coho migration during stable or decreasing discharge periods and that migration may be related to factors other than flow." (sandercock1991LifeHistory, p. 403)

> "If conditions (flow, temperature, etc.) in the stream are unsuitable, the fish will often mill about in the vicinity of the stream mouth, sometimes waiting weeks or even, in the case of early-timing fish, months for conditions to change." (sandercock1991LifeHistory, p. 403)

The depth and velocity that let adults pass are data rows 692 and 693. Sandercock adds what the run is for:

> "This pattern of migration allows coho to reach very small headwater tributaries where good spawning and rearing conditions may be found" (sandercock1991LifeHistory, p. 403)

**Low water in the interior.** In the North Thompson, low water or beaver dams keep spawners out of the tributaries
and the fish spawn in the large rivers instead:

> "In years where access to smaller tributaries and upstream areas of larger creeks is poor due to low water or beaver activity, coho salmon spawning tends to occur in the lowermost reaches of the larger rivers (e.g. Blue and Albreda rivers) and in aggregations in the mainstem North Thompson from Blue River upstream" (interiorfrasercohorecoveryteamcanada_departmentoffisheriesandoceans2007Conservationstrategy, p. 16)

In the upper Bulkley River (Skeena system), the authors suggest low fall flows in 2006 may have kept spawners out:

> "one potentially being due to low flows in the Upper Bulkley in late fall 2006 which may have limited the coho spawner migration into the system" (donas_newman2008BulkleyRiver, p. 55)

**Barriers.** In the upper Bulkley, the falls hold coho back from habitat above:

> "Good habitat present upstream of Bulkley falls is not utilized by coho due to limited access." (donas_saimoto1999UpperBulkley, p. 83)

**How far.** The long-migrating BC stocks are in the Skeena and the Fraser:

> "In British Columbia, the long migration stocks travel about 510 km in the Skeena River; and, in the Fraser River system, they migrate 550 km in the South Thompson, 570 km in the North Thompson; and 680 km to the tributaries of the upper Fraser River." (sandercock1991LifeHistory, p. 405)

## Where do they spawn?

In streams of every size, but mostly in small streams and the tributaries of larger rivers, at the heads of riffles
and in side channels, on gravel with water moving through it. Interior Fraser coho choose sites with groundwater.

The evidence rows for spawning habitat are:
- gradient: data rows 247, 248 (southeast Alaska), 327 and 328 (BC);
- channel width and depth: rows 249, 250, 330 (BC) and 449;
- stream size by discharge: row 329 (BC);
- depth and velocity at redds: rows 700, 722, 769, 770, 1033 and 1034;
- substrate: rows 251, 450 and 451.

**Stream size.** Sandercock, citing Rounsefell and Kelez 1940:

> "Throughout their range, coho spawn in streams along the coast and in small tributaries of larger rivers (Rounsefell and Kelez 1940)." (sandercock1991LifeHistory, p. 404)

In the Fraser:

> "Coho spawning habitat is very diverse. ranging from large rivers to small headwater streams and drainage ditches." (departmentoffisheriesandoceans1996Fraserriver, p. 6)

McMahon's US review sets coho against chinook in the large rivers:

> "Spawning occurs primarily in moderate-sized coastal streams and tributaries of larger rivers. Coho do not utilize main channels of large rivers for spawning as heavily as do chinook (0. tshawytscha)" (mcmahon1983Habitatsuitability, p. 2)

Burner's redds in the upper Toutle and Green rivers (Washington), relayed by Sandercock, were in very small streams:

> "The coho mostly selected small streams where the flow was 5.0-6.8 m3/min and the stream width did not exceed 1 m." (sandercock1991LifeHistory, p. 412)

**Riffle heads and side channels.** For the interior Fraser:

> "The distribution of spawning habitat for Coho Salmon is usually clumped within watersheds, often at the heads of riffles in small streams, and in side channels of larger rivers." (decker_irvine2013PreCOSEWICAssessment, p. 5)

> "However, Interior Fraser Coho are commonly observed spawning in mainstems of larger rivers during periods of low flow, presumably when tributary and side-channel habitats are less accessible." (interiorfrasercohorecoveryteamcanada_departmentoffisheriesandoceans2007Conservationstrategy, p. 31)

Interior coho use few of the streams open to them:

> "Although there is spawning area accessible to coho salmon in 274 streams in the interior Fraser River watershed (Appendix 2), they regularly spawn in only 75 of those streams." (interiorfrasercohorecoveryteamcanada_departmentoffisheriesandoceans2007Conservationstrategy, p. 32)

The head of a riffle is where water moves through the gravel. Sandercock, citing Shapovalov and Taft 1954 (California):

> "The female generally selects a redd site at the head of a riffle area where there is good circulation of oxygenated water through the gravel (Shapovalov and Taft 1954)." (sandercock1991LifeHistory, p. 412)

**Gravel.** DFO's Coho Response Team describes good BC spawning gravel as stable through freshets:

> "Ideal spawning gravel for coho is stable and remains in the channel following freshet flows." (regionalcohoresponseteam1998CohoSalmon, p. 59)

Interior Fraser females nest in shallow water over gravel of the size Sandercock gives:

> "Females generally construct nests in shallow (30-cm) areas where the gravel is less than 15-cm diameter and has good circulation of well-oxygenated water (Sandercock 1991)." (decker_irvine2013PreCOSEWICAssessment, p. 5)

**Site choice measured.** The one study in the store that measures why coho pick one site over another is in
Freshwater Creek, northern California. Within habitat already deep and coarse enough, coho chose gravel–pebble
substrate at pool and run tails, near other redds:

> "the probability of a site's being used for spawning was best modeled as a positive function of the gravel–pebble fraction of the substrate, location at a pool or run tail, and the presence of existing redds in close proximity to the site." (mull_wilzbach2007SelectionSpawning, p. 1343)

They read the pool and run tails as places where water goes down into the bed, though their measure of it did not
differ between used and unused sites:

> "Although the difference in VHG between selected and unused sites was not significant, we believe that coho salmon in California are likely to prefer sites with a potential for downwelling." (mull_wilzbach2007SelectionSpawning, p. 1351)

**Groundwater.** In the interior Fraser, McRae et al. 2012 found coho choose sites with groundwater, and in the North
Thompson spawners gather in groundwater-fed side channels:

> "McRae et al. (2012) found that Interior Fraser Coho select spawning micro-sites with groundwater influence, presumably because groundwater moderates ambient stream temperatures." (decker_irvine2013PreCOSEWICAssessment, p. 5)

> "For example, Coho Salmon spawning in the mainstems of larger streams such as the North Thompson River are often concentrated in side channels and other sites with abundant groundwater (IFCRT 2006)." (decker_irvine2013PreCOSEWICAssessment, p. 5)

Sandercock reports the same of Kamchatka, citing Gribanov 1948:

> "On the spawning grounds, they appear to seek out sites of groundwater seepage" (sandercock1991LifeHistory, p. 412)

**Side channels restored.** On the Salmon River in northwestern Oregon, coho took up reconnected side channels over a
decade:

> "Redd densities of Coho Salmon were initially low, averaging 7.7 redds/km in the first 7 years, but by the last 4 years of the study period, the average density of 21.3 redds/km was comparable to that of a nearby established natural side channel." (zoellick_etalAdultCoho, p. 914)

## How does the female build a redd?

She digs a series of nests moving upstream and spawns in each with a dominant male. Sandercock's account draws on
Burner 1951 (Washington), Briggs 1953 (California) and McPhail and Lindsey 1970:

> "This digging activity may last as long as five days, during which time the female will dig several nests in succession. The males do not participate in the digging." (sandercock1991LifeHistory, p. 410)

> "At this point the dominant male swims closely alongside the female, and with mouths agape, both bodies quiver, and the sperm and eggs are deposited simultaneously (McPhail and Lindsey 1970). ... Accessory males, and, in many cases, jacks, rush in alongside the female or the dominant male and deposit sperm as well." (sandercock1991LifeHistory, p. 411)

> "Successive spawnings take place in a series of nests, each slightly upstream of the earlier one." (sandercock1991LifeHistory, p. 411)

For the interior Fraser:

> "Females construct several redds successively moving upstream." (schweigert_etal2017COSEWICassessmenta, p. 13)

The redd is the whole patch she disturbs; the nests are the separate egg pockets in it:

> "By definition, the whole area disturbed by a female is described as a redd, whereas the sites of separate egg depositions within the redd are called nests." (sandercock1991LifeHistory, p. 412)

## What happens to the adults after spawning?

They die, the female after guarding her redd for days. Sandercock, citing Burner 1951 and Briggs 1953:

> "The spawned-out female may continue to go through digging motions for 10 days until she dies, but nests dug after spawning is complete are shallow and nonfunctional (Burner 1951). She also may continue to guard the redd site until too weak to do so (Briggs 1953)." (sandercock1991LifeHistory, p. 411)

> "Following these changes, coho, like other species of Pacific salmon, die." (sandercock1991LifeHistory, p. 412)

> "All Coho Salmon die after spawning." (decker_irvine2013PreCOSEWICAssessment, p. 2)

## What the documents read here do not settle

- **Measured site choice in BC.** The one study in the store that compares used and unused spawning sites is from
  northern California. The interior Fraser groundwater finding is McRae et al. 2012, relayed by Decker and Irvine;
  McRae et al. is not in the store.
- **Spawning dates by stream in BC.** The documents give dates for the Cowichan River and for the Fraser by stock
  group; none read here gives dates for a single interior Fraser stream, or for the Skeena or Bulkley.
- **Values not in the evidence table.** Sandercock's spawning temperatures for Kamchatka (Gribanov 1948) and
  California (Briggs 1953), and Burner's flow and width for Washington redds, are not rows.
- **Works not held.** None of the works the coho files list as not held bears on spawning.
- **Read and not quoted:**
  - arbeider_etal2020InteriorFraser and fisheriesandoceanscanada2019RecoveryPotential, which repeat Decker and Irvine
    2013's spawning habitat paragraphs;
  - committeeonthestatusofendangeredwildlifeincanada2002COSEWICassessment and irvineInteriorFraser, whose life
    history paragraphs say less than Decker and Irvine's;
  - sheffieldREARINGCOHO (southeast Alaska), whose spawning notes are incidental to rearing surveys.

## How the quotes are checked

`scripts/0280-literature-verify.R` lists this file in `QUOTED` and checks each quote as it checks the evidence
table's: the citation key resolves to one item in the group library, and the passage's words occur in that item's PDF
text, or in an OCR of the page images where the citation says `OCR`. The file is read as GitHub renders it
(cmark-gfm). The gate proves the words are in the source; the meaning of each sentence around them was audited by
hand.
