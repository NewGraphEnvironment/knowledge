# Kokanee and sockeye: which kokanee records mark a population

**Verified:** 2026-12-04 · **Issues:** #304 (this; the `sockeye_kokanee` store it built), #307 (batch 33) ·
**Produced by:** the sources of the Zotero collection `species/sockeye_kokanee`, read in the `sockeye_kokanee` store
and on their PDFs; `data-raw/kokanee_presence_rules.R` (log `scripts/logs/kokanee/20261204_kokanee_presence_rules.txt`),
which reads link's `data-raw/logs/presence_check_501/measures.csv` at link's tag v0.95.1; every quote checked by
`scripts/0280-literature-verify.R`, which lists this file in `QUOTED` · **Status:** a rule offered to link for its
pending kokanee rows; gaps at the end.

Pages are the PDF's page numbers, not the printed ones.

## In brief

- **A kokanee record marks a population where the fish cannot be a juvenile sockeye:** in a lake that is not a known
  sockeye lake, or above a barrier that blocks O. nerka with a lake above it. Of the 137 watershed groups whose kokanee
  records link's presence review left pending at v0.95.1, this rule marks 126 present and leaves 11 undecided.
- **The 11 undecided groups are those the literature cannot settle from records alone.** In five (ADMS, KISP, MORR,
  SUST, UTRE) every lake record is in a known sockeye lake that anadromous fish reach, where a juvenile kokanee and a
  juvenile sockeye look alike. In six (DRIR, LHAF, LPCE, MCGR, STUR, TABR) no record is in a lake or above a barrier.
- **Two choices are link's, not the literature's:** whether sockeye records above a barrier count as kokanee (adds 2 groups; the file cannot test those records for a lake) and whether introduced kokanee count beside native ones (the file cannot tell them apart, so only a
  stand-in, a record with a historical zone of kokanee, is counted below).
- **No source sets a number of records, sites or a lake area for calling kokanee present.** The one lake-area figure
  found is for lake-type sockeye, and rests on a personal communication.

## One species, two forms

Kokanee are the lake-resident form of O. nerka; sockeye are the anadromous form. "Kokanee, freshwater populations of
Oncorhynchus nerka (Walbaum), are indigenous to lakes of the Pacific drainages in North America and northeastern Asia"
(nelson1968DistributionNomenclature, p. 1). The forms are not two lineages: Nelson found that the distribution of
kokanee supports the hypothesis that "most kokanee populations have been independently derived from sockeye"
(nelson1968DistributionNomenclature, p. 1), and Wood and colleagues set out the hypothesis that "highly structured populations of lake-type
sockeye and kokanee have evolved repeatedly in parallel adaptive radiations" (wood_etal2008Recurrentevolution, p. 1). In
the Skeena, "Kokanee are generally believed to have evolved independently from anadromous populations of sockeye salmon
within many lake systems" (gottesfeld_rabnett2007SkeenaFish, p. 66).

The two forms often share a lake. McCart studied the two forms where both "types inhabit Babine Lake, British Columbia,
a tributary of the Skeena River system" (mccart1970polymorphicpopulation, p. 3). A population can also move between the
forms: the low genetic diversity of O. nerka landlocked behind the Coquitlam and Alouette dams suggests they "originated from relatively few anadromous individuals
that residualized after downstream migration was largely prevented by the construction of dams"
(godbout_etal2011Sockeyesalmon, p. 1), and once they could migrate again "both populations appear capable of reverting
to a successful anadromous form, even after 25 generations" (godbout_etal2011Sockeyesalmon, p. 1). So a lake-resident O.
nerka above a barrier can descend from sockeye; we read such a fish, living its whole life in the lake, as what link
maps as kokanee.

## How crews are told to code a fish

The provincial field key takes O. nerka to one couplet that names both forms: "Adults occur in fresh water both as
migratory spawners (sockeye) and as residents (kokanee)" (mcphail_carveth1993FieldKey, p. 23). It ends at sockeye salmon
(kokanee) and gives no character that separates them. A second printing of the couplet adds that "kokanee occur in most
large lakes associated with the Fraser system" (mcphail_carveth1993FieldKey, p. 54). The provincial collection standard
names the gear lake surveys use for both together: "trawling is most commonly used for sampling juvenile sockeye and
kokanee populations rearing in lakes" (resourcesinventorycommittee1997FishCollection, p. 18). The reconnaissance
inventory standard (bcfisheriesinformationservicesbranch2001Reconnaissance1) does not mention kokanee.

The Province's range layer for fish (Provincial Fish Ranges - Watersheds) is not an independent baseline: link's own
review found that its codes 1, 2 and 8 were overwritten from the same records (link's `research/species_presence.md` at
v0.95.1). McPhail's *Freshwater Fishes of British Columbia* (2007) could not be had here.

## Which records count as kokanee (link's first question)

A record coded kokanee (`KO`) above a barrier that sockeye cannot pass cannot be an anadromous fish, whatever its
descent; where a lake lies above the barrier it is a lake-resident O. nerka, what link maps as kokanee. A sockeye (`SK`)
record above such a barrier is no anadromous fish either, since the forms are one species, but link's file cannot say
whether a lake lies above it. Whether those records count is link's
choice, and the variant is counted below.

