# FDIS electrofishing export: contents, defects, and what it adds

**Verified:** 2026-12-24 (hauls entered once per species, #499; codes, #277); 2026-12-23 (v3 uploaded, #219); 2026-12-22 (passes, medians); 2026-12-15 (seen fish, classes and
no-fish sites, #403); 2026-12-13 (fresh bcfishobs load, #384); 2026-12-07 (workbook catch, effort, labels, #394);
2026-12-06 (workbooks, #346, #333); 2026-12-05 (code and tables, #266). · **Issues:** #18 (built from), #56 (published),
#35, #91, #121, #225, #23, #231, #214, #245, #266, #346, #333, #345, #381, #384, #386, #387, #391, #402, #403, #431, #470,
#219, #277, #499,
NewGraphEnvironment/link#284 (consumer) · **Produced by:** direct reads of `s3://fresh-bc/fdis/` and public BCGW layers;
`scripts/0230`, `scripts/0240` (logs `scripts/logs/fdis/`), `scripts/0250` and the checks each section names ·
**Status:** evidence built and published (`knowledge/fdis/v3`, uploaded 2026-12-23, #219; `v2` kept for the frozen
scripts).

## In brief

The Province's electrofishing record: 53,018 site visits, 51,587 once repeated surveys are kept once, 45,529 of them
placed on link's segments. Over the public FISS layers it adds fish size and maturity at the pass where channel width
and gradient were measured, with effort and zero catch. A crew's measured gradient follows link's published segment
gradient (rank r 0.678, `minimal_network_tuning.md`) less closely than two readings at one site follow each other
(0.90).

## Provenance

The Province of British Columbia supplied extracts of its Fisheries Data Information System (FDIS), exported 2020-11-16
and 2022-03-22, to New Graph Environment for the 2021–22 channel-width and fish-density work, with no use terms. They
were moved byte-identical to `s3://fresh-bc/fdis/` on 2026-09-26. On 2026-10-16 the
Province agreed to the extract being public, provided it carries a note of when and from where it was received (#56).

## Where it lives

Checked 2026-11-01.

- `s3://fresh-bc/fdis/`: the extract as received (`2020-11-16/`, `2022-03-22-ef-export/`), export queries, FDIS
  data-model documents, `MANIFEST.md5` and `README.md`, the provenance note (tracked source `data/fdis_README.md`).
  Anything not part of the extract is in the bucket's private `archive/fdis/`.
- `s3://fresh-bc/knowledge/fdis/v3/`: the visit tables built here, as Parquet, with a `manifest.json` of each table's
  rows, checksum, script, source CSV and commit, and a `receipt.json`. `scripts/0299` writes them, and `PULL=TRUE`
  writes them back to `data/fdis/derived/` as CSV, rewritten from the Parquet, so not the md5s the grade records pin
  (`0336 PULL=TRUE` restores those). `v2/` is the set before #57's evidence, which the frozen one-species analyses (`0291`–`0293`, `0295`, `0297`, `0298`) read; `v1/`
  predates #35, counting repeated surveys once per copy, and `fdis_repeat_surveys` maps its ids to v2's.
- Both prefixes read without credentials; the bucket does not list, so start from the manifest.

## Contents and join structure

Every file keys on `KEY` = `fshclctn_id _ site_number _ sequence_number _ method_number _ haul_or_pass`, which is **one
row of `visits.csv`**, meant as one electrofishing pass ("Hauls entered once per species" has the rows that are not). A **site
visit** is the first three parts.

| file | rows | grain | notes |
|---|---:|---|---|
| `2020-11-16/visits.csv` | 62,892 | `KEY`, meant as a pass | UTM, dates, fishing time (s), fished length/width (m), EF settings, agency |
| `2020-11-16/habitat.csv` | 26,565 | `KEY`, 1 to 12 rows each | `GRADIENT11..22` (%), `CHANNELWIDTH1..7`, `WETTEDWIDTH1..7` (m), bed material, temperature; no saved query |
| `2020-11-16/details.csv` | 326,388 | fish | species, length (mm), weight, age, sex, egg count, maturity |
| `2020-11-16/counts.csv` | 114,217 | pass × species, by age and often by length range | number caught, min/max length, age code |
| `2022-03-22-ef-export/Details*.csv` | 341,607 | fish | same fields as `details` plus UTM, watershed code, gazetted name |

- **The 2022 fish files hold every 2020 fish row** (0 of 326,388 missing as a multiset on KEY, species and length; 2022
  adds 15,219), so they are the fish table; the 2020 files supply visits, effort and habitat.
- 19,669 of the 19,817 2020 detail keys have a visit row; habitat covers 23,254 of the 62,892 `visits.csv` rows.
- **The evidence grain is the site visit**, effort summed over passes: 47,270 of the 53,018 visits have one row, the
  rest 2–24, so per-row tables would weight those visits up to 24×. A row is a method × haul, so a
  multi-method visit's sweeps count as passes.
- **The passes are kept too** (#225; `knw_fdis_passes()`, from `0230` and `0240`). Published build (2026-11-20,
  `scripts/logs/fdis/20261119_fdis_load-place-false.log`): 61,388 passes, 73,567 pass × species rows; 35,642 passes
  caught a fish, 25,279 recorded only "no fish caught", 467 have no catch record (unknown, never zero). Each kept
  visit's passes number its `n_pass` and sum to its time and area. 885 visit × species catches are in no pass or visit
  table, their site visits having no `visits.csv` row (2026-12-04); 161 sum above the visit's `n_caught` over passes, as
  each pass takes the larger of counted and measured fish.

## Counts by age code

Measured 2026-12-04 (#245; `data-raw/fdis_age_codes.R`, `data-raw/fdis_age_size_check.R`, logs
`scripts/logs/fdis/20261204_fdis_age_*`). A `counts.csv` row tallies a species on a pass by age code, often by length
range too; visit and pass tables sum over both. `0230` also keeps the counted number by code as recorded
(`knw_fdis_age_catch()`: `catch_age.rds`, `pass_catch_age.rds`; 66,015 and 75,273 rows): counted fish only, a measured
fish keeping its age in `fish.rds`.

**The codes are free text.** `data/fdis_age_codes.csv` reads the 126 distinct codes (years, ranges, sets, bounds, life
stages, unreadable scales, unknowns) apart from the tables, so a revised reading never moves them; a letter the export
does not explain is unknown, never guessed. Ages 9 to 25 sit mostly on suckers, mountain whitefish and char (226 of 267
measured fish) at lengths that fit; 27 to 30, 58 and 59 sit on small fish.

**Little of the catch carries an age** (kept visits, sentinel counts excluded). Of 978,820 fish counted, 25.1 % carry an
age code, 7.0 % one that reads as an age. The share read falls from 11.2 % in the 1990s to 4.3 % in the 2010s. By species:
15.1 % of rainbow trout, 12.0 % of coho, 7.5 % of chinook, and under 2 % of mountain whitefish, sculpins, longnose
dace, threespine stickleback and redside shiner.

**A size class is an age class only at the bottom.** Measured char with a single-year age (`data/fdis_size_breaks.csv`
classes):

| size class | fish | ages |
|---|---:|---|
| fry (under 80 mm) | 1,310 | 1,164 age 0 |
| juvenile (80–200 mm) | 1,457 | 35 age 0, 584 age 1, 509 age 2, 329 age 3 or older |
| subadult | 406 | 289 age 3 or older |
| adult (350 mm and over) | 356 | 355 age 3 or older |

Count rows within one class agree (1,977 of 2,123 fry-class char with a single-year age are age 0); chinook carry too
few to say more (51 of 54 measured with a single-year age are age 0). 646 chinook and 4,667 char count rows have both
length bounds in one class. Neither age nor size class is assigned from the other.

## Units and codes

- Fish `LENGTH`: millimetres, "forked or total" (FDIS data dictionary), not said per fish: type unknown.
- `MATURITY_CODE` in BT/CH rows: blank, `IM`, `U`, `MT`, `M`, `SP`, `ST`. The code table was not exported, so their
  meanings (immature, unknown, maturing, mature, spawning, spent) are **inferred** from the RISC codes.
- Gradient: percent. Of 25,692 `GRADIENT11` values: median 4, 95th percentile 22, maximum 990.
- Channel width: metres. Of 25,835 `CHANNELWIDTH1` values: median 2.6, 95th percentile 24.

## Known defects (flagged in the build, never silently dropped)

Every no-data encoding is declared once, at the top of `scripts/0230`:

| field | no-data encodings found | handling |
|---|---|---|
| `NUMBER_CAUGHT` | 9999 (23 rows), 99999 (48) | count NA; the catch still counts as presence |
| `FISHING_TIME`, `FISHING_AREA_LENGTH/WIDTH` | 9999, 9999.9 | NA, `flag_effort_sentinel` (91 sites) |
| `UTM_EASTING/NORTHING` | 0, out-of-BC values (14 eastings < 100,000; 32 northings < 5.2 M) | `flag_no_utm`, not placed |
| `WATER_TEMPERATURE` | values to 556 | NA outside −1 to 35 °C |
| `MINIMUM/MAXIMUM_LENGTH` | 0 | NA |
| `GRADIENT*` | 990 etc.; 0.00 on blank forms | > 100 NA; 0 kept only when the row has a width |
| `CHANNELWIDTH*`, `WETTEDWIDTH*` | 9999, 0 | ≥ 500 or 0 → NA |
| `SPECIES_CODE` | 115 codes, each classified in `data/fdis_species_codes.csv`: `NFC`/`ZZZ` no fish caught; `ANODON` and `CRA` not fish; `SP`, `AF` block every fish species' absence, `SA`/`AO` the salmon's, `TR` (trout fry < 70 mm) char, brook trout, rainbow, steelhead and westslope cutthroat, `WF` mountain whitefish; `SLV` counts as char and blocks brook trout (#277; the published build blocks fewer) | an unclassified code stops the run |
| `NUMBER_CAUGHT` = 0 on a species row | 21 rows | not a catch unless fish were measured |
| `NEW_WATERSHED_CODE` | mainstem-only codes (`230-000000-…`) | not used as a placement check |

Also: 4,770 rows of `visits.csv`, on 3,834 site visits, have no fished-area length, though the saved `Visit.sql` filters on
it; 1,084 rows, on 984 visits, have no UTM; some dates
fall in years 0200, 0220, 0912, 2028 and 2029. Undecided: 644 habitat rows have one gradient slot at 0 and the other
above 0; the 0 is kept as a reading.

## Repeated surveys

Measured 2026-10-17 (#35, `scripts/logs/fdis/20261017_03_fdis_load.log`). Some surveys were loaded under two to four
collection ids, thousands apart, with the same UTM, date, per-pass effort and catch. `scripts/0230` keeps one copy, by
the signature, match rule and preference its header states; `data/fdis_repeat_surveys.csv` lists every other member of
each group.

- **What matches:** fishing time is not in the signature (copies differ in it in 33 groups). 65 groups sharing neither a
  site number nor identical measured fish, and 13 inside one collection, stay separate visits.
- **Which copy:** the most measured fish comes first and the lowest collection id last; in 94 of the 95 groups where one
  copy alone has measured fish, it is the higher id. A habitat value the kept copy lacks moves over from a dropped copy
  (5 pairs).
- **The count:** 1,308 groups; 1,431 visits dropped (623 with fish, 623 zero catch, 185 unknown), with 3,591 measured
  fish rows and 9,597 of 990,606 counted fish; 51,587 visits remain. Keeping one copy gives up 78 measured fish rows
  (mostly the same fish, another weight or code), 3 maturity-coded fish and 1 species measured only on a dropped copy;
  merging would count identical fish twice. No other visit column holds a value only on a dropped copy.

## Hauls entered once per species

Read 2026-12-24 (#499; `data-raw/fdis_split_hauls.R`, `scripts/logs/fdis/20261224_fdis_split_hauls.{csv,txt}`). A row of
`visits.csv` is meant to be one electrofishing pass. Some crews entered a haul once per species caught, so its fishing time and
area repeat on every row, and a visit's sums count them several times. Visit `151746_1_1` read 21,491 s of fishing and fished
10,919 s.

- **How they were found:** 152 groups of rows on kept visits share a method and a fishing time, hold fish on each row and two or
  more species between them. Equal time does not settle it: 92 further groups hold the same species on every row, which is what
  repeat passes look like, and stay as recorded. Settings and clock times are equal in nearly every group of both kinds.
- **How they were read:** by what the rows hold, then group by group. One species a row is one haul; a row of several species, one
  of which comes again on another row, is a series of passes. `data/fdis_split_hauls.csv` gives each row's reading and its reason:

| rows of the group | groups | one haul | passes | unsure |
|---|---|---|---|---|
| one species each, none twice | 76 | 65 | 1 | 10 |
| one species each, one on two or more rows | 26 | 26 | 0 | 0 |
| several species on a row, none twice | 6 | 3 | 0 | 3 |
| several species on a row, one twice | 44 | 1 | 36 | 7 |

- **What supports it:** one survey (collections 153555 to 153615) holds 41 of the visits; all 45 of its visits with more than
  one row have one fishing time, and none of its single-row visits holds two species. In 10 of the hauls every measured fish,
  of two or more species, sits on the first row.
- **What it changes:** the 95 hauls join 287 rows into 95 passes on 82 visits, and take away 147,341 s of 32.4 million and
  32,102 m² of 48.7 million. 68 of those visits are on link's segments and 56 in the tuning's stream-branch population, which
  loses one visit to its least fished area (`data-raw/fdis_hauls_check.R`,
  `scripts/logs/fdis/20261225_fdis_hauls_check.csv`). No catch, fish or placement moves.
- **What it may get wrong:** a short series that caught a different species on each pass reads as one haul. The pairs with a reason
  to doubt them are `unsure` and left as recorded. The seven groups whose rows differ in fished length or width are left as
  recorded too.
- **Left alone:** a row with no fish at the same time as a row with fish, on 62 visits, may be a pass that caught nothing.

The published build and `knowledge/fdis/v3` came before this and before #277's codes: their `n_pass`, time and area count each
row, and the next evidence build (#491) takes both up.

## Placement

Built 2026-10-27 (#91; `data-raw/snap_candidate_check.R`, logs `scripts/logs/fdis/20261027_snap_*`). `scripts/0230`
snaps each visit's point twice within 500 m with `fresh::frs_point_snap()`: to the nearest stream, and to each 20k stream
its FDIS 1:50k watershed code names (the code's `blue_line_key`s in `fwa_streams_20k_50k`, passed as a hint).
`knw_fdis_place()` then picks:

- **Confirmed:** the code names a stream within reach, and the visit goes on the nearest such, even past a nearer
  stream ("moved"). It is *some* stream the code names: of 10,889 visits with a code the crosswalk knows, 4,045 name one
  20k key and the rest two or more (388 more than twenty), so the pick can be a tributary the surveyor did not mean.
- **Unconfirmed:** no code the crosswalk knows; the nearest stream.
- **No named stream in reach:** none of the code's streams is within 500 m; dropped as a 1:50k mismatch.

An unconfirmed pick beyond 200 m (`snap_limit`) or a confirmed one beyond 500 m (`snap_limit_code`) is dropped as a far
snap. fresh never snaps to an unmapped or placeholder (`999`) line, `0230` also excludes the connectors across a
watershed-group boundary (6010), and link's segments carry none of the three. Subsurface flow (1425) stays a candidate
because link's segments carry it: all 13 visits whose nearest line is 1425 are placed on it and 12 kept.

**Against `fwa_indexpoint()`**, the old placement (a probe on the 2026-10-17 placement and link's schema of that run,
whose snap also excluded 1425), over the 50,550 visits with a usable point:

| class | visits | link places them, before | after |
|---|---|---|---|
| same segment | 48,241 | 47,848 | 48,050 |
| old pick unmapped | 1,347 | 0 | 1,347 |
| no stream within 500 m either way | 526 | 0 | 0 |
| old pick a placeholder | 174 | 0 | 165 |
| same stream, another segment | 131 | 107 | 131 |
| only `fwa_indexpoint()` finds a stream | 102 | 2 | 0 |
| a distance tie | 29 | 29 | 29 |

**The limits** (`data-raw/snap_limit_sensitivity.R`), by a rule set before the run: a confirmed pick is kept to the
search radius, an unconfirmed one to the widest distance band whose code-checked disagreement (nearest stream not one the
code names) stays under one in three; either steps down if CH or BT rearing's one-SE region moves inside it.

| nearest stream's distance | visits | disagree | share |
|---|---|---|---|
| under 25 m | 8,637 | 645 | 7.5 % |
| 25–50 m | 990 | 164 | 16.6 % |
| 50–100 m | 695 | 188 | 27.1 % |
| 100–200 m | 379 | 126 | 33.2 % |
| 200–500 m | 172 | 96 | 55.8 % |

So the unconfirmed limit is 200 m, though the 100–200 m band clears one in three by only 0.1 point. Neither stepped
down, but the check is weak: the regions hold 51 to 244 rules, and CH rearing's pick moves between the six cells (at
200/200, `g<=0.13`, outside the 500/500 cell's region); BT rearing's is the same rule in all six. The confirmed limit
keeps 56 moved picks under 25 m from their nearest stream and 200–500 m from the coded one.

**The evidence before and after** (ledgers of 2026-10-22 and 2026-10-27, on one link schema and flow load):

| step | before | after |
|---|---|---|
| not placed | 1,563 | 1,659 |
| far snap | 5,242 | 1,941 |
| 1:50k code mismatch | 1,088 | 377 |
| no link segment | 1,491 | 178 |
| kept | 40,552 | 45,529 |

Of the 45,529 kept visits, 10,210 are confirmed, 748 moved. The FISS workbook sites (`0250`) still snap with
`fwa_indexpoint()` and a 100 m flag, so `flag_far_snap` in `data/fdis_evidence.csv` and `data/fiss_evidence.csv` is not
one placement.

## The site span

Measured 2026-11-20 (#23; `data-raw/fdis_downstream_end_check.R`, log
`scripts/logs/fdis/20261119_fdis_downstream_end_check.txt`). A bcfishobs record is a species, date and point, usually
read as the downstream end of a 100 to 500 m site. `knw_fdis_span()` runs the fished length upstream from the visit's
placed point, cut at the blue line's top, and since #231 `fdis_sites` carries it. Records were matched to the published
build's visits (`knw_bcfishobs_match()`, 375,962 records, newest 2026-10-10).

- **Matches.** 24,163 of the 60,098 FDIS-keyed records (40.2 %) match exactly one visit by collection, species and
  date; 34,372 name a collection no kept visit holds (508 a dropped repeat copy).
- **A record's point is the visit's point.** 14,056 of the one-to-one records (58.2 %) carry the visit's own UTM, and
  the 13,218 of them on its blue line all lie within 5 m of its placed point. The rest sit a median 13 m from that UTM
  (90th percentile 80 m); of those on its blue line, 81 % lie within 5 m of its point, 9 % below it, 6 % inside its
  span, 2 % above it and 2 % above a point with no fished length.
- **Where along the site** a fish was caught, only the fished span bounds: over the 19,349 visits of the placed
  one-to-one records, median 100 m (quartiles 38 and 200 m, 90th percentile 800 m; 1,799 record no length), 338 running
  past their blue line's top. That is the location error `discharge_resolution.md` weighs one discharge per segment
  against.

## Measured against modelled width and gradient

**First read, 2026-09-26** (counts after #35, `scripts/0240`), site visits by measured site gradient against link's
`default` thresholds then:

| group × class | sites | with gradient | above rear max | above spawn max | below rear cw min |
|---|---:|---:|---:|---:|---:|
| CH present (any size) | 1,359 | 138 | 25 % (> 5.49) | 30 % (> 4.49) | 14 % |
| char present (any size) | 6,879 | 1,956 | 11 % (> 10.49) | 34 % (> 5.49) | 9 % |
| char spawner evidence | 340 | 254 | 16 % | **41 %** | 4 % |

Electrofishing caught 2 CH ≥ 150 mm in the whole export, so CH is rearing-only here. A third of SP/ST-coded char are
80–200 mm, so spawner evidence uses maturity plus month, not length. FWA's `FIELD_MEASURMENT` widths are these sites,
so the width model is never scored against them; width is compared at the 3,637 sites where the FWA width is `MODELLED`
(log correlation 0.54).

**Gradient, 2026-10-30** (#121; `data-raw/site_gradient_check.R`, log
`scripts/logs/habitat/20261030_site_gradient_check.txt`). Published gradient limits are on link's segment gradient, a
Freshwater Atlas slope averaged over a segment. Crews record site bed slope by a method the export does not carry (RISC
*Site Card Field Guide*, 2008, p. 13), so some may be map readings, and a riffle or step moves the site's slope, not the
segment's. So the yardstick is two readings at one site (first row, every visit with both); the other rows are on the
tuning's stream branch (16,279 visits with a measured gradient):

| against | rank r | log r | ratio p10–p50–p90 | median abs. difference | model higher |
|---|---:|---:|---|---:|---:|
| second reading at the same site | 0.90 | 0.89 | 0.60–1.00–1.58 | 1.0 point | (second higher, 46.5 %) |
| link's segment gradient | 0.69 | 0.64 | 0.33–0.90–2.22 | 2.2 points | 56 % |
| the whole Atlas line's | 0.65 | 0.62 | 0.26–0.83–1.94 | 2.5 points | 61 % |

- The segment gradient follows the site better than the whole line (p90 error 9.3 against 13.0 points; why #92 moved the
  tuning to it), well short of a second reading; best on segments 50 to 250 m long and orders 2 to 4 (rank r 0.70 to
  0.73), worst on segments of 10 m or less (0.53) and orders 5 and 6 (0.50 and 0.47).
- **At the limits**, the share of each species' gradient-measured scored visits on the other side on the ground: CH
  rearing at 11 %, 6.4 % of 2,453; BT rearing at 30 %, 0.8 % of 4,427; WCT rearing at 25 %, 0.7 % of 461; CO and GR at
  5.49 %, 25.8 % and 11.7 %; BT spawning at 13 %, 8.5 % (of the 5,660 measured among 11,805 BT visits passing all but
  the spawner and group filters). Within one ladder step of a limit 33 to 42 % flip, so a limit sorts sites in bulk but
  is a ground slope only to within a few points.
- Visits that caught the species flip less often than those that did not (CH 4.1 against 6.5 %, CO 18.1 against 27.4 %,
  GR 2.2 against 15.0 %), which link cutting a segment at a catch would produce; this check cannot separate the two.
  `minimal_network_tuning.md` reruns it on link's minimal network.
- 55 placed visits have a negative segment gradient, all on edge types the stream branch excludes: `knw_rule_in()` fails
  a gradient below 0, and the curve and grade clamp it to 0 (`R/tune_curve.R`, `R/grade.R`).

No rule's gradient changes because of this. `field_gradient.md` runs the check at road crossings and the stream
inventory's other site cards. **Specification:** #92's evidence build (`1bd35829 009698d7 99f499bb`); stream branch as
`knw_tune_run()` (29,335 placed visits); log and ratio statistics on pairs both above 0; a reading on a limit counts as
in (`<=`).

## What this adds over the public layers

| field | `fiss_fish_obsrvtn_pnt_sp` / `bcfishobs` | `fiss_stream_sample_sites_sp` (68,842 sites) | FDIS export |
|---|---|---|---|
| species presence | yes | no | yes |
| life stage | coarse, often blank (BT 0 of 11,524) | no | via length + maturity |
| individual length / weight | no | no | **yes** |
| maturity / sex | no | no | **yes** |
| effort (time, fished area) | no | surveyed length only | **yes, per pass** |
| measured channel width / gradient | no | yes, one value per site | yes, repeated measures per pass |
| fish tied to the habitat measured at the same pass | no | no | **yes** |
| zero catch | no | no | inferable (pass with effort, no fish rows) |

Electrofishing only: minnow traps, angling, seines, snorkel and gill nets are absent, which biases against large-river
and lake use and adult chinook in mainstems.

## The submission workbooks

`scripts/0250` adds the workbooks `0220` parses (`data/fiss_evidence.csv`); most of their electrofished fish are in this
export (45 of 68 reports match ≥ 90 % by date, place, species and length). Checks:
`data-raw/fiss_visits_effort_check.R`, `data-raw/fiss_effort_area_check.R`, `data-raw/workbook_bcfishobs_class.R`,
`data-raw/fiss_seen_candidates.R`, `data-raw/fiss_seen_check.R` (logs `scripts/logs/fdis/20261206_*`,
`scripts/logs/fdis/20261214_*`, `scripts/logs/fdis/20261215_*`).

The site tables and `knw_fiss_visits()` read each pass once, though a form repeats its seconds and length on every
species row (#346, which the published evidence predates; #381), summing seconds and area over passes and keeping the
longest length (#386; `R/fiss_visits.R`). A pass whose rows disagree on seconds, length or area leaves its site blank,
not 0 (203 electrofishing sites). Report 17042 estimated totals from a subsample at 34 high-abundance sites: its 144
totals there, 24,109 fish, are kept as `n_estimated`, never as caught (#391). Unread species labels are mostly codes the
codes table lacks (WSC, PMC, YSU, a few more) and "Unidentified Species" (#387).

**Fish seen and not caught are not fish caught** (#403), and reach the forms three ways: a Step 2 total whose comment
says some or all were only seen (51767:8), a Step 2 row or Step 3 fish recorded by an observation method (snorkelling,
visual observation, `VO`), and fish a comment names beyond its row's total. A wide word search of the comments finds 104
rows, and `data/fiss_seen_rows.csv` reads each of the 98 not recorded by an observation method, row by row on
2026-12-15, not by a rule on their words (a fish named with no number is uncounted). In `data/fiss_site_species.csv` a
blank `n_caught` is a withheld estimate (`n_estimated`), every fish seen (`n_seen`), no count, or (one row) an
observation with no total. How `n_seen` and `fish_seen` then read is in `scripts/0250`'s header and `R/fiss_nfc.R`. Over
the groups `0250` reads, 743 fish of Step 2 totals were seen (82 rows all seen, 2 partly), 69 more beyond their rows,
and 333 Step 3 fish. Seen fish never reach the evidence: the 21 observation-method rows left `data/fiss_evidence.csv`,
all char and grayling (11 of them snorkel report 48876's bull trout), and 58778:3's grayling reads 1 caught, not 2; no
row that left was one the tuning scores. A site whose only fish were seen is a no-fish site, so `data/nfc.gpkg` gained
18 sites, all with `fish_seen` (log `scripts/logs/fdis/20261215_fiss_seen.txt`).

Each workbook site × species is matched to its EcoCat report's bcfishobs records (same species and day, within 100 m),
2026-12-06's snapshot (375,959 records, newest 2026-10-10; `data/fiss_bcfishobs_class.csv`, read 2026-12-15):

| class | units | fish caught | units with fish seen |
|---|---|---|---|
| a matched record's collection is in the export | 12,428 | 130,166 | 33 |
| matched, collection not in the export (mostly boat electrofishing and other methods) | 10,234 | 160,356 | 39 |
| no record matches | 2,976 | 25,708 | 13 |
| unmatchable (no site, date or UTM; a species bcfishobs records under no code) | 631 | 3,162 | 19 |

Report 17042's estimated fish sit at units of the first class but one. Within 50 to 250 m and ±1 day, the unmatched
share of matchable units runs 9.5 to 15 % (11.6 % here). No workbook postdates 2021.

**On a fresh load** (#384, 2026-12-13): upstream's processed file of 2026-12-08 (375,963 records, newest real date
2026-10-10), loaded into `bcfishobs_20261208` (`data/fiss_bcfishobs_class_20261208.csv`), gives every unit the same
class, though 1,799 records are new and 1,795 gone by key: the unmatched share is not the snapshot's age. Of the 957
units `0250` judges FDIS surveys that match no record, 658 have no record of their report at the site that day and 299
have only other species' records there (logs `scripts/logs/fdis/20261214_workbook_bcfishobs_class*`). A fresh load
cannot show records the Province's layer lacks.
