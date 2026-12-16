# Chinook rearing: does flow in a seasonal window size streams differently from MAD?

**Verified:** 2026-11-28, against the tracked tables in `data/tune/flow_window/` and the scripts below. Two steps
made the result: a count of the sampled visits a window reading moves (Phase 1, run 2026-11-18, its stop rule
committed at `d6eff92f` before any flip was counted), and a tuning of the rule on window flow (Phase 2, run
2026-11-22, its readings and verdict rule committed at `267fcd06` before any score was made) · **Issues:** #105,
#226, #42, #227 · **Produced by:**
- Phase 1: `data-raw/chinook_window_flow.R` (tables `data/tune/flow_window/ch_rear_{run,flips,flips_by_group,ratio_by_group}.csv`,
  log `scripts/logs/flow_window/20261118_chinook_window_flow.txt`).
- Phase 2: `data-raw/chinook_window_evidence.R` (ignored `data/fdis/derived_window/`, record
  `data/tune/flow_window/ch_rear_window_evidence_run.csv`) and `data-raw/chinook_window_tune.R` (tables
  `data/tune/flow_window/ch_rear_{readings,pairs,verdict,tune_run}.csv` and `<reading>/CH_rear_*.csv`); logs
  `scripts/logs/flow_window/20261122_chinook_window_*`.
- Window flow per segment: `data-raw/segment_window_flow.R` (ignored `data/flow_window/segment_windows.parquet`,
  log `scripts/logs/flow_window/20261118_segment_window_flow.txt`).

**Status:** done. No window reading beats MAD by the rule set beforehand, so the rule stays on MAD.

## Short answer

**The chinook rearing rule stays on MAD.** Tuned again with late-summer flow in MAD's place, it predicts where
chinook were caught no better on watershed groups it was not fitted to.

- **What the rule reads now.** A stream counts where it carries at least 0.75 m³/s of mean annual discharge (MAD)
  and is no steeper than 9 %; a smaller stream also counts if it passes the slope test and a river of at least
  3 m³/s MAD lies within 1 km downstream.
- **What was asked.** MAD is a year-round average, and a juvenile meets the flow of the months it is in the stream.
  Phase 1 asked whether reading August and September instead changes which sampled sites the rule takes in. It does:
  **6.2 % of the 4,858 scored visits, and 6.8 % of the 234 with chinook**, fall on the other side of the rule, past
  the 5 % set beforehand. Phase 2 asked whether that changed set predicts chinook better.
- **How it was judged.** The rule was tuned four times, each as the published rule was: on MAD (the control), on
  late-summer flow at the stream, on late-summer flow at the river downstream, and on both. Each tuning's
  recommended rule was scored on the same visits, in the same held-out groups, by held-out deviance (the score; lower
  is better). A window had to score lower than MAD by more than one SE of the difference, stay lower on at least
  three of four other splits of the groups, and stay lower with the lower Fraser left out.
- **What came back.** None does. Late-summer flow at the stream ties MAD, and late-summer flow at the river scores
  worse.

| reading | the rule its tuning recommends | score | less MAD's | SE | other splits lower | less MAD's, without the lower Fraser |
|---|---|---|---|---|---|---|
| MAD (control) | 0.75 m³/s, 9 %, river of 3 m³/s within 1 km | 1,222.2 | | | | |
| window at the stream | 0.75 m³/s of window flow, 9 %, river of 3 m³/s MAD within 1 km | 1,222.9 | +0.7 | 22.7 | 2 of 4 | −0.2 |
| window at the river | 1 m³/s, 5.49 %, river of 5 m³/s of window flow within 1 km | 1,271.6 | +49.5 | 43.8 | 0 of 4 | +53.9 |
| both | 0.75 m³/s of window flow, 5.49 %, river of 5 m³/s of window flow within 1 km | 1,262.2 | +40.1 | 41.2 | 0 of 4 | +45.2 |