Kokanee live in Thutade Lake, and "Cascadero Falls located downstream of the
outlet from Thutade Lake is impassable" (paigen_wilsonj_markshrimpton2021GeneticPopulation, p. 36). The DFO method that
classed sockeye conservation units treated a lake as reachable by sockeye unless a map showed a barrier: where the
catalogue was silent and "there was no evidence of waterfalls, cataracts, or abrupt elevation changes, then the sockeye
were assumed lake-type" (holtby_ciruna2007Conservationunits, p. 25).

In link's measures, a barrier is one whose `blocks_species` holds `KO`: a falls, a gradient over link's access limit, or
a user-defined barrier. link gives kokanee and sockeye the same access gradient (0.15), and a falls blocks every species, so a barrier that blocks one blocks the other.
For a record above a barrier, the file gives only the kind of the nearest barrier below it. Of the 91 groups with a
record above a barrier with a lake above it, 50 have a modelled gradient barrier as that nearest barrier for every such
record, among them all nine that the rule marks present on that ground alone (CANO, FINL, INGR, KHOR, LOMI, MIDR, OSPK,
PARA, TOOD).

## Kokanee records in sockeye lakes (link's second question)

**Juveniles of the two forms cannot be told apart without a laboratory method, and the methods are imperfect.** In some
BC nursery lakes, "juvenile sockeye and kokanee were differentiated through either electrophoretic analysis (Wood and
Foote 1990) or analysis of Sr/Ca ratios in the primordia of the otolith" (shortreed_etal2001Factorslimiting, p. 9).
Neither separates every fish. Of 23 BC populations, "No genetic characters were found by which the forms could be
separated consistently" (foote_etal1989BiochemicalGenetic, p. 1). Otolith chemistry "may not clearly identify all
individuals in all lakes" (rieman_etal1994UseOtolith, p. 1). Where fish of known origin were available, as in Skaha Lake
from 2005 to 2011, the separation rested on marks put on the hatchery fish: age-0 fish were separated "based on
thermally marked otolith presence (age-0 hatchery Sockeye Salmon) or absence (age-0 wild kokanee)"
(hyatt_etal2021AgeStructuredInteractions, p. 5). Body form differs on average, "Sockeye tended to have slimmer bodies
and longer caudal regions than kokanee or sockeye x kokanee hybrids of the same size" (taylor_foote1991Criticalswimming,
p. 1), but that is a laboratory comparison of fish of the same size, not a field key.

**A sockeye lake can hold mostly kokanee.** In Anderson Lake, which Gates Creek's sockeye fry pass through on their way
to Seton Lake, the O. nerka of the fall 2000 survey were nearly all kokanee: "Sr/Ca ratios in the otoliths indicate
that >95% of these fish were kokanee" (shortreed_etal2001Factorslimiting, p. 11). In the Stuart system's sockeye lakes
kokanee were about half the O. nerka: "As with Stuart and Takla lakes, Trembleur Lake has a substantial kokanee
population which averaged 48% of total O. nerka numbers in 1996 and 1997" (shortreed_etal2001Factorslimiting, p. 21).
And where the forms meet they can interbreed: in Skaha Lake, after sockeye were returned, "hybridization with native
kokanee is of concern due to the potential for demographic or genetic swamping" (veale_russello2016Sockeyesalmon, p. 1).

So a `KO` record in a known sockeye lake that anadromous fish reach may be a kokanee or a juvenile sockeye, and the
record cannot say which. This repository's species table already says so of its own evidence
(`data/fdis_species_codes.csv`, `KO` and `SK`: juvenile kokanee and sockeye cannot be told apart in the field), and the
sources above support it.

## Deciding the pending rows (link's third question)

**No source found sets a count of records or sites for calling kokanee present.** None of the sources read states one, and of the ten passages a query of this collection's store returned for a minimum lake size or number of records, only the document below states a threshold for a population. The only threshold found is a lake area for the other form: DFO classed sockeye as
lake-type where seen at, in or above a lake of more than about 50 ha, "If sockeye were seen either at the lake outlet,
in the lake or above the lake, and if the lake was larger than approximately 50" (holtby_ciruna2007Conservationunits, p.
25), a figure its footnote calls "Considered the minimum area to support a self-perpetuating lake-type population"
(holtby_ciruna2007Conservationunits, p. 25) and credits to a personal communication. The same document says of kokanee
"We did not consider kokanee, the third life-history type" (holtby_ciruna2007Conservationunits, p. 25). The figure is
not a kokanee threshold, and link's measures file has no lake area column, so no lake-area rule is counted.

What the sources do support is where a record can be read as kokanee: in a lake no anadromous sockeye use, and above a
barrier that sockeye cannot pass. Kokanee are lake fish (Nelson, above), so a record above a barrier with no lake above
it is not by itself a population.

## Introduced and native kokanee (link's fourth question)

