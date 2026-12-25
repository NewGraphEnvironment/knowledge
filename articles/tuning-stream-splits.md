# Splitting streams at fish records shifts the steepest slope mapped as habitat

*This article is the full story behind [“Does where `link` cuts a stream
change the habitat
definitions?”](https://newgraphenvironment.github.io/knowledge/articles/tuning-method.html#cuts)
in the methodology article.*

The R package [`link`](https://www.newgraphenvironment.com/link/)
([Irvine 2026b](#ref-link)) maps where each fish species can reach and
where it can spawn and rear on British Columbia’s streams. It cuts each
stream of the BC Freshwater Atlas ([FLNRORD
2021](#ref-flnrord2021FreshwaterAtlasb)) into **segments**, and tests
each segment against a **fish habitat definition**: the few thresholds a
species and life stage uses, such as the smallest stream, the steepest
slope, and how close a large river must be for a smaller stream to
count. A segment’s slope is its drop over its whole length, so where a
stream is cut decides the slope a habitat definition is tested on, and
some cuts fall exactly where fish were caught. Change the cuts and the
habitat definition chosen from those catches can change. Chinook
rearing’s slope limit is **13 %** on `link`’s full network and **9 %**
on its minimal network, which leaves out the cuts at fish records, at
crossings and at the ends of stretches whose habitat has been mapped by
hand. Yet the two habitat definitions draw much the same habitat.

For someone using this package’s chinook rearing thresholds, the slope
limit is the best fit for the slopes it was tuned on, the minimal
network’s. A habitat definition tuned there can still be run on the full
network, each segment reading the slope of the minimal segment it lies
in, as `link`’s configuration `default_parent` has done since version
0.81.0, checked on four watershed groups ([`link`’s
notes](https://github.com/NewGraphEnvironment/link/blob/v0.81.0/research/minimal_network.md#classifying-on-the-parents-gradient);
[what it means for someone using the
thresholds](#what-does-it-mean-for-someone-using-the-thresholds)). In
one watershed group, one of the large drainages the Province divides
BC’s streams into, the two habitat definitions differ in short pieces of
small streams:

![Chinook rearing habitat in the Morkill River watershed group, around
the Fraser River 63 km north-west of McBride, under two habitat
definitions, both run on link’s full network. Grey: drawn by both.
Black: drawn only by the habitat definition tuned on each segment's own
slope (a 13 % limit). Steel blue: drawn only by the habitat definition
tuned on the minimal network, reading each segment's minimal-network
slope (9 %). Line width follows stream order. The lower panel enlarges
the box outlined above. Stream names are the Freshwater Atlas's.
Basemap: Esri World Topographic Map and World Shaded
Relief.](tuning-stream-splits_files/figure-html/map-1.png)

Chinook rearing habitat in the Morkill River watershed group, around the
Fraser River 63 km north-west of McBride, under two habitat definitions,
both run on `link`’s full network. Grey: drawn by both. Black: drawn
only by the habitat definition tuned on each segment’s own slope (a 13 %
limit). Steel blue: drawn only by the habitat definition tuned on the
minimal network, reading each segment’s minimal-network slope (9 %).
Line width follows stream order. The lower panel enlarges the box
outlined above. Stream names are the Freshwater Atlas’s. Basemap: Esri
World Topographic Map and World Shaded Relief.

In the Morkill River watershed group the two habitat definitions draw
2,150 km of chinook rearing habitat alike. The habitat definition tuned
on each segment’s own slope adds 76 km, and the one tuned on the minimal
network adds 19 km. Most of each difference lies on small streams, of
stream order 3 or less, against under half of the habitat both draw. The
group was chosen before drawing as the one where the tunings compared in
this article disagree over the most km.

## What do `link` and `knowledge` do?

`link` holds the recipes that turn what is known about each fish
species’ life history into habitat on British Columbia’s stream network.
A recipe is a config, a few tables and settings files, and each species’
thresholds and exceptions are one row of its thresholds table. For each
species and life stage it sets a habitat definition. It also defines
what counts as an obstacle to fish passage, from falls and steep
sections to the road and rail crossings and dams below them.
[`fresh`](https://github.com/NewGraphEnvironment/fresh) ([Irvine
2026a](#ref-fresh)), our stream network modelling engine, runs the
recipe: it cuts the Atlas streams into segments, works out which
segments each species can reach, and classifies their habitat. Because a
recipe is a set of files, a model can be changed, run beside another and
traced back to the values that produced it.

[`knowledge`](https://newgraphenvironment.github.io/knowledge/), the
package this article belongs to, is our evidence tool for `link`’s
habitat definitions. It starts from what is known about each species’
life history, from the published literature and past reports, and the
biology sets the shape of a habitat definition, such as young chinook
rearing in small streams close to a large river. Where the Province’s
fish sampling records are rich enough, they tune its values: `knowledge`
scores candidate values against where sampling caught the species and
where it did not, keeps the smallest change to `link`’s current habitat
definition that fits about as well as the best, and checks it on parts
of the province it was not chosen from ([how the tuning
works](https://newgraphenvironment.github.io/knowledge/articles/tuning-method.md)).
A habitat map steers where restoration and conservation effort goes, and
one tuned this way rests on where fish have actually been found.

Chinook rearing is the worked example here; [our research
write-up](https://github.com/NewGraphEnvironment/knowledge/blob/main/research/minimal_network_tuning.md)
holds every species tuned, each run behind this article and its checks.

## Why does a cut at a catch matter?

The Freshwater Atlas draws each stream as a chain of lines, and both of
`link`’s networks cut a stream where one Atlas line meets the next, at
natural barriers and at the steep sections a species cannot pass. The
full network adds cuts the minimal network does not make, among them
crossings, the ends of stretches whose habitat has been mapped by hand,
and records of the species `link` models in each watershed group (in the
build used here, each such species’ highest record on each stream, drawn
from [`bcfishobs`](https://github.com/smnorris/bcfishobs) ([Norris
2024a](#ref-norris2024smnorrisbcfishobs))). `link` cuts at those records
so that a segment can say whether the species has been seen at or above
it, as [`bcfishpass`](https://github.com/smnorris/bcfishpass) ([Norris
2024b](#ref-norris2024smnorrisbcfishpass)) does. Every habitat
definition is then tested on the slope of the shorter segment.

| where a stream is cut | full network ([`cut-full-top`](https://github.com/NewGraphEnvironment/link/blob/v0.78.2/inst/extdata/vocabulary.csv), `link` 0.78.2) | minimal network ([`cut-min`](https://github.com/NewGraphEnvironment/link/blob/v0.78.1/inst/extdata/vocabulary.csv), `link` 0.78.1) |
|:---|:---|:---|
| Where one Atlas line meets the next | yes | yes |
| Gradient barriers at 15, 20 and 25 %, where a modelled species’ access changes | yes | yes |
| Falls | yes | yes |
| Barriers entered by hand as definite | yes | yes |
| Each modelled species’ highest fish record on each stream | yes | no |
| Road and rail crossings | yes | no |
| The ends of stretches whose habitat has been mapped by hand | yes | no |

Where each of `link`’s networks cuts a stream, in the builds compared
here. {.table .table
style="font-size: 13px; width: auto !important; margin-left: auto; margin-right: auto;"}

A fish record still moves the minimal network’s gradient cuts: where
enough fish have been recorded above a gradient barrier, `link` lifts
that barrier for a species, so it is no longer that species’ cut; for
chinook it takes five records of any Pacific salmon since 1990, unless a
table kept by hand says the barrier holds ([`link`
0.78.1](https://github.com/NewGraphEnvironment/link/blob/v0.78.1/inst/extdata/configs/default/parameters_fresh.csv)).
The full network compared here is `link` 0.78.2’s build of 3 November
2026 and the minimal network `link` 0.78.1’s of 2 November 2026.

An electrofishing visit that caught fish is often such a record, so the
cut lands at the visit, and the slope tested there is worked out from
the visit upstream. On the stream below, the visit that caught chinook
reads 10.8 % on the full network, over the 90 m above it, and 3.4 % on
the minimal network, whose segment runs from near the mouth past the
visit.

![One stream cut two ways: an unnamed stream flowing into the Holmes
River, 40 km east of McBride. The thin grey line is the stream's
elevation along its Atlas line. Each coloured line is a segment drawn as
the straight slope tested on it, with ticks at the ends of the full and
minimal networks' segments: black the full network's, steel blue the
minimal network's, grey the whole Atlas line's, which runs on past the
top of the figure. The black dot is a visit where chinook were caught;
the open circle, on the same full-network segment, a visit where none
were. The labels give the slope each version reads at the black dot.
Elevation is stretched several times so the slopes can be
seen.](tuning-stream-splits_files/figure-html/profile-1.png)

One stream cut two ways: an unnamed stream flowing into the Holmes
River, 40 km east of McBride. The thin grey line is the stream’s
elevation along its Atlas line. Each coloured line is a segment drawn as
the straight slope tested on it, with ticks at the ends of the full and
minimal networks’ segments: black the full network’s, steel blue the
minimal network’s, grey the whole Atlas line’s, which runs on past the
top of the figure. The black dot is a visit where chinook were caught;
the open circle, on the same full-network segment, a visit where none
were. The labels give the slope each version reads at the black dot.
Elevation is stretched several times so the slopes can be seen.

The same happens elsewhere. Three more visits with chinook show how far
the cut can move the slope tested. In each of three watershed groups,
they are the visit where the two networks’ slopes differ most while
sitting on opposite sides of a tuned limit, picked by criteria set
before drawing:

![The segments around three visits where chinook were caught, as each
network cuts them, from 600 m below the visit to 600 m above it (a bar
that stops short of the left edge stops at the stream's mouth). Each bar
is a segment, coloured by the slope tested on it; the line marks the
visit, and the slope each network reads there is labelled beside it. The
panel titles name each stream, the river it flows or drains into and the
nearest town. The criteria: among visits with chinook whose full-network
slope and the slope of the minimal-network segment it lies within sit on
opposite sides of a tuned limit, on a full-network segment at least 50 m
long and outside the watershed group of the stream in the figure above,
the largest gap in each group, from the 3 groups with the largest
gaps.](tuning-stream-splits_files/figure-html/strip-1.png)

The segments around three visits where chinook were caught, as each
network cuts them, from 600 m below the visit to 600 m above it (a bar
that stops short of the left edge stops at the stream’s mouth). Each bar
is a segment, coloured by the slope tested on it; the line marks the
visit, and the slope each network reads there is labelled beside it. The
panel titles name each stream, the river it flows or drains into and the
nearest town. The criteria: among visits with chinook whose full-network
slope and the slope of the minimal-network segment it lies within sit on
opposite sides of a tuned limit, on a full-network segment at least 50 m
long and outside the watershed group of the stream in the figure above,
the largest gap in each group, from the 3 groups with the largest gaps.

The shorter segment does not always read the steeper slope. In the
second panel, the full network’s segment ends 79 m above the visit, and
the steeper water above it, which the minimal network’s segment averages
in, is read on its own.

How often does it happen? If `link` cut visits with fish and visits
without alike, a slope limit would be judged on the same footing at
both. On the full network it does not: a visit that caught fish starts a
segment of its own far more often than one that caught none. The minimal
network takes that difference away.

![Electrofishing visits that start a segment of their own, on three of
link’s networks: dark, visits where fish of any species were caught;
light, visits where none were. A visit starts its own segment when the
segment begins between 1 m below it and 5 m above it. The same 29,335
visits are counted on each network (13,058 with fish, 16,277 without):
those with a fished area in the range the tuning keeps, on the stream
lines it scores. The networks are an earlier full network (link
0.66.0's), the full network compared here (link 0.78.2's) and the
minimal network (link
0.78.1's).](tuning-stream-splits_files/figure-html/premise-1.png)

Electrofishing visits that start a segment of their own, on three of
`link`’s networks: dark, visits where fish of any species were caught;
light, visits where none were. A visit starts its own segment when the
segment begins between 1 m below it and 5 m above it. The same 29,335
visits are counted on each network (13,058 with fish, 16,277 without):
those with a fished area in the range the tuning keeps, on the stream
lines it scores. The networks are an earlier full network (`link`
0.66.0’s), the full network compared here (`link` 0.78.2’s) and the
minimal network (`link` 0.78.1’s).

Visits without chinook move too. Of the roughly 7,800 visits in
chinook’s range that the tuning starts from, before it keeps only the
watershed groups where chinook were caught at some visits and not
others, the two networks put the slope on opposite sides of 9 % or 13 %
at about 400, and only 7 of those caught chinook. These runs do not say
which of the full network’s cuts move them.

## How does the tuning choose a habitat definition?

A habitat definition decides how much habitat `link` draws, so it should
be one the fish records support. The tuning tries many candidate habitat
definitions, each a different set of thresholds, and scores each by how
well it predicts where chinook were caught in watershed groups left out
of the fit; lower is better. For chinook rearing it scored about 4,900
visits in 45 watershed groups. A score carries error, so every candidate
within one standard error of the best is a **close call**: the records
cannot rank close calls apart. For chinook rearing the tuning varies the
three parts of the habitat definition: the smallest stream (by flow or
by channel width), the steepest slope, and the allowance near a large
river (how large the river, and how close). Of the close calls the
tuning chooses the one that changes the fewest parts of `link`’s current
habitat definition for the species, and among equals the best scorer;
for chinook rearing every close call changes all three parts, so the
choice is the best scorer.

## What does each network choose?

Chinook rearing was tuned four ways, on the same visits, flows and
species range, so that the segments and the slope tested are the only
differences. Two of the four read a slope from somewhere else onto the
full network’s segments: each segment’s **minimal parent**, the
minimal-network segment it lies within, and the whole Atlas line it lies
on.

| Segments and slope | Slope limit chosen | A close call on the full network’s records? | On the minimal network’s? |
|:---|---:|:--:|:--:|
| `link`’s full network, each segment reading its own slope (how `link` applies a habitat definition) | 13 % | yes | no |
| `link`’s minimal network, without the cuts at fish records, crossings and hand-mapped habitat | 9 % | yes | yes |
| The full network’s segments, each reading its minimal parent’s slope | 9 % | yes | yes |
| The full network’s segments, each reading the slope of the whole Atlas line it lies on | 15 % | no | no |
|  Every habitat definition chosen keeps the same flow floor and the same allowance for small streams near a large river; only the slope limit differs. A verdict is on the habitat definition chosen, not on its limit alone: on the minimal network’s records, 13 other candidates with a 13 % limit, differing in their flow floor or their allowance, are close calls. |  |  |  |

The chinook rearing habitat definition chosen on each network and slope.
{.table .table
style="font-size: 13px; width: auto !important; margin-left: auto; margin-right: auto;border-bottom: 0;"}

Without the full network’s extra cuts, the records argue for the gentler
limit. Read on the full network’s own slopes, they choose 13 %, and that
habitat definition is not a close call on the minimal network’s records.
Without those cuts they choose 9 %, which is a close call on the full
network’s records as well. Given each segment’s minimal parent’s slope,
the full network chooses the minimal network’s habitat definition
exactly. The Atlas line’s slopes choose 15 %, in a habitat definition
that is a close call on neither network’s records; these runs do not
show why. How much habitat each habitat definition draws, run through
all of `link`’s steps on the segments it was tuned on, differs by under
3 % across the four.

## What does it mean for someone using the thresholds?

This package’s chinook rearing thresholds, tuned on 3 November 2026,
were tuned on `link`’s minimal network, each segment reading its own
slope; [how the tuning
works](https://newgraphenvironment.github.io/knowledge/articles/tuning-method.html#cuts)
says why. On another network, or with slopes read another way, the same
chinook records choose another habitat definition: the slope limit reads
13 %, 9 % or 15 %, while the flow floor and the allowance near large
rivers hold on all four. The records do not make one limit right
everywhere: each is the best fit for the slopes it was tuned on.

A habitat definition tuned on the minimal network can still be run on
the full one, by giving each full segment its minimal parent’s slope, as
`link`’s configuration `default_parent` has done since version 0.81.0,
checked on four watershed groups ([`link`’s
notes](https://github.com/NewGraphEnvironment/link/blob/v0.81.0/research/minimal_network.md#classifying-on-the-parents-gradient)).
For chinook rearing it then draws 1.1 % less habitat than on the minimal
network itself. The stretches only the minimal network draws are small
streams near large rivers, because the allowance measures its distance
from a segment’s downstream end.

## Limits

- These runs tuned chinook rearing all four ways, and the 6 other
  species and stages both networks could fit on the two networks’ own
  slopes and, in a separate check, on the Atlas line each visit lies on
  ([the methodology article’s
  limits](https://newgraphenvironment.github.io/knowledge/articles/tuning-method.html#limits)).
  The network moved the habitat definition for some of those too.
- The minimal network leaves out the cuts at fish records, at crossings
  and at the ends of hand-mapped habitat together, so these runs cannot
  say which of the three moved the limit. Builds that each leave out one
  kind of cut would.
- Few visits carry the difference: of the roughly 4,900 visits the
  tunings scored, those in the 45 watershed groups where chinook were
  caught at some visits and not others, 225 read a slope on opposite
  sides of 9 % or 13 % on the two networks, and 7 of those caught
  chinook, the same 7 as among all the visits above. The runs show that
  the network moves the choice, not which visits move it.
- Slopes taken over a fixed length of stream, which would not depend on
  where fish were caught, were not tested.

## How was this done?

The numbers were bundled on 2026-11-05 from the tuning runs and `link`
builds our research write-up describes. When it was written, the share
of visits starting their own segment, the four tunings’ choices and
habitat, and the other species’ choices were checked against the logs
that report them there. The visits are the Fisheries Data Information
System’s electrofishing records ([Province of British Columbia
2022](#ref-provinceofbritishcolumbia2022FisheriesData)), placed on the
Freshwater Atlas; their flows are
[`wet`](https://www.newgraphenvironment.com/wet/)’s ([Irvine
2026c](#ref-wet)), mostly PCIC’s modelled flow carried onto Atlas
streams by New Graph’s fork of
[`fwapg`](https://smnorris.github.io/fwapg/) ([Norris and Irvine
2026](#ref-norris_irvine2026NewGraphEnvironmentfwapg)); `fresh` runs
`link`’s habitat definitions. The methodology article answers this
article’s question in brief ([Does where `link` cuts a stream change the
habitat
definitions?](https://newgraphenvironment.github.io/knowledge/articles/tuning-method.html#cuts)).
The maps’ basemap is Esri’s World Topographic Map blended with its World
Shaded Relief.

## Software and citation

Each tool is cited where it is first used. To cite this package,
`citation("knowledge")` gives:

Irvine A (2026). *knowledge: Tests Fish Habitat Definitions Against What
is Known About Where Fish Live, and Tunes Them from the Fish Records*.
New Graph Environment Ltd. <doi:10.5281/zenodo.23990335>
<https://doi.org/10.5281/zenodo.23990335>. Version 0.22.0,
<https://newgraphenvironment.github.io/knowledge/>.

## References

FLNRORD. 2021. “Freshwater Atlas Stream Network - Data Catalogue.”
Published by Ministry of Forests, Lands, Natural Resource Operations and
Rural Development.
<https://catalogue.data.gov.bc.ca/dataset/freshwater-atlas-stream-network>.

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

Norris, Simon. 2024a. *bcfishobs*.
<https://github.com/smnorris/bcfishobs>.

Norris, Simon. 2024b. *bcfishpass*.
<https://github.com/smnorris/bcfishpass>.

Norris, Simon, and Allan Irvine. 2026. *fwapg, New Graph Environment’s
fork*. Version 7c30f58. New Graph Environment Ltd.
<https://github.com/NewGraphEnvironment/fwapg/tree/newgraph>.

Province of British Columbia. 2022. “Fisheries Data Information System
(FDIS) Electrofishing Extract.” Electrofishing extract, exports of
2020-11-16 and 2022-03-22.
<https://fresh-bc.s3.amazonaws.com/fdis/README.md>.
