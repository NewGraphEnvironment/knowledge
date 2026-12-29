# Findings — Tune the habitat definitions and review them on a map (#301)

## Exploration, 2026-12-27

Probes on the published evidence build (md5s matched), no model fitted, nothing written.

**Visits above `link`'s limits, unregulated.** In range, not blocked, no natural barrier downstream, 10 to 10,000 m² fished,
river polygons kept, no filter on edge type, lake or wetland (the script applies those, so its counts will differ a little):

| species | limit (m³/s MAD) | visits | caught | share | unregulated river-polygon visits in the classes below |
|---|---:|---:|---:|---:|---|
| chinook | 100 | 174 | 63 | 36 % | 10–30: 37 of 446; 30–100: 15 of 144 |
| coho | 40 | 226 | 97 | 43 % | 10–30: 135 of 432; 30–40: 35 of 81 |
| steelhead | 60 | 179 | 0 | 0 % | 10–30: 15 of 454; 30–60: 17 of 122 |

- **Steelhead's zero is not read as an absence yet.** Rainbow trout were caught on 36 of the same 179 visits. Steelhead are
  present on 296 of the 44,625 visits not blocked for them, province-wide.
- **Regulated visits are a different case.** Steelhead: 225 above 60 m³/s, 106 with steelhead, all 106 on the Bridge River.
- **The visits sit in a few groups.** Coho: `LISR` 83, `KITL` 51, `COWN` 19, `INKR` 11. Chinook: `LISR` 83, `KITL` 50.
- **The tuning holds no unregulated visit above any limit.** `.tune_base()` drops river polygons. What it holds above them is
  regulated: none for chinook, 35 for coho (32 caught) and 35 for steelhead (34 caught). Its rule grid also has a lower size
  limit only (`size_min` in `R/tune_grid.R`), so river visits alone would not let a retune score an upper one.
- **On the script's population** (edge types 1000, 1100, 2000, 2300, 1250 and 1350, no lake or wetland, unregulated):
  chinook 61 of 172 on 15 streams, coho 95 of 224 on 27, steelhead 0 of 177 on 15. Every one is on a river polygon.
- **The Bulkley and Morice:** one FDIS visit above 40 m³/s on either (Morice River), with no fished area and no catch.
- **The Province's observations on the two main stems, whole river, not cut to the stretches above the limits:** Bulkley:
  coho fry 6, parr 2, juvenile 2; chinook fry 1, parr 1; steelhead adults 83, no juvenile. Morice: steelhead fry 6 and
  fall fry 5 (1983–1988). Most of the rest carry no life stage.
- **Where the limits come from:** Table 1 of one report (`rebellato_etal2024Effectsrail`, p. 6), rows 119 (chinook, after
  Agrawal et al. 2005, whose curve is a figure only), 333 (coho) and 341 (steelhead) of `data/literature_evidence.csv`.

The earlier branch for this issue (`301-tune-the-habitat-definitions-and-review`) is merged and still exists locally, so
this one has a name of its own.

## Analysis specification (fixed 2026-12-28, before any model was fitted)

Seen before this was written: the counts in the exploration above and, at the resume, visits, catches, streams and groups above
each limit by group (they match the exploration: chinook 61 of 172, coho 95 of 224, steelhead 0 of 177). No ratio, no age and no
class split on this population had been computed.

- **Population.** Visits in the species' range, not blocked for it, no natural barrier to it downstream, on edge types 1000, 1100,
  2000, 2300, 1250 and 1350, not in a lake or wetland, with 10 to 10,000 m² fished: the tuning's own (`.tune_base()`,
  `.tune_population()`) with the river-polygon filter lifted. Edge type 1450 stays out. A visit is regulated when the evidence's
  `regulated` is TRUE; those are counted apart and never modelled.
- **River size** is `mad_pick`. Classes, upper-inclusive as `link`'s limit is: up to 1, 1–10, 10–30, 30 to the limit, the limit to
  twice it, above twice it (m³/s). Coho's 30–40 joins 10–30 if it falls under the floor below.
- **Response.** The species caught on the visit. Rainbow trout caught on the same visits are counted beside steelhead.
- **Model.** Binomial, complementary log-log, catch ~ class + log(area) + data set + era + watershed group, as `0291`: under it a
  class's coefficient multiplies the catch rate whatever the area fished. Groups where the species was caught always or never are
  left out of a fit and counted. A class with no catch, or a catch on every visit, carries no ratio.