An introduced stock can replace a native one. In the Williston watershed, the native kokanee of the reservoir diverged from the Thutade Lake population, and "it is likely that this population has been extirpated in the reservoir by the successful
Columbia-origin lineage" (wilson2021Extirpationnative, p. 3). Telling where a landlocked population came from takes a
study of its own: in Lake Sutherland, landlocked "for a century above an impassable dam" (quinn_etal2015Useegg, p. 1),
egg size was used because "Native kokanee have smaller eggs than do the larger-bodied anadromous sockeye salmon"
(quinn_etal2015Useegg, p. 1).

Whether introduced kokanee count beside native ones is a decision about what link's map is for, not a question the
literature answers. link's counting records already leave out releases. The measures file carries nothing that marks a
record as from an introduced population; its one related column, a record on a stream with a historical distribution
zone of kokanee, comes from the same pre-2001 provincial database as bcfishobs's FISS records, so it is not independent
of those records, a share of the counting records the file cannot measure.

## The rule, in link's fields

Over the groups whose `KO` row is `absent_recorded` in `measures.csv`:

- **present** where `n_lake_records - n_known_sockeye_lake > 0` (a record in a lake not on DFO's list of known sockeye
  lakes) or `n_above_barrier - n_ko_no_lake > 0` (a record above a barrier that blocks O. nerka, with a lake above that
  barrier);
- **not supported** where every counting record is above a barrier with no lake above it (`n_ko_no_lake ==
  n_counting`);
- **undecided** otherwise: every lake record in a known sockeye lake, or no lake record and no record above a barrier.

Each part uses only columns link already writes per group. The rule takes no count of records or sites, because no
source supports one.

## What the rule and its variants do

From `data-raw/kokanee_presence_rules.R`, which first reproduces each count link's kokanee issue states (137 pending
groups; 37 with records in known sockeye lakes, 10 of them with none above a barrier; 132 with a lake record or two
sites; 15 with records above a barrier and no lake above it) and stops on any miss.

| over the 137 groups | present | undecided | not supported |
|---|---|---|---|
| the rule | 126 | 11 | 0 |
| the rule, also counting `SK` records above a barrier (with or without a lake above) | 128 | 9 | 0 |
| the rule, only where a record carries a historical zone of kokanee | 54 | 83 | 0 |
| link's alternative: a lake record or two sites | 132 | 5 | 0 |
| nearest the file comes to link's alternative of a lake record above a barrier: a record above a barrier with a lake above it | 91 | 46 | 0 |
| link's alternative: a lake record or two sites, less groups whose only lake records are in known sockeye lakes | 126 | 11 | 0 |

Of the 126 present under the rule, 117 have a record in a lake not on the sockeye list and 91 a record above a barrier
with a lake above it; 82 have both. Five of the ten groups with records in known sockeye lakes and none above any barrier (BOWR, CLAY, FRAN, FRCN, HORS) are present on records in other lakes. Counting `SK` records above a barrier adds ADMS and DRIR (DRIR has no `SK` lake record; link computes a lake above a barrier for `KO` only, so the variant cannot ask for one),
and eleven more groups have such `SK` records and no `KO` row at all, which link's pending list does not reach.
Requiring a historical zone drops 72 groups; since the zones come from the same database as the FISS records among the
counting records, that variant partly tests the database against itself.

link's third alternative marks 126 groups present too, but not the same 126. It alone marks LHAF, LPCE and TABR, whose
records are all in streams below any barrier, at two or more sites. The rule alone marks MIDR, OSPK and PARA, which have
records above a modelled gradient barrier with a lake above it: MIDR's lake records are all in known sockeye lakes, and OSPK and PARA have
one site each.

## What the rule is not

It does not identify any fish: a record in a lake not on the sockeye list may still be a misidentified fish of another species, DFO's list of sockeye lakes may miss a lake sockeye use, and a lake record whose lake link could not match to a polygon reads as not on the list. link's file cannot express its own alternative of a lake record above a barrier, since it has no count of records both in a lake and above a barrier: 8 of the 91 groups in that row have no lake record. It does not decide link's rows; it is offered for
link's review, which keeps its own decisions. It does not settle the undecided groups: those need a survey that
separates the forms (genetics or otolith chemistry) or a source on spawners in that lake.

## What could not be had

- **Papers held as their abstract only** (no PDF could be had; they cannot be quoted, and nothing above rests on
  them): Ricker 1938 on residual sockeye and kokanee in Cultus Lake, Ricker 1959 on residual sockeye from planted fry,
  Lemay and Russello 2015 on Okanagan kokanee ecotypes, McGurk 2000 on fecundity of natural and introduced kokanee.
- **Not held at all:** Nelson 1968 on gill raker number in kokanee; Taylor, Foote and Wood 1996 and Wood and Foote
  1996 on the genetics of the forms; Burgner 1991 (sockeye life history in *Pacific Salmon Life Histories*); McPhail
  2007.
- **Price et al. 2019** (scale genetics of Skeena sockeye) is in the collection without its PDF, which is open access
  but refuses a script; it is owed by hand.
