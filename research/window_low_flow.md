# Low flow in life-stage windows, at the gauges

**Verified:** 2026-12-16; the size table's range over the gauges 2026-12-21 (#448) · **Issues:** #227 (this), #310
(backlog move 26), #42 (window flows on segments); the segment piece is #448 (`research/segment_low_flow.md`) ·
**Produced by:** `data-raw/window_low_flow.R` →
`data/window_low_flow_gauge_years.csv`, `data/window_low_flow_gauges.csv`, `data/window_low_flow_run.csv` and the log
`scripts/logs/flow_window/20261216_window_low_flow.txt` (knowledge cd140b5, wet 0.13.1 at 3600344, wet's site boxes at
the same commit, HYDAT 2026-10-19; a second run with the same script gave byte-identical data tables, and the same
log and run record bar their times and commit); the size table's range from `data/window_low_flow_gauges.csv` by
`data-raw/segment_low_flow_flag.R` (log `scripts/logs/flow_window/20261221_segment_low_flow_flag.txt`)

**The answer.** At the natural gauges around BULK (Bulkley), MORR (Morice), UFRA (upper Fraser) and COTR (Cottonwood),
a dry year (the driest year in ten) brings a life-stage window's mean flow down to 46 to 84 % of normal, depending on
the window, and its lowest week to 42 to 68 % of the normal lowest week (the median over the gauges in each group's
box). Small streams fall much further. In the 15 BULK and MORR windows that lie within June to September, a
dry year's window mean on streams under 100 km² is 24 to 34 % of normal, against 62 to 76 % on rivers of 1,000 km² and
more (lake outlets left out). Part of that gap is that the small gauges were mostly started in the late 1990s and
have seen the recent dry years: over 1981–2010 alone it narrows to 44 to 58 % against 63 to 77 %. Below a large lake,
low flows are damped. Basin size does not carry a dry year well at one gauge: in BULK's chinook spawning window the
large gauges' dry year runs from 27 to 85 % of normal. So #448 read a dry year at the gauge on one reach, the upper Bulkley, against its 1 m³/s
September migration need (`research/segment_low_flow.md`); every other segment still carries only its normal window
flows.

## Why a window's mean flow is not its low flow

#42's first piece gives every segment the mean flow in every window of `data/life_history_timing.csv`
(`research/chinook_window_flow.md`). That flow is a **normal**: the mean, over 1981–2010, of each day of the year,
averaged over the window. It says nothing about two things a fish meets: the lowest week inside the window, which can
sit far below the window's mean when the window spans a freshet or the late-summer recession, and a dry year, when the
whole window runs low. A 7-day minimum taken over 30-year mean days is not a low week any year had, so both need
dated days, which gauges have and segments do not.

So this works at gauges. Three words carry it:

- **The normal** of a gauge's window is the mean of its window-years starting in 1981–2010, wet's normal period. A
  window crossing 1 January (incubation, overwintering) takes the year it starts in.
- **The lowest week** is the 7-day minimum: the lowest mean of seven consecutive days inside the window. The normal
  lowest week is its mean over the normal window-years.
- **A dry year** is the 10th percentile of a gauge's window-years: one year in ten is drier. It needs 20 window-years.
  The median year stands for an ordinary one.

Each figure below is a gauge's own value (its median or 10th percentile over its window-years); over several gauges,
it is the median of those values, with how many gauges there are.

## How low a window gets at the gauges

**One case first.** Chinook spawning in BULK (1 August to 15 September), at four gauges of the Bulkley system
(`data/window_low_flow_gauges.csv`):

| gauge | area (km²) | normal window mean (m³/s) | median year, % of normal | dry year, % of normal | dry year's lowest week, % of the normal lowest week |
|---|---|---|---|---|---|
| Buck Creek at the mouth (08EE013) | 569 | 0.91 | 64 | 32 | 33 |
| Bulkley River near Houston (08EE003) | 2,319 | 2.1 | 73 | 27 | 26 |
| Morice River near Houston (08ED002), below Morice Lake | 1,889 | 97 | 101 | 80 | 80 |
| Bulkley River at Quick (08EE004) | 7,341 | 120 | 106 | 82 | 82 |