- **Contrast A, the question.** Above the limit against at or below it, in the groups that hold visits on both sides.
- **Contrast B.** Each class against 10–30 m³/s, all groups.
- Both on every visit and on river-polygon visits alone. A again with the Lower Iskut (`LISR`) left out and with the Kitlope
  (`KITL`) left out, the two groups with most visits above the limits.
- **Intervals.** 200 bootstrap resamples of streams (`blue_line_key`), 2.5 to 97.5 %, seed 549, drawn before the parallel fits. A
  resample in which a class separates counts at its limit (0 or unbounded).
- **Floor.** A class's ratio is reported as `ok` only when the rows the model was fitted to hold at least 30 visits, 10 with the
  species, on 5 streams in 3 groups; otherwise `underpowered`, and the page quotes its raw rate only.
- **Steelhead** gets counts and no ratio.
- **How the result will be read, set now.**
  - *The records support clearing a limit* when the species was caught above it on at least 10 unregulated visits, on at least 5
    streams in at least 3 groups, and the fish measured there were mostly young. The limit says no rearing at all above it, so
    repeated catches on several rivers contradict it; a lower rate than on smaller rivers does not restore it.
  - *How much the large rivers are used* is contrast A's ratio and interval, reported whichever way it points, and never used to
    decide the first point.
  - *The records do not say* when the first test is not met and the species could have been recorded on fewer than 30 of the
    visits above the limit. "Could have been" means the visit's group caught the species at some river size in this population.
  - *The records speak against clearing* when the first test is not met and 30 or more such visits did not catch it. For
    steelhead those visits are split by whether rainbow trout were caught, since crews may have recorded the young as rainbow, and
    by group, since visits to one river are one river's evidence: fewer than 3 such groups also reads as *do not say*.

## Issue context

**If we do it:** the tuned fish habitat definitions for bull trout, chinook, coho, grayling, sockeye, steelhead and westslope cutthroat are drawn on the network link draws, as GeoParquet and PMTiles that a review map reads, first for a few target watershed groups. We can explore them, show them to the people we work with, and learn from what they see. Each species and stage says whether its rule was tuned on fish records or is still link's `default`, and why. When we judge the outputs ready, they are drawn province-wide and a fixed version is released. **If we never do:** the tuned definitions stay in this repo's tables and articles, viewing the habitat they draw needs QGIS, a database and a clone, and errors in them surface only when someone happens to look.

Umbrella for the work. Each member is one piece, planned and run to its PR on its own; this issue holds the order and closes when the last member does. It folds in #220 (fish records, then thresholds, then grades), whose order it keeps.

## Roadmap

