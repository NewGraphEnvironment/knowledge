# Tuning habitat: chinook rearing

*This article is the full story behind [chinook
rearing](https://newgraphenvironment.github.io/knowledge/articles/tuning-outcomes.html#chinook)
in “What the tuning changed in each fish habitat definition”.*

Young chinook salmon do not always rear where they hatched: from earlier
fish inventories in Alaska, Kirsch et al. recommend looking for more
chinook rearing in the lower reaches of small tributaries, other than
the ones they hatched in, of large rivers that hold chinook ([2014,
42](#ref-kirsch_etal2014Fishinventory)). British Columbia’s
electrofishing records point the same way, putting young chinook in more
of the province’s small streams near large rivers, and in fewer far from
one, than [`link`](https://www.newgraphenvironment.com/link/)’s current
**fish habitat definition**, its few thresholds on stream size and slope
for chinook rearing, allows. `link` ([Irvine 2026b](#ref-link)) is an R
package that maps where each fish species can reach and where it can
spawn and rear on BC’s streams. Its current habitat definitions, kept in
its
[`default`](https://github.com/NewGraphEnvironment/link/tree/193cb8aa401376d4278b6c5ee5b24cb57deab8e3/inst/extdata/configs/default)
config, start from the thresholds that New Graph Environment, which
builds `link` and this package,
[`knowledge`](https://newgraphenvironment.github.io/knowledge/), runs
[`bcfishpass`](https://github.com/smnorris/bcfishpass) with ([Norris
2024b](#ref-norris2024smnorrisbcfishpass)), an open model of which
streams fish can reach and which could hold spawning or rearing, built
to help choose which road and rail crossings to look at first. For
chinook rearing, `link`’s current habitat definition is a slope of at
most 5.49 %, and a channel at least 1.5 m wide. The records support **a
slope of at most 9 %, and either an average flow of at least 0.75 m³/s
or a river of at least 3 m³/s within 1 km downstream**. [How the tuning
works](https://newgraphenvironment.github.io/knowledge/articles/tuning-method.md)
says [what a habitat definition
is](https://newgraphenvironment.github.io/knowledge/articles/tuning-method.html#thresholds),
and how one is tested and tuned.

In the Bulkley watershed group, one of the large drainages the Province
divides BC’s streams into, around Smithers, the recommended habitat
definition draws 1,547 km of rearing habitat against 2,205 under
`link`’s, on `link`’s **minimal network**, the segments the habitat
definitions were tuned on, which `link` cuts at barriers and at slopes
chinook cannot pass but not where fish have been observed, at road and
rail crossings or at the ends of stretches whose habitat has been mapped
by hand; the map, the totals and the rates below are all on that
network. What it drops (orange) is mostly the upper reaches of
tributaries, where flow falls below its floor more than 1 km from a
river. What it adds (green) is short reaches of small streams beside a
river. The rest comes from the two habitat definitions’ own slope limits
and flow floors, and from `link`’s step that keeps rearing only where it
connects to spawning: that step keeps different stretches under each.
Click a stream for what each habitat definition reads there; the switch
at the top right shows the grade, the use to expect on each segment,
from 0 to 1.

## What changes?

The recommended habitat definition draws less habitat than `link`’s, and
chinook are caught on it more often and off it less often.

|  | `link` now | Recommended |
|:---|---:|---:|
| Smallest stream | 1.5 m channel width | 0.75 m³/s average flow |
| Steepest slope | 5.49 % | 9 % |
| Near a river | none on stream lines | smaller streams within 1 km of a 3 m³/s river |
| Rearing habitat | 104,751 km | 87,606 km |
| Sites on the habitat that caught chinook | 14 % | 18 % |
| Sites off the habitat that caught chinook | 2.0 % | 1.1 % |
|  Habitat is summed over the 136 watershed groups `link` classified for chinook when the two habitat definitions were run side by side (the comparison), on `link`’s minimal network, each run through `fresh`’s habitat test, the habitat mapped by hand in `link` and its step that keeps rearing only where it connects to spawning. Both totals include lines through wetlands, which the two habitat definitions test differently (below). Sites are the 11,755 electrofishing sites with a fished area of 10 to 10,000 m² on reachable stream, river and wetland lines in those groups, a wider set than the one the habitat definition was chosen on. They overlap the sites it was chosen on, so the rates show it does what it was chosen to do, not that it predicts new places. |  |  |

Chinook rearing under `link`’s current habitat definition and the
recommended one. {.table .table
style="width: auto !important; margin-left: auto; margin-right: auto;border-bottom: 0;"}

## Why does a nearby river matter?

Young chinook move up from large rivers into small streams close by.
`bcfishpass` writes that idea with stream order: where streams are sized
by width, a first-order stream that flows into one of order 5 or more
counts as rearing below the minimum width, if its width is mapped, along
its whole length ([its chinook
model](https://github.com/smnorris/bcfishpass/blob/3bd2824c300c5f9c0c041380d412a52987df1ebb/model/02_habitat_linear/sql/load_habitat_linear_ch.sql)).
`link`’s current habitat definition leaves that exception off. A model
fitted after the choice shows the same idea in the records, with a
distance on it:

![The fitted chance of catching chinook on one standard visit, by
distance downstream to a river of at least 3 m³/s, for four stream
flows, at a slope of 4.5 %. The dashed line is the recommended habitat
definition's 1 km allowance: beyond it, streams below its 0.75 m³/s
floor no longer count (grey). The fit is shown at six distances; the
last stands for 50 km or more, or no such river, and is not
joined.](tuning-chinook-rearing_files/figure-html/river-1.png)

The fitted chance of catching chinook on one standard visit, by distance
downstream to a river of at least 3 m³/s, for four stream flows, at a
slope of 4.5 %. The dashed line is the recommended habitat definition’s
1 km allowance: beyond it, streams below its 0.75 m³/s floor no longer
count (grey). The fit is shown at six distances; the last stands for 50
km or more, or no such river, and is not joined.

Within 100 m of a river the chance is about the same whatever the
stream’s flow, 10.9 % to 11.8 %. Ten kilometres away it rises with flow,
from 0.3 % to 2.7 %. That is the shape the recommended habitat
definition draws: beside a river a small stream counts, away from one
only a larger stream does.

## How sure are we?

Scores carry error: another draw of watershed groups would rank close
habitat definitions differently. So the tuning treats every habitat
definition within one standard error of the best as a close call, a
convention fixed before the run ([how two habitat definitions are told
apart](https://newgraphenvironment.github.io/knowledge/articles/tuning-method.html#se)).
For chinook, 102 of 6,149 habitat definitions are close calls, all with
a flow floor of 0.1 to 1 m³/s, the near-a-river allowance, and a slope
limit of 7 % or more. Of the close calls, the tuning takes the one that
changes the fewest of the three parts of `link`’s current habitat
definition (the smallest stream, the steepest slope and the near-a-river
allowance), and among those the best scorer, a tie-break fixed before
the run. Every close call changes all three parts on stream lines, so
the choice is the best scorer of them all. `link`’s current habitat
definition is 2.5 standard errors behind it.

![How close the best habitat definition using each threshold value comes
to the best overall, as score above the best (lower is better). Dark
blue: at least one habitat definition with that value is a close call at
one standard error; light blue: only at 1.96 standard errors; white:
neither. The orange ring marks the value of link’s habitat definition on
stream lines.](tuning-chinook-rearing_files/figure-html/profile-1.png)

How close the best habitat definition using each threshold value comes
to the best overall, as score above the best (lower is better). Dark
blue: at least one habitat definition with that value is a close call at
one standard error; light blue: only at 1.96 standard errors; white:
neither. The orange ring marks the value of `link`’s habitat definition
on stream lines.

The flow floors near the best are close calls at one standard error and
no width floor is; the slope limit is flat from 7 % up.

**A stricter bar.** At 1.96 standard errors, about the width of a 95 %
interval, more habitat definitions are close calls, and the choice moves
toward `link`’s. Of the close calls it takes the one that changes the
fewest parts of `link`’s current habitat definition: it keeps `link`’s
slope limit of 5.49 % and raises the flow floor from 0.75 to 1 m³/s,
with the same near-a-river allowance:

|  | `link` now | Chosen at 1 SE | Chosen at 1.96 SE |
|:---|:---|:---|:---|
| Smallest stream | 1.5 m channel width | **0.75 m³/s average flow** | **1 m³/s average flow** |
| Steepest slope | 5.49 % | **9 %** | 5.49 % |
| Near a river | none on stream lines | **smaller streams within 1 km of a 3 m³/s river** | **smaller streams within 1 km of a 3 m³/s river** |
|  SE: standard error. Bold: differs from `link`’s. Close calls: 102 habitat definitions at one standard error, 2,011 at 1.96; `link`’s is a close call at neither. This package’s thresholds table (data/thresholds.csv, column rule_196) gives the choice at 1.96 for every species tuned. |  |  |  |

The chinook rearing habitat definition chosen from the close calls at
each bar, beside `link`’s current one. {.table .table
style="font-size: 13px; width: auto !important; margin-left: auto; margin-right: auto;border-bottom: 0;"}

**Three other checks.**

| Check | Result | Points to |
|:---|:---|:---|
| 4 other random splits into sets | the recommended habitat definition is a close call on 4 of 4; `link`’s on 0 | the recommended habitat definition |
| Chosen on four sets, scored on the fifth | the chosen habitat definition beats `link`’s on 4 of 5 and beats it overall | choosing from the records |
| 200 redraws of the groups | a flow floor is chosen in every draw; the recommended slope limit in 44 %, and the recommended habitat definition, all three parts at once, in 10 % | a steady shape; an unsettled slope limit |

## Before you use it

- **It is about young chinook in streams.** It was fitted to juvenile
  chinook caught by electrofishing in streams and says nothing about
  spawning. River polygons share the stream slope limit, so they get 9 %
  too, though no site in one was scored. Lines drawn through wetlands of
  1 ha or more were tested by neither habitat definition’s records. In
  the comparison, `link`’s counts them by their size or by a
  near-a-river pair, and the recommended one puts them through the same
  test as a stream line, which leaves about 2,500 km of them as chinook
  rearing under the recommended habitat definition, with a median
  **grade**, the use to expect on a segment from 0 to 1, where 1 is as
  high as the top twentieth of reachable stream segments, of 0.31,
  against 8,400 km under `link`’s. Lakes keep their own condition.
- **The thresholds are a judgment call.** Chinook get gradually less
  common as streams get smaller and steeper; there is no flow or slope
  where they stop. At one standard error, flow floors of 0.1 to 1 m³/s
  fit almost as well. At 1.96 standard errors the choice keeps `link`’s
  slope limit of 5.49 % and raises the flow floor from 0.75 to 1 m³/s.
- **Steeper slopes fit nearly as well.** The close calls run from 7 % to
  30 %, the top of the list, and 9 % is the best scorer among them, not
  a slope at which chinook stop.
- **It was not tested against `bcfishpass`’s own exception.** The
  candidates never included the stream-order exception above, so the
  records show that the flow-and-distance allowance beats `link`’s
  current habitat definition, not that it beats `bcfishpass`’s.
- **On the map, distance is measured from the bottom of each segment.**
  To choose the habitat definition, the distance to a river’s bank was
  measured from each site. On the map it is measured from each segment’s
  downstream end, so when that end is within 1 km of the river the whole
  segment counts.

## How was this done?

| Step | For chinook rearing |
|:---|:---|
| Records | The Fisheries Data Information System’s electrofishing sites ([Province of British Columbia 2022](#ref-provinceofbritishcolumbia2022FisheriesData)): where crews fished, and whether they caught chinook. 7,823 sites in 111 watershed groups: those on ordinary stream lines (edge types 1000, 1100, 2000, 2300, single-line streams and canals not drawn through a wetland, and not in a river polygon, a wetland of 1 ha or more or a lake of 100 ha or more), with a fished area of 10 to 10,000 m², and with no natural barrier to chinook downstream, in the watershed groups `link` modelled chinook in when the tuning ran, less those where no chinook were caught but fish were recorded under a broader code that could include chinook (such as salmon in general); the tests use the 45 groups where chinook were caught at some sites and not others, **4,858 sites, 234 with chinook**. ([More](https://newgraphenvironment.github.io/knowledge/articles/tuning-method.html#steps)) |
| Placement | Each site went onto the BC Freshwater Atlas, loaded by [`fwapg`](https://smnorris.github.io/fwapg/) ([Norris 2024c](#ref-norris2024smnorrisfwapg)). A site whose 1:50k tributary code the Atlas can relate to its own streams went to the nearest stream that code names, kept when it lay within 500 m of the point, and was dropped otherwise; a site with no such code went to the nearest stream, kept when it lay within 200 m. ([More](https://newgraphenvironment.github.io/knowledge/articles/tuning-method.html#snap)) |
| Flow | [`wet`](https://newgraphenvironment.github.io/wet/)’s modelled average flow ([Irvine 2026c](#ref-wet)): PCIC’s VIC-GL runoff ([Schnorbus 2018](#ref-schnorbus2018VICGlacierVICGL)) routed with Raven ([Craig et al. 2020](#ref-craig_etal2020Flexiblewatershed)) and carried onto Atlas streams by a crosswalk in New Graph’s fork of `fwapg` ([Norris and Irvine 2026](#ref-norris_irvine2026NewGraphEnvironmentfwapg)), with `wet`’s own water balance where that flow does not reach or, on a stream’s own line, carries under a fifth of the balance’s. |
| Slope | The slope of the segment a site sits on, on `link`’s minimal network, which does not cut streams at sites that caught fish, so a site’s slope hardly depends on its catch. ([More](https://newgraphenvironment.github.io/knowledge/articles/tuning-method.html#cuts)) |
| Candidates | 6,149 habitat definitions, `link`’s among them, from its three parts: the smallest stream (an average flow of 0.1, 0.15, 0.2, 0.28, 0.35, 0.5, 0.75 or 1 m³/s, or a channel width of 1, 1.5, 2, 3 or 4 m); the steepest slope (3 %, 4 %, 5.49 %, 7 %, 9 %, 11 %, 13 %, 15 %, 20 %, 25 % or 30 %); and a near-a-river allowance (none, or a river of 1, 3, 5, 10, 20, 30 or 50 m³/s within 100, 250, 500, 1,000, 2,000 or 5,000 m downstream). |
| Scoring | The groups were split into 5 sets, and each set was predicted by a model fitted to the others. The score adds up how far each prediction was from what the crew found; lower is better. ([More](https://newgraphenvironment.github.io/knowledge/articles/tuning-method.html#se)) |
| Run by | [`fresh`](https://newgraphenvironment.github.io/fresh/) ([Irvine 2026a](#ref-fresh)), through `fresh`’s habitat test, the habitat mapped by hand in `link` and its step that keeps rearing only where it connects to spawning for the map and the habitat totals. |
| Left out | The province’s other fish observations, gathered in [`bcfishobs`](https://github.com/smnorris/bcfishobs) ([Norris 2024a](#ref-norris2024smnorrisbcfishobs)): they record where fish were found, not where they were sought and missed. Sites off ordinary stream lines, with a fished area outside 10 to 10,000 m², with no chinook caught but fish recorded under a broader code that could include chinook, or with a natural barrier to chinook downstream. ([More](https://newgraphenvironment.github.io/knowledge/articles/tuning-method.html#lost)) |

How the chinook rearing habitat definition was tested. {.table}

## Software and citation

Each tool is cited where it is first used. To cite this package,
`citation("knowledge")` gives:

Irvine A (2026). *knowledge: Tests Fish Habitat Definitions Against What
is Known About Where Fish Live, and Tunes Them from the Fish Records*.
New Graph Environment Ltd. <doi:10.5281/zenodo.23990335>
<https://doi.org/10.5281/zenodo.23990335>. Version 0.21.2,
<https://newgraphenvironment.github.io/knowledge/>.

## References

Craig, James R., Genevieve Brown, Robert Chlumsky, et al. 2020.
“Flexible Watershed Simulation with the Raven Hydrological Modelling
Framework.” *Environmental Modelling & Software* 129 (July): 104728.
<https://doi.org/10.1016/j.envsoft.2020.104728>.

Irvine, Allan. 2026a. *fresh: Freshwater Referenced Spatial Hydrology*.
Version 0.52.0. New Graph Environment Ltd.
<https://doi.org/10.5281/zenodo.23524744>.

Irvine, Allan. 2026b. *link: Develop, Test and Communicate Intrinsic
Habitat and Connectivity Models for the BC Freshwater Atlas Stream
Network*. Version 0.78.1. New Graph Environment Ltd.
<https://doi.org/10.5281/zenodo.23264990>.

Irvine, Allan. 2026c. *wet: Stream Flow and Water Temperature for the BC
Freshwater Atlas*. Version discharge/fwa/v1. New Graph Environment Ltd.
<https://doi.org/10.5281/zenodo.23305781>.

Kirsch, Jonathan M., Joseph D. Buckwalter, and Daniel J. Reed. 2014.
*Fish Inventory and Anadromous Cataloging in the Susitna River,
Matanuska River, and Knik River Basins, 2003 and 2011*. Fishery Data
Series. Alaska Department of Fish and Game, Divisions of Sport Fish and
Commercial Fisheries.
<https://www.adfg.alaska.gov/FedAidPDFs/FDS14-04.pdf>.

Norris, Simon. 2024a. *bcfishobs*.
<https://github.com/smnorris/bcfishobs>.

Norris, Simon. 2024b. *bcfishpass*.
<https://github.com/smnorris/bcfishpass>.

Norris, Simon. 2024c. *fwapg*. <https://github.com/smnorris/fwapg>.

Norris, Simon, and Allan Irvine. 2026. *fwapg, New Graph Environment’s
fork*. Version 7c30f58. New Graph Environment Ltd.
<https://github.com/NewGraphEnvironment/fwapg/tree/newgraph>.

Province of British Columbia. 2022. “Fisheries Data Information System
(FDIS) Electrofishing Extract.” Electrofishing extract, exports of
2020-11-16 and 2022-03-22.
<https://fresh-bc.s3.amazonaws.com/fdis/README.md>.

Schnorbus, Markus A. 2018. *VIC-Glacier (VIC-GL): Description of VIC
Model Changes and Upgrades*. Pacific Climate Impacts Consortium,
University of Victoria. <https://hdl.handle.net/1828/21631>.