At Buck Creek the median year's spawning window is 64 % of the normal: a few wet years pull the mean up, so a typical
year sits well under it, as wet found there. A dry year runs at a third of normal. The Bulkley near Houston has only
18 normal window-years, because it logged almost nothing from 1999 to 2009, and falls as far. Below the Morice's lake
and on the Bulkley at Quick, where the Morice has joined, a dry year still carries four-fifths of normal.

**Over every gauge in each group's box** (from the log's first table; 13 to 31 gauges a window, 11 to 26 of them with
the 20 window-years a dry year needs):

| group | stage | window | gauges | median year, % of normal | dry year, % of normal | lowest week (median year), % of normal window mean | dry year's lowest week, % of the normal lowest week |
|---|---|---|---|---|---|---|---|
| BULK | migration | 05-01 to 08-01 | 31 | 97 | 73 | 32 | 51 |
| BULK | spawning | 08-01 to 09-15 | 31 | 97 | 61 | 55 | 61 |
| BULK | fry migration | 07-15 to 09-07 | 31 | 97 | 60 | 48 | 62 |
| BULK | incubation | 08-01 to 03-31 | 23 | 99 | 73 | 20 | 62 |
| BULK | emergence | 04-15 to 07-07 | 31 | 97 | 75 | 17 | 42 |
| MORR | migration | 05-01 to 09-30 | 30 | 97 | 74 | 23 | 47 |
| MORR | spawning | 09-01 to 10-07 | 30 | 96 | 50 | 44 | 53 |
| MORR | incubation | 09-01 to 04-15 | 21 | 96 | 70 | 23 | 54 |
| MORR | emergence | 03-15 to 04-15 | 22 | 82 | 49 | 53 | 46 |
| MORR | outmigration | 04-15 to 07-15 | 30 | 97 | 76 | 17 | 43 |
| UFRA | migration | 04-01 to 08-10 | 13 | 102 | 84 | 9 | 59 |
| UFRA | spawning | 08-11 to 09-05 | 13 | 99 | 73 | 73 | 68 |
| COTR | migration | 04-01 to 08-09 | 24 | 102 | 73 | 16 | 51 |
| COTR | spawning | 08-10 to 09-06 | 24 | 96 | 57 | 80 | 63 |

These are chinook salmon's windows; the log gives all 41. Read across them:

- **A dry year takes more off chinook spawning than off chinook migration.** A dry year's spawning window keeps 50 to
  73 % of normal, its migration window, which holds the spring freshet, 73 to 84 %. Over all 41 windows a dry year
  runs from 46 % of normal (MORR sockeye spawning, September) to 84 % (UFRA chinook migration, April to August).
- **A window that holds the freshet has a lowest week far below its mean.** In chinook migration the median year's
  lowest week is 9 to 32 % of the window's normal mean, in chinook spawning 44 to 80 %. So a segment's normal window
  mean says least about the lowest week in the windows that hold a freshet.
- **An ordinary year's lowest week is near the normal one, a dry year's two-fifths to two-thirds of it.** Over the
  41 windows the median year's lowest week is 81 to 100 % of the normal lowest week, and a dry year's 42 to 68 %.
- **MORR's chinook emergence window (15 March to 15 April)** is the one whose median year sits well under normal
  (82 %), and a dry year there keeps 49 %.

## Small streams fall further

Lake outlets left out, by each gauge's gross drainage area (from the log's size table). Chinook spawning:

| group | area | gauges (with a dry year) | dry year, % of normal | its range over the gauges | over 1981–2010 alone | dry year's lowest week, % of the normal lowest week | median first year |
|---|---|---|---|---|---|---|---|
| BULK | under 100 km² | 14 (9) | 26 | 0.5 to 64 | 51 | 29 | 1997 |
| BULK | 100 to 1,000 km² | 6 (6) | 61 | 32 to 87 | 65 | 62 | 1966 |
| BULK | 1,000 km² and over | 8 (8) | 71 | 27 to 85 | 73 | 69 | 1947 |
| MORR | under 100 km² | 14 (10) | 34 | 0.6 to 66 | 43 | 33 | 1997 |
| MORR | 100 to 1,000 km² | 7 (7) | 56 | 27 to 74 | 55 | 53 | 1966 |
| MORR | 1,000 km² and over | 6 (6) | 62 | 26 to 74 | 64 | 64 | 1931 |

In a dry year a small stream's spawning window keeps about a quarter to a third of its normal flow, and its lowest
week about a third of the normal lowest week; a large river keeps three-fifths or more of both. Those are medians: the
gauges of one class spread widely around them, and the lowest of BULK's large gauges, the Bulkley near Houston
(08EE003, 27 %), sits about as low as the small streams' median (26 %). The same holds in all
15 BULK and MORR windows that lie within June to September (the figures in the answer above). UFRA and COTR hold one
and three small gauges, too few to read.

Two things blur the contrast. The small gauges' records mostly start in the late 1990s, so their dry years include
more of the recent ones than a record from the 1930s does: over the normal window-years alone (10 to 30 per gauge,
fewer than a dry year otherwise needs) the small streams' dry year in BULK's spawning window is 51 % of normal, not
26 %. And the small gauges are 14 in each of the two boxes, 9 and 10 of them with the 20 window-years a dry year
needs. The direction holds both ways; the size of the gap is not settled.

## Lake outlets and the gauges in each group