The control gave the published run back rule for rule (run `20261103_0838`, link's minimal network). The caveats are
at the end; the largest is that the flows are 30-year means, so no dry year is in either reading.

## The windows and readings

MAD is a year-round average, but a juvenile meets the flow of the months it is in the stream and a spawner the
river's flow when it arrives. If late-summer flow as a share of MAD differs between regions, one MAD threshold
picks a different summer stream in each. Two fixed windows, province-wide:

- **rearing, 08-01 to 09-30**, read on the stream the visit is on (does it still hold water when juveniles are
  in it?);
- **spawning, 08-15 to 09-15**, read on the river downstream (is it large enough when spawners are in it?).

Each window's flow is the mean over its days of wet's monthly flow (`wet::wet_flow_window()`, `basis = "monthly"`)
on the source wet picks for the segment (`pick`), read on the segment the visit's MAD came from, its own or the
parent `knw_link_flow()` fell back to. Three readings of the rule are set against MAD: the stream test on rearing
window flow, the river exception on the river's spawning window flow, and both.

## Phase 1: how many visits does a window move?

The visits scored are chinook rearing's population (`.tune_population()` on the published evidence, 7,823 visits,
235 with chinook, 111 groups) less the groups where chinook were all caught or all missed (`.tune_modelled()`):
**4,858 visits, 234 with chinook, 45 groups**. The MAD reading must first give the published rule there (1,400
visits in, 197 with chinook), or the script stops.

**The stop rule**, set at the plan gate (Al, 2026-11-17) before any flip was counted and logged by the script's
commit check. A *flip* is a visit a window reading puts on the other side of the rule from MAD, either way, judged on
totals. Stop if, for every reading, fewer than 5 % of the visits and fewer than 5 % of the visits with chinook flip;
continue if any reading reaches 243 of the 4,858 or 12 of the 234.

**Matched thresholds.** Window flow is not on MAD's scale, so each threshold is scaled by the median ratio of window
flow to MAD: the rearing window is a median 0.59 of MAD at the scored visits and the spawning window a median 1.04
at the 997 rivers the walk found at 3 m³/s, so the thresholds become 0.44 m³/s for the stream and 3.11 m³/s for the
river. A window reading then differs from MAD's only where a stream's or river's seasonal share departs from the
typical one. The river reading is an approximation: the evidence keeps the nearest river at each rung of the walk's
ladder (1, 3, 5, 10, 20, 30 and 50 m³/s of MAD), so a river under 1 m³/s or between two rungs is not seen.

**The checks held:** the rebuilt population matched, the flow load was the grade record's (wet's build of
2026-10-24), and MAD read again on each visit's segment equalled the evidence's.

| reading | visits in | visits that move | moved in | moved out | share | chinook visits that move | share |
|---|---|---|---|---|---|---|---|
| stream (rearing window) | 1,324 | 194 | 59 | 135 | 4.0 % | 9 | 3.8 % |
| river (spawning window) | 1,302 | 102 | 2 | 100 | 2.1 % | 7 | 3.0 % |
| both | 1,220 | 300 | 60 | 240 | 6.2 % | 16 | 6.8 % |

"Both" reaches 5 % of visits and of chinook visits, so by the rule Phase 2 went ahead.

- **Where they move.** The lower Fraser (LFRA, 646 visits) holds 119 of the stream reading's 194 flips and 138 of the
  300 in "both": its streams hold a median 0.18 of MAD in August and September, a third of the typical share. The
  other 162 spread over 30 groups (none over 21), and the 16 chinook visits over 11 groups. The rearing-window share
  runs from 0.11 (NARC) to 1.78 (LISR) by group, under 0.5 in 14 of the 45 groups
  (`data/tune/flow_window/ch_rear_ratio_by_group.csv`).
- **The river reading barely gains.** Two visits move in and 100 out, because a visit moves in only through a river
  between the walk's 1 and 3 m³/s rungs whose September share is well above the typical one.
- **The monthly basis holds.** wet's published parts (build 2026-11-15) read for the same rivers gave the same
  102 flips on the monthly basis and 106 (2.2 %) on the daily basis.

## Phase 2: tuning on window flow

