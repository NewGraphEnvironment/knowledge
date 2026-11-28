# Rainbow trout rearing rule tuned on the province-wide run

**Verified:** 2026-11-28, against the tracked records of run `20261024` (first tuned 2026-10-17, #57; regraded
2026-10-19, #65; retuned, graded and compared on 2026-10-24 on the evidence rebuilt on wet's 2026-10-19 flows, with the
walk ending at the river's bank, the gradient ladder to 30 % and the curve's prior on its data-set and era terms, #73) ·
**Issues:** #57, #65, #73 (#83, the scorer's fit without a dense column per group, made the rainbow rerun possible);
link's own RB calibration is NewGraphEnvironment/link#343 · **Produced by:** `scripts/0310` (ledger
`scripts/logs/habitat/20261022_evidence_build_ledger.csv`), `scripts/0320` (`data/tune/RB_rear_*`, log
`scripts/logs/habitat/20261024_tune_run.txt`), `scripts/0330` (`data/compare/RB_rear_*`, log
`scripts/logs/habitat/20261024_compare.txt`), `data/literature_evidence.csv` and `data/ip_model_registry.csv` (rows
cited), and the visit tables in `data/fdis/derived/` · **Status:** retired. link does not model rainbow trout on its
published builds (its access column is empty on every segment since the 2026-11-03 build, #145), so no rule for it can
be graded or applied: `data/thresholds.csv` carries `RB_rear_v1` as `not_modelled`, with no values, and the promotion
of run `20261104_0543` replaced this rule. This file records what the last tuning found; its tables and comparison are
in git history and the bucket's archive. The method and the cross-species table are `habitat_thresholds_tuned.md`.

## In plain words

**What link did.** `default` calls a stream segment rainbow rearing habitat when it is at least 1.5 m wide and no
steeper than 8.49 %. **What was asked.** Of 7,740 versions of that test on a ladder of width floors, flow floors,
gradient limits and an allowance for a river close downstream, which best predicts where rainbow were caught in
watershed groups held out of the fit? **How it was judged.** By *held-out deviance*, how badly the fitted model
predicts catches at visits in groups it never saw (lower is better), with the model that uses no rule at all as the
floor to beat. **What was chosen.** A channel width of at least 3 m and a gradient limit of 30 %, the top of the
ladder, with no near-river exception: it asks more of the width and much less of the gradient. **Why.** The visits
`default` admits and the tuned rule refuses (1.5 to 3 m wide, 8.49 % or less: 2,173) caught rainbow on 24.6 %, and the
visits the tuned rule admits and `default` refuses (3 m or wider, 8.49 to 30 %: 1,106) on 37.1 %, against 27.1 % over
all 12,959 modelled visits.

| | `default` | tuned rule |
|---|---|---|
| rule | width ≥ 1.5 m, gradient ≤ 8.49 % | width ≥ 3 m, gradient ≤ 30 %, no exception |
| held-out deviance (no rule: 12,617.4) | 11,954.8 | 11,651.9 |
| rainbow caught on the visits it admits, against the rest | 36.3 % against 15.9 % | 40.6 % against 15.2 % |
| km of rearing on link's 210 groups (free pass on through-wetland lines, door) | 219,156 | 194,307, 180,951 |
| FDIS visits on its segments, against accessible segments outside (door) | 33.7 % against 15.2 % | 35.0 % against 16.4 % |
| bcfishobs records, outside lift (door) | 2.34 | 3.03 |

The pick is the best rule the grid holds, but its gradient sits at the ladder's end, so the data say that a limit below
about 20 % costs and do not say where the limit is. It is what the grid recommends, not a claim that rainbow rear to
30 %.

## What to expect of juvenile rainbow

Juvenile rainbow rear in small streams up to mid-size rivers and tolerate a wide gradient range. The one
intrinsic-potential model the registry holds for rainbow is Porter et al. (2008) for the Thompson ecological drainage unit
(`data/ip_model_registry.csv` row 80), a CART tree grown on FDIS catch per unit effort and applied to modelled bankfull
width. Its top class is a gradient of 0.85 to 7.4 % with a bankfull width of 2.05 to 8.05 m
(`data/literature_evidence.csv` rows 476, 477); at or above 7.4 % the class is medium whatever the width, so the model
sets no gradient limit (row 478). Its authors call the classes not statistically significant, the tree's
cross-validation rejected every split, and it is not validated against fish it was not fitted to (`validation = none`).

Flow needs bound nothing in the grid, because they ask what a stream needs, not how large a stream must be to hold
fish: Raleigh et al. (1984) rate a base flow (the lowest flows of late summer to winter) under 25 % of the average annual daily flow poor, 25 to 50 % fair and 50 % or more
excellent for trout (rows 1039, 1040; Ford et al. 1995 print the excellent class as 55 %, row 961, which the original does not); Hatfield
et al. (2002) set juvenile rainbow rearing at 20 % of the mean annual discharge on the Nechako River and Sinmax Creek
(rows 975, 980); the Blackwater instream flow study recommends a minimum monthly flow of 0.130 m³/s for juveniles in
Middle Davidson Creek and finds 0.268 m³/s gives the most habitat (rows 987, 986); and Hatfield & Bruce (2000) regress the flow giving the most habitat on the
mean annual flow (rows 1018, 1019). The expectation is a width floor at the low end of Porter's window or below it (about 2 m,
though theirs is a modelled bankfull width and link's a channel width) and no tight gradient limit; `default`'s 1.5 m is at the low end on width and tighter than Porter's tree on
gradient. The sources fix neither, so the grid has to.

## Evidence

13,578 stream-branch electrofishing visits (3,514 with rainbow) in 160 groups in link's RB range with no natural
barrier downstream; 12,959 of them (3,513 with RB), in the 129 groups where rainbow were both caught and missed, are
modelled, the largest population of any key. Rainbow were caught on 27.1 % of them. Half the modelled visits are on
streams under 0.07 m³/s of modelled flow. Detection climbs with width (10.3 % under 1.5 m, 23.7 % at 2 to 3 m, 38.0 %
at 4 to 6 m, 46.1 % at 10 m or more) and falls gently with gradient, with no step (31.0 % at 3 % or less, 21.6 % at
8.49 to 12 %, 11.1 % above 30 %). These raw rates mix width and gradient (steep streams are small), so the tuning,
which holds data set, era and group fixed, is what separates them.

**The export does not separate resident rainbow from juvenile steelhead.** Porter et al. say so for the same records
(row 475, note; row 80, note). Among the modelled visits inside link's steelhead range with no natural barrier to steelhead downstream (4,726 visits in 56 groups),
rainbow were caught on 1,185 and steelhead on 78, and no visit caught both; across all the export's visits rainbow were
recorded on 9,458 and steelhead on 254, both on 3. That is consistent with one fish recorded under one name per visit,
mostly the rainbow code, and does not show which fish were migratory. The rule is therefore for juvenile *O. mykiss* as
the export records them, resident and anadromous together, and it separates inside steelhead range as it does outside
(caught on 39.3 % of the visits it admits and 11.0 % of the rest inside, 41.5 % and 17.5 % outside).
`steelhead_rearing_tuned.md` is tuned on the 82 detections the export calls steelhead, a thinner record of the same
fish.

## The recommended rule: width ≥ 3 m, gradient ≤ 30 %, no exception

The best rule in the grid is this rule, so the pick, the recommendation and the 1.96 SE pick on the width start are the
one rule. It is 302.9 deviance ahead of `default` (SE 104.8, 2.89 SEs); it admits 6,055 visits and rainbow were caught
on 2,461 (40.6 %), against 1,052 of 6,904 (15.2 %) outside it.

**The region** (every rule within one SE of the best) holds 14 rules, width 3 m in 11, 4 m in one and 2 m in two, at a
gradient limit of 20 or 30 %, 13 of them with a near-river exception. None is a MAD rule and none is within one
departure of `default`. **`default` is outside it**, as is link's `default_tuned` floor (MAD ≥ 0.019 m³/s at 8.49 %:
281.5 behind, SE 116.6) and `default`'s width floor written as flow (262.0, SE 116.6). The 1.96 SE reading holds 463
rules and `default` is still outside it; from the flow start its pick is MAD ≥ 0.021 m³/s, gradient ≤ 11 %, no
exception, so at that bar the size test cannot be told from `default`'s MAD floors, and the gradient limit still
separates.

