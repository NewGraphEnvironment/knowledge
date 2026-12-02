# Field gradient: how link's segment gradient compares with slopes crews measured

**Verified:** 2026-12-02 · **Issues:** #235 and #236 (PSCIS), #317 (the sample sites), #121 (the FDIS check), #70 (the
gradient track); link's side link#529 · **Produced by:** `data-raw/pscis_gradient_check.R`, log
`scripts/logs/habitat/20261129_pscis_gradient_check.txt`, and `data-raw/sample_site_gradient_check.R`, log
`scripts/logs/habitat/20261202_sample_site_gradient_check.txt` (classes: `data-raw/sample_site_class_check.R`), on link's published builds (`fresh_default_minimal`
run `20261102_203300-60ab009d`, whose parent table the full build `fresh_default` run `20261103_163715-269b585a`
carries), the Province's PSCIS assessments as read on 2026-11-29 (newest assessment 2025-11-12) and its stream
inventory sample sites as read on 2026-12-02 · **Status:** the PSCIS
and sample-site checks are done; #70's Members table holds what is next.

The gradient track checks the gradient every habitat rule reads against slopes measured in the field. Three field
checks exist: #121's, on FDIS electrofishing sites (`fdis_export.md`, "Measured vs modelled gradient", and
`minimal_network_tuning.md` for its rerun on the published network); this file's first, on assessed road crossings;
and its second, on the Province's stream inventory sample sites and the FISS submission workbooks ("Stream inventory
sample sites", below).

## What was asked, and the answer

**What link does now.** Every published gradient limit is a limit on a Freshwater Atlas slope averaged over a stretch
of stream: the full-network segment read through its minimal parent's gradient (since 2026-11-13). A crew's slope is a
reading at one place. How closely do the two agree at road crossings, and how often is a crossing on the other side of
a published limit on the ground from where the model puts it?

**What a crossing's slope is.** PSCIS's `stream_slope` is the closed-bottom-structure form's "Stream Slope (%)": "Measure
the slope of a section of stream either upstream or downstream of the culvert using a clinometer. If the stream is at
the confluence of a lake, wetland, or larger river, then measure the slope of an upstream section beyond the influence
of the road right-of-way" (Ministry of Environment 2011, *Field Assessment for Determining Fish Passage
Status of Closed Bottom Structures*, 4th ed., p. 12; `ministryofenvironment2011Fieldassessment`). The form records neither the side nor the
length, and the PSCIS user guide does not define the field. FDIS's site gradient
is a different reading: two or more places along a surveyed site, as long a distance as possible, with a method code.

**How it was judged.** Each crossing was placed on link's streams exactly as link places PSCIS (below), and its slope
set against the published gradient on each side of the crossing, with #121's statistics: rank and log correlation, the
spread of the measured/modelled ratio, and flips at each published limit.

**The answer.** On 10,583 crossings on the tuning's stream branch, the published gradient ranks crews' slopes with a
correlation of 0.58. The 772 crossings recorded at 0 lower it by about 0.10: they gather at open-bottom structures
(PSCIS type `OBS`; 366 of 747, against 4 % of closed-bottom ones) and at crossings whose placement is not confirmed
(537 of 1,365). On the 9,811 crossings with a slope above 0 the correlation
is 0.685, the level of FDIS sites against the minimal network's own segments (0.678, #121's rerun, which keeps the
sites recorded at 0). Where an FDIS site lies within 200 m of such a crossing on the same stream (347 crossings), the
FDIS gradient follows the model a little better than the crossing's slope does (0.71 against 0.64), and the two field
readings agree with each other less than either does with the model (0.50). The check agrees with #121 where #121 was
clear: the segment gradients beat the whole Atlas line's, and near a limit it says
little about which side a stream is on.