Phase 2 tunes the rule again with window flow in MAD's place and sets each held-out score beside MAD's.

### The four readings

| reading | the stream's size | the river downstream is found by |
|---|---|---|
| control | MAD | MAD |
| stream | flow in the rearing window, 08-01 to 09-30 | MAD |
| river | MAD | flow in the spawning window, 08-15 to 09-15 |
| both | flow in the rearing window | flow in the spawning window |

- **Each reading is tuned as the published rule was:** the same grid, the same five folds of watershed groups (seed
  54), the same one-SE region and pick, with the bootstrap, the nested selection and four more fold seeds (55 to
  58). Nothing is scaled: each reading finds its own thresholds on its own scale.
- **The river is found by a walk on window flow**, downstream to the first segment whose spawning-window flow reaches
  each size, by the published walk's path and bank rules, so a river under 1 m³/s of MAD is no longer missed.
- **All four score the same visits** (4,858, 234 with chinook, 45 groups): the window flow is read on the segment
  MAD came from, so a reading changes which side of a rule a visit falls on, never which visits are scored.
- **The control must give the published table back** (every rule's held-out score, the pick and the region of run
  `20261103_0838`), or the scoring stops.

### The verdict rule

Set at the plan gate (Al, 2026-11-21) and made exact here before any score was made. The scoring script refuses to
run unless this file is committed, and logs the commit it read.

A reading's **rule** is the one its tuning recommends (the tuning's `recommended` rule, the fewest-departures pick
inside the one-SE region). The **difference** between a window reading and the control is the window rule's held-out
deviance less the control rule's, summed over the same 45 groups on the same folds; lower deviance is better, so a
negative difference favours the window. Its **SE** is the scorer's: the standard deviation of the 45 groups'
differences times the square root of 45.

A window reading **beats MAD** only if all three hold:

1. **On the main folds (seed 54)** the difference is negative and larger than one SE.
2. **On the four other fold seeds (55 to 58)**, with the same two rules scored on each seed's folds, the difference is
   negative on at least three.
3. **Without the lower Fraser (LFRA)**, the group that held 138 of Phase 1's 300 moved visits: both readings are
   tuned again on the visits outside LFRA (seed 54), and the window rule's deviance is still the lower.

If more than one window reading beats MAD, each is reported, the one with the lowest held-out deviance on seed 54
first.

**What the verdict decides.** Only which follow-ups are filed. If a window beats MAD: windows that move by group
with timing, link reading a window flow, and the window column in the evidence build. If none does: the rule stays
on MAD, and `research/chinook_stream_size.md` and the methodology article's limits say so. Nothing is graded,
compared or published either way; each waits on Al's word.

**Every check is reported whatever the verdict**, each with the way it points: each reading's best and recommended
rule and their held-out deviance, the size of its region, the rule each nested fold picked and its held-out deviance,
the rule each other seed picked (the exact rule, and each of its parts), the bootstrap's share for the exact rule and
for each part, and the curve's held-out deviance.

### What came back

**The checks held.** The evidence is the published run's with one column and the window walk's rows added, and the
published values read back unchanged. Every one of the 4,532,843 picked segments carries the window's months on one
source. The window share of MAD at the scored visits is Phase 1's. The control gave back all 6,149 rules' held-out
deviance, its pick, recommended rule and region, with the same nested selection, seeds and bootstrap share. All four
readings scored the same 4,858 visits in the same folds.

**The verdict.** No window reading beats MAD. By condition:

| reading | 1. lower than MAD by more than one SE, seed 54 | 2. lower on three of seeds 55 to 58 | 3. lower without LFRA | beats MAD |
|---|---|---|---|---|
| stream | no: +0.7, SE 22.7 | no: +4.6, +5.3, −3.8, −4.0 | yes: −0.2 (SE 23.9) | no |
| river | no: +49.5, SE 43.8 | no: +59.0, +49.1, +60.7, +45.7 | no: +53.9 (SE 46.5) | no |
| both | no: +40.1, SE 41.2 | no: +46.2, +34.5, +44.6, +29.0 | no: +45.2 (SE 44.3) | no |