**The checks, each with its direction:**
- *Nested selection*: all five folds choose this exact rule; it beats `default` on four folds (by 48.3 to 92.7) and
  loses on the fifth by 4.0. For the rule.
- *Four more fold seeds*: all four recommend this exact rule, it is in the region on all four and `default` is outside
  on all four. For.
- *Group bootstrap* (200 resamples): width as the size variable in 98.0 %, a 3 m floor in 70.5 %, a 30 % gradient limit
  in 76.5 %, no exception in 88 %, the exact rule in 62 %. For the width, the 3 m floor and the high limit; the
  exception is the part the resamples spread over.
- *Profiles*: a width floor of 2 m is +81.5 behind the best (SE 75.4), 1.5 m +192.4, 1 m +353.3; gradient limits of
  20 % +10.5, 11 % +108.5, 8.49 % +193.6, 5.49 % +309.4. For a width floor between 2 and 4 m (4 m is +80.2 behind, SE 94.2) and against any limit
  under about 20 %.
- *The ladder's edge.* The best gradient limit is the top rung, so nothing shows that a limit above 30 % would not do
  as well; 261 of the 12,959 visits (2.0 %) are steeper. Against reading 30 % as a placed limit.
- *The joint curve* (width × distance to a 10 m³/s river, gradient) scores 9,409.8 held-out, 906.1 below no rule on
  the curve's own 10,047 visits: the largest gap of any key. Against a cut being all the structure there is.
