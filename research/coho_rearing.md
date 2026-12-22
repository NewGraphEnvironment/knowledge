# Coho rearing: what the documents say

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

- **Fry go to slow water at the edges.** After emergence they gather in backwaters, side channels and stream margins,
  then move into pools as they grow. In the interior Fraser, fry emerge into the spring freshet; in the lower Thompson
  a survey suggests they reared mainly in small tributaries, and many rear in streams other than the ones they were
  born in.
- **Summer juveniles are densest in pools and in small streams.** On the BC coast they are densest in very small
  streams, and in Oregon coastal streams in pools. Beaver ponds, side channels and off-channel ponds rear them too,
  and in the Coldwater River (interior BC) pond fish grew faster than river fish.
- **Space is defended, so the surplus moves on.** Territories set how many fry a reach holds. Fish that cannot hold
  one are generally displaced downstream, and at Carnation Creek (BC) many fry left even when fewer emerged than the
  stream could hold.
- **Juveniles travel.** In the Cedar River (Washington) some dispersed up to 6.3 km from their mothers' spawning
  reach, and many moved into a tributary where few adults spawned.
- **A few never go to sea.** Coho apparently matured without going to sea in two lakes on BC's north coast, and Cultus
  Lake held coho that spent their whole lives in fresh water; none are known from streams.

## Where do fry go after they emerge?

Newly emerged fry gather in slow, shallow water at the edges and in backwaters, then move into pools and, as they
grow, into faster water. McMahon's habitat suitability model, a review across the range, citing Lister and Genoe
1970 and Stein et al. 1972:

> "Newly emerged fry aggregate along stream margins, in shallow pools, and in backwaters and eddies (Lister and Genoe 1970; Stein et al. 1972)." (mcmahon1983Habitatsuitability, p. 2)

> "Fry gradually move into deeper pools, where they become aggressive and territorial." (mcmahon1983Habitatsuitability, p. 2)

Sandercock's review, citing Lister and Genoe 1970:

> "Lister and Genoe (1970) found that coho progress through a series of preferred habitats: back eddies, log jams, undercuts or open bank areas, and, finally, fast water." (sandercock1991LifeHistory, p. 417)

**In the interior Fraser.** Fry emerge into the spring freshet and likely colonize the flooded habitat it creates
(`coho_incubation.md`). The 2020 assessment, citing Decker et al. 2012, says a 2001–2011 juvenile survey aimed at
chinook and steelhead in the lower Thompson River suggests coho fry reared mainly in small tributaries:

> "Data collected during a multi-year (2001-2011) survey of juvenile Chinook Salmon (O. tshawytscha) and Steelhead (O. mykiss) in the lower Thompson River system suggest that Coho Salmon fry reared mainly in small tributaries, and were largely absent from mainstem habitats in larger streams" (arbeider_etal2020InteriorFraser, p. 21)

The 2020 assessment reports evidence that many interior Fraser fry rear in streams other than the ones they were born
in, and, citing Scott et al. 1982 and Stewart et al. 1983, large catches of fry in North Thompson River side channels
where no coho spawn:

> "substantial numbers of Coho Salmon fry from the Interior Fraser rear in non-natal streams for at least part of their freshwater residence." (arbeider_etal2020InteriorFraser, p. 22)

> "For example, large numbers of fry have been captured in side-channel habitats in the North Thompson River that do not support spawning (Scott et al. 1982, Stewart et al. 1983)." (arbeider_etal2020InteriorFraser, p. 22)

Juveniles can also be abundant along the shores of large lakes. DFO's 1998 Coho Response Team report (BC):

> "Coho juveniles can also be abundant in the littoral areas of large lakes and a distinctive lake ecotype has been described in the Cowichan system on Vancouver Island." (regionalcohoresponseteam1998CohoSalmon, p. 59)

**In Oregon coastal streams**, Nickelson and others found fry densest in backwater pools in spring:

> "Coho salmon fry were most abundant in backwater pools during spring." (nickelson_etal1992SeasonalChanges, p. 783)

For western Oregon and Washington, Reeves and others define early rearing habitat as shallow, slow water:

> "Early rearing habitat: Shallow (<30 cm), quiet areas (<10 cm/s) usually associated with backwater pools, dam pools, and beaver ponds but also found in side channels and along the margins of other types of habitats." (reeves_etal1989Identificationphysical, p. 2)