**Every check, and the way it points.** Each value is the window reading's less the control's unless it says
otherwise; held-out deviance throughout, lower is better.

| check | control | stream | river | both | points to |
|---|---|---|---|---|---|
| recommended rule's score | 1,222.2 | +0.7 | +49.5 | +40.1 | neither for stream; MAD for river and both |
| the same, without LFRA | 1,132.5 | −0.2 | +53.9 | +45.2 | neither for stream; MAD for river and both |
| best rule's score | 1,222.2 | +0.7 | +6.3 | +5.1 | MAD, narrowly, for all three |
| rules in the one-SE region, of 6,149 | 102 | 56 | 130 | 122 | a narrower choice for stream; a wider one for river and both |
| nested selection (the choosing, scored on the fold it did not see) | 1,322.7 | −40.1 | −8.8 | −36.8 | the window, for all three |
| nested folds that pick the recommended rule, of 5 | 2 | 3 | 3 | 4 | the window, for all three |
| nested folds that pick its size, of 5 | 2 | 5 | 3 | 5 | the window, for all three, most for stream and both |
| other seeds that recommend the same rule, of 4 | 4 | 4 | 0 | 4 | neither for stream and both; MAD for river |
| bootstrap share on the recommended rule | 0.095 | 0.190 | 0.140 | 0.235 | the window, for all three |
| bootstrap share on its size | 0.335 | 0.535 | 0.295 | 0.645 | the window for stream and both; MAD for river |
| bootstrap share on its gradient | 0.440 | 0.490 | 0.320 | 0.410 | the window for stream; MAD for river and both |
| bootstrap share on its exception | 0.445 | 0.510 | 0.310 | 0.325 | the window for stream; MAD for river and both |
| the curve's score, on the same 4,855 visits | 1,167.6 | −21.7 | +12.1 | +8.5 | the window for stream; MAD for river and both |
| the curve's score, without LFRA (4,209 visits) | 1,063.5 | +12.8 | +27.2 | +38.1 | MAD, for all three |

Only the first two rows carry an SE; the others say which way a check points, not that it is beyond chance.

- **The window at the stream changes little.** Its tuning recommends MAD's numbers read on window flow, and the two
  rules score the same (0.7 apart, SE 22.7, split two against two on the other seeds). They are not the same
  streams: a stream holds a median 0.59 of its MAD in the window, so 0.75 m³/s of window flow is a larger stream, and
  the window rule takes in 1,211 visits (189 with chinook) where MAD's takes 1,400 (197).
- **It does choose its size more steadily.** Every nested fold and 54 % of bootstrap redraws choose 0.75 m³/s on
  window flow, against two folds and 34 % on MAD, and the region holds 56 rules against 102. That is the choosing,
  not the rule: a tuning on window flow would wander less, not predict better.
- **Its gain in the curve is the lower Fraser's.** With all groups the curve scores 21.7 lower; with LFRA left out it
  scores 12.8 higher.
- **The window at the river is worse.** Its tuning moves to a larger size, a lower slope limit and a larger river,
  and that rule scores 49.5 higher than MAD's and higher on every other seed; "both" is 40.1 higher. Part of that is
  where the pick lands: the region is wide (130 and 122 rules), and the recommended rule sits 43.2 and 34.9 behind
  that reading's own best. On best rules the four readings are within 6.3 of each other, and MAD's is the lowest.
- **The exact walk barely differs from Phase 1's approximation.** At the matched threshold it puts a river within 1
  km of 980 scored visits where the ladder reading had 969, none of the 11 extra with chinook.

By the rule, nothing is filed for link, for the evidence build, or for windows that move by group.

## Window flow on every segment

