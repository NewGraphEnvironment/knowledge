# Stream size where Chinook are caught: CH detection by MAD, and small streams near large rivers

**Verified:** 2026-12-18 · **Issues:** #52 (this), #432 (re-verified); beside #42 (flow in stage windows) and #226
(the rule tuned on late-summer flow: no better than MAD); uses #18 (FDIS export), #28's design
(`habitat_weights.md`) and wet's flow (`modelled_discharge.md`); followed by #54's tune · **Produced by:**
- `scripts/0294-ch-mad-build.R` as it stood on 2026-10-15, with `scripts/sql/ch_dist_large.sql`: visits, flow,
  distance and flags; ledger `scripts/logs/habitat/20261015_ch_mad_build_ledger.csv`. The table is that build less the
  repeated-survey copies 0230 drops (#35, `scripts/logs/habitat/20261017_fdis_repeat_filter.txt`), 21,325 visits,
  published as `knowledge/fdis/v2/ch_mad_visits.parquet`. #57 has since rewritten 0294 to select chinook's rows from
  the evidence build (`scripts/0310`); 0295 was not run on what it writes now;
- `scripts/0295-ch-mad-use.R`: `data/ch_mad_use.csv`, with log `scripts/logs/habitat/20261017_ch_mad_use.txt`;
- plan review, review rounds and their disposition: `planning/archive/2026-10-issue-52-chinook-stream-size/`.

**Status:** measured on the frozen v2 build, not rerun on the published evidence. link's bounds, under "What it means
for link's CH bounds", are as of link 0.112.2 (2026-12-17). The tuned chinook rearing rule that followed is in link's
`default_tuned`, not its `default`.

Every figure below names its population. Two populations recur:
- **MAD analysis.** 19,085 visits (978 CH) in 102 WSGs, of which the model uses 15,630 visits in the 67 WSGs
  where CH were both caught and missed. Raw rates and counts in the MAD table are on those 15,630.
- **Distance analysis.** Visits under 0.5 m³/s, with side channels and ambiguous placements out, in the 34 WSGs
  where CH were both caught and missed: 7,319 visits, 118 CH.

## The question

Where are juvenile Chinook caught, by stream size? Two parts:
- Is there a MAD below which CH are rarely caught?
- Are the CH caught in small streams close to a large river?

It needs no life-stage timing, so it can run wherever FDIS has visits. Here it covered the chinook range as the v2
build drew it, 106 WSGs (below), of which 102 have analysed visits. #42's seasonal question needs timing: the timing
table holds chinook windows for BULK, MORR, UFRA and COTR, none of them a rearing window.

## Short answer

1. **Under 0.5 m³/s, the relative rate of CH detection is 0.14–0.61**, after effort, data set, era and WSG
   (1 = the average class):
   - under 0.1 m³/s: 0.14;
   - 0.1–0.28 m³/s: 0.47;
   - 0.28–0.5 m³/s: 0.61;
   - 0.5–10 m³/s: 1.41–2.40.

   Among visits that caught any fish, it is 0.26–0.48 under 0.5 m³/s and 0.91–1.52 from 0.5 to 30 m³/s.
2. **In the distance analysis, CH were caught on 14.6 % of small-stream visits with a ≥ 10 m³/s segment within
   500 m downstream, and on 0.8 % of those with one further downstream.** That is a rate ratio of **26.7**
   (bootstrap 13.8–55.6). These are 52 and 55 detections respectively.

   Counted on every small-stream CH visit, without the model's restrictions, 82 of the 142 that have a large
   river downstream are within 500 m of it.
3. **Above 30 m³/s, the classes are mostly regulated rivers.**
   - Regulated visits are 66 % of the 30–100 m³/s class and 81 % of the ≥ 100 m³/s class.
   - One 2010 FDS survey on the Nechako, below Kenney Dam, is 432 of the 978 analysed detections.
   - At 30–100 m³/s the largest survey is BC Hydro's 2007 one on the Bridge River below Terzaghi Dam, 36 of 71.
   - wet's flow there is natural flow, not the flow the fish meet.

## Data

FDIS electrofishing site visits (`fdis_export.md`). They record effort and zero catch, so detection per visit
can be corrected for effort.
- **In and dropped.** 53,018 visits in (51,587 once #35's repeated surveys are dropped). 0290's quality drops apply,
  plus visits where a code blocks CH absence. WSGs are kept where bcfishobs holds ≥ 5 CH records since 1990, which
  gives 106 WSGs (the evidence build now takes link's species presence table instead). That rule dropped 20,832
  visits, 3 of them with CH (0294's ledger of 2026-10-15, before #35).
- **Kept by 0294.** 21,325 visits, 1,173 of them with CH (21,862 and 1,186 before #35 dropped repeated
  surveys).
- **Analysed by 0295.** 19,085 visits (978 CH): 0291's edges and a fished area of 10–10,000 m². Before #35,
  0294 flagged duplicates with a looser signature and left 507 out here; 0230 now drops 499 of these visits
  before the table is built, and the CH count is the same.
- **Flow.** wet's annual flow on each visit's FWA segment, from `pick` (17,297 routed, 1,788 balance), as loaded
  before wet's 2026-10-19 rebuild, which moved most segments' flows by up to about ±5 %.
  Segments with no `pick` are side channels and connectors with no watershed lut row. They take the parent
  line's flow rather than being dropped: 428 kept visits, 136 with CH (32 %, against 5.5 % of all kept visits).
- **Distance.** For visits under 0.5 m³/s, a walk down the route-measure path to the first primary-flow
  segment with flow ≥ 10 m³/s. A walk that reaches the sea is `none`. `fwa_downstreamtrace()` returns side
  channels off the path and drops lut-less segments, so its rows cannot be summed into a distance. This is 0294's
  walk of the v2 build; the walk this repository runs now stops at a double-line river's bank (#73).
- **Flags.**
  - **Regulated**: downstream of a CABD dam with a reservoir or ≥ 10 % regulation (101 dams).
  - **Ambiguous placement**: a large segment on another line lies within the visit's snap distance + 20 m.
  - **Side channel.**
  - **Natural CH barrier downstream**, from link's barriers before observation overrides, in the 56 WSGs the
    `fresh_default` schema then held.

## Results

### Detection by MAD class

Columns (MAD analysis):
- **U rel**: CH caught, as a relative rate with its 95 % stream bootstrap interval.
- **C rel**: the same for CH among visits that caught any fish.
- **regulated** and **top project**: those shares of the class's detections.

As shares of the class's visits, regulated reaches are 1.5 % at 0.1–0.28, 12.3 % at 10–30, 66 % at 30–100 and
81 % at ≥ 100 (`regulated_visit_share`). The 16 regulated detections at 0.1–0.28 are side channels with their
own small flow, in CHES (14) and NECR (2).

| MAD (m³/s) | visits | CH | raw | U rel (95 %) | C rel | regulated | top project |
|---|---:|---:|---:|---|---:|---:|---:|
| < 0.1 | 7,839 | 70 | 0.9 % | 0.14 (0.06–0.24) | 0.26 | 0 % | 17 % |
| 0.1–0.28 | 1,793 | 57 | 3.2 % | 0.47 (0.22–0.69) | 0.41 | 28 % | 16 % |
| 0.28–0.5 | 798 | 26 | 3.3 % | 0.61 (0.26–1.00) | 0.48 | 0 % | 15 % |
| 0.5–1 | 886 | 61 | 6.9 % | 1.52 (0.70–2.25) | 1.02 | 2 % | 18 % |
| 1–3 | 1,049 | 50 | 4.8 % | 1.41 (0.81–2.21) | 0.91 | 4 % | 6 % |
| 3–10 | 1,171 | 72 | 6.1 % | 2.40 (1.26–3.62) | 1.52 | 0 % | 7 % |
| 10–30 | 857 | 40 | 4.7 % | 2.16 (0.97–5.19) | 1.32 | 8 % | 12 % |
| 30–100 | 452 | 71 | 15.7 % | 7.76 (1.94–14.5) | 4.16 | 83 % | 51 % |
| ≥ 100 | 785 | 531 | 67.6 % | 2.80 (1.58–6.06) | 1.83 | 92 % | 81 % |

Any fish caught (F) is higher in each class than in the one below it: 0.42 under 0.1 m³/s, 3.0 at ≥ 100.

### Small streams by distance to a large river

Distance analysis. The rate ratio is against > 500 m.

| ≥ 10 m³/s segment downstream | visits | CH | raw | rate ratio (95 %) |
|---|---:|---:|---:|---|
| within 500 m | 357 | 52 | 14.6 % | 26.7 (13.8–55.6) |
| further than 500 m | 6,524 | 55 | 0.8 % | 1 |
| none before the sea | 438 | 11 | 2.5 % | 10.0 (0.9–unbounded) |

Reading the table:
- The 14.6 % raw rate within 500 m is above the raw rate of every MAD class below 30 m³/s in the MAD table
  (0.9–6.9 %). The two tables are different populations.
- In the distance analysis, of the 32 WSGs with any small-stream CH near or far, 11 have CH both near and far, 8 only near and 13 only far.
- Across all 102 analysed WSGs, 1,243 small-stream visits end `none`:
  - 558 drain straight to the sea (9 CH);
  - 685 pass through smaller lines first (2 CH).

### Sensitivities (U, relative rates)

- **Under 0.5 m³/s, the relative rate is 0.08–0.74 in each of these**: regulated reaches out, the Nechako 2010
  project out, CHES and NECR out, parent-flow visits out, gradient as a covariate, season as
  a covariate, natural-barrier filtering (with or without USER_DEFINITE), routed flow alone, and fwapg's old
  MAD. From 0.5 m³/s up it is above 1 in each, with two exceptions: 1–3 m³/s with barriers filtered (0.84),
  and ≥ 100 m³/s on fwapg's old MAD (0, from 9 visits).
- **On wet's balance alone**, 0.28–0.5 m³/s reads 0.29, 0.5–1 m³/s 0.54 and 1–3 m³/s 1.43. On routed flow
  alone they read 0.55, 1.45 and 1.39.
  - The two sources put a visit in the same class 53–67 % of the time between 0.1 and 1 m³/s, and 75–99 % in
    the other classes.
  - `modelled_discharge.md` describes the balance as weakest on small basins.
- **Regulated reaches out**, relative rates from 3 m³/s up are:
  - 3.49 at 3–10 m³/s (72 CH);
  - 2.86 at 10–30 (37 CH);
  - 8.34 at 30–100 (12 CH);
  - 3.20 at ≥ 100 (41 CH; 27.5 % of its 149 visits).
- **No river polygons.** The refit keeps 275 of the 978 detections. From < 0.1 to 3–10 m³/s the relative rates are 0.34,
  0.86, 1.39, 2.49, 3.36 and 4.54.
- **Distance.** The rate ratio is 30.2 with ambiguous placements kept, 28.9 with lake targets left out, and
  24.0 with walks whose entry gap exceeds 200 m left out. Those are lake tributaries, whose code points at the
  river that feeds the lake.
- **Cross-check against bcfishobs.** 4,384 bcfishobs CH records are not FDIS. Their life stage is almost all
  unrecorded, and they include other methods and adults.
  - Under 0.5 m³/s: 13 % of these records, against 16 % of FDIS CH visits in the MAD analysis.
  - 1–100 m³/s: 71 % of these records, against 24 % of FDIS CH visits.
  - ≥ 100 m³/s: 54 % of FDIS CH visits, of which the Nechako survey is 432 of 531.

## What it means for link's CH bounds

link's CH rearing bounds, as of link 0.112.2 (2026-12-17):
- **`default`:** MAD 0.5 to 100 m³/s. It sizes streams by channel width in all 188 groups of its method table, so
  neither MAD bound acts. The floor is Woll 2015's (Mat-Su, data row 412: no potential below 0.5 m³/s), taken in link
  0.107.0 in place of the 0.28 from Rebellato et al. 2024 (row 118). The ceiling is Rebellato's (row 119).
- **`default_tuned`** (since link 0.106.0): every group on MAD, with the rule knowledge tuned: MAD ≥ 0.75 m³/s and
  gradient ≤ 9 %, or a smaller stream that passes the gradient and has a ≥ 3 m³/s river within 1,000 m downstream. Its
  100 m³/s ceiling is `default`'s: the tune scored no ceiling. `link` has opened it since
  (NewGraphEnvironment/link#690).

Against the v2 measurement:
- **CH are caught under 0.5 m³/s.** The relative rate is 0.47 at 0.1–0.28 m³/s (57 CH) and 0.61 at 0.28–0.5 (26 CH);
  with regulated reaches out, 0.46 and 0.72. In the distance analysis, small streams within 500 m of a large river had
  CH on 14.6 % of visits. Those further away had CH on 0.8 %, and the < 0.1 m³/s class in the MAD analysis on 0.9 %.
- **A rule of the form "MAD ≥ 0.5 m³/s, or MAD < 0.5 m³/s within about 500 m downstream of a ≥ 10 m³/s
  river"** follows the pattern above. No rule was fitted here, or scored against a single floor. #54 tuned a rule of
  this form, and the published one (run `20261103_0838`, on link's minimal network) is on
  `tuning/chinook_rearing.md`, with the range each value is given.
- **On `rear_mad_max` 100 m³/s.** CH were caught on 27.5 % of the 149 unregulated visits at ≥ 100 m³/s.
  Electrofishing samples river margins, so this measures use of margins, not of channels. On the published evidence, with
  coho and steelhead beside chinook: `large_rivers.md` (#549).
- **Spawning bounds (0.46 m³/s) are not tested.** These are juvenile records.

## Limits

- **Juveniles only.** Of the CH measured in the whole FDIS export, 2 were 150 mm or longer.
- **Margins, not channels.** 702 of the 978 analysed detections are on segments inside a river polygon or on
  river-polygon edges. The data do measure large rivers, at their electrofishable margins.
- **Annual flow, not the flow of a season.** MAD is a year-round average. The tuned rearing rule was scored again
  with the stream's and the river's flow in August and September in MAD's place (#226, 2026-11-22): at the stream
  the two tie, at the river the window scores worse, so the rule stays on MAD (`research/chinook_window_flow.md`).
  Both are 30-year means; a dry year is in neither (`research/window_low_flow.md` measures dry years at gauges, #227).
- **Modelled, natural flow.**
  - The two sources put a visit in the same class 53–67 % of the time between 0.1 and 1 m³/s.
  - On regulated rivers, natural flow is not the flow in the channel. Those visits are flagged, and a
    sensitivity leaves them out.
  - CABD recorded a degree of regulation for 38 of its 2,592 dams when #52 ran, so regulated means a reservoir or
    regulation of 10 % or more.
- **Single projects.** The top-project column gives the share of a class's detections from one survey: 81 % at
  ≥ 100 m³/s and 51 % at 30–100 m³/s.
- **Distance is measured to the large river's centreline** where a tributary's mouth meets it, so it includes
  part of the receiving channel's width (the v2 walk; see "Data").
- **The 0.1, 1, 3 and 30 m³/s breaks have no source.** They fill the steps between the sourced breaks: 0.28 and 100
  (Rebellato et al., link's bounds when #52 ran), Woll's 0.5, and #52's 0.5 and 10.