1. **Publish for review, on target watershed groups.** The fish records and the thresholds publish as public, versioned sets, as they do now: they are small, and link reads the thresholds by version. The habitat layers and the grades are drawn for a few target groups first, MORR, BULK, PINE and SETN (Morice, Bulkley, Pine, Seton; chosen 2026-12-24, see "Decided (2026-12-24)"), because we can only look at so much at once, and producing and storing province-wide layers for every review round is more than review needs. They are written to a working path each build overwrites; the bucket keeps a replaced copy for 30 days (NewGraphEnvironment/link#334), so a recent mistake can still be recovered.
2. **Review.** A review map reads the layers, for us and for the people we share it with. What we and they notice (errors, omissions, oversights) is weighed, filed as issues where it holds up and retuned where needed, and each new build publishes over the working path. The target groups can change or grow as the work asks. The open tuning work lands here as new versions, not as gates on the first map: the baseline review (#139) and the next retune (#491). Grayling's baseline (#280, #281) and westslope cutthroat (NewGraphEnvironment/link#322) are done.
3. **Release, when we judge the outputs ready.** The definitions drawn province-wide, the grades published as a versioned set, and a fixed copy of the layers kept at a versioned path outside the 30-day cycle. The call is ours, on the evidence and our professional judgment; review informs it and does not hold it.

## What is published

The seven species, from the promoted run (`20261103_0838`, link's minimal network, promoted 2026-11-13 in #120), as `data/thresholds.csv` holds them:

| species | rearing | spawning |
|---|---|---|
| bull trout (BT) | tuned: MAD ≥ 0.35 m³/s, gradient ≤ 10.49 % | tuned: width ≥ 2 m, gradient ≤ 25 %, near-river exception 1 m³/s within 500 m |
| chinook (CH) | tuned: MAD ≥ 0.75 m³/s, gradient ≤ 9 %, 3 m³/s within 1,000 m | no response: link's `default` |
| coho (CO) | tuned: MAD ≥ 0.1 m³/s, gradient ≤ 5.49 %, 3 m³/s within 2,000 m | no response: link's `default` |
| grayling (GR) | tuned: width ≥ 1.5 m, gradient ≤ 5.49 % | no response: link's `default` |
| sockeye (SK) | no stream rule (lake rearing): link's `default` | no response: link's `default` |
| steelhead (ST) | tuned: MAD ≥ 0.5 m³/s, gradient ≤ 8.49 %, 1 m³/s within 250 m | no response: link's `default` |
| westslope cutthroat (WCT) | underpowered (6 groups): link's `default` | no response: link's `default` |

So 6 of the table's 14 species × stage keys carry a tuned rule; `data/thresholds.csv` holds 22 keys over eleven species, and the other four species (chum, kokanee, pink and rainbow trout) carry none. Spawning is tuned for bull trout only, since the tuning reads evidence of spawning for no other species.

The outputs, all in the `fresh-bc` bucket:

| output | where | read by | stage |
|---|---|---|---|
| fish records, `knowledge/fdis/v3` (#219) | `knowledge/`, versioned | anyone (the prefix is public) | 1 |
| thresholds, `knowledge/thresholds/v1` (#219), which link's `default_tuned` reads | `knowledge/`, versioned | anyone | 1 |
| grades: each segment's expected use per species and stage | a private path, overwritten per build | us and the review map, inside the habitat GeoParquet | 1 |
| habitat GeoParquet: one row per segment × species × stage, geometry cut from the Freshwater Atlas at the segment's measures, with the tuned and `default` flags, the grade and the key's status (tuned, underpowered, no response, no stream rule) | link's `habitat/`, overwritten per build | us and the review map | 1 |
| PMTiles of the GeoParquet | link's `habitat/`, overwritten per build | the review map | 1 |
| grades, `knowledge/habitat_grade/v1` | `knowledge/`, versioned | anyone | 3 |
| the released layers | a versioned path outside the 30-day cycle | anyone | 3 |

## What link draws of the tuned rules

Read from the thresholds link's target-group build logged (2026-12-26). The review map says this for each key, beside its status; #302's key table carries it.

| key | drawn | how it differs from the published rule |
|---|---|---|
| bull trout rearing | the published rule | - |
| bull trout spawning | part | sizes streams by flow (at least 0.041 m³/s), not width; stops at 5.49 %, not 25 % |
| chinook rearing | part | leaves out streams above 100 m³/s |
| coho rearing | part | leaves out streams above 40 m³/s |
| steelhead rearing | part | leaves out streams above 60 m³/s |
| grayling rearing | link's `default` thresholds | sizes streams by flow (at least 0.021 m³/s), not width |

The upper flow limits on chinook, coho and steelhead rearing are link's own, from no fish record. In the Bulkley and Morice trial build (2026-12-13) they left out the Bulkley River main stem for all three, and the lower Morice River for coho and steelhead. Whether to clear them, label them or score them is NewGraphEnvironment/link#690.

link's `default` sizes these four groups by channel width and the tuned build sizes them by flow, so the lines drawn for a key on `default`'s thresholds (grayling rearing, sockeye spawning, and the spawning of chinook, coho, grayling and steelhead) are not exactly the lines `default` itself draws. Coho rearing has a tuned rule and no grade: its curve predicts held-out groups no better than no rule, so its grades are withheld. Westslope cutthroat has no lines here: link models it in none of the four groups.

## Members

| issue | piece | waits on |
|---|---|---|
| #219 | `0325` names the minimal network and publishes the thresholds alone; then upload `knowledge/fdis/v3` and `knowledge/thresholds/v1`, each on Al's word. Code merged in PR #319; `knowledge/thresholds/v1` uploaded 2026-12-04 and checked against its manifest; `knowledge/fdis/v3` uploaded 2026-12-23 from the published build (16 tables, every sha256 matched), on Al's word of 2026-12-22; closed 2026-12-24 by PR #514 | - |
| #339 | The archive's batch of 2026-11-29 stores the `fdis_sites.csv` with #231's site span (`081ef5be…`), and #219 records a fresh `PULL=TRUE` restore that gave it (2026-12-04); every ask met; closed 2026-12-05 by PR #360 | - |
| #365 | `0299` publishes v3 from the restored published evidence: names a build from before receipts by its visit tables' md5s, the run archive stores `bcfishobs_fdis_match` and `access_check`, and #219's recipe runs `0290`, `0294` and `0296`; done in PR #366, closed 2026-12-18 | - |
| #276 | Score bcfishpass's example parameter sets on chinook, so the review can say how the tuned rule compares. Done in PR #325 (knowledge 0.7.0): every set trails the tuned chinook rearing rule, 210 to 262 units of held-out deviance behind the best, at about link's `default`; spawning was scored in #323 (PR #362, knowledge 0.10.0) against bcfishpass's known spawning reaches (`research/parameter_sets.md`, "Spawning") | - |
| NewGraphEnvironment/link#480 | `default_tuned` reads `knowledge/thresholds/v1` (link#346; WCT is link#322, GR link#343); done in NewGraphEnvironment/link#586, closed 2026-12-05 | - |
| NewGraphEnvironment/link#540 | Build `default_tuned`'s thresholds on the parent gradient for the target groups (MORR, BULK, PINE and SETN, chosen 2026-12-24), with the full and minimal builds, downstream groups and `streams_parent` those groups need, and its habitat export. link's study-area runs at the current version run through recompute since NewGraphEnvironment/link#531 closed (2026-12-01), so both its waits are met. Built and exported 2026-12-26 (run `20261226_011920-2e8703f0`, config `default_tuned_parent`), done in NewGraphEnvironment/link#680, closed the same day | NewGraphEnvironment/link#480 merged; NewGraphEnvironment/link#531 merged |
| #302 | Grade link's tuned build for the target groups with the published curves, on the published scale, written to the private `habitat/review_grade/` link's GeoParquet reads, not to `knowledge/`. Run, checked, uploaded and read back 2026-12-26 (902,391 rows, 58,816 km graded; `research/review_grades.md`); closed 2026-12-27 by PR #538 | NewGraphEnvironment/link#540 merged |
| NewGraphEnvironment/link#332 | The habitat GeoParquet for the target groups: link's export cut from the Freshwater Atlas at its measures, with the thresholds' status and the grades. Built and uploaded 2026-12-28 to the private `s3://fresh-bc/habitat/review_segment/`, which each build replaces: `segments.parquet` (1,711,228 rows, one per segment, species and stage, on 199,189 segments, 61 MB), `keys.parquet` and `receipt.json`; its columns are in link's `inst/extdata/review_segment_v1.yaml`. Chum, kokanee, pink and rainbow trout have no rows: no key names them. Done in NewGraphEnvironment/link#693, closed the same day | #302 merged |
| NewGraphEnvironment/link#694 | Next. PMTiles of that GeoParquet for the target groups, with each segment's grade and what its rule is. If NewGraphEnvironment/link#690 removes the untuned flow limits, the build, the grades and the GeoParquet are made again, and these tiles from them | NewGraphEnvironment/link#332 merged |
| NewGraphEnvironment/link#335 | PMTiles of the GeoParquet, per build, to the same working path. Closed 2026-12-01 (NewGraphEnvironment/link#559) with what it delivered: one province-wide PMTiles file per config, built from the published parts, before the habitat export it waited on; the grade-bearing target-group tiles are NewGraphEnvironment/link#694 | - |
| NewGraphEnvironment/link#490 | Stage 3: province-wide `default_parent` build: link's full network, read through the minimal network's slope. Run in link's backlog move 17 (NewGraphEnvironment/link#502) | - |
| #303 | Stage 3: `0310` and `DEV=1 0320` on link's new provincial builds; each key's pick beside the published one, so the release is drawn from picks read on the build that draws it. A retune or promotion is on Al's word | NewGraphEnvironment/link#490 merged |

Rows 1 and 2 do not wait on each other. link#490 runs on link's own backlog whenever it is reached; the review does not wait on it.

## To file when reached

- Stage 3, the release: the tuned build and regrade province-wide, `knowledge/habitat_grade/v1`, the GeoParquet and PMTiles at a versioned path outside the 30-day cycle, what "ready" means (the issues we choose to settle first, the rest deferred by name), and whether the release gets a DOI.

## Decided (2026-11-29)

- **Publish, then release.** The work publishes for review first; a release follows when we judge the outputs ready.
- **Target watershed groups first.** Review starts on a few groups, chosen when the tuned build is reached; province-wide layers wait for the release.
- **Link's network draws the layers:** `default_tuned`'s thresholds on the parent gradient. It keeps #220's order: grades only once they sit on the network link draws.
- **link writes the GeoParquet and the PMTiles** (NewGraphEnvironment/link#332, NewGraphEnvironment/link#335). Habitat and segments are link's to publish (decided in NewGraphEnvironment/floodplains#123), and one writer keeps one contract.
- **Grayling publishes on its current pick**, and a new version follows #280.
- **The keys with no tuned rule show on the review map** as link's `default`, each labelled with its status (underpowered, no response, no stream rule): review is where a reader says whether a `default` is good enough. In the first four groups westslope cutthroat has a status and no lines: link models it in none of them.
- **PMTiles for the web map, GeoParquet for the data.** PMTiles serves every zoom from one file in the bucket by HTTP range requests: no server, a viewer fetches only the tiles in view, and a private file is read through signed URLs. gq's `gq_mapgl_style()` turns the style registry into MapLibre paint, so the map draws in the same styles as QGIS. Measured 2026-11-28 on chinook rearing's segments where the tuned or the `default` rule draws rearing (410,012 segments in 125 groups, full-resolution lines, 12 columns, GDAL 3.13, from the #92-era comparison GeoPackage):

  | format | size | write | to draw one group (BULK) | to draw the province |
  |---|---|---|---|---|
  | GeoPackage (source) | 184 MB | | | |
  | GeoParquet (ZSTD, bbox column, sorted by group) | 74 MB | 3 s | a reader prunes row groups by group; a browser needs DuckDB-Wasm | the whole file: no generalised geometry |
  | FlatGeobuf (spatial index) | 176 MB | 1 s | about 7.9 MB fetched by range request | the whole file: no overviews |
  | PMTiles, zoom 5 to 13, all 12 columns | 205 MB | 247 s | a few tiles per view | a few tiles per view |
  | PMTiles, zoom 5 to 12, 3 columns | 74 MB | 114 s | a few tiles per view | a few tiles per view |

  A QGIS tile server was set aside: our QGIS Server web map measured 9.0 s for one whole-watershed GetMap of its heaviest theme (2026-11-28), and it needs a host running. GDAL warned that some low-zoom tiles passed 500 kB and were drawn at lower resolution; on target groups the tiles are far smaller, and tippecanoe's feature dropping is the answer if it shows province-wide.

## Decided (2026-12-24)

- **The first review map draws MORR, BULK, PINE and SETN** (Morice, Bulkley, Pine, Seton). Together they hold, for every tuned rule, at least one group where it was scored against fish records (what link draws of each rule is another matter, see "What link draws of the tuned rules"): bull trout rearing in all four, bull trout spawning in the Morice, chinook in the Morice and Seton, coho in the Morice, Bulkley and Seton, grayling in the Pine and steelhead in the Seton. link's trial maps drew the Morice and Bulkley on its full network; the review map draws them on the parent gradient, with each segment's grade. Read from `data/thresholds_groups.csv` (the groups each rule was scored on) and `data/compare/<key>_compare.csv` (the km each rule draws on link's minimal network) at `e2bcf154`. Westslope cutthroat is scored in none of the four. The groups can change or grow as the review asks; each added group costs link a build of it and of the groups downstream of it.
- **Steelhead counts as a tuned definition.** Its rearing rule is `fitted` in `data/thresholds.csv` and link's tuned config draws it, so "What is published" lists it and counts six tuned keys. Nothing published changes.

## Not here

- The review map's hosting for the people we work with, and how their comments are collected: shared infrastructure for review across our work (floodplains, study designs and others), tracked outside this repo.
- Retuning and promotion stay with the tuning and the backlog; the baseline review is #139's track.

## Decisions

### Answered at the plan gate, 2026-12-22

1. link's PMTiles member closed on what it delivered: (a)

### Answered at the plan gate, 2026-12-24

- 1 Which watershed groups does the first: c
- 2 Does the umbrella count steelhead: a

### Open at park, 2026-12-25

1. **What should the review map say where link does not draw the published tuned rule in full?** Six keys count as tuned in #301. Link draws one as published, bull trout rearing. Bull trout spawning stops at gentler streams, grayling rearing is link's `default` unchanged, and chinook, coho and steelhead rearing leave out the largest rivers.
   - (a) Recommended: say so. Each key keeps its status word (tuned, underpowered, no response, no stream rule) and gains a second field for what is drawn (the published rule, part of it, or link's `default`), with the difference in words. Reviewers then know which lines test the tuning. Nothing published changes, and the field can be dropped later.
   - (b) keep the status word alone. All six read "tuned", and a reviewer's comment on the grayling lines would be taken as a comment on the tuning when it is about link's `default`. Adding the field later means replacing the files and changing link's reader.
   If not answered: the build adds the second field, as (a).
2. **Where in the bucket should the private grades sit?** Link's map files will read them from there, so moving them later means a change in link too.
   - (a) Recommended: `habitat/review_grade/`, inside the folder that holds link's habitat layers. It is private already, and a replaced copy is already deleted after 30 days, as #301 says. No bucket setting changes.
   - (b) a new folder, `review/`, kept apart from link's. It is private too, but replaced copies would be kept for good until you approve a new deletion rule for it.
   If not answered: `habitat/review_grade/`, as (a).

### Answered at the plan gate, 2026-12-26

- 1 What should the review map say where: a (say so. Each key keeps its status word (tuned, underpowered, no response, no stream rule) and gains a second field for what is drawn (the published rule, part of it, or link's default), with the difference in words. Reviewers then know which lines test the tuning. Nothing published changes, and the field can be dropped later.)
- 2 Where in the bucket should the private: a (habitat/review_grade/, inside the folder that holds link's habitat layers. It is private already, and a replaced copy is already deleted after 30 days, as #301 says. No bucket setting changes.)

### Open at park, 2026-12-26

None left open: each was answered in the planning session.


## Results, 2026-12-28

- Counts reproduce the exploration (chinook 61 of 172, coho 95 of 224, steelhead 0 of 177). Two runs gave byte-identical
  `data/large_river_use.csv`; a count written with Python's standard library agrees on all 72 class rows.
- Read by the rules set before the fit: the records support clearing chinook's and coho's limits; steelhead's do not say.
- **Added to the specification after a draft run:** a class that separates inside the groups that inform it, without being empty,
  counts at its limit in a resample. It is found by its likelihood being flat outwards, not by the size of its ratio.
- **The first published intervals were wrong and are replaced (review round 1).** Resamples were started at the full data's fit
  to save time, and a step that lowered nothing was still taken, so some stopped short of the maximum: up to 18 of 200 chinook
  resamples were lost and others gave a false ratio. The fit was rebuilt to end only at the maximum. No ratio, count or verdict
  moved; chinook's 100-200 m3/s interval went from 0 with no upper end to 0.17 to 42.
- **Moved from the plan:** the bootstrap is not parallel. Partialling the group effects out makes a fit about 0.01 s, so the
  whole script takes about 20 s on one core of a quiet machine. Every full-data fit is held to `glm()`, and over 480 resamples in
  eight contrasts no fit had a worse deviance than `glm()`'s and 17 had a better one.
- **Beyond the plan:** two reports already in the group library describe young steelhead and chinook rearing on the Bulkley and
  Morice main stems, and coho mostly in the Morice's side channels, which answers steelhead there where the visits cannot. The page joins the evidence gate's quoted files.
- poppler 26.04.0 aborts on Bustard & Schell 2002 with `-bbox-layout`, so the quote gate stops on a machine holding it; 26.08.0
  reads the file, and all 7 quotes verify.
- **The Province's records were read by where they were placed, not by what they are (review round 3).** All 11 steelhead fry on
  the Morice are from its releases database, stocked fish, and 29 records on the Bulkley above the limits belong to creeks. Both
  are now left out, and steelhead are read under `ST`, `SST` and `WST`; the exploration's counts above include them. Neither of
  the last two codes occurs in the electrofishing evidence, so its steelhead counts stand.
- **The same question asked of the visits:** the crew's stream code names the large river wherever it can be checked (14 chinook,
  43 coho and 12 steelhead visits above the limits) and another stream nowhere.
- **Round 4, the enumeration:** 150 published sentences and 32 columns or codes checked; 8 and 4 failed, all fixed. The Province's
  records paragraph had failed twice, so it is cut to what the records can carry: a 1999 juvenile steelhead survey of the Bulkley
  that wrote rainbow trout and no steelhead, and the releases.
- **What had been seen before the specification** was more than its opening line says: the exploration table above holds the
  shares for the classes from 10 m3/s to each limit, on nearly the same visits. The reading rules' own inputs above the limits
  (visits, catches, streams, groups) were known too, as it says. Only the ratios and the fish sizes were unseen (review round 1).
