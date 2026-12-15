# Coho overwintering: what the documents say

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

- **In fall, juveniles hide and seek slow water.** As streams cool they feed less and move into deep pools near logs
  and roots; with the fall freshets many leave the main channel for side pools, small tributaries and ponds.
- **Winter habitat is slow, deep and covered, often off the channel.** In the upper Bulkley and Toboggan Creek, coho
  wintered in cobble pools deeper than 50 cm with organic cover, in the upper Bulkley mostly in tributaries; in the
  Coldwater River (interior BC) and on the coast, in off-channel ponds, beaver ponds, groundwater-fed channels and
  flooded side pools.
- **Habitat and fish size set winter survival.** Off-channel water gave higher survival than the stream system as a
  whole at Carnation Creek, and adding alcoves and dammed pools to two Oregon streams raised it. Freshets, dry spells
  and predators also kill fish, and their condition falls through the winter.
- **Size helps, but not always.** Larger fish in the fall survived the first winter better at Carnation Creek, in
  Washington and in Oregon, but the relation was weak or absent in some years and streams, and no source gives a
  length below which fish die.

## What changes in the fall?

As water cools, juveniles feed less and move into deeper pools near cover; with the fall freshets many move again.
Sandercock's review, citing Hartman 1965, Scott and Crossman 1973 and Bustard and Narver 1975a, and Scarlett and
Cederholm 1984 on the fall freshets:

> "By late summer and early autumn, as water temperatures begin to decline, juvenile coho feeding activity decreases, and the fish move into the deeper pools of the stream, especially those with overhanging logs (Hartman 1965; Scott and Crossman 1973; Bustard and Narver 1975a)." (sandercock1991LifeHistory, p. 419)

> "With the onset of fall freshets, the resident coho undergo high rates of redistribution (Scarlett and Cederholm 1984)." (sandercock1991LifeHistory, p. 419)

At Carnation Creek, a small stream on the west coast of Vancouver Island, Bustard and Narver watched coho through
the winter. They moved closer to cover as it cooled:

> "When water temperatures became low (usually accompanied by low water), feeding activity was reduced, and nearly all fish were found either within or very near cover (Fig. 6)." (bustard_narver1975AspectsWinter, p. 672)

