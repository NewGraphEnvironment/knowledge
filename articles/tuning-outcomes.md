# What the tuning changed in each fish habitat definition

A fish habitat definition is the few thresholds on a stream’s size and
slope that say where a species spawns or rears, so a habitat model can
map it. The R package
[`knowledge`](https://newgraphenvironment.github.io/knowledge/) tunes
the definitions of [`link`](https://newgraphenvironment.github.io/link/)
([Irvine 2026](#ref-link)), an R package that maps where each fish
species can reach and where it can spawn and rear on BC’s streams,
against the Province’s fish sampling records: where crews electrofished
and caught the species and where they did not. [How the tuning
works](https://newgraphenvironment.github.io/knowledge/articles/tuning-method.md)
sets out the method; this article says what it found, species by
species.

**The answer.** 7 species and life stages have a habitat definition
chosen from the records. For bull trout rearing, chinook rearing, coho
rearing and steelhead rearing the chosen definition maps less habitat
than `link`’s did when the tuning ran, and for bull trout spawning,
grayling rearing and westslope cutthroat trout rearing it maps more. The
choosing beat `link`’s definition on watershed groups it was not chosen
from for all but grayling rearing, steelhead rearing and westslope
cutthroat trout rearing. For westslope cutthroat trout rearing, records
from 6 watershed groups show the fish on streams steeper than `link`’s
limit allows, but not [how steep the limit should
be](#westslope-cutthroat). The other 15 species and life stages have no
tuned definition, for the reasons in the [last section](#none).

## What changed for each species?

`link`’s side of each row is its `default` habitat definition at version
0.78.1, the one the tuning was compared with. The habitat is the
kilometres of stream on `link`’s minimal network that each definition
maps across the watershed groups `link` models the species in.

| species and stage | `link`’s habitat definition | tuned habitat definition | km under `link`’s | km tuned | change | beat `link`’s on groups left out | grade |
|:---|:---|:---|---:|---:|---:|:---|:---|
| bull trout rearing | ≥ 1.5 m wide, ≤ 10.5 % | ≥ 0.35 m³/s, ≤ 10.5 % | 248,016 | 141,049 | -43 % | yes | published |
| bull trout spawning | ≥ 2 m wide, ≤ 5.49 % | ≥ 2 m wide, ≤ 25 %; or ≤ 25 % above a ≥ 1 m³/s river within 500 m | 134,200 | 221,448 | +65 % | yes | published |
| chinook rearing | ≥ 1.5 m wide, ≤ 5.49 % | ≥ 0.75 m³/s, ≤ 9 %; or ≤ 9 % above a ≥ 3 m³/s river within 1 km | 104,751 | 87,606 | -16 % | yes | published |
| coho rearing | ≥ 1.5 m wide, ≤ 5.49 % | ≥ 0.1 m³/s, ≤ 5.49 %; or ≤ 5.49 % above a ≥ 3 m³/s river within 2 km | 90,350 | 88,006 | -3 % | yes | withheld |
| grayling rearing | ≥ 1.5 m wide, ≤ 3.49 % | ≥ 1.5 m wide, ≤ 5.49 % | 78,208 | 87,066 | +11 % | no | published |
| steelhead rearing | ≥ 1.5 m wide, ≤ 8.49 % | ≥ 0.5 m³/s, ≤ 8.49 %; or ≤ 8.49 % above a ≥ 1 m³/s river within 250 m | 84,880 | 70,007 | -18 % | no | published |
| westslope cutthroat trout rearing | ≥ 1.5 m wide, ≤ 8.49 % | ≥ 0.03 m³/s, ≤ 25 % | 20,613 | 24,416 | +18 % | no | withheld |

Each tuned habitat definition beside `link`’s at version 0.78.1. {.table
.chf-kable .table .table-condensed .table-responsive
style="font-size: 13px; margin-left: auto; margin-right: auto;"}

How to read a definition: a stream counts if it is at least the size
given first and no steeper than the slope limit after it. A size in
metres is the channel’s width, and a size in m³/s is the stream’s
average flow over the year. After “or”, a smaller stream also counts if
it is no steeper than the limit and a river of at least the flow given
lies downstream within the distance given.

“Beat `link`’s on groups left out”: choosing a definition from the
records on four of five sets of watershed groups, then scoring the
choice on the fifth, scores better summed over the five than `link`’s
definition does. “Grade”: the use to expect on each stretch of stream,
published only where the model behind it predicts what the tuning scores
(the catch for rearing, spawner evidence for spawning) on groups left
out better than no habitat definition at all. For chinook rearing the km
under `link`’s also count lines drawn through wetlands within 1 km of a
large river, an allowance none of the tuning’s candidates carries.

The table’s habitat definitions are the tuning’s. `link` keeps its
habitat definitions in named configurations: `default`, the one the
table compares against, and `default_tuned`, built from the tuning.
Version 0.107.0 of `link` changed three of `default`’s values: it holds
grayling rearing to a slope of at most 5.49 %, the tuned value, raises
chinook rearing’s flow floor from 0.28 to 0.5 m³/s and lowers grayling
spawning’s width floor from 4 to 3 m ([`link`
0.107.0](https://github.com/NewGraphEnvironment/link/blob/v0.107.0/inst/extdata/configs/default/parameters_habitat_thresholds.csv)).
`default_tuned` carries the tuned values but two: bull trout spawning’s
slope limit stays at `default`’s 5.49 %, and westslope cutthroat trout
rearing keeps `default`’s definition. It sizes every stream by its flow,
so the two definitions tuned on channel width, bull trout spawning and
grayling rearing, keep `default`’s flow floor ([`link`
0.112.1](https://github.com/NewGraphEnvironment/link/blob/v0.112.1/inst/extdata/configs/default_tuned/README.md)).

## Bull trout

Young bull trout rear across a wide range of slopes: at 33 places
sampled in the Thautil River and Gosnell Creek, in the upper Morice,
from 1 to 14.5 % ([Bustard and Schell 2002,
106](#ref-bustard_schell2002ConservingMorice)). Where their spawning has
been observed, mostly in the Columbia system, the sites have relatively
low slopes ([McPhail and Baxter 1996,
5](#ref-mcphail_baxter1996reviewbull)).

For rearing, the tuning keeps `link`’s slope limit and sizes a stream by
its flow (at least 0.35 m³/s) instead of its width, which maps 43 % less
habitat. For spawning it raises the slope limit from 5.49 % to 25 % and
lets a smaller stream count near a large river, which maps 65 % more.
Spawning is scored on spawner evidence, fish the crew coded as spawning
or spent, or as mature from August to October, on 22 watershed groups
where such evidence was both found and not found.

What weakens it: on `link`’s segments, the rearing catch rate is higher
inside the tuned habitat than inside `link`’s, but higher outside it
too, where it should be lower; and for spawning, the province’s other
fish observations, gathered in
[`bcfishobs`](https://github.com/smnorris/bcfishobs), which record where
fish were seen rather than where crews fished, are not more frequent per
km in the tuned habitat than in `link`’s. The tuned spawning slope limit
is much steeper than the low slopes where spawning sites have been
described.

The research pages hold every check:
[rearing](https://github.com/NewGraphEnvironment/knowledge/blob/main/research/tuning/bull_trout_rearing.md)
and
[spawning](https://github.com/NewGraphEnvironment/knowledge/blob/main/research/tuning/bull_trout_spawning.md).

## Chinook rearing

Young chinook do not always rear where they hatched: from fish
inventories in Alaska, Kirsch et al. recommend looking for more rearing
in the lower reaches of small tributaries of large rivers that hold
chinook ([2014, 42](#ref-kirsch_etal2014Fishinventory)). The tuning
finds the same in BC: it sizes a stream by its flow and lets a smaller
stream count where a large river lies within 1 km downstream, and raises
the slope limit, which together map 16 % less habitat. No check points
against it. [Tuning habitat: chinook
rearing](https://newgraphenvironment.github.io/knowledge/articles/tuning-chinook-rearing.md)
works through it in full, and its [research
page](https://github.com/NewGraphEnvironment/knowledge/blob/main/research/tuning/chinook_rearing.md)
holds every check.

## Coho rearing

In the southern interior, coho rearing capacity was rated high on slopes
between 2.45 and 3.25 % and low above ([Porter et al. 2008,
67](#ref-porter_etal2008DevelopingFish)). The tuning keeps `link`’s
slope limit, sizes a stream by its flow and lets a smaller stream count
near a large river, which maps 3 % less habitat. What weakens it: the
model behind the grade does not predict the catch on groups left out
better than no habitat definition, so no grade is published.

## Grayling rearing

In the Williston watershed, river-dwelling grayling appear to centre on
fry rearing areas in the low-slope middle reaches of larger tributaries
([Stamford et al. 2017, 16](#ref-stamford_etal2017FWCPArctic)). The
tuning keeps `link`’s width floor and raises its slope limit from 3.49 %
to 5.49 %, which maps 11 % more habitat. What weakens it: choosing from
the records did not beat `link`’s definition on groups left out; on
`link`’s segments the catch rate is lower outside the tuned habitat than
outside `link`’s, but lower inside it too, where it should be higher;
and the `bcfishobs` observations are not more frequent per km in it than
in `link`’s.

## Steelhead rearing

In the interior Columbia basin, reaches of 0.5 to 4 % slope in streams
3.8 to 25 m wide, outside confined valleys, are rated as having the most
potential for steelhead spawning and early rearing, and reaches steeper
than 7 % none ([Cooney and Holzer
2006](#ref-cooney_holzer2006AppendixInterior), p. {C-17}). The tuning
keeps `link`’s slope limit, sizes a stream by its flow and lets a
smaller stream count near a large river, which maps 18 % less habitat.
What weakens it: choosing from the records did not beat `link`’s
definition on groups left out, and the choice rests on 11 watershed
groups where steelhead were both caught and missed, of the 78 it was
sampled in.

## Westslope cutthroat trout rearing

In the upper Kootenay, a monitoring program for young bull trout judged
gentle reaches of 0 to 2 % slope to be the commonest stream type where
westslope cutthroat trout and bull trout rear, and moderately steep
reaches of 2 to 4 % ideal for their juveniles ([Cope 2007,
43](#ref-cope2007UpperKootenay)).

The tuning sizes a stream by its flow (at least 0.03 m³/s) instead of
its width and raises the slope limit from 8.49 % to 25 %, which maps 18
% more habitat.

**What the records show.** Westslope cutthroat trout use streams steeper
than `link`’s limit. In the 6 watershed groups the tuning could score,
crews caught the species on 109 of the 317 visits it scores on stream
segments that `link` maps as steeper than 8.49 %. That includes every
one of the groups, though in the Kettle River only once.

| slope          | visits | with cutthroat | share |
|:---------------|-------:|---------------:|------:|
| 0 to 3 %       |    470 |            279 |  59 % |
| 3 to 5.49 %    |    208 |             96 |  46 % |
| 5.49 to 8.49 % |    243 |             93 |  38 % |
| 8.49 to 15 %   |    269 |             97 |  36 % |
| 15 to 20 %     |     43 |             11 |  26 % |
| 20 to 25 %     |      3 |              1 |       |
| over 25 %      |      2 |              0 |       |

Visits, and visits that caught westslope cutthroat trout, by the slope
of the stream segment as `link` maps it, in the 6 watershed groups.
{.table .chf-kable .table .table-condensed .table-responsive
style="font-size: 13px; margin-left: auto; margin-right: auto;"}

The table counts the visits the tuning scores. They leave out those it
found above a natural barrier to the species ([every step that drops a
visit](https://newgraphenvironment.github.io/knowledge/articles/tuning-method.html#lost)),
and lie in groups where the visits left both caught and missed it. The
shares are of visits, not corrected for how much stream each crew
fished, and none is given for fewer than ten visits.

The share falls as streams steepen, partly because of where crews went.
The Elk River group, where catches are common, holds 48 % of the visits
at or under `link`’s limit and 22 % of those above it. Within the
groups, the share was much lower above the limit in two, the Elk River
and the St. Mary River, and about the same or higher in the other four.

**What they leave open.** The records do not show where the slope limit
belongs. The 104 habitat definitions they cannot tell from the best have
slope limits of 4, 13, 15, 20, 25 and 30 %, none of them `link`’s 8.49
%. At the chosen flow floor, a limit of 25 % scores 1.1 better than one
of 20 %, on scores of about 1,392, and that difference rests on 3
visits, 1 of them with a catch. `link` itself reads a stretch steeper
than 20 % as a barrier to the species unless records of the species, or
habitat confirmed for it, lie above it. The tuning leaves out the sites
it finds above a natural barrier, so few visits to very steep streams
does not mean few fish there.

[A later
check](https://github.com/NewGraphEnvironment/knowledge/blob/main/research/access_gate.md)
let those sites in where `link` would open the barrier without counting
the site’s own survey. The visits with a catch that the tuning can use
go from 577 to 1,121, and the watershed groups it can score from 6 to
13. The tuned definition is still one the records cannot tell from the
best, `link`’s is still not, and the slope limit is still not settled.
This checks the published result, which itself rests on the 6 groups.

**What weakens the choice.** Four checks point against it:

- Choosing from the records did not beat `link`’s definition on groups
  left out. In the published run, that check did not fully hold its test
  data out
  ([why](https://newgraphenvironment.github.io/knowledge/articles/tuning-method.html#bayes)).
- No grade is published, because the model behind it does not predict
  the catch on groups left out better than no habitat definition.
- On `link`’s segments the catch rate is lower outside the tuned habitat
  than outside `link`’s, but lower inside it too, where it should be
  higher.
- The `bcfishobs` observations are not more frequent per km in the tuned
  habitat than in `link`’s.

The tuned slope limit is also much steeper than the reaches the upper
Kootenay program describes. And the tuning labels a choice underpowered
when it rests on fewer than 10 watershed groups it can score: that is a
working cutoff we set, not a calculation of how many groups are enough.
`link`’s `default_tuned` keeps `default`’s definition for this species
([above](#table)).

## Why do the other species and stages have none?

- **Spawning, for every other species `link` models** (chinook spawning,
  chum spawning, coho spawning, grayling spawning, pink spawning,
  sockeye spawning, steelhead spawning and westslope cutthroat trout
  spawning): spawning is scored on spawner evidence, and the tuning
  reads it for bull trout only.
- **Rearing with no stream test** (chum rearing, kokanee rearing, pink
  rearing and sockeye rearing): `link`’s definition for these has no
  stream rearing test for the tuning to change.
- **Species `link` did not model in the build the tuning ran on**
  (kokanee spawning, rainbow trout rearing and rainbow trout spawning):
  with no habitat drawn for them, a tuned definition could not be
  applied.

## Software and citation

This article’s data were written on 2026-12-31 at commit 75a425b5. To
cite this package:

Irvine A (2027). *knowledge: Tests Fish Habitat Definitions Against What
is Known About Where Fish Live, and Tunes Them from the Fish Records*.
New Graph Environment Ltd. <doi:10.5281/zenodo.23990335>
<https://doi.org/10.5281/zenodo.23990335>. Version 0.24.7,
<https://newgraphenvironment.github.io/knowledge/>.

## References

Bustard, D, and C Schell. 2002. *Conserving Morice Watershed Fish
Populations and Their Habitat*. Community Futures Development
Corporation of Nadina.
<https://waves-vagues.dfo-mpo.gc.ca/Library/315091.pdf>.

Cooney, Thomas, and Damon Holzer. 2006. *Appendix C: Interior Columbia
Basin Stream Type Chinook Salmon and Steelhead Populations: Habitat
Intrinsic Potential Analysis*. 21.

Cope, R. S. 2007. *Upper Kootenay Juvenile Bull Trout and Fish Habitat
Monitoring Program: 2000-2005 Summary*. Prepared for the Ministry of
Environment, Cranbrook, B.C. Westslope Fisheries Ltd.
<https://a100.gov.bc.ca/pub/acat/public/viewReport.do?reportId=10534>.

Irvine, Allan. 2026. *link: Develop, Test and Communicate Intrinsic
Habitat and Connectivity Models for the BC Freshwater Atlas Stream
Network*. Version 0.78.1. New Graph Environment Ltd.
<https://doi.org/10.5281/zenodo.23264990>.

Kirsch, Jonathan M., Joseph D. Buckwalter, and Daniel J. Reed. 2014.
*Fish Inventory and Anadromous Cataloging in the Susitna River,
Matanuska River, and Knik River Basins, 2003 and 2011*. Fishery Data
Series. Alaska Department of Fish and Game, Divisions of Sport Fish and
Commercial Fisheries.
<https://www.adfg.alaska.gov/FedAidPDFs/FDS14-04.pdf>.

McPhail, J. D., and J. S. Baxter. 1996. *A Review of Bull Trout
(Salvelinus Confluentus) Life-History and Habitat Use in Relation to
Compensation and Improvement Opportunities*. Fisheries Management
Report. BC Ministry of Environment, Lands and Parks, Fisheries Branch.
<https://www.nwcouncil.org/sites/default/files/App67_RevBT_LifeHist.pdf>.

Porter, Marc, Darcy Pickard, Katherine Wieckowski, and Katy Bryan. 2008.
*Developing Fish Habitat Models for Broad-Scale Forest Planning in the
Southern Interior of B.C.* ESSA Technologies Ltd. and B.C. Ministry of
the Environment (MOE) for B.C. Forest Science Program.
<https://www.for.gov.bc.ca/hfd/library/FIA/2008/FSP_Y081231.pdf>.

Stamford, Mike, John Hagen, and Susanne Williamson. 2017. *FWCP Arctic
Grayling Synthesis Report*. 148.
<http://fwcp.ca/app/uploads/2017/07/FWCP_Grayling_Synthesis_Final.pdf>.
