# Field gradient: how link's segment gradient compares with slopes crews measured

**Verified:** 2026-11-29 · **Issues:** #235, #236 (this), #121 (the FDIS check), #70 (the gradient track); link's side
link#529 · **Produced by:** `data-raw/pscis_gradient_check.R`, log
`scripts/logs/habitat/20261129_pscis_gradient_check.txt`, on link's published builds (`fresh_default_minimal` run
`20261102_203300-60ab009d`, whose parent table the full build `fresh_default` run `20261103_163715-269b585a` carries)
and the Province's PSCIS assessments as read on 2026-11-29 (newest assessment 2025-11-12) · **Status:** the PSCIS
check is done; FISS workbook gradients (after #34) are the track's next member.

The gradient track checks the gradient every habitat rule reads against slopes measured in the field. Two field
checks exist: #121's, on FDIS electrofishing sites (`fdis_export.md`, "Measured vs modelled gradient", and
`minimal_network_tuning.md` for its rerun on the published network), and this one, on assessed road crossings.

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
correlation of 0.58. That figure is set mostly by the 772 crossings recorded at 0, which gather at bridges (366 of
747, against 4 % of culverts) and at crossings whose placement is not confirmed (537 of 1,365). On the 9,811 crossings with a slope above 0 the correlation
is 0.685, the level of FDIS sites against the minimal network's own segments (0.678, #121's rerun, which keeps the
sites recorded at 0). Where an FDIS site lies within 200 m of such a crossing on the same stream (347 crossings), the
FDIS gradient follows the model a little better than the crossing's slope does (0.71 against 0.64), and the two field
readings agree with each other less than either does with the model (0.50). The check agrees with #121 where #121 was
clear: the segment gradients beat the whole Atlas line's, the model pulls toward the middle, and near a limit it says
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
- **It pulls toward the middle.** The model reads higher than the crew at 96 % of crossings recorded at 0, 72 % of
  those above 0 up to 3 %, and 15 % of those above 30 %.
- **Zeros, not structures or stream size, move most strata.** Over all crossings, agreement looks lower at bridges
  (rank r 0.07), at unconfirmed crossings (0.03), on larger streams (0.58 on orders 1 and 2, 0.31 on order 5) and
  within 250 m above a river of 1 m³/s (0.48 against 0.63 beyond 2 km). The zeros' share moves the same way (3.9 %
  of culverts, 49.0 % of bridges; 5.9 % on order 1, 19.4 % on order 5). On slopes above 0, bridges rank as culverts
  do (0.68 and 0.69), unconfirmed crossings at 0.58 against 0.69, orders 1 to 4 at 0.62 to 0.69 with order 5 lower
  (0.49 on 141), and near a river 0.61 against 0.69. Why so many bridges carry a 0 the log cannot say.
- **Snap distance matters on its own.** On slopes above 0, agreement falls from 0.72 within 10 m to 0.53 at 50 to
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