The winter velocity values are data rows 780 (Tschaplinski and Hartman, through Roberge and others) and 1035
(McMahon's model).

## Where do juveniles spend the winter?

In slow, deep water with cover, in the main stream or off it.

**Carnation Creek (Vancouver Island).** Logs and upturned roots were the cover used most:

> "Upturned tree roots and logs were the most common type of cover used by both age-groups of coho and by age I+ steelhead (Fig. 7)." (bustard_narver1975AspectsWinter, p. 672)

Side pools and back channels that held water only in winter held coho:

> "Sidepools and quiet back channels that contained water only in the winter and that had combinations of the above cover types were populated by coho during the winter." (bustard_narver1975AspectsWinter, p. 667)

**The upper Bulkley and Toboggan Creek (Skeena).** Over three winters (1998 to 2001), DFO and SKR Consultants
sampled sites near Houston and in Toboggan Creek. In the upper Bulkley, coho were found mostly in tributary cobble
pools with organic cover, and not in the side channels sampled:

> "sites sampled in the Upper Bulkley, coho were commonly captured in tributary sites with cobble pool habitat and some organic cover, rather than in mainstem sites, or side channel sites." (donas_saimoto1999UpperBulkley, p. ii)

> "During the three years of the overwintering study, cobble pools greater than 50 cm deep with sufficient flow to maintain water quality (particularly dissolved oxygen) throughout the winter were found to be most suitable for overwintering of rainbow trout and coho." (donas_saimoto1999UpperBulkley, p. iii)

The authors found the upper Bulkley side channels sampled apparently unsuitable for any salmonid in winter:

> "with coho and rainbow trout, chinook were not captured in Upper Bulkley side channel sites, which appeared to be unsuitable for any salmonid overwintering." (donas_saimoto1999UpperBulkley, p. iii)

Toboggan Lake, the one lake sampled, held few coho, which the authors put down to low oxygen in winter:

> "The lower capture rates of coho and rainbow trout in Toboggan Lake can be attributed to significant oxygen depletion at these sites during the winter." (donas_saimoto1999UpperBulkley, p. 51)

In the 2006–2007 monitoring, a groundwater channel at McKinnon Creek near Smithers held coho all
winter, and the authors judged it good habitat:

> "also includes McKinnon Creek, a groundwater channel and an Unnamed Creek, which is a tributary of McKinnon Creek near the town of Smithers, B.C." (donas_newman2007BulkleyRiver, p. 2)

> "The water depth at the groundwater channel was greater than 20 cm throughout the winter, providing continuous overwintering habitat." (donas_newman2007BulkleyRiver, p. 3)

> "It appears that this site provides good overwintering habitat since the mean FCC was consistently above 1.0 throughout the winter." (donas_newman2007BulkleyRiver, p. 3)

At Barren Creek in the upper Bulkley, the winter habitat by a culvert was gone in 2006/07, the authors think because
of dredging and low water before freeze-up:

> "The lack of overwintering habitat at Barren Creek in 2006/07 was likely due to extensive dredging activity upstream and downstream of the culvert in the summer of 2006, coupled with extremely low water levels immediately before freeze up in November 2006." (donas_newman2008BulkleyRiver, p. 2)

**The Coldwater River and the interior Fraser.** Swales and Levings report that Swales et al. 1986, working in the
Coldwater and Nicola rivers (Thompson system), found small off-channel ponds to be major overwintering areas:

> "off-channel ponds were found to be major overwintering areas for juvenile coho salmon" (swales_levings1989RoleOffChannela, p. 232)

The 2020 recovery potential assessment and the 2007 conservation strategy, citing Swales and Levings 1989, Bratty
1999 and Bennett 2004, say the same for interior Fraser streams, naming groundwater-fed water and anchor ice:

> "Groundwater ponds and channels and other types of off-channel habitats often support large numbers of overwintering Coho Salmon fry in Interior Fraser streams (Swales and Levings 1989, Bratty 1999)." (arbeider_etal2020InteriorFraser, p. 21)

> "At various times of the year, juvenile coho salmon move into small tributaries and off-channel habitat associated with groundwater to avoid freshets or harsh winter conditions such as anchor ice (Swales and Levings 1989; Bratty 1999; Bennett 2004)." (interiorfrasercohorecoveryteamcanada_departmentoffisheriesandoceans2007Conservationstrategy, p. 32)

**Washington and Oregon.** In the Clearwater River (Washington), Peterson studied coho wintering in two ponds fed
by groundwater from nearby terraces:

> "these sites receive near-surface groundwater flow overland from nearby terraces" (peterson1982PopulationCharacteristics, p. 1303)

In Oregon coastal streams, winter juveniles were densest in alcoves and beaver ponds:

> "During winter, juvenile coho salmon were most abundant in alcoves and beaver ponds." (nickelson_etal1992SeasonalChanges, p. 783)

Sandercock, from G.F. Hartman (pers. comm.), says groundwater-fed side channels may let coho feed and grow:

> "Where side channels are fed by groundwater, temperatures may be such that coho continue to feed and grow during the winter" (sandercock1991LifeHistory, p. 420)

## How far do they move to reach it?

Some travel tens of kilometres. Sandercock, citing Scarlett and Cederholm 1984 on the Clearwater River (Washington):

> "In the Clearwater River, Washington, marked coho moved as far as 38 km downstream from summer rearing areas before entering tributaries (Scarlett and Cederholm 1984)." (sandercock1991LifeHistory, p. 419)

In the West Fork Smith River (coastal Oregon), fish, some tagged in the main stem, recolonized Moore Creek, an
intermittent tributary, within 3 days of the first substantial fall rains in 2002:

> "fish quickly recolonized newly flooded habitat within 3 d of the first substantial fall rains" (ebersole_etal2006JuvenileCoho, p. 1690)

Interior Fraser juveniles winter far downstream too: in DFO's unpublished genetic data, reported by the 2020
assessment, about a third of juveniles caught in the winter of 2006–2007 in lower Fraser side channels near Agassiz
were interior Fraser coho:

> "DNA analysis indicated that 35% of a sample of 1,800 juvenile Coho Salmon collected during the winter from side-channel and off-channel habitat in the lower Fraser River, near Agassiz, in 2006-2007 were IFC, with fish originating from all five IFC CUs" (arbeider_etal2020InteriorFraser, p. 22)

## What governs winter survival?

Habitat that shelters fish from freshets and predators, and fish size; at Carnation Creek most of the variation in
winter survival went with fall size (data row 1123).

**Off-channel water.** At Carnation Creek, coho in the beaver-pond tributary survived better than coho in the whole
stream system, and the authors expect flooded side pools and small tributaries to give the highest survival:

> "A series of unused beaver ponds, dry in the summer, was an important overwintering area for coho with a survival rate about twice as high as the 35% estimated for the entire stream system." (bustard_narver1975AspectsWinter, p. 667)

> "As indicated by the 750 Creek study, flooded side pools and small tributaries are probably the areas of highest coho overwinter survival." (bustard_narver1975AspectsWinter, p. 679)

Holtby and Scrivener's Carnation Creek model ties winter survival to fall size and a winter habitat index of pools and
wood (data row 1123):

> "Winter survivals were greatest when HQIw signified large pool and debris volumes." (holtby_scrivener1989Observedsimulated, p. 70)

In two Oregon coast streams, adding alcoves and dammed pools raised winter survival and smolt numbers against
reference streams:

> "However, our study demonstrates that overwinter survival was the key to the increased smolt abundance." (solazzi_etal2000Effectsincreasing, p. 911)

In Big Beef Creek (Washington), survival followed the wood and habitat of the reach downstream, though distance from
the estuary went with them:

> "Survival was at most weakly correlated with complexity of the habitat units but was strongly correlated with the quantity of woody debris and density of habitat units in the 500-m reach, and distance from the estuary. Because distance covaried with habitat complexity, we could not ascertain which factor had the primary influence on survival." (quinn_peterson1996influencehabitat, p. 1555)

In the West Fork Smith River (Oregon), basin area explained most of the spatial spread of survival, highest in small
headwater and intermittent streams:

> "Contributing basin area explained the majority of spatial variation (R2 = 0.57-0.63) in coho salmon overwinter survival (range = 0.02-0.63), with highest survival rates observed in smaller headwater and intermittent streams." (ebersole_etal2009ModelingStream, p. 564)

In the Klamath River basin (California), Manhard and others' models found survival varied among years but not among
rearing sites, and that about a fifth of first-year fish leave some rearing sites in winter; high winter flows can
lower smolt production:

> "Our models of overwinter survival demonstrated extensive variability in survival among years, but not among rearing locations, and demonstrated that a substantial proportion (~ 20%) of age-0+ fish emigrate from some rearing sites in the winter." (manhard_etal2018Estimatingfreshwater, p. 2)

> "high summer temperatures and high winter flows can both adversely affect smolt production" (manhard_etal2018Estimatingfreshwater, p. 1)

The upper Bulkley study suggests winter habitat plays a role in limiting production in interior streams:

> "The results of this three year study support that overwintering habitat is important since it appears to play a role in limiting fish production in interior streams." (donas_saimoto1999UpperBulkley, p. iii)

**Freshets and dry spells.** Sandercock, citing Narver 1978:

> "High winter flows in typical coastal streams can be particularly hostile to fish 45-70 mm in size (Narver 1978)." (sandercock1991LifeHistory, p. 420)

Tributaries can also dry before winter rains. At Carnation Creek:

> "dead coho fry were found in dried pools in 750 Creek during an extended period without rain following a September freshet." (bustard_narver1975AspectsWinter, p. 679)

**Ponds: depth, food and predators.** In the Clearwater River ponds (Washington), the deeper pond kept more of its
fish and the shallow one grew them faster; birds were the likely main cause of death:

> "Pond 1 is the deeper of the two ponds, and whereas Pond 2 is half again as large, it is shallow over most of its area" (peterson1982PopulationCharacteristics, p. 1303)

> "Overall survival of pond residents was 78 and 28% in Ponds 1 and 2, respectively." (peterson1982PopulationCharacteristics, p. 1305)

> "Because temperatures were nearly identical, superior growth of fish in Pond 2 (nearly twice as great as in Pond 1) appears to be the outcome of greater prey abundance" (peterson1982PopulationCharacteristics, p. 1307)

> "Avian predation is probably the main cause of mortality to pond residents" (peterson1982PopulationCharacteristics, p. 1306)

**Fish size in the fall.** The relations of fall fork length to first-winter survival are evidence rows, with what
each measured and its caveats:
- Carnation Creek (BC): survival rose with fall fork length, in a model with winter habitat quality (data row 1123)
  and alone (data row 1126); second-winter survival did not depend on size (data row 1124); larger fingerlings after
  logging survived better (data row 1137, abstract only).
- Big Beef Creek (Washington): larger fish survived better in one of two winters (data row 1135), and fish from above
  a lake were smaller in fall yet survived better (data row 1136).
- West Fork Smith River (Oregon): survival rose with fork length and was highest above 90 mm in one cohort (data rows
  1130 and 1131); a later model took 80 mm as its threshold and found fall length relatively uninformative (data
  rows 1132 and 1133).
- A northern California headwater stream: estimated survival rose from small to large fish at tagging (data row
  1141, abstract only).

None of these gives a length below which fish do not survive the winter.

**Condition over winter.** In the Bulkley monitoring, fork length held but condition fell through the winter. In the
upper Bulkley and Toboggan Creek:

> "length did not change significantly over the winter at most sites, but condition factor declined significantly during the winter, and especially between February and March." (donas_saimoto1999UpperBulkley, p. ii)

At Waterfalls Creek (New Hazelton) in 2005–2006, condition fell, as the authors, citing Dolloff 1987,
expected:

> "The decline in condition is to be expected since fish utilize their stored energy reserves to survive the stressful season (Dolloff 1987)." (donas_newman2006BulkleyRiver, p. 3)

## Do they feed and grow in winter?

Little in most streams. Groundwater-fed side channels may let fish keep feeding, and fish grew over winter in the
Clearwater River ponds and in an intermittent Oregon tributary. Sandercock:

> "feeding virtually ceases and growth stops." (sandercock1991LifeHistory, p. 420)

> "Low winter temperatures are a major cause of growth reduction, but winter floods and turbid water conditions also restrict feeding opportunities." (sandercock1991LifeHistory, p. 420)

In the West Fork Smith River (Oregon), fish wintering in the intermittent Moore Creek grew most, left as the largest
smolts and survived best, though they were of middling size in the fall:

> "An exception to this trend was noted for Moore Creek, an intermittent stream that had intermediate size coho salmon parr in the fall but produced the largest smolts and had the highest overwinter survival rates, in part due to higher winter growth rates." (ebersole_etal2006JuvenileCoho, p. 1693)

## What the documents read here do not settle

- **Winter survival in BC's interior.** The Bulkley studies count fish and condition at index sites; none estimates
  survival. The survival measurements are from Carnation Creek and from Washington, Oregon and California.
- **A length threshold.** No held document prints a fall length below which coho do not survive the winter; the
  relations are the evidence rows above. No growing-season degree-day requirement was found (data row 667), nor a
  coho winter flow need (data row 873).
- **Interior beaver ponds and lakes.** No document read measures winter use of interior BC beaver ponds; the one
  interior lake sampled in winter, Toboggan Lake, held few coho, which the authors attribute to oxygen depletion. The
  Mat-Su basin (Alaska) winter habitat ratings are data rows 431–435.
- **Works with no file, or not held, that bear on winter:** Swales et al. 1986 (Coldwater and Nicola rivers),
  Holtby 1988 (Carnation Creek), Bramblett et al. 2002 and Brakensiek & Hankin 2007 are held without a file; Peterson
  1982 on immigration into riverine ponds is held as an abstract only.
- **Read and not quoted:**
  - donas_newman2010BulkleyRiver (2009–2010 monitoring), whose scan cuts off the text's right edge;
  - mcmahon1983Habitatsuitability's winter sentence, whose text layer is out of order (data row 1035);
  - roni_etal2002ReviewStreama, which restates Nickelson, Peterson, Swales and Levings, and Solazzi;
  - schweigert_etal2017COSEWICassessmenta, fisheriesandoceanscanada2019RecoveryPotential,
    committeeonthestatusofendangeredwildlifeincanada2002COSEWICassessment and decker_irvine2013PreCOSEWICAssessment,
    which repeat the 2020 assessment's overwintering sentence.

## How the quotes are checked

`scripts/0280-literature-verify.R` lists this file in `QUOTED` and checks each quote as it checks the evidence
table's: the citation key resolves to one item in the group library, and the passage's words occur in that item's PDF
text, or in an OCR of the page images where the citation says `OCR`. The file is read as GitHub renders it
(cmark-gfm). The gate proves the words are in the source; the meaning of each sentence around them was audited by
hand.