| against (stream branch) | rank r, all 10,583 | rank r, 9,811 above 0 | median abs. difference, all | p90 abs. difference, all | model higher, all |
|---|---:|---:|---:|---:|---:|
| published: minimal parent, segment above | 0.581 | 0.685 | 2.8 points | 13.4 points | 62 % |
| published: minimal parent, segment below | 0.582 | 0.686 | 2.8 points | 13.3 points | 62 % |
| full segment above the crossing | 0.568 | 0.664 | 2.9 points | 13.1 points | 59 % |
| full segment below the crossing | 0.581 | 0.676 | 2.6 points | 12.2 points | 54 % |
| the whole Atlas line | 0.547 | 0.646 | 3.3 points | 18.0 points | 66 % |

The log also gives each reading's log correlation and measured/modelled ratio; those are taken over the pairs where
both values are above 0, a different set of crossings for each reading, so they are not compared here.

## What it shows

- **Both segment gradients beat the Atlas line; neither beats the other.** Against the whole Atlas line the published
  reading ranks crossings better (0.581 against 0.547; 0.685 against 0.646 above 0) and its large errors are smaller
  (p90 13.4 against 18.0 points), as at FDIS sites. Against the full segment's own gradient it is a draw: the full
  segment below a crossing ranks about as well (0.581; 0.676 above 0) and is off by less (median 2.6 against 2.8
  points, p90 12.2 against 13.4). The full network cuts a segment at almost every assessed crossing (99.5 % of
  stream-branch crossings sit at a break, 99.7 % of those where no Atlas line starts); the minimal network is cut
  only at barriers and access gradients, and the published readings above and below a crossing agree with the crew
  almost identically.
- **Which reads steeper depends on which one the crossings are sorted by.** Sorted by the crew's slope, the model
  reads higher at 95 % of crossings recorded at 0, 72 % of those above 0 up to 3 %, and 15 % of those above 30 %;
  sorted by the published reading above the crossing, at 40 % of those it puts above 0 up to 3 % and 88 % of those
  above 30 %. Two readings that each carry their own error do that whichever one is sorted on.
- **The zeros move the structure and confirmation strata.** Over all crossings, open-bottom structures barely rank
  (rank r 0.07) and neither do unconfirmed crossings (0.03); the zeros' share is 49.0 % at open-bottom structures
  against 3.9 % at closed-bottom ones. On slopes above 0, open-bottom structures rank as closed-bottom ones do (0.68
  and 0.69), and unconfirmed crossings at 0.58 against 0.69. Within 250 m above a river of 1 m³/s agreement is lower
  over all crossings (0.48 against 0.63 beyond 2 km) and still lower above 0 (0.61 against 0.69). Why so many
  open-bottom structures carry a 0 the log cannot say.
- **Agreement falls with snap distance, above 0 too.** On slopes above 0, it falls from 0.72 within 10 m to 0.53 at 50 to
  150 m; confirmed crossings snapped within 25 m rank at 0.72.
- **At the limits.** Over each species' groups, crossings on the stream branch whose segment below is accessible to it,
  the share on the other side of the published limit on the ground from the published reading below the crossing:
  chinook rearing at 9 %, 9.1 % of 1,936; bull trout rearing at 10.49 %, 16.7 % of 4,886; steelhead rearing at
  8.49 %, 17.3 % of 498; coho and grayling rearing at 5.49 %, 28.1 % of 1,976 and 27.0 % of 148; bull trout spawning
  and westslope cutthroat rearing at 25 %, 1.7 % and 0.8 %. Leaving out the zeros moves none of these by more than
  1.4 points. Among crossings whose modelled gradient lies within one step of the key's ladder either side of its
  limit, 34 to 47 % flip (bull trout spawning, 18 % of 39). Against the Atlas line every key but grayling flips more
  often (chinook 17.5 %).

**What this is not.** No change to the gradient a rule reads, and no second yardstick: a crossing has one reading, so
unlike #121 there is no measure of how well two readings at one place agree. The nearby FDIS sites stand in for one,
on 378 crossings.

## Caveats

- **Where the slope is taken.** Either side of the road, over a length nobody recorded, so a crossing's slope can sit
  on a different stretch from the segment it is compared with. Both sides are compared; they agree almost equally.
- **The road.** A culvert and its fill lie in the Atlas line's profile; the crew is told to measure away from the
  right-of-way only at a lake, wetland or river confluence. The comparison cannot separate fill from the stretch beyond
  it.