**Below a large lake, low flows are damped.** Of the 182 gauges in the boxes that wet places on a stream, it flags 46
as lake outlets (a lake of 100 ha or more within 3 km that drains half or more of the gauge's area), and 8 of them are
in the summary. The 26 it could not place have no flag and count with the other gauges.
In BULK's chinook spawning window the three lake outlets' lowest week is 74 % of the normal window mean against 52 % at
the box's other 28 gauges, and a dry year's lowest week 67 % of the normal lowest week against 56 %. A segment below a
lake should be read with the lake-outlet figures (the log's lake-outlet table), not the box's.

**The gauges inside each group read as their box does, where there are enough of them.** BULK holds 8 of its box's
31 gauges; their dry-year chinook spawning window is 62 % of normal against 61 % over the box. MORR, UFRA and COTR
hold 2 or 3 each, too few to read apart, which is why the box is the unit: wet pools natural gauges for these four
groups in the same boxes (below).

## Winter windows are mostly ice estimates

In the seven windows that cross 1 January (the winter incubation windows and steelhead overwintering), the share of days
HYDAT marks as ice-affected estimates is 0.27 to 0.33 (each gauge's median year, then the median over each box's
gauges), and 0.53 and 0.57 in BULK's two, at the gauges in BULK itself. Only gauges that ran year-round have a winter
normal at all (BULK's incubation windows keep 23 of 31 gauges). A winter window's low flow is mostly an estimate made
under ice, not a measurement.

## Reading a segment's window flow beside this

- **The late-summer windows sit where wet's routed PCIC flow reads high.** At wet's calibration gauges routed PCIC
  reads a median 17 % high in July and August (11 to 33 % by basin size class, high in every one) and 17 % low in
  March to May (wet's
  `research/monthly_error.md`, verified 2026-12-15). Its water balance is within 7 % by season but 14 to 33 % high
  under 100 km². So on a small stream a segment's normal late-summer window flow may read high before any dry year is
  taken off it, and the dry year takes most off small streams.
- **What the segment piece found (#448, `research/segment_low_flow.md`).** On the upper Bulkley above the Morice,
  held to its 1 m³/s September need with the dry year read at 08EE003: routed flow as published puts 74 of the
  reach's 117 km under the need in a normal September and 106 km in a typical one, and it reads 1.6 times the gauge
  there. Basin size would have put that gauge's dry-year chinook spawning window mean at 1.48 m³/s where its own record
  gives 0.58, so the dry year was read at the gauge. Carrying a
  dry year to every other segment is wet's donor method, which carries a window mean's departure from nearby gauges
  well (median NSE 0.63 for the chinook migration window) but the lowest week poorly (0.23).

## What wet already measured, and what this adds

wet's `research/station_flow_departure.md` (verified 2026-11-27) sets the conventions used here: approved HYDAT days,
a window-year with 80 % of its days, the start-year rule, the 1981–2010 normal, and the warning that a mean-based
normal is pulled up by wet years. It measured chinook migration and spawning at Buck Creek and the Bulkley near
Houston, and its site reports of 2026-07-17 carry departures in the same two windows to one stream in each of the
four boxes (Maxan, Gosnell, Swift and Naver creeks). This adds every window of the timing table (11 in BULK, 26 in
MORR, 2 each in UFRA and COTR), every natural gauge in each box rather than one target, the spread across them, basin
size, and lake outlets apart. wet's reports rest on HYDAT 2026-07-17 and this on 2026-10-19, so a figure set beside
one of theirs can differ by the three months of approval between the releases.

## How it is built

- **Gauges.** Every station HYDAT marks unregulated (`wet::wet_station_select(min_years = 0)`; its default counts only
  years with all twelve months and so drops seasonal gauges such as 08EE003) whose location lies in the lon/lat box wet
  pools for the group (`scripts/departure_sites.csv` in wet's repository: maxan for BULK, gosnell for MORR, swift for
  UFRA, naver for COTR). BULK and MORR share HYDAT's sub-drainage 08E and UFRA and COTR share 08K, and each mixes
  coast and plateau, so a station-number prefix would not separate them. The BULK and MORR boxes overlap, so most of
  their gauges are read under both. 208 stations lie in a box; 19 have no approved daily flow.
- **Days.** Approved HYDAT days only (`wet::wet_station_daily(sources = "hydat")`): wet has an open issue in which a
  provisional record comes back as all zeros, and a zero would be the lowest week of any window it sits in.
- **Statistics.** `wet::wet_window_stats(stats = c("mean", "min7", "min"), min_frac = 0.8)`, once per group, on
  every complete window of the timing table (BULK coho migration has no end and is skipped). Per window-year:
  the window mean, the lowest week, the lowest day and the share of ice-estimated days
  (`data/window_low_flow_gauge_years.csv`, 62,000 rows).
- **Summary** (`data/window_low_flow_gauges.csv`, 1,109 rows): per gauge and window, the normal window mean and normal
  lowest week, and the median and 10th percentile of three ratios over all the gauge's window-years: the window mean
  as a percent of the normal window mean, the lowest week as a percent of the normal window mean, and the lowest week
  as a percent of the normal lowest week. A gauge and window with fewer than 10 normal window-years (1,442 of 2,551) is
  left out and listed in the log. Each row carries the gauge's HYDAT sub-sub-drainage, the group its location lies in
  (point in `fwa_watershed_groups_poly`, in BC Albers), and wet's lake-outlet flag (`wet::wet_station_snap()`).
- **Checked.** Buck Creek's chinook spawning row was recomputed from its daily flows without wet's window code: every
  window-year and every summary value agrees to the table's rounding.

## What it does not say

- **Gauges only, natural ones.** Only the upper Bulkley's mainstem is held to a low flow, against one need (#448,
  `research/segment_low_flow.md`); no other segment carries one, and a regulated river is not in it.
- **The normal is a mean**, as wet's is, so the median year sits under it; the 10th percentile is over the gauge's
  whole record, which mixes eras.
- **The windows are the timing table's**, fixed per group; a window's low flow moves with its dates.
- **HYDAT data** are Environment and Climate Change Canada's (`inst/NOTICE.md`).