- *The earlier pick moved.* #57 chose width ≥ 3 m, gradient ≤ 9 % on a ladder that ended at 9 %; the same rule is 185.1
  behind the best on this one (2.2 SEs). The longer ladder and the rebuilt evidence and prior are both candidate
  causes, and the rule's stability on the new run is the better reason to trust it.

## What it is not

- **Not a gradient limit of 30 %.** The ladder ends there. The visits above 20 % are 735 (5.7 %) and rainbow were
  caught on 14.8 % of them; the curve's gradient term peaks near 3.9 % and shows no drop toward a limit. The evidence
  supports only that a limit of 8.49 % refuses streams that still catch rainbow: the 1,106 visits at 3 m or wider and
  8.49 to 30 % caught them on 37.1 %, against 41.4 % at 8.49 % or less.
- **Not a statement that streams under 3 m are poor rainbow habitat.** The 3,983 measured visits under 3 m caught
  rainbow on 18.9 %, and the curve rises smoothly with width; the 3 m cut is where a yes-or-no test best separates
  held-out detection.
- **Not a rule for streams of unmeasured width.** fwapg models a width only where `stream_order > 1`, so 2,911
  modelled visits (22.5 %, rainbow on 10.1 %) have none and fail any width rule; `default` misses them too, and a flow rule would see them.
- **Not a steelhead rule, and not a resident-only rule** (Evidence, above). It is a rate per standard electrofishing
  visit, not capacity or density.

## The grade and what the rule changed on link's segments

**Grade** (`knowledge/habitat_grade/v1`, 2026-10-24): the curve's predicted rate at a segment's own distance to a
10 m³/s river, over the rate at the 95th percentile of accessible stream-branch segments, capped at 1 and read in
fifths. It ranks where an electrofishing visit is more likely to catch rainbow, not a density, and is given because the
curve earns it (9,409.8 held-out against 10,315.9 for no rule on its own visits). Of 2,350,883 accessible segments,
1,221,351 were graded: **of the 509,975 accessible km only 277,539 (54 %) are graded**. The 232,436 km left out are 1,127,940 segments with no width (99.9 % of them first order) and 1,592 with a width but no predicted rate (the cause was not traced), so the width rule's blind spot is a hole in the grade that a rule on
flow would not leave.

**Comparison** (`scripts/0330`): `default` regenerated through fresh's predicate, the user-habitat overlay and
connectivity on link's 210 RB groups (`configs/default` at `102762da`), gated on `streams_access`, against the tuned
rule under two structures for through-wetland lines:

| structure | tuned km | change | lost | gained | of the gain, through-wetland lines | graded km, `default` → tuned |
|---|---|---|---|---|---|---|
| free pass on through-wetland lines (as the rule was scored) | 194,307 | −11.3 % | 45,037 | 20,189 | 8,603 | 99,441 → 93,416 |
| door on through-wetland lines (link's `stream`) | 180,951 | −17.4 % | 49,797 | 11,593 | 7 | 99,441 → 92,150 |

`default` draws 219,156 km. Under the door, 44,368 km are lost to the width floor (streams 1.5 to 3 m wide) and 5,429 km are through-wetland lines that pass `default`'s door and fail the tuned one; 11,402 km are gained between the two gradient maxima, 184 km on the river-polygon branch or mixed, and 7 km through-wetland. Across groups the change runs from −41.4 % to +33.2 %, median −14.8 %.
FDIS detection on the rule's segments against accessible segments outside: `default` 33.7 % against 15.2 %, the tuned
rule 34.4 % against 16.5 % with the free pass and 35.0 % against 16.4 % with the door; on bcfishobs records, the lift
over `default` is 0.696 (0.651 to 0.732). **The two structures cannot be told apart by either check**, so the
structure is link's call, and `door` is what link#364 chose.

**link's stored flags.** The regenerated `default` differs from link's stored RB rearing flags on 55,242 km, more than
for any other key (the next, bull trout rearing, 9,243), because link's two access columns disagree most for RB
(`data/fdis/derived/access_check.csv`: 481,275 habitat-accessible segments with `streams_access` blocking, 102,578 km
of rearing). In 23 of the 210 groups every segment has `access_rb = 0`, so they carry no grade, and 25 groups draw no
km under either rule. The grade is gated on `streams_access` (NewGraphEnvironment/link#349).
