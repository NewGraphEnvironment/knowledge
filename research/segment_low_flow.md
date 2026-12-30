# Low flow on the upper Bulkley: September against the 1 m³/s migration need

**Verified:** 2026-12-29 · **Issues:** #448 (this), #227 (the gauge table it reads), #42 (window flows on segments),
#509 (the rerun on wet 0.14.1, and the segments read further down the river), #527 (the rerun on wet 0.15.0's segment
areas), #541 (the rerun on wet's balance flow at the segment) · **Produced by:** `data-raw/segment_low_flow_flag.R` →
`data/segment_low_flow_gauges.csv`, `data/segment_low_flow_reach.csv`, `data/segment_low_flow_run.csv` and the log
`scripts/logs/flow_window/20261229_segment_low_flow_flag.txt` (knowledge e97dadb, wet 0.17.3 at 21bdc39 with its flow
catalogue of 2026-12-27 and catchment tree of 2026-12-25, HYDAT 2026-10-19). The gauge table is byte-identical to that
of the run of 2026-12-26, `20261226_segment_low_flow_flag.txt`, and the reach table differs from it only in the four
rows of the balance scaled to the gauge. The earlier areas below come from `20261225_segment_low_flow_flag.txt`.

**The answer.** At the Bulkley near Houston (08EE003), the gauge on the reach, September's mean flow was under
1 m³/s in 20 of the 45 Septembers on record, and in 7 of the 13 from 1986 to 1998, the count the source gives. A
typical September there runs 1.12 m³/s and a dry one (one year in ten) 0.42 m³/s. Along the 117 km of the Bulkley
mainstem above the Morice, wet's routed flow as published puts 74 km under 1 m³/s in a normal September, 32 km more
in a typical one, and the lowest 11 km, between the Morice and Buck Creek, only in a dry one. Routed flow reads 1.6
times the gauge there; scaled to the gauge, every segment above Buck Creek with a flow (105.6 km) is under 1 m³/s in
a normal September. Basin size would not have shown this: among the BULK box's gauges of 1,000 km² and more, lake
outlets left out, a dry September keeps from 25 to 77 % of normal, and 08EE003 is the lowest.

## What the need says, and where

Gottesfeld & Rabnett (2007) write that in the upper Bulkley "flows of less than 1m3/sec often prevent upstream
migration by salmon" (gottesfeld_rabnett2007SkeenaFish, p. 6), that "7 of the past 13 years have had average
September flows of less than 1m3/sec" (gottesfeld_rabnett2007SkeenaFish, p. 7), and that "These September low flows
decrease the ability of coho and sockeye adults to reach spawning areas" (gottesfeld_rabnett2007SkeenaFish, p. 7).
They are evidence data rows 121 (salmon), 865 (coho) and 866 (sockeye). They place the trend most strongly in "the
Bulkley River east of Houston" (gottesfeld_rabnett2007SkeenaFish, p. 7), the mainstem above the Morice's mouth.

The figure behind it is a gauge's. Their Figure 4 plots one September mean flow a year for the upper Bulkley from 1980 to
1998, without naming a station. 08EE003's Septembers follow it point for point (0.39 m³/s in 1981, 5.00 in 1984,
0.37 in 1991, 6.07 in 1996), and its last 13 years, 1986 to 1998, give 7 under 1 m³/s, as the text says, and 8 at or
under 1.1 against the text's 9 (1989's is 1.1007 m³/s). So the need is read
first at that gauge, and the segment classes below apply a gauge's figure as a local flow along the river.

The need is one month, not a life-stage window: rows 865 and 866 hold it to the average September flow, and no BULK
row of `data/life_history_timing.csv` is September. So the segments read wet's September monthly mean, and the gauge
a 1 to 30 September window.

## How often September runs under it at the gauge

08EE003 drains 2,319 km² and sits 1.1 km above the Morice. It is a seasonal gauge, so its record has gaps: 45
Septembers with 80 % of their days between 1931 and 2024, 19 of them in 1981–2010.

| Septembers | kept | under 1 m³/s |
|---|---|---|
| whole record, 1931 to 2024 | 45 | 20 |
| 1981 to 2010 | 19 | 8 |
| the source's 13 years, 1986 to 1998 | 13 | 7 |

Its normal September mean (over the 19) is 1.65 m³/s. The median year is 68 % of it, and the 10th percentile 25.5 %
(27.0 % over the normal Septembers alone). In the median September 63 % of the days run under 1 m³/s, and in the
driest tenth every day does.

## Where along the reach the model puts it

The reach is the Bulkley's blue line from the Morice's mouth to its top: 295 segments, 117 km, of which 102 km are
river lines, 9 km lake and 6 km wetland. wet carries two modelled flows on 293 of these segments, PCIC's routed flow and its
own water balance, each a 1981–2010 mean of each month. A segment's September flow is held to the need in three
years:

- **a normal year**: the September flow itself, which is a mean and so sits above a typical year;
- **a typical year**: that flow times the gauge's median year (68 % of normal);
- **a dry year**: that flow times the gauge's 10th percentile (25.5 %).

Each segment falls in the first year whose flow is under 1 m³/s, or is clear in all three. Two segments (0.4 km, one
of them lake) have no flow in either source and are not classed.

| flow on the segments | under in a normal September | also in a typical one | only in a dry one | clear |
|---|---|---|---|---|
| routed, as published | 73.5 km | 32.0 km | 10.6 km | 0 |
| routed, scaled to the gauge | 105.6 km | 0 | 10.6 km | 0 |
| balance, as published | 22.6 km | 0 | 50.9 km | 42.7 km |
| balance, scaled to the gauge | 85.7 km | 19.8 km | 10.6 km | 0 |

Scaling multiplies a source's flow on the whole reach by one factor: the gauge's normal September mean over that
source's September flow at the gauge's segment. The steps fall where tributaries join. On routed flow as published, the
dry-year stretch is the 10.6 km below Buck Creek (567 km², joining 10.6 km above the Morice), the typical-year stretch
runs from there to about 43 km, and above that the reach is under 1 m³/s in a normal September. Scaled to the gauge,
the stretch below Buck Creek carries the gauge's own flow, so it reads as the gauge does (a typical September over
1 m³/s, a dry one under), and everything above Buck Creek is under 1 m³/s in a normal September on routed flow and
in at least a typical one on the balance. On the 102 km of river lines alone, routed flow as published puts 58.8 km
under 1 m³/s in a normal September, 32.0 km in a typical one and 10.6 km only in a dry one. Of the 15 km of lake and
wetland lines, 14.7 km are under it in a normal September in every reading but the balance as published, which puts
0.5 km of lake under it only in a dry one; the other 0.3 km of lake has no flow.

## Why a dry year comes from the gauge, not from basin size

The issue proposed reading a dry year by basin size from the gauge table. Lake outlets left out, the 8 BULK-box
gauges of 1,000 km² and more keep 25 to 77 % of normal in a dry September (median 60 %); in the chinook spawning
window (1 August to 15 September) the same class runs from 27 to 85 % (median 71 %). 08EE003 is the lowest in both.
The size class's median would put its dry September at 0.99 m³/s, just under the need, where its own record gives
0.42; in the chinook spawning window the class's median would put its dry-year mean at 1.48 m³/s where its record
gives 0.58. So the flag reads the gauge on the reach,
and reports the size-class reading beside it as a check. The two readings class 42.7 km of the reach differently on
routed flow as published and none scaled to the gauge; on the balance, 23.4 km and 19.0 km.

## How far to trust the modelled flow here

At 08EE003's segment, routed September flow is 1.60 times the gauge's normal September mean, and the balance's 5.11
times. The gauge's normal is over its 19 normal Septembers and the model's over all 30 years of 1981–2010, so part of
the gap can be years. Province-wide, wet's `research/monthly_error.md` gives routed flow a median 17 % high in July and
August, high in every size class (11 to 33 %); it gives no September mean error. Here routed reads high by more than that, and the balance far more. So the published flows put
less of the reach under the need than the gauge would: the scaled rows are the closer reading, and the balance as
published, the only reading on the gauge's ratios that leaves any of the reach clear (42.7 km), is the furthest from
the gauge.

## Which segments take their area from the main-flow tree

