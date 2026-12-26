# Findings — Tune the habitat definitions and review them on a map (#301)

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

link's `default` sizes these four groups by channel width and the tuned build sizes them by flow, so the lines drawn for a key on `default`'s thresholds (grayling rearing and every key with no tuned rule but sockeye rearing) are not exactly the lines `default` itself draws. Coho rearing has a tuned rule and no grade: its curve predicts held-out groups no better than no rule, so its grades are withheld.

## Members

| issue | piece | waits on |
|---|---|---|
| #219 | `0325` names the minimal network and publishes the thresholds alone; then upload `knowledge/fdis/v3` and `knowledge/thresholds/v1`, each on Al's word. Code merged in PR #319; `knowledge/thresholds/v1` uploaded 2026-12-04 and checked against its manifest; `knowledge/fdis/v3` uploaded 2026-12-23 from the published build (16 tables, every sha256 matched), on Al's word of 2026-12-22; closed 2026-12-24 by PR #514 | - |
| #339 | The archive's batch of 2026-11-29 stores the `fdis_sites.csv` with #231's site span (`081ef5be…`), and #219 records a fresh `PULL=TRUE` restore that gave it (2026-12-04); every ask met; closed 2026-12-05 by PR #360 | - |
| #365 | `0299` publishes v3 from the restored published evidence: names a build from before receipts by its visit tables' md5s, the run archive stores `bcfishobs_fdis_match` and `access_check`, and #219's recipe runs `0290`, `0294` and `0296`; done in PR #366, closed 2026-12-18 | - |
| #276 | Score bcfishpass's example parameter sets on chinook, so the review can say how the tuned rule compares. Done in PR #325 (knowledge 0.7.0): every set trails the tuned chinook rearing rule, 210 to 262 units of held-out deviance behind the best, at about link's `default`; spawning was scored in #323 (PR #362, knowledge 0.10.0) against bcfishpass's known spawning reaches (`research/parameter_sets.md`, "Spawning") | - |
| NewGraphEnvironment/link#480 | `default_tuned` reads `knowledge/thresholds/v1` (link#346; WCT is link#322, GR link#343); done in NewGraphEnvironment/link#586, closed 2026-12-05 | - |
| NewGraphEnvironment/link#540 | Build `default_tuned`'s thresholds on the parent gradient for the target groups (MORR, BULK, PINE and SETN, chosen 2026-12-24), with the full and minimal builds, downstream groups and `streams_parent` those groups need, and its habitat export. link's study-area runs at the current version run through recompute since NewGraphEnvironment/link#531 closed (2026-12-01), so both its waits are met. In progress: built 2026-12-26 (run `20261226_011920-2e8703f0`, config `default_tuned_parent`) and exported, its pull request open | NewGraphEnvironment/link#480 merged; NewGraphEnvironment/link#531 merged |
| #302 | Grade link's tuned build for the target groups with the published curves, on the published scale, written to the private `habitat/review_grade/` link's GeoParquet reads, not to `knowledge/`. The code and its checks are written and rehearsed on the build (2026-12-26); the run waits | NewGraphEnvironment/link#540 merged |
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








## What was read for the plan (2026-12-26)

- #302's body holds the run's steps, the columns link reads and the build to grade. Its code merged in PR #533; the archive
  is `planning/archive/2026-12-issue-302-review-map-grades/`.
- The build's schema, read in its database: `log_recompute` holds BULK, MORR, PINE and SETN, run
  `20261226_011920-2e8703f0`, config `default_tuned_parent`, link `ec033c70`, not dirty, all finished; `streams` has 199,189
  rows. The same database holds the published minimal build, run `20261102_203300-60ab009d`, for the known answers.
- The flow table's comment there: scenario historical, built 2026-10-24T12:23:01Z, wet `b4bbc50`.
- Link's export manifest: config `default_tuned_parent`, exported 2026-12-26T01:57:51Z, the same run, scope the four groups,
  tokens `cut-full-top-5 acc-v11 grad-parent-2 q-wet-fill`.
- `git diff 19b6538f..19decca5` over the code, the registers and the tracked tables: `DESCRIPTION`, `scripts/README.md`,
  one low-flow script and its log. Of these the grading reads `DESCRIPTION`.
- `habitat/review_grade/` holds no object.
- The rehearsal's comparison, by key and group (mean grade on the build, then published): the largest moves are steelhead
  in the Bulkley (0.154, 0.170), chinook in the Bulkley (0.170, 0.182) and steelhead in the Morice (0.237, 0.245).
- `LOG=` on the check script appends; on the grading script it overwrites. So the two never share a file.

## The rehearsal's figures by key and group (2026-12-26, the same build)

Km graded, without a grade for want of a size, and not accessible; km link draws, and how much of it is graded; the mean grade
on accessible segments link draws, and on those it does not.

| key | group | graded | no size | not accessible | drawn | drawn, graded | mean drawn | mean not drawn |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| BT_rear | BULK | 7656 | 5 | 6981 | 1452 | 1451 | 0.61 | 0.19 |
| BT_rear | MORR | 4815 | 11 | 4207 | 1284 | 1279 | 0.52 | 0.20 |
| BT_rear | PINE | 5529 | 9 | 9277 | 1047 | 1047 | 0.59 | 0.20 |
| BT_rear | SETN | 3072 | 1 | 22947 | 1365 | 1365 | 0.56 | 0.30 |
| BT_spawn | BULK | 4798 | 2863 | 6981 | 1940 | 1797 | 0.57 | 0.66 |
| BT_spawn | MORR | 2777 | 2050 | 4207 | 1050 | 964 | 0.57 | 0.61 |
| BT_spawn | PINE | 3409 | 2129 | 9277 | 1652 | 1531 | 0.61 | 0.68 |
| BT_spawn | SETN | 2232 | 841 | 22947 | 926 | 876 | 0.58 | 0.67 |
| CH_rear | BULK | 5160 | 4 | 9478 | 1233 | 1230 | 0.48 | 0.07 |
| CH_rear | MORR | 3326 | 11 | 5696 | 1328 | 1322 | 0.64 | 0.05 |
| CH_rear | SETN | 1504 | 1 | 24515 | 904 | 903 | 0.72 | 0.26 |
| GR_rear | PINE | 1852 | 804 | 12159 | 1039 | 1016 | 0.58 | 0.36 |
| ST_rear | BULK | 6549 | 5 | 8089 | 1351 | 1349 | 0.53 | 0.06 |
| ST_rear | MORR | 4069 | 11 | 4953 | 1247 | 1242 | 0.62 | 0.07 |
| ST_rear | SETN | 2067 | 1 | 23952 | 1048 | 1047 | 0.73 | 0.21 |

CO_rear has rows in BULK, MORR and SETN (14,642, 9,033 and 26,020 km), all withheld; link draws 1,857, 1,559 and 954 km.

## Errors Encountered

| Error | Resolution |
|-------|------------|