## Where do juveniles rear in summer?

In summer, juveniles hold in pools and slow water, in small streams more than large rivers.

**Small coastal BC streams.** Across 119 sites in coastal BC, Rosenfeld and others found coho densest in very small
streams, and in pools within a channel:

> "Both cutthroat and coho occurred at their highest densities in very small streams (< 5 m channel width)" (rosenfeld_etal2000Habitatfactors, p. 766)

> "Within a channel, densities of coho and larger (yearling and older) cutthroat parr were highest in pools" (rosenfeld_etal2000Habitatfactors, p. 766)

Measured instream habitat explained little of coho density, which fell with channel width and site gradient:

> "A much smaller proportion of the variance in coho abundance was correlated with instream habitat features, although coho density was significantly negatively related to both channel width and site gradient (Table 1)." (rosenfeld_etal2000Habitatfactors, p. 769)

> "this study indicates that small permanently wetted streams contribute disproportionately to summer rearing habitat for anadromous cutthroat and coho in coastal watersheds." (rosenfeld_etal2000Habitatfactors, p. 773)

**Pools.** Sandercock, citing Hartman 1965, says coho are best suited to pools and lose riffles to trout:

> "Although coho are found in both pool and riffle areas of the stream, they are best adapted to holding in pools (Hartman 1965). They do not compete well with trout for rearing space on riffles." (sandercock1991LifeHistory, p. 416)

In Oregon coastal streams, juveniles were densest in pools in every season, though which kind of pool changed:

> "Juvenile coho salmon were most abundant in pool habitat throughout the year (Fig. 2). However, the type of pool with the highest density varied by season." (nickelson_etal1992SeasonalChanges, p. 786)

For western Oregon and Washington, Reeves and others name pools and beaver ponds:

> "Summer rearing habitat: Pools of all types and beaver ponds are the preferred habitats. Glides and boulder-cobble riffles are also included but are much less preferred habitats." (reeves_etal1989Identificationphysical, p. 3)

**Side channels, beaver ponds and off-channel ponds.** DFO's 1998 Coho Response Team report (BC) puts juveniles of
large rivers in side water, and names beaver ponds for interior streams:

> "In larger systems coho are usually found in side-channels, off-channel habitats and sloughs. In interior streams beaver ponds are especially important as summer and winter habitat." (regionalcohoresponseteam1998CohoSalmon, p. 59)

In the Coldwater River (Nicola and Thompson system, interior BC), catches of juveniles were higher in off-channel
ponds than in the river, and pond fish grew faster:

> "Catches of juvenile coho were much lower in the main river than in the ponds where they were the main species" (swales_levings1989RoleOffChannela, p. 232)

> "The growth rate of coho in the ponds was faster than in the main river" (swales_levings1989RoleOffChannela, p. 232)

Swales and Levings conclude that the ponds also appear to be a refuge from high flows in the main river during the
summer snowmelt:

> "as a refuge area where juveniles can shelter from high flows in the main river during summer snowmelt" (swales_levings1989RoleOffChannela, p. 241)

Reviewing published data on natural and built side channels of BC and the Pacific Northwest, Rosenfeld and others
found more juveniles in flowing channels than in pond-like ones; in their own sampling of one complex on the
Chilliwack River (BC), fish were also denser in the flowing parts but larger in the ponds:

> "Average density and biomass of coho salmon parr were significantly higher in stream-type side channels" (rosenfeld_etal2008EffectsSide, p. 1108)

> "within a single side channel habitat complex of the Chilliwack River, British Columbia, 2006" (rosenfeld_etal2008EffectsSide, p. 1115)

> "Fish density in a single off-channel complex that contained both stream and pond habitats (fish were able to move between habitats) was also higher in stream habitats, although fish were significantly larger in pond habitats than in stream habitats." (rosenfeld_etal2008EffectsSide, p. 1108)

> "Side channels that incorporate a diversity of flowing- and standing-water areas are most likely to provide the variety of habitats (i.e., spawning, summer rearing, and overwintering) required by salmonids to complete their life cycle." (rosenfeld_etal2008EffectsSide, p. 1108)

Pollock and others, citing Murphy et al. 1989 (Taku River, southeast Alaska) and Leidholt-Bruner et al. 1992 (two
coastal Oregon streams), say beaver ponds rear coho in summer too; their estimate for the Stillaguamish River basin
(Washington), that losing beaver ponds cut smolt capacity most, is in `coho_smolts.md`:

> "Beaver ponds also serve as important rearing areas during the summer. Higher densities and larger sizes of juvenile coho salmon have been found upstream of beaver dams during the summer in main-stem and off-channel habitats" (pollock_etal2004ImportanceBeaver, p. 750)

**Intermittent streams.** In the West Fork Smith River (coastal Oregon), juveniles lived through the dry season in
pools left in streams that stopped flowing:

> "Residual pools in intermittent streams provided a means by which juvenile coho could survive during dry periods" (wigington_etal2006CohoSalmon, p. 513)

## How do territories and density limit rearing?

Juveniles defend space, so the number of territories sets how many a stream holds, and fish without one move on.
Sandercock's review, citing Larkin 1977, and Scrivener and Andersen 1982 on structure:

> "The abundance of coho in a stream is limited by the number of suitable territories that are available (Larkin 1977)." (sandercock1991LifeHistory, p. 416)

> "More structurally complex streams that contain stones, logs, and bushes in the water support larger numbers of fry (Scrivener and Andersen 1982)." (sandercock1991LifeHistory, p. 416)

Fish that cannot hold a territory are generally pushed downstream, in most cases to worse places:

> "Fish that are unable to find or to defend a territory are generally displaced downstream." (sandercock1991LifeHistory, p. 417)

> "However, in most cases, the displacement of the surplus fish is to less favourable sites, where they become vulnerable to predators or may be driven to the estuary." (sandercock1991LifeHistory, p. 417)

**Carrying capacity at Carnation Creek (west coast of Vancouver Island).** Holtby and Scrivener found many fry left
the stream even when fewer emerged than it could hold, and that an apparent fall capacity for first-year fish, a
presumable habitat limitation in their words, was reached in 8 of the 15 years measured:

> "even with emergence considerably below that number significant numbers of fry leave the stream." (holtby_scrivener1989Observedsimulated, p. 69)

> "This presumable habitat limitation was reached in 8 of the 15 years for which there are data (1971-86)." (holtby_scrivener1989Observedsimulated, p. 70)

## How fast do they grow, and how many survive the summer?

In Great Central Lake (BC), coho grew fastest from April to mid-June and slowed in summer. Sandercock, reporting
Mason 1974:

> "Mason (1974) described two growth phases for coho of Great Central Lake, British Columbia. From April to mid-June, coho increased in length from 37 mm to 62 mm; in summer the growth slowed; and by October the coho averaged 72 mm in length." (sandercock1991LifeHistory, p. 420)

At Carnation Creek (BC), averaged over the study sections, summer growth rates did not respond to warmer summer
water after logging (data row 1125), though a warmer summer went with larger fry in the fall (data row 1128), and
earlier emergence lengthened the growing season (data rows 1127 and 1138).

In the Shasta River (Klamath basin, northern California), fish held in enclosures grew most where prey was most
abundant, the strongest of the factors examined; the temperature values are data rows 646–654:

> "Among the predictor variables examined, invertebrate prey abundance was the predominant factor influencing age-0+ coho salmon growth." (lusardi_etal2020Oversummergrowth, p. 413)

**Summer losses.** Low flows shrink rearing room and strand fish. Sandercock, citing Cederholm and Scarlett 1981, and
Tripp and McCart 1983 on fry outplants:

> "Low summer flows reduce potential rearing areas (less wetted area), cause stranding in isolated pools, and increase vulnerability to predators (Cederholm and Scarlett 1981)." (sandercock1991LifeHistory, p. 420)

> "Based on fry outplants, Tripp and McCart (1983) concluded that summer mortality of coho fry was density-independent." (sandercock1991LifeHistory, p. 421)

McMahon's US review adds that higher rearing flows appear to give more suitable habitat (data row 1036).

## Do juveniles move among habitats during the growing season?

Yes: they disperse up and down from the spawning reach, and some enter tributaries adults do not use. Sandercock,
citing Neave 1949:

> "Coho fry from small tributaries may move upstream or downstream to rear and may occupy areas not accessible to adult coho (Neave 1949)." (sandercock1991LifeHistory, p. 416)

In the Cedar River (Washington), reopened to coho above a dam in 2003, parentage analysis showed that some juveniles
dispersed kilometres from their mothers' spawning reach and that most of those in a tributary where few adults
spawned had come from the main river:

> "adult coho salmon and other anadromous fishes had been excluded by a dam from 1901 until fish ladder installation in 2003" (pess_etal2011InfluencesBody, p. 883)

> "Among the offspring of radio-tagged mothers, 28% were collected outside the spawning reach and dispersed up to 6.3 km (median = 1.5 km)." (anderson_etal2013Dispersaltributary, p. 30)

> "Most juveniles captured in a tributary (Rock Creek, where few adults spawned) had immigrated from the Cedar River and represented many different families." (anderson_etal2013Dispersaltributary, p. 30)

In the same tributary, Rock Creek, apparent survival from late summer to the smolt run rose with body size and
habitat quality and fell with competition:

> "Survival was positively associated with body size and habitat quality and negatively associated with competition." (pess_etal2011InfluencesBody, p. 883)

In the Klamath River basin (California), Manhard and others' migration models indicate many first-year fish moving
within the basin in summer as well as winter:

> "Our models of migration patterns indicated that many age-0+ fish redistribute in the basin during the summer and winter." (manhard_etal2018Estimatingfreshwater, p. 2)

## Do some coho stay in fresh water for life?

Rarely, and the documents read find them only in lakes. In two lakes of the Skeena drainage on BC's north coast,
Parkinson and others caught coho that had apparently matured without going to sea:

> "Here, we report maturation of Coho Salmon in two freshwater lakes on the north coast of British Columbia apparently without their being to sea." (parkinson_etal2017EvidenceFreshwater, p. 336)

> "All lakes have intermittent outlets that drain ultimately to the Skeena River" (parkinson_etal2017EvidenceFreshwater, p. 337)

> "The occurrence of Coho Salmon that have matured in fresh water without first going to sea is exceedingly rare in their natural range, especially for females." (parkinson_etal2017EvidenceFreshwater, p. 336)

Sandercock reports Foerster and Ricker's residuals in Cultus Lake (BC), and none from streams:

> "These are coho that spend their entire life in fresh water. Foerster and Ricker demonstrated that these residuals were derived from anadromous parents and were not produced by a self-sustaining resident population." (sandercock1991LifeHistory, p. 422)

> "There is no evidence of residual coho in streams." (sandercock1991LifeHistory, p. 422)

## What the documents read here do not settle

- **Summer habitat in the interior Fraser and the Skeena.** The BC field measurements of summer habitat are from the
  coast (Rosenfeld and others 2000, Carnation Creek, and the Chilliwack River in the lower Fraser, Rosenfeld and
  others 2008) and one interior Fraser stream, the Coldwater River; for the rest of the interior Fraser the documents
  give survey summaries, and for the Bulkley only winter sampling (`coho_overwintering.md`).
- **How far fry disperse in BC.** The measured dispersal distances are from the Cedar River (Washington).
- **Works with no file, or not held, that bear on rearing:** Bisson et al. 1988 (habitat use in Washington
  streams), Beechie et al. 1994 (Skagit River rearing habitat lost) and Bramblett et al. 2002 (seasonal habitat use
  in southeast Alaska) are held without a file, and Konecki et al. 1995 (coho critical thermal maxima) as its abstract.
- **Read and not quoted:**
  - brett1952TemperatureTolerance, laboratory lethal and preferred temperatures of young salmon: temperature limits,
    which `thermal_requirements.md` covers;
  - sheffieldREARINGCOHO, summer trap surveys of 16 southeast Alaska watersheds, whose text layer spaces many words
    letter by letter;
  - roni_etal2002ReviewStreama, a restoration review that restates the held studies (it carries the Skagit finding
    of Beechie et al. 1994);
  - committeeonthestatusofendangeredwildlifeincanada2002COSEWICassessment, decker_irvine2013PreCOSEWICAssessment,
    schweigert_etal2017COSEWICassessmenta and fisheriesandoceanscanada2019RecoveryPotential, whose rearing
    paragraphs the 2020 assessment repeats.

## How the quotes are checked

`scripts/0280-literature-verify.R` lists this file in `QUOTED` and checks each quote as it checks the evidence
table's: the citation key resolves to one item in the group library, and the passage's words occur in that item's PDF
text, or in an OCR of the page images where the citation says `OCR`. The file is read as GitHub renders it
(cmark-gfm). The gate proves the words are in the source; the meaning of each sentence around them was audited by
hand.