wet takes a segment's upstream area from a watershed polygon, to the polygon's outlet. A polygon can span several of a
river's local watershed codes and carries the lowest, so the outlet can sit further down the river than a segment
partway up it. Where a segment is on its polygon's own line and the polygon's local code is below its own, wet takes
the area from fwapg's main-flow tree instead and says so in `area_source`, since wet 0.15.0 and its catchment tree of
2026-12-25 ([wet#373](https://github.com/NewGraphEnvironment/wet/issues/373); wet's
[`research/catchment_traits_segments.md`](https://github.com/NewGraphEnvironment/wet/blob/v0.15.0/research/catchment_traits_segments.md)).
That is 24 of the reach's 295 segments, 7.66 km. On wet 0.14.1, five of them, 50 to 55 km above the Morice, read
1,103 km²; they now read 1,056 km² at one and 882 km² at four. The tree's area is an estimate with limits of its own.

Five of the 24, 2.58 km, are in another size class than they were: the four that fell from 1,103 to 882 km², across
1,000 km², and one 97 km above the Morice (107 to 99 km², across 100). 0 km change outcome with them, on either flow,
published or scaled: on this run's flows each falls in the same year under its old size class as under its new one. On
routed flow, and on the balance scaled to the gauge, all five are under 1 m³/s in a normal September; on the balance as
published the one at 97 km is under it in a normal September and the other four are clear when read by size class,
though on the gauge's ratios, which use no size class, they are under it in a dry one. The reach's other 271 segments
have the traits they had: wet compared the whole tree before and after, and no row differs in any column but `log_area`
and `area_source`, with `log_area` differing only where `area_source` is `mainflow_tree`
([`data/checks/segment_area_compare.txt`](https://github.com/NewGraphEnvironment/wet/blob/v0.15.0/data/checks/segment_area_compare.txt)).

The balance's flow on these 24 segments follows the area. Since wet's build of 2026-12-27 it is the flow at the segment,
the polygon's depth of runoff over the segment's own area
([wet#374](https://github.com/NewGraphEnvironment/wet/issues/374); wet's
[`research/discharge_publish.md`](https://github.com/NewGraphEnvironment/wet/blob/v0.17.3/research/discharge_publish.md#flow-on-segments-measured-further-down-their-river)).
The balance is the default flow on none of the 24. As published, no segment of the reach changes class. Scaled to the
gauge, two segments (0.887 km, about 32 km above the Morice) go from under the need in a typical September to under it
in a normal one, which takes the scaled balance's km under it in a normal September from 84.9 to 85.7. To compare
segment by segment, the earlier flow on the 24 was rebuilt as this run's times the polygon's area over the tree's, both
as `20261225_segment_low_flow_flag.txt` prints them; it gives the balance rows of the run of 2026-12-26 back.

That the polygon's depth holds upstream is an assumption. wet measured it province-wide and kept the polygon's
([wet#388](https://github.com/NewGraphEnvironment/wet/issues/388)): of 52,800 segments counted, the depth over the
ground above the segment is more than 10 % from the polygon's on 2.4 %
([`data/checks/segment_depth_20260717.txt`](https://github.com/NewGraphEnvironment/wet/blob/v0.17.3/data/checks/segment_depth_20260717.txt)),
a comparison of two modelled depths that scores neither against a gauge. Routed flow on the 24 is still the flow at the
polygon's outlet, since it is shared among segments by polygon area, except on a segment that holds one of PCIC's
outlets. The runoff depth wet publishes beside the balance is still the outlet's too; this file reads no runoff depth.
wet's mend for routed flow is open as of 2026-12-29 ([wet#387](https://github.com/NewGraphEnvironment/wet/issues/387))
and can move the routed figures here.

## How it is built

- **The reach.** The segments of blue line 360873822 whose local code sorts at or above the Morice's watershed code
  (read from blue line 360885316), every edge type kept. The script stops unless the lowest segment starts within
  1 m of the Morice's mouth (it is 0 m), the segments are contiguous by route measure, and the reach is 105 to
  130 km.
- **The gauges.** The 31 that `data/window_low_flow_gauges.csv` lists under BULK (wet's box around the group),
  snapped with `wet::wet_station_snap()`, which must give the tracked snap and lake flags; only 08EE003 snaps to the
  reach. The constants (the 1981–2010 normal, 10 normal years, 20 years for a 10th percentile, 80 % of a window's
  days) are read from `data/window_low_flow_run.csv`, and the HYDAT release must be the one that table was built on.
- **The known answer.** Chinook spawning at all 31 gauges is recomputed and must equal the tracked rows (counts,
  normal and both percents, at the published rounding). A copy with the 10th percentile changed to the 11th stopped
  there.
- **September.** The same summary at the 31 gauges (`data/segment_low_flow_gauges.csv`), and wet's September monthly
  mean on each reach segment from its published parts (`wet::wet_segment_monthly()`). Upstream area for the size
  class is wet's (`wet::wet_segment_traits()`).
- **wet's products.** Every part the run reads (the monthly flows' 43 historical parts and the catchment tree's BULK
  part) is held to its manifest's size and md5 before and after the reads, and the manifests must list the same parts
  after them; the run record names each manifest, its build and a digest of the parts read.
- **The classes.** `data/segment_low_flow_reach.csv` holds km and segments by class per source, reading and kind of
  water, and how often the class changes going upstream; the per-segment table stays in ignored `data/flow_window/`.

## What it does not say

- **One reach and one need.** No other segment is held to a flow need, and the other segments still carry only their
  normal window flows. Carrying a dry year to ungauged segments is wet's donor method, which carries a window mean's
  departure well and a lowest week poorly; a request to wet is owed after this merges.
- **A gauge figure as local flow.** The need is probably a reading at 08EE003, applied here to every river segment of
  the reach, including its upper part, whose modelled flow is under 1 m³/s in a normal September.
- **The percent-of-MAD needs** in `research/flow_requirements.md` (20 % of MAD and the Province's 2022 classes) are
  not set against segments.
- **The lowest week** is not read: the need is a monthly mean.
- **Modelled flows on Atlas segments** carry terms not yet settled (`inst/NOTICE.md`); HYDAT data are Environment and
  Climate Change Canada's.