- **Placement.** The crossings are placed by link 0.78.2's own match, reproduced in the script because link keeps no
  PSCIS placement in its output (link#529). The reproduction is exact where link's output can be checked: every one
  of link's 10,121 PSCIS barrier rows has a crossing placed here within 1 m on the same blue line, and the 11,492
  crossings in leftover working tables of an unrecorded link run sit on the same line within 1 m. Of the 10,000
  crossings placed in link's groups (with or without a slope) that PSCIS calls a barrier or potential barrier, 80 sit
  at none of link's barrier rows: link's barrier set is
  its own reading of PSCIS's status, not PSCIS's status, and this check did not look at why those 80 differ. "Confirmed" (86.8 % of
  10,919 placed with a slope, over the 70 % set before the run) is mostly that agreement, so it says the crossing is
  where link put it, not that link chose the right stream. The independent test is the stream name, where one can be
  compared: names match at 1,148 of the 1,719 placed crossings with a kept slope (66.8 %) whose PSCIS name is not blank, a tributary or
  unnamed and whose picked line has a name; the test is link's, which normalises only "CR.". link 0.92.0 changed
  its snap (link#478); the script refuses any link but the published build's.
- **The population.** 13,097 of 19,905 assessments carry a slope; 69 negatives (entry errors) are dropped and 936
  zeros kept; 10,919 of the 13,028 kept are placed in the 241 groups link built, 10,911 on a full segment, 10,583 on the stream branch (the
  tuning's edge types on both sides, no river, lake, wetland or manmade polygon; FDIS's fished-area filter does not
  apply).

## Specification

`data-raw/pscis_gradient_check.R` (`PGSERVICE=<entry>`, on the database's host), log
`scripts/logs/habitat/20261129_pscis_gradient_check.txt`; the per-crossing table stays in the ignored
`data/pscis_gradient/` (PSCIS is an "Access Only" layer, `inst/NOTICE.md`).

- **Placement.** link 0.78.2's `.lnk_pipeline_pscis_build()`: `link::lnk_points_snap()`, five candidates within 150 m;
  link's name and width/order scores and modelled-crossing distance; one PSCIS per modelled crossing and one modelled
  crossing per PSCIS per stream; `fresh::frs_candidates_pick()` with link's filter and order; per group, 5 m clusters
  and one crossing per position; the `pscis_modelledcrossings_streams_xref` overrides (3,657 rows; 2,974 crossings
  placed by them). Run once province-wide with every per-group step partitioned by group.
- **Segments.** `knw_link_place()` on `fresh_default` gives the segment at or above; where a segment starts from 1 m
  below to 5 m above the crossing (on this run all but 64 crossings, every one within 1 m) the segment ending there
  is the one below (none at 25, at a line's mouth). Each side's
  published gradient is its minimal parent's (`knw_parent_read()`); a direct placement on `fresh_default_minimal`
  differs from the parent above at 70. The Atlas line is the picked line's `gradient`.
- **Statistics.** `knw_gradient_agree()` and `knw_gradient_flips()` (#121's), slope ÷ 100; log and ratio statistics
  over pairs both above 0 (908 of 10,583 are not, against the parent above). Distance above a river: `knw_link_walks()`
  on `pick` at 1 and 3 m³/s, every walk already in the walk cache. Flips: each gradient limit in `data/thresholds.csv`
  over its key's groups (`data/thresholds_groups.csv`) and the key's ladder (its tune table's `grad_max`), access read
  on the segment below (`access_<sp> > 0`).
- **Builds held.** Both schemas' runs checked by `knw_build_record()`; the flow load is the one the published grades
  name; link 0.78.1 (the same PSCIS code as 0.78.2), fresh 0.57.0.

## Stream inventory sample sites

**What was asked.** How closely does the published gradient follow the channel slope inventory crews measured at
sample sites, at the sites that are not FDIS electrofishing visits? #121 compared FDIS electrofishing sites. The Province's Stream Inventory
Sample Sites layer (`WHSE_FISH.FISS_STREAM_SAMPLE_SITES_SP`, read 2026-12-02) holds the site cards from three
inventory databases (FDIS, FHIIP and RAB), most of them surveyed between 1995 and 2005, and two thirds of them are not
FDIS electrofishing visits.

**What a sample site's gradient is.** The same site card as FDIS's: "The slope, or rate of vertical drop per unit of
length, of the channel bed", measured "at a minimum of two sites along the sample site over as long a distance as
possible" and recorded to the nearest 0.5 % (RISC 2008, *Site Card Field Guide*, pp. 13–14;
`ministryofenvironment2008Reconnaissance1`). The layer carries no method code. The site's coordinates are taken "at
the downstream end of the site" (p. 8), and the site runs upstream from there for its surveyed length, at least 100 m
on a stream under 10 m wide. So each site is compared with the segment its downstream end starts in. A site reading
and a segment gradient are different quantities: the crew reads a stretch of a hundred metres or so, and the model
averages the Freshwater Atlas over the whole segment, so a riffle or a step moves one and not the other.

**How it was judged.** Each site was placed on the stream network as FDIS's visits are (#91): the nearest stream, and
the stream its 1:50,000 watershed code names where one lies within reach. Its gradient was then set against link's
published gradient (the full-network segment read through its minimal parent's), the full segment's own and the whole
Atlas line's, with #121's statistics. A rank correlation of 1 would mean the model orders sites exactly as the crews
do, and 0 that it orders them no better than chance. A flip is a site on the other side of a published limit on the
ground from where the model puts it. The main comparison is the 24,216 dated sites on the tuning's stream branch that
are not FDIS visits (no FDIS visit on the same date within 100 m). Sites with no survey date (5,632) cannot be tested
against FDIS, so they are left out of it.

**The answer.** On those 24,216 sites, from 648 inventory projects, the published gradient ranks the crews' gradients
with a correlation of 0.668, and 0.687 on the 23,790 above 0. That is the level #121 found at FDIS sites and #235
at road crossings with a slope above 0. The 298 sites from the FISS submission workbooks (2001–2021) agree at 0.719,
but they come from 23 reports.

| field check (stream branch) | sites | rank r, all | rank r, above 0 | median abs. difference | model higher |
|---|---:|---:|---:|---:|---:|
| sample sites not FDIS electrofishing visits, published gradient | 24,216 | 0.668 | 0.687 | 2.5 points | 58 % |
| the same sites, full segment | 24,216 | 0.672 | 0.692 | 2.5 points | 56 % |
| the same sites, whole Atlas line | 24,216 | 0.645 | 0.666 | 2.7 points | 60 % |
| workbook sites, published gradient | 298 | 0.719 | | 2.9 points | 49 % |
| PSCIS crossings, published gradient (above) | 10,583 | 0.581 | 0.685 | 2.8 points | 62 % |

FDIS sites against the minimal network's own segments rank at 0.678 (#121's rerun, `minimal_network_tuning.md`).

### What it shows

- **The segment gradients beat the Atlas line; the full segment and the published reading are level.** Against the
  whole Atlas line the published reading ranks sites better (0.668 against 0.645) and its large errors are smaller
  (p90 12.0 against 14.0 points). The full segment's own gradient ranks a little better than its minimal parent's
  (0.672), with about the same median error.
- **Which reads steeper depends on which one the sites are sorted by.** Over all the sites the model reads a little
  steeper than the crew: higher at 58 %, and the crew's reading is 0.88 of the model's at the median. Sorted by the
  crew's gradient, the model reads higher at 73 % of sites above 0 up to 3 % and at 18 % of those above 30 %; sorted
  by the model's own, at 40 % and 84 %. Two readings that each carry their own error do that whichever one is
  sorted on, so neither ordering shows which reading flattens the steep ground.
- **Placement matters most.** Sites whose 1:50,000 code confirms the stream rank at 0.695, the others at 0.598;
  agreement falls from 0.697 within 25 m of the stream to 0.475 at 200 to 500 m. Where the site card's stream name
  names a stream and the picked line has a name, the two match at 4,494 of 4,541 sites, which rank at 0.708.
- **Length and position matter less.** Sites of 50 to 100 m rank lower (0.535) than those of 100 to 200 m (0.662)
  and longer (0.671); the 1,162 under 50 m rank at 0.655. Sites whose surveyed length runs past the top of their segment rank at 0.651,
  the rest at 0.676; sites that start a segment of their own, at 0.608 against 0.675. Within 250 m above a river of
  1 m³/s the published reading holds up (0.657) where the Atlas line drops (0.600). Stream order 3 ranks best
  (0.685), first-order streams at 0.630 and fifth-order at 0.560.
- **The recent sites rank lower.** The layer's 353 main sites from 2005 on, from 16 projects, rank at 0.507; those of
  1995 to 2005 at 0.648 to 0.694.
- **At the limits.** Over each species' groups, sites whose segment is accessible to it, the share on the other side
  of the published limit on the ground: chinook rearing at 9 %, 12.3 % of 3,492; bull trout rearing at 10.49 %,
  16.8 % of 9,982; steelhead rearing at 8.49 %, 13.2 % of 790; coho and grayling rearing at 5.49 %, 24.9 % of 3,168
  and 22.4 % of 661; bull trout spawning and westslope cutthroat rearing at 25 %, 3.4 % and 2.7 %. Among sites whose
  modelled gradient lies within one step of the key's ladder either side of its limit, 28 to 41 % flip (bull trout
  spawning, 20 % of 60). Against the Atlas line every key flips more often (chinook 16.2 %).
- **What the disagreements do to the classes.** A gradient puts a segment in one of three classes for a species:
  habitat (at or under the stage's limit), accessible only (over it, under the species' access gradient), or at or
  over the access gradient, the boundary at which link blocks a species. Read on the sites whose segment the model calls accessible, with only the gradient part of
  each rule, the crew's reading moves a site into or out of habitat at 12 % (chinook) to 25 % (coho) of sites
  for rearing, 7 % for westslope cutthroat, whose 25 % limit lies above its 20 % access gradient, and at 22 % to 30 %
  for spawning on link's default limits (2.9 % for bull trout spawning, whose limit is its 25 % access gradient). The
  segments those sites sit on add up to 59 to 1,030 km per species and stage. The changes run both ways: for chinook
  rearing the model calls habitat at 566 sites the crew's reading puts over the limit and the reverse at 222, while
  for coho and grayling, at 5.49 %, the crew's reading finds more habitat than the model (736 against 531, 219
  against 114). On the access gradient the two readings differ at 8.5 % (bull trout) to 16.8 % (westslope cutthroat)
  of all sites in each species' groups, and which reading is more often the only one at or over it varies by species (only the
  model at 895 sites and only the crew at 898 for bull trout, 927 and 1,017 for chinook, 310 and 254 for grayling). Where only the model reads at or over the access
  gradient it blocks the segment at 96.9 % (westslope cutthroat) to 100 %; where only the crew does, the model lets
  fish in at 16 % (grayling) to 44 % (bull trout). One site over the access gradient is not a barrier, since link draws one where the stream's
  gradient over 100 m reaches an access class, so those sites are places to look, not access the model got wrong.
  Each count is a disagreement between two readings that each carry error, not a model error.

**What this is not.** No change to the gradient a rule reads. Where the layer and the FDIS export hold the same
survey (16,223 FDIS visits), they agree closely but not always exactly (rank 0.977, median difference 0, 90 % within
1.7 points), so that pair shows the two hold the same surveys, not that two readings agree. The workbook sites are
the same: the layer holds 289 of the 353 as sites with no survey date and the workbook's gradient.

### Caveats

- **The FDIS match is by place within 100 m, and some of the same surveys lie further apart.** 4,552 of the 24,216
  main sites have an FDIS visit on the same date 100 m to 1 km away. Over all the layer's dated unmatched sites, the
  nearest such visit carries the same gradient (within 0.5 points) at 36 %, against 75 % for the 100 m matches and
  17 % for a same-date visit 1 to 3 km away, so some are the same survey and more are the crew's other sites that
  day. Without the 4,552, the published gradient ranks the other 19,664 at 0.672, so the answer does not rest on
  them.
- **The workbook slice is small.** 298 sites from 23 reports, so its 0.719 rests on few crews.
- **Coordinates.** Each site is snapped from its GIS coordinates, which every row carries; the field coordinates some
  rows also carry are not used.
- **Projects.** The project count clusters FDIS and FHIIP sites by `SOURCE_REF`; the layer's 2,129 RAB sites in the
  main comparison carry none.

### Specification

`data-raw/sample_site_gradient_check.R` (`PGSERVICE=<entry>`, on the database's host), log
`scripts/logs/habitat/20261202_sample_site_gradient_check.txt`; the layer as read and the per-site table stay in the
ignored `data/sample_site_gradient/`. `data-raw/sample_site_class_check.R` reads that table (no database), log
`scripts/logs/habitat/20261202_sample_site_class_check.txt`.

- **Classes.** For each species with a tuned rearing key (BT, CH, CO, GR, ST, WCT), its rearing and spawning limits
  (published where tuned, else link's default) and its access gradient (`access_gradient_max` in link's
  `parameters_fresh.csv`, identical at the published build's link commit), at or over which a reading is over access,
  as link blocks a species at a gradient class at or over it; habitat ends below the access gradient. The main comparison's sites in groups where link modelled the species (`access_<sp>` not NA); the class
  table over those whose segment is accessible (`access_<sp>` > 0), the access table over all. Km is the length of the
  distinct full-network segments behind a count, not habitat km a rule would move.
- **The layer.** Read with bcdata, held to the WFS's own count (53,550 of 68,842 rows carry a gradient). One gradient
  below 0 and three above 100 dropped; 1,196 zeros kept. Survey years before 1950 or after the read (6) read as
  undated.
- **FDIS and the workbooks.** The same survey as an FDIS visit (`data/fdis/build/sites.rds`): the same date and within
  100 m, the nearest of the same-date visits (17,551 sites); the layer's survey ids do not join the export's keys.
  A same-date FDIS visit 100 m to 1 km away is logged beside it, and main is read without those sites too.
  The workbook sites (`data/<wsg>/fiss_sites_<wsg>_all.csv`, one row per `site_key`) are matched to the layer the same
  way or, where the layer site has no date, by the same gradient within 0.5 points.
- **Placement.** `scripts/0230-fdis-load.R`'s snap, copied: `fresh::frs_point_snap()` within 500 m, edge type 6010
  left out, nearest and hinted by `fwa_streams_20k_50k`; `knw_fdis_place()` at 200 m and 500 m, and
  `knw_fdis_quality()`'s drops (278 with no stream within 500 m, 789 beyond the limit, 1,036 whose code was checked and
  named no stream within reach). Workbook sites carry no code and are snapped to the nearest stream. 51,478 of 53,546
  layer sites placed (35,141 confirmed), 318 of 353 workbook sites; the group is the snapped line's.
- **Segments.** `knw_link_place()` on `fresh_default` (the segment starting from 1 m below to 5 m above the point, else
  the one containing it); its published gradient is its minimal parent's (`knw_parent_read()`, refused unless it names
  the published minimal run); a direct placement on `fresh_default_minimal` differs from the parent at 51 sites. Stream
  branch: the tuning's edge types, no river, lake, wetland or manmade polygon (44,592 of 51,679 on a segment).
- **Statistics.** `knw_gradient_agree()` and `knw_gradient_flips()` (#121's), gradient ÷ 100; a stratum or flip band
  under 30 pairs prints its count only. Distance above a river: `knw_link_walks()` on `pick` at 1 and 3 m³/s. Flips: each
  limit in `data/thresholds.csv` over its key's groups and ladder, access read on the site's segment.
- **Builds held.** Both schemas' runs checked by `knw_build_record()`; the flow load is the one the published grades
  name; link 0.78.1, fresh 0.56.0.
