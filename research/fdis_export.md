# FDIS electrofishing export: contents, defects, and what it adds

**Verified:** 2026-12-05 (the code and tracked tables re-read for the fold, #266; each measurement keeps the date it
was taken); 2026-12-06 (the workbooks, #346, #333); 2026-12-07 (the workbook catch, effort and labels read again,
#394); 2026-12-13 (the classes on a fresh bcfishobs load, #384); 2026-12-15 (fish seen and not caught, the
classes and no-fish sites read again, #403) · **Issues:** #18 (built from), #56 (published), #35, #91, #121, #225, #23, #231, #214, #245, #266 (fold), #346, #333, #345,
#381, #384, #386, #387, #391, #402, #403,
NewGraphEnvironment/link#284 (consumer) · **Produced by:** direct reads of `s3://fresh-bc/fdis/` and the public BCGW
layers; `scripts/0230`, `scripts/0240` and their logs (`scripts/logs/fdis/`); placement by
`data-raw/snap_candidate_check.R` and `data-raw/snap_limit_sensitivity.R` (`scripts/logs/fdis/20261027_snap_*`); gradient
by `data-raw/site_gradient_check.R` (`scripts/logs/habitat/20261030_site_gradient_check.txt`); where a record sits by
`data-raw/fdis_downstream_end_check.R` (`scripts/logs/fdis/20261119_fdis_downstream_end_check.txt`); age codes by
`data-raw/fdis_age_codes.R` and `data-raw/fdis_age_size_check.R` (`scripts/logs/fdis/20261204_fdis_age_*`); the workbooks
by `data-raw/fiss_visits_effort_check.R`, `data-raw/fiss_effort_area_check.R`, `data-raw/workbook_bcfishobs_class.R`,
`data-raw/fiss_seen_candidates.R` and `data-raw/fiss_seen_check.R` (`scripts/logs/fdis/20261206_*`,
`scripts/logs/fdis/20261214_*`, `scripts/logs/fdis/20261215_*`) ·
**Status:** evidence built and published (`knowledge/fdis/v2`; v3 built, not yet uploaded).

## In brief

The export is the Province's electrofishing record: 62,892 passes on 53,018 site visits, with fish measured one by
one. Once surveys loaded under several collection ids are kept once, 51,587 visits remain, and 45,529 of them are
placed on link's segments. What it adds over the public FISS layers is fish size and maturity at the pass where
channel width and gradient were measured, with effort and zero catch. Little of its catch carries an age (7.0 % of fish counted carry a code that reads
as one), and a crew's measured gradient agrees with link's published segment gradient at rank 0.678 (`minimal_network_tuning.md`), against 0.90 between two
readings at one site.

## Provenance

The Province of British Columbia supplied extracts of its Fisheries Data Information System (FDIS), exported on
2020-11-16 and 2022-03-22, to New Graph Environment for the 2021–22 channel-width and fish-density work, with no use
terms attached. The files were moved byte-identical to `s3://fresh-bc/fdis/` on 2026-09-26, with `MANIFEST.md5` as the checksum record. On
2026-10-16 the Province agreed to the extract being public, provided it carries a note of when and from where it was
received (#56).

## Where it lives

Checked 2026-11-01.

- `s3://fresh-bc/fdis/`: the extract as received (`2020-11-16/`, `2022-03-22-ef-export/`), the export queries, the FDIS
  data-model documents, `MANIFEST.md5` and `README.md`, the provenance note, whose tracked source is
  `data/fdis_README.md`. Anything not part of the extract is in the bucket's private `archive/fdis/`.
- `s3://fresh-bc/knowledge/fdis/v2/`: the visit tables built here, as Parquet, with a `manifest.json` naming each
  table's rows, checksum, producing script, source CSV and commit. `scripts/0299` writes them and with `PULL=TRUE`
  restores `data/fdis/derived/`. `v1/` predates #35 and counts repeated surveys once per copy; `fdis_repeat_surveys`
  maps its ids to v2's.
- Both prefixes read without credentials; the bucket does not list, so start from the manifest.

## Contents and join structure

Every file keys on `KEY` = `fshclctn_id _ site_number _ sequence_number _ method_number _ haul_or_pass`, which is **one
electrofishing pass**. A **site visit** is the first three parts.

| file | rows | grain | notes |
|---|---:|---|---|
| `2020-11-16/visits.csv` | 62,892 | pass | UTM, dates, fishing time (s), fished length/width (m), EF settings, agency |
| `2020-11-16/habitat.csv` | 26,565 | pass | `GRADIENT11..22` (%), `CHANNELWIDTH1..7`, `WETTEDWIDTH1..7` (m), bed material, temperature; no saved query |
| `2020-11-16/details.csv` | 326,388 | fish | species, length (mm), weight, age, sex, egg count, maturity |
| `2020-11-16/counts.csv` | 114,217 | pass × species, by age and often by length range | number caught, min/max length, age code |
| `2022-03-22-ef-export/Details*.csv` | 341,607 | fish | same fields as `details` plus UTM, watershed code, gazetted name |

- **The 2022 fish files contain every 2020 fish row** (0 of 326,388 missing, compared as a multiset on KEY, species and
  length; 2022 adds 15,219). They are the fish table; the 2020 files supply visits, effort and habitat.
- 19,669 of the 19,817 2020 detail keys have a visit row; habitat covers 23,254 of the 62,892 passes.
- **The evidence grain is the site visit**, effort summed over its passes: 47,270 of the 53,018 visits have one pass
  and the rest 2–8, so tables built per pass would weight depletion sites up to 8×.
- **The passes are kept as well** (#225; `knw_fdis_passes()`, `data/fdis/build/{passes,pass_catch}.rds` from `0230`, CSV
  from `0240`). On the published build (2026-11-20, `scripts/logs/fdis/20261119_fdis_load-place-false.log`): 61,388
  passes and 73,567 pass × species rows; 35,642 passes caught a fish, 25,279 recorded only "no fish caught" and 467
  have no catch record (unknown, never zero). Each kept visit's passes number its `n_pass` and sum to its fishing time
  and area. 885 visit × species catches have no pass row because none of their site visits has a `visits.csv` row, so they are in
  no visit table either (2026-12-04); 161 sum above the visit's `n_caught` over their passes, because the larger of
  counted and measured fish is taken per pass. `knw_fiss_visits()` reads each workbook pass's seconds once (#346); the
  published evidence predates that.

## Counts by age code

Measured 2026-12-04 (#245). A `counts.csv` row is one species on one pass, tallied by age code and often by length
range; the visit and pass tables sum over both. `0230` also keeps the age split, the counted number with the code as
recorded (`knw_fdis_age_catch()`: `catch_age.rds` per visit, `pass_catch_age.rds` per pass; 66,015 and 75,273 rows),
and stops unless each sums over ages to its sibling's counted number. They hold counted fish only: `n_caught` takes the
larger of counted and measured, which no age split reproduces, and a measured fish keeps its own age in `fish.rds`.

**The codes are free text.** The export holds 126 distinct age codes, each read in `data/fdis_age_codes.csv`, apart
from the tables, so a revised reading never moves them: whole years (`2` and `2+` both read 2), a range, a set (read by its
envelope), an open bound, a life stage (`YOY` reads age 0), an unreadable scale, or unknown. A letter whose meaning the
export does not give (`A`, `F`, `M`, `P`, `R`) is unknown, never guessed. Ages 9 to 25 sit mostly on suckers, mountain
whitefish and char (226 of 267 measured fish) at lengths that fit; 27 to 30, 58 and 59 sit on small fish.

**Little of the catch carries an age** (kept visits, sentinel counts excluded). Of 978,820 fish counted, 25.1 % carry an
age code and 7.0 % one that reads as an age; 74.9 % carry none. The share read falls from 11.2 % in the 1990s to 4.3 %
in the 2010s. By species it is 15.1 % of rainbow trout, 12.0 % of coho and 7.5 % of chinook, and under 2 % of
mountain whitefish, sculpins, longnose dace, threespine stickleback and redside shiner.

**A size class is an age class only at the bottom.** Among measured char with a single-year age (classes from
`data/fdis_size_breaks.csv`):

| size class | fish | ages |
|---|---:|---|
| fry (under 80 mm) | 1,310 | 1,164 age 0 |
| juvenile (80–200 mm) | 1,457 | 35 age 0, 584 age 1, 509 age 2, 329 age 3 or older |
| subadult | 406 | 289 age 3 or older |
| adult (350 mm and over) | 356 | 355 age 3 or older |

Count rows within one class agree (1,977 of the 2,123 fry-class char with a single-year age are age 0). Chinook carry too few ages to say more
(51 of 54 measured with a single-year age are age 0). 646 chinook and 4,667 char count rows have both length bounds in
one class. No age is assigned from a length, nor a size class from an age code: the reading is a lookup a reader
joins.

## Units and codes

- Fish `LENGTH`: millimetres, "forked or total" per the FDIS data dictionary, not said per fish; treat it as length of
  unknown type.
- `MATURITY_CODE` in BT/CH rows: blank, `IM`, `U`, `MT`, `M`, `SP`, `ST`. The code table was not exported; the meanings
  used (immature, unknown, maturing, mature, spawning, spent) are the RISC codes, **inferred, not read from the
  export**.
- Gradient: percent. Of 25,692 `GRADIENT11` values the median is 3, the 95th percentile 22, the maximum 990.
- Channel width: metres. Of 25,835 `CHANNELWIDTH1` values the median is 2.2 and the 95th percentile 24.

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
| `SPECIES_CODE` | 115 codes, each classified in `data/fdis_species_codes.csv`: `NFC`/`ZZZ` no fish caught; `ANODON` and `CRA` not fish; `SP`, `AF` block both absences, `SA`/`AO` block CH, `TR` (trout fry < 70 mm) blocks char; `SLV` counts as char | an unclassified code stops the run |
| `NUMBER_CAUGHT` = 0 on a species row | 21 rows | not a catch unless fish were measured |
| `NEW_WATERSHED_CODE` | mainstem-only codes (`230-000000-…`) | not used as a placement check |

Also: 4,770 visits have no fished-area length, though the saved `Visit.sql` filters on it; 1,084 have no UTM; some dates fall in years 0200, 0220, 0912, 2028 and 2029.
Undecided: 644 habitat rows have one gradient slot at 0 and the other above 0; the 0 is kept as a reading.

## Repeated surveys

Measured 2026-10-17 (#35, `scripts/logs/fdis/20261017_03_fdis_load.log`). Some surveys were loaded under two to four
collection ids, thousands apart, with the same UTM, date, per-pass effort and catch. `scripts/0230` keeps one copy and
`data/fdis_repeat_surveys.csv` lists every other member of each group.

- **Signature:** UTM, date, pass count, each pass's fished length and width in order, and the catch by species (an
  empty catch matches whether NFC was recorded or not). Fishing time is left out; copies differ in it in 33 groups.
- **A match counts** when every member has its own collection id and the members share a site number or hold identical
  measured fish. 65 groups with different site numbers and no identical fish, and 13 inside one collection, stay as
  separate visits.
- **The copy kept** has the most measured fish, then the most maturity-coded fish, then a known catch, then habitat,
  then the lowest collection id. The fish are often on the later id: in 94 of the 95 groups where one copy alone has
  measured fish, it is the higher one. A habitat value the kept copy lacks moves to it from a dropped copy (5 pairs),
  and `0230` stops if any would be lost.
- **The count:** 1,308 groups; 1,431 visits dropped (623 with fish, 623 zero catch, 185 unknown), with 3,591 measured
  fish rows and 9,597 of 990,606 counted fish; 51,587 visits remain. One copy gives up 78 measured fish rows (mostly
  the same fish with another weight or code), 3 maturity-coded fish and 1 species measured only on a dropped copy; merging copies would count the
  identical fish twice. No other visit column holds a value only on a dropped copy.

## Placement

Built 2026-10-27 (#91). **How a visit reaches its stream.** `scripts/0230` snaps each visit's point with
`fresh::frs_point_snap()` twice within 500 m: to the nearest stream, and to each 20k stream its FDIS 1:50k watershed
code names (the code's `blue_line_key`s in `fwa_streams_20k_50k`, passed as a hint). `knw_fdis_place()` then picks:

- **Confirmed:** the code names a stream within reach, and the visit goes on the nearest such stream, even past a
  nearer one ("moved"). That is *some* stream the code names: of the 10,889 visits whose code the crosswalk knows, 4,045 name one
  20k key and the rest two or more (388 name more than twenty), so a confirmed pick can be a tributary other than the
  one the surveyor meant.
- **Unconfirmed:** no code the crosswalk knows; the visit goes on the nearest stream.
- **No named stream in reach:** the code names streams, none within 500 m. The visit is dropped as a 1:50k mismatch.

An unconfirmed pick beyond 200 m (`snap_limit`) and a confirmed one beyond 500 m (`snap_limit_code`) are dropped as far
snaps. fresh never snaps to an unmapped line or a placeholder (`999`) line, and `0230` also excludes the connectors
across a watershed-group boundary (6010); link's segments carry none of the three. Subsurface flow (1425) stays a
candidate because link's segments carry it: all 13 visits whose nearest line is 1425 are placed on it and 12 kept.

**What changed against `fwa_indexpoint()`**, the old placement (the probe, on the 2026-10-17 placement and link's schema
of that run, whose snap also excluded 1425). Its classes partition the 50,550 visits with a usable point:

| class | visits | link places them, before | after |
|---|---|---|---|
| same segment | 48,241 | 47,848 | 48,050 |
| old pick unmapped | 1,347 | 0 | 1,347 |
| no stream within 500 m either way | 526 | 0 | 0 |
| old pick a placeholder | 174 | 0 | 165 |
| same stream, another segment | 131 | 107 | 131 |
| only `fwa_indexpoint()` finds a stream | 102 | 2 | 0 |
| a distance tie | 29 | 29 | 29 |

Visits on unmapped and placeholder lines re-snap to a mapped stream a median 135–151 m away and agree with their code
as often as ordinary snaps do (92 % against 93 % within 25 m, 186 checked). The 29 ties lie equidistant from two
different streams, which fresh#266's tie rule, between two segments of one stream, does not reach.

**The limits, by measurement** (`data-raw/snap_limit_sensitivity.R`), by a rule set before the run: a confirmed pick
is kept to the search radius; an unconfirmed one to the widest distance band whose code-checked disagreement (the
nearest stream is not one the code names) stays under one in three; either steps down if CH or BT rearing's one-SE
region moves inside it.

| nearest stream's distance | visits | disagree | share |
|---|---|---|---|
| under 25 m | 8,637 | 645 | 7.5 % |
| 25–50 m | 990 | 164 | 16.6 % |
| 50–100 m | 695 | 188 | 27.1 % |
| 100–200 m | 379 | 126 | 33.2 % |
| 200–500 m | 172 | 96 | 55.8 % |

So the unconfirmed limit is 200 m, though the 100–200 m band clears one in three by only 0.1 point. Neither limit
stepped down, but the check is weak (the regions hold 51 to 244 rules): CH rearing's pick moves between the six cells,
and at 200/200 (`g<=0.13`) falls outside the 500/500 cell's region, while BT rearing's is the same rule in all six. 56
moved picks lie under 25 m from their nearest stream and 200–500 m from the coded one, which the confirmed limit keeps.

**The evidence before and after** (the ledgers of 2026-10-22 and 2026-10-27, on one link schema and flow load):

| step | before | after |
|---|---|---|
| not placed | 1,563 | 1,659 |
| far snap | 5,242 | 1,941 |
| 1:50k code mismatch | 1,088 | 377 |
| no link segment | 1,491 | 178 |
| kept | 40,552 | 45,529 |

Of the 45,529 kept visits, 10,210 are confirmed by their code and 748 were moved past a nearer stream. The FISS workbook
sites (`0250`) still snap with `fwa_indexpoint()` and a 100 m flag, so `flag_far_snap` in `data/fdis_evidence.csv` and
`data/fiss_evidence.csv` is not one placement.

## The site span

Measured 2026-11-20 (#23). A bcfishobs record is one species on one date at one point, usually read as the downstream
end of a 100 to 500 m site. The visit it came from fished a stretch: `knw_fdis_span()` runs it upstream from the
visit's placed point for the fished length, cut at the blue line's top, and since #231 `fdis_sites` carries it
(`upstream_route_measure`, `flag_span_capped`). `data-raw/fdis_downstream_end_check.R` matched the records to the
published build's visits (`knw_bcfishobs_match()`, a bcfishobs snapshot of 375,962 records, newest dated 2026-10-10).

- **Matches.** 24,163 of the 60,098 FDIS-keyed records (40.2 %) match exactly one visit by collection, species and
  date; 34,372 name a collection no kept visit holds (508 of them a dropped repeat copy).
- **A record's point is the visit's point.** 14,056 of the one-to-one records (58.2 %) carry the visit's own UTM, and
  the 13,218 of them on the visit's blue line all lie within 5 m of its placed point. The rest sit a median 13 m from
  the visit's UTM (90th percentile 80 m); of those on the visit's blue line, 81 % lie within 5 m of its point, 9 % below
  it, 6 % inside its span, 2 % above it and 2 % above a point with no fished length.
- **What that cannot show.** Both points come from the crew's UTM, so they say nothing about where along the site a
  fish was caught. The fished span bounds that: over the 19,349 visits of the placed one-to-one
  records, a median 100 m (quartiles 38 and 200 m, 90th percentile 800 m; 1,799 record no length), with 338 running
  past their blue line's top. That is the location error `discharge_resolution.md` weighs one discharge per segment
  against.

## Measured against modelled width and gradient

**First read, 2026-09-26** (counts after #35, `scripts/0240`): site visits by measured site gradient against link's
`default` thresholds of that date.

| group × class | sites | with gradient | above rear max | above spawn max | below rear cw min |
|---|---:|---:|---:|---:|---:|
| CH present (any size) | 1,359 | 138 | 25 % (> 5.49) | 30 % (> 4.49) | 14 % |
| char present (any size) | 6,879 | 1,956 | 11 % (> 10.49) | 34 % (> 5.49) | 9 % |
| char spawner evidence | 340 | 254 | 16 % | **41 %** | 4 % |

EF caught 2 CH ≥ 150 mm in the whole export, so CH is rearing-only here. A third of SP/ST-coded char are 80–200 mm, so
spawner evidence uses maturity plus month, not a length break. Width is comparable at 3,637 sites where the FWA width is
`MODELLED` (log correlation 0.54); FWA's `FIELD_MEASURMENT` widths are these same sites, so the width model is never
scored against them.

**Gradient, 2026-10-30** (#121). Every published gradient limit is a limit on link's segment gradient, a Freshwater
Atlas slope averaged over a segment. Crews record the bed slope over the site with a method code the export does not
carry (RISC *Site Card Field Guide*, 2008, p. 13), so some "measured" values may be map readings, and a riffle or step
moves the site's slope and not the segment's. The yardstick is therefore two readings at one site. On the tuning's
stream branch (16,279 visits with a measured gradient):

| against | rank r | log r | ratio p10–p50–p90 | median abs. difference | model higher |
|---|---:|---:|---|---:|---:|
| second reading at the same site | 0.90 | 0.89 | 0.60–1.00–1.58 | 1.0 point | (second higher, 46.5 %) |
| link's segment gradient | 0.69 | 0.64 | 0.33–0.90–2.22 | 2.2 points | 56 % |
| the whole Atlas line's | 0.65 | 0.62 | 0.26–0.83–1.94 | 2.5 points | 61 % |

- The segment gradient follows the site better than the whole line does (p90 error 9.3 against 13.0 points), which is
  why #92 moved the tuning to it, and well short of a second reading. Agreement is best on segments 50 to 250 m long
  and orders 2 to 4 (rank r 0.70 to 0.73), worst on segments of 10 m or less (0.53) and on orders 5
  and 6 (0.50 and 0.47).
- **At the limits**, the share of each species' scored visits with a measured gradient on the other side on the
  ground: CH rearing at 11 %, 6.4 % of 2,453; BT rearing at 30 %, 0.8 % of 4,427; WCT rearing at 25 %, 0.7 % of 461; CO and GR at 5.49 %, 25.8 %
  and 11.7 %; BT spawning at 13 %, 8.5 % (of the 5,660 measured among 11,805 BT visits passing every filter but the
  spawner and group ones).
  Within one ladder step of a limit 33 to 42 % flip, so a limit sorts sites in bulk but is a slope on the ground only
  to within a few points.
- Visits where a species was caught flip at its limit less often than those where it was not (CH 4.1 against 6.5 %,
  CO 18.1 against 27.4 %, GR 2.2 against 15.0 %), which link cutting a segment at a catch would produce; this check
  cannot separate the two. `minimal_network_tuning.md` reruns it on link's minimal network.
- 55 placed visits have a negative segment gradient, all on edge types the stream branch excludes. `knw_rule_in()`
  fails a gradient below 0, while the curve and the grade clamp it to 0 (`R/tune_curve.R`, `R/grade.R`).

No rule's gradient changes because of this. The same check at road crossings and at the stream inventory's other site
cards is `field_gradient.md`. **Specification:** `data-raw/site_gradient_check.R` on #92's evidence build (`1bd35829 009698d7
99f499bb`); stream branch as `knw_tune_run()` (29,335 placed visits); log and ratio statistics on pairs both above 0; a reading on a limit
counts as in (`<=`).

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

The value over the sample-sites layer is fish size and maturity **at the pass where width and gradient were
measured**, plus effort. Electrofishing only: minnow traps, angling, seines, snorkel and gill nets are
absent, which biases against large-river and lake use and adult chinook in mainstems.

## The submission workbooks

`scripts/0250` adds the workbooks `0220` parses (`data/fiss_evidence.csv`); most of their electrofished fish are in this
export (45 of 68 reports match ≥ 90 % by date, place, species and length). A form writes one row per species per pass,
repeating the pass's seconds and length, so the site tables and `knw_fiss_visits()` read each pass once (#346, #381):
electrofishing and boat electrofishing on their own (a row with no method counts toward neither), seconds and area
summed over the passes, the length the longest
pass's, as for FDIS visits (#386). A pass whose rows disagree on seconds, length or area leaves its site with none (203
electrofishing sites), and a site with none reads blank, not 0. Report 17042 estimated its totals from a subsample at
34 high-abundance sites (fractional totals): its 144 totals there, 24,109 fish, are kept apart as `n_estimated`, never
counted as caught (#391). A species label reads as its code with case, punctuation and spacing folded, plus Peamouth
and Lamprey (#387); the labels left unread are mostly codes the codes table lacks (WSC, PMC, YSU and a few more) and "Unidentified
Species".

Fish seen and not caught are not fish caught (#403). They reach the forms three ways: a Step 2 total whose comment
says some or all were only seen ("Observed 7 rainbow trout ... Not captured or measured", 51767:8), a Step 2 row or a
Step 3 fish recorded by an observation method (snorkelling, visual observation above water, `VO`), and fish a comment
names beyond its row's total (a salvage's "scared off 3 MW and 1 LSU"). The comments are read row by row, not by a rule
on their words, which miscounts ("1 fish observed, 1 caught" under a total of 2; "other species were not captured"):
a wide word search finds 104 rows, and `data/fiss_seen_rows.csv` holds the reading of each of the 98 not recorded by
an observation method (52 of them name no fish seen), read on 2026-12-15; a fish a comment names with no number is
left uncounted. Over the groups `0250` reads, 743 fish of Step 2 totals were
seen (82 rows all seen, 2 partly), 69 more beyond their rows, and 333 Step 3 fish. A seen fish keeps its unit in
`data/fiss_site_species.csv` and the class tables as `n_seen`, with `n_caught` the fish in hand: a blank `n_caught` is
now either a presence with no count or a unit whose every fish was seen, told apart by `n_seen` (or, for the one
observation row with no total, by its method). `n_seen` is per unit and does not add across methods, since one fish can
be recorded under two (51767:8's 7 trout are its electrofishing row's and its Step 3 fish seen from above the water).
Seen fish never reach `data/fiss_evidence.csv`, which holds catch as the FDIS visits do: the 21 observation-method rows
left it, all char and grayling (11 of them snorkel report 48876's bull trout), and 58778:3's grayling reads 1 caught,
not 2. None of the rows that left was one the tuning scores. In the site tables a site whose only fish were seen is a
no-fish site (`nfc`, "no fish caught"; `nfc_source` "seen", or "submitted" where a no-fish entry was also made there),
and `fish_seen` marks every site where fish were seen, so `data/nfc.gpkg` gained 18 sites, all with `fish_seen`; it is
`fish_seen`, not `nfc_source`, that finds every no-fish site where fish were seen (log `scripts/logs/fdis/20261215_fiss_seen.txt`).

Each workbook site × species is matched to its EcoCat report's bcfishobs records (same species and day, within 100 m)
on 2026-12-06's snapshot (375,959 records, newest 2026-10-10; `data/fiss_bcfishobs_class.csv`, read 2026-12-15):

| class | units | fish caught | units with fish seen |
|---|---|---|---|
| a matched record's collection is in the export | 12,428 | 130,166 | 33 |
| matched, collection not in the export (mostly boat electrofishing and other methods) | 10,234 | 160,356 | 39 |
| no record matches | 2,976 | 25,708 | 13 |
| unmatchable (no site, date or UTM; a species bcfishobs records under no code) | 631 | 3,162 | 19 |

Report 17042's estimated fish sit at units of the first class but one. Within 50 to 250 m and ±1 day, the unmatched
share of matchable units runs 9.5 to 15 % (11.6 % here). No workbook postdates 2021.

Read again on a fresh load of bcfishobs (#384, 2026-12-13): upstream's processed file of 2026-12-08 (the weekly build
had replaced the 2026-12-01 one; 375,963 records, newest real date 2026-10-10), loaded into `bcfishobs_20261208`
beside the database's snapshot (`data/fiss_bcfishobs_class_20261208.csv`). Every unit takes the same class on both, so
the table above holds on either: 1,799 records are new and 1,795 gone by key, but they move no unit's class. The unmatched share is not the
snapshot's age. Of the 957 units `0250` judges FDIS surveys that match no record, 658 have no record of their report at
the site that day and 299 have records of other species there but not theirs (logs
`scripts/logs/fdis/20261214_workbook_bcfishobs_class*`). The fresh load speaks only to what bcfishobs builds from the
Province's layer; it cannot show records the layer itself lacks.