`data-raw/segment_window_flow.R` reads every complete window of `data/life_history_timing.csv` onto every FWA segment
of its group, from wet's published build of 2026-11-15: both of wet's sources, on the daily basis (the mean of the
window's own days of the year) with the monthly basis beside it. It writes 2,020,158 rows to ignored
`data/flow_window/segment_windows.parquet` for four groups (BULK 30,037 segments with flow, MORR 22,218, UFRA 30,522,
COTR 20,480) and 41 windows. The BULK coho migration has no end (#31) and is skipped. There is no `pick` column,
because wet's readers return none (NewGraphEnvironment/wet#177), and no 7-day minimum, because wet publishes mean days,
not each year's days; the 7-day minimum and dry years are at gauges in `window_low_flow.md` (#227).

**How far the monthly basis sits from the daily one.** Over every row it is within 5 % on 75 %. For the chinook
windows, the median and 90th-percentile gap over segments and both sources are:

| group | stage | window | median gap | 90th percentile | segments whose two sources differ more than twofold |
|---|---|---|---|---|---|
| BULK | migration | 05-01 to 08-01 | 0.1 % | 0.2 % | 16.5 % |
| BULK | spawning | 08-01 to 09-15 | 1.7 % | 3.8 % | 53.6 % |
| BULK | fry migration | 07-15 to 09-07 | 10.4 % | 28.2 % | 48.5 % |
| MORR | emergence | 03-15 to 04-15 | 27.8 % | 135.2 % | 50.1 % |
| MORR | spawning | 09-01 to 10-07 | 1.3 % | 6.8 % | 46.2 % |
| UFRA | migration | 04-01 to 08-10 | 1.6 % | 2.2 % | 12.7 % |
| UFRA | spawning | 08-11 to 09-05 | 7.0 % | 16.8 % | 35.5 % |
| COTR | migration | 04-01 to 08-09 | 0.2 % | 0.7 % | 35.2 % |
| COTR | spawning | 08-10 to 09-06 | 6.4 % | 14.5 % | 86.7 % |

The monthly basis holds for windows of whole months. It drifts for short windows that cut a month where flow is moving
fast: spring emergence on the freshet's rise, and fry migration and the interior spawning windows on the late-summer
fall. The two sources disagree more than the bases do: on spawning windows a third to almost nine-tenths of segments
differ more than twofold between wet's balance and PCIC's routed flow, so a window flow on one source alone says
little about a small stream.

## Caveats

- **Both flow sources are 30-year means.** No dry year is in them, so the comparison is a normal late summer against a
  normal year. How low flow gets in a window, and how far a dry year falls below the normal, these means cannot
  answer; `window_low_flow.md` (#227) measures both at gauges. The monthly basis is weakest on small basins (`research/chinook_stream_size.md`,
  `research/modelled_discharge.md`).
- **Late summer is where one source reads high.** At wet's calibration gauges routed PCIC reads 17 % high in July
  and August and its balance within 6 % (NewGraphEnvironment/wet#6); a window flow mixes the two by each segment's
  pick, as MAD does, but MAD averages that error over the year.
- **The windows are fixed province-wide.** Stock timing differs by a month between neighbouring groups (BULK and
  MORR); windows that move by group were not scored.
- **The grid's size steps were laid out for MAD** (0.1 to 1 m³/s). On window flow the tuning chose 0.75, one step
  under the top, so the ladder did not bind; the size that matches 0.75 m³/s of MAD by the median share, 0.44, lies
  between two steps.
- **The verdict compares recommended rules**, as set beforehand. Where a region is wide the recommended rule is far
  from the best one, which is what happened at the river.
- **The change is small and one group's.** The lower Fraser holds 138 of the 300 visits that moved and the stream
  reading's gain in the curve, and only 16 chinook visits moved: a difference that small was always going to be hard to score.
- **Four visits carry a MAD from before a tie was settled.** The published evidence was built before a segment with
  two equally near parents took the lower id's flow (#161); 4 of the 45,529 visits hold the other parent's, all on
  river-polygon lines, none scored.
- **One of the 45,529 visits has a MAD and no flow in the window.** A rule's size test fails it; the curve fits the
  same 4,855 of the 4,858 scored visits under every reading.

Nothing was graded, compared or published, and none of it would be without Al's word.
