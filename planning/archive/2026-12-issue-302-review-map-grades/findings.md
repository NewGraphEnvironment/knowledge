# Findings — Tune the habitat definitions and review them on a map (#301)

## Issue context

**If we do it:** the tuned fish habitat definitions for bull trout, chinook, coho, grayling, sockeye, steelhead and westslope cutthroat are drawn on the network link draws, as GeoParquet and PMTiles that a review map reads, first for a few target watershed groups. We can explore them, show them to the people we work with, and learn from what they see. Each species and stage says whether its rule was tuned on fish records or is still link's `default`, and why. When we judge the outputs ready, they are drawn province-wide and a fixed version is released. **If we never do:** the tuned definitions stay in this repo's tables and articles, viewing the habitat they draw needs QGIS, a database and a clone, and errors in them surface only when someone happens to look.

Umbrella for the work. Each member is one piece, planned and run to its PR on its own; this issue holds the order and closes when the last member does. It folds in #220 (fish records, then thresholds, then grades), whose order it keeps.

## Roadmap

1. **Publish for review, on target watershed groups.** The fish records and the thresholds publish as public, versioned sets, as they do now: they are small, and link reads the thresholds by version. The habitat layers and the grades are drawn for a few target groups first, MORR, BULK, PINE and SETN (Morice, Bulkley, Pine, Seton; chosen 2026-12-24, see "Decided (2026-12-24)"), because we can only look at so much at once, and producing and storing province-wide layers for every review round is more than review needs. They are written to a working path each build overwrites; the bucket keeps a replaced copy for 30 days (NewGraphEnvironment/link#334), so a recent mistake can still be recovered.
2. **Review.** A review map reads the layers, for us and for the people we share it with. What we and they notice (errors, omissions, oversights) is weighed, filed as issues where it holds up and retuned where needed, and each new build publishes over the working path. The target groups can change or grow as the work asks. The open tuning work lands here as new versions, not as gates on the first map: grayling's baseline (#280, #281), westslope cutthroat (NewGraphEnvironment/link#322, inside NewGraphEnvironment/link#480), and the baseline review (#139).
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

So 6 of the table's 14 species × stage keys carry a tuned rule; `data/thresholds.csv` holds 22 keys over eleven species, and the other four species (chum, kokanee, pink and rainbow trout) carry none. Electrofishing does not sample spawning, so spawning is tuned for bull trout only.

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

## Members

| issue | piece | waits on |
|---|---|---|
| #219 | `0325` names the minimal network and publishes the thresholds alone; then upload `knowledge/fdis/v3` and `knowledge/thresholds/v1`, each on Al's word. Code merged in PR #319; `knowledge/thresholds/v1` uploaded 2026-12-04 and checked against its manifest; `knowledge/fdis/v3` uploaded 2026-12-23 from the published build (16 tables, every sha256 matched), on Al's word of 2026-12-22; closed 2026-12-24 by PR #514 | - |
| #339 | The archive's batch of 2026-11-29 stores the `fdis_sites.csv` with #231's site span (`081ef5be…`), and #219 records a fresh `PULL=TRUE` restore that gave it (2026-12-04); every ask met; closed 2026-12-05 by PR #360 | - |
| #365 | `0299` publishes v3 from the restored published evidence: names a build from before receipts by its visit tables' md5s, the run archive stores `bcfishobs_fdis_match` and `access_check`, and #219's recipe runs `0290`, `0294` and `0296`; done in PR #366, closed 2026-12-18 | - |
| #276 | Score bcfishpass's example parameter sets on chinook, so the review can say how the tuned rule compares. Done in PR #325 (knowledge 0.7.0): every set trails the tuned chinook rearing rule, 210 to 262 units of held-out deviance behind the best, at about link's `default`; spawning was scored in #323 (PR #362, knowledge 0.10.0) against bcfishpass's known spawning reaches (`research/parameter_sets.md`, "Spawning") | - |
| NewGraphEnvironment/link#480 | `default_tuned` reads `knowledge/thresholds/v1` (link#346; WCT is link#322, GR link#343); done in NewGraphEnvironment/link#586, closed 2026-12-05 | - |
| NewGraphEnvironment/link#540 | Build `default_tuned`'s thresholds on the parent gradient for the target groups (MORR, BULK, PINE and SETN, chosen 2026-12-24), with the full and minimal builds, downstream groups and `streams_parent` those groups need, and its habitat export. link's study-area runs at the current version run through recompute since NewGraphEnvironment/link#531 closed (2026-12-01), so both its waits are met and it is free in link | NewGraphEnvironment/link#480 merged; NewGraphEnvironment/link#531 merged |
| #302 | Regrade every key on the tuned build for the target groups, written to a private path link's GeoParquet reads, not to `knowledge/` | NewGraphEnvironment/link#540 merged |
| NewGraphEnvironment/link#332 | (its issue's title still says GeoPackage; the format was decided as GeoParquet on 2026-11-29) The habitat GeoParquet for the target groups: link's export cut from the Freshwater Atlas at its measures, with the thresholds' status and the grades, to a private working path each build overwrites | #302 merged |
| NewGraphEnvironment/link#335 | PMTiles of the GeoParquet, per build, to the same working path. Closed 2026-12-01 (NewGraphEnvironment/link#559) with what it delivered: one province-wide PMTiles file per config, built from the published parts, before the habitat export it waited on; the grade-bearing target-group tiles are under "To file when reached" | - |
| NewGraphEnvironment/link#490 | Stage 3: province-wide `default_parent` build: link's full network, read through the minimal network's slope. Run in link's backlog move 17 (NewGraphEnvironment/link#502) | - |
| #303 | Stage 3: `0310` and `DEV=1 0320` on link's new provincial builds; each key's pick beside the published one, so the release is drawn from picks read on the build that draws it. A retune or promotion is on Al's word | NewGraphEnvironment/link#490 merged |

Rows 1 and 2 do not wait on each other. link#490 runs on link's own backlog whenever it is reached; the review does not wait on it.

## To file when reached

- The review map's tiles for the target groups, carrying each segment's grade and its key's status (tuned, underpowered, no response, no stream rule), from link's habitat export once #302's grades are in it: NewGraphEnvironment/link#335 delivered province-wide tiles per config without them (decided at #301's member plan gate, 2026-12-22).
- Stage 3, the release: the tuned build and regrade province-wide, `knowledge/habitat_grade/v1`, the GeoParquet and PMTiles at a versioned path outside the 30-day cycle, what "ready" means (the issues we choose to settle first, the rest deferred by name), and whether the release gets a DOI.

## Decided (2026-11-29)

- **Publish, then release.** The work publishes for review first; a release follows when we judge the outputs ready.
- **Target watershed groups first.** Review starts on a few groups, chosen when the tuned build is reached; province-wide layers wait for the release.
- **Link's network draws the layers:** `default_tuned`'s thresholds on the parent gradient. It keeps #220's order: grades only once they sit on the network link draws.
- **link writes the GeoParquet and the PMTiles** (NewGraphEnvironment/link#332, NewGraphEnvironment/link#335). Habitat and segments are link's to publish (decided in NewGraphEnvironment/floodplains#123), and one writer keeps one contract.
- **Grayling publishes on its current pick**, and a new version follows #280.
- **The keys with no tuned rule show on the review map** as link's `default`, each labelled with its status (underpowered, no response, no stream rule): review is where a reader says whether a `default` is good enough.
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

- **The first review map draws MORR, BULK, PINE and SETN** (Morice, Bulkley, Pine, Seton). Together they put every tuned rule on the map in at least one group where it was scored against fish records: bull trout rearing in all four, bull trout spawning in the Morice, chinook in the Morice and Seton, coho in the Morice, Bulkley and Seton, grayling in the Pine and steelhead in the Seton. link's trial maps drew the Morice and Bulkley on its full network; the review map draws them on the parent gradient, with each segment's grade. Read from `data/thresholds_groups.csv` (the groups each rule was scored on) and `data/compare/<key>_compare.csv` (the km each rule draws on link's minimal network) at `e2bcf154`. Westslope cutthroat is scored in none of the four. The groups can change or grow as the review asks; each added group costs link a build of it and of the groups downstream of it.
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







## What was read for the plan (2026-12-25)

- Published run `20261103_0838`, on link's minimal build (run `20261102_203300-60ab009d`). Grade records:
  `grade_withheld` is TRUE for coho and westslope cutthroat rearing, FALSE for bull trout rearing and spawning, chinook,
  grayling and steelhead rearing.
- Reference rates in that run's log (four decimals): bull trout rearing 0.2283, bull trout spawning 0.2169, chinook
  0.1605, coho 0.5006, grayling 0.0971, steelhead 0.1766, westslope cutthroat 0.4854.
- The five graded keys' archived tables are 87 to 192 MB each, compressed.
- Link's tuned thresholds on its build branch: bull trout spawning gradient 0.0549 and flow 0.041 m³/s, with the
  published near-river pair (1 m³/s within 500 m); grayling rearing gradient 0.0549 and flow 0.021 m³/s. The published
  rules are `width>=2|g<=0.25|Q1@D500` and `width>=1.5|g<=0.0549|none`.
- Link's tuned build reads wet's flows with main stems filled and a 0 as no value. The grade reads them as the curves
  were fitted: a segment with none takes its parent line's, and a 0 stays. So a few main-stem segments are sized
  differently by the rule link draws and by the grade beside it.
- Link's tuned table against its `default`, cell by cell: grayling, sockeye and westslope cutthroat rows are identical.
  Rearing's upper flow limits are 100 m³/s for chinook, 40 for coho and 60 for steelhead; bull trout and grayling have none.
  Chinook's near-river scope is `both` in the tuned bundle and `wetland_flow` in `default`; the published scope is `both`.
- The bucket's policy grants public reads by a list of prefixes, and neither `habitat/` nor `review/` is on it. Replaced
  copies expire after 30 days under `habitat/`; a new top-level prefix has no such rule until one is added.
- Rounding, simulated on 300,000 rows: the median of `rate / grade` recovers the reference to 4e-9, while recomputing the
  grade misses the fifth figure on 51 % of rows.
- `knw_publish()` refuses to overwrite a set whose columns changed. On an overwritten path a change of columns
  therefore needs the old manifest removed first, on purpose.

## The rehearsal (2026-12-26, nothing uploaded)

`0326` and three stages of `review_grade_check.R` at `f2eb79a3` on link's build `20261226_011920-2e8703f0` (link
`ec033c70`, its pull request not merged), on the database's host. It is not the Phase 3 run.

- Every refusal check passed on the real build. 1.1 min, with nearly every walk already cached.
- 902,391 segment rows; 227,550 graded, 58,816 km. Coho rearing's 152,412 rows are there, all `withheld`.
- **Known answers** (published minimal build; BULK, and PINE for grayling): no distance differs; one segment of 36,272
  has another size for bull trout, chinook and steelhead rearing. It has no flow of its own and its parent line's was a
  tie, which #161 settled after the published grades were made. Every other rate and grade is the published one.
- **Beside the published grades**, on stretches accessible in both builds: graded km agree to under 1 km in every key and
  group; the largest move in a mean grade is 0.016 (steelhead, Bulkley, 0.154 against 0.170). The limits are 0.1 and 10 %.
- **Against link's published export:** every row joins one to one on the exact position, `accessible` the same, for all six keys
  with rows.
- **Rehearsed again on `8d81eb32`**, with the checks' passes recorded: all three stages pass, a second build of the set
  has the same sha256 on every part, and the gate an upload goes through accepts it. Nothing was uploaded. The same on the
  final code (`19b6538f`).
- Grades are higher on the lines link draws than on the accessible ones it does not, for every rearing key (chinook in the
  Bulkley 0.48 against 0.07). For bull trout spawning they are lower (0.57 against 0.66 there), because link stops at a
  5.49 % gradient and the curve still expects use above it: the refit the owner is waiting for.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| The median of `rate / grade` fell outside the interval the rows allow (bull trout spawning) | The middle of the interval every row shares |
| `STAGE=known` failed on one segment's rate | A tied parent flow from before #161: the check now names that case and bounds it |
| `STAGE=export` printed its pass and then ran part of another stage | A new copy of the script was put over it mid-run; `Rscript` reads as it goes. Rerun on committed code, where it passes |
