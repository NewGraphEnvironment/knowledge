# Findings — Tune the habitat definitions and review them on a map (#301)

## Exploration, 2026-12-29

**No listed member of #301 is free in this repo.** #557 is claimed by another session; #303 waits on `link`'s province-wide
build, which the owner holds; the grades page with the Elk River in it is PR #556, open and green. The review map's viewer is
tracked outside this repo.

**The gap.** The map's fourth note, in the tiles' `keys.json` of 2026-12-29: "Rearing drawn on a large river is the whole
channel line, and fish records come from the river's margins. Young chinook and coho are caught there. The electrofishing
records neither support nor oppose steelhead rearing on rivers above 60 m³/s, though two reports describe it in the Bulkley and
Morice rivers. Westslope cutthroat on the Elk River was not checked." Bull trout is not named.

**The limits in `link`** (`parameters_habitat_thresholds.csv`, its main branch, 2026-12-29): `rear_mad_max` is 40 for cutthroat in
`default` and `default_tuned` and open (9999) in `default_tuned_review`; bull trout's is open in all three. The review config's
README says `default_tuned` would take a fitted cutthroat rule's slope and minimum "but not the open maximum". No row of
`data/literature_evidence.csv` states an upper flow for either species.

**First counts,** on the published evidence (`visits_link.csv` `c746c582…`, `visits_species.csv` `6a2e28f1…`), #549's population
(the tuning's own with the river-polygon filter lifted), unregulated rivers:

| m³/s | cutthroat visits | caught | bull trout visits | caught |
|---|---:|---:|---:|---:|
| up to 1 | 1,395 | 371 | 10,153 | 855 |
| 1–10 | 608 | 254 | 2,486 | 692 |
| 10–30 | 73 | 17 | 481 | 84 |
| 30–60 | 53 | 14 | 233 | 57 |
| 60–100 | 47 | 0 | 138 | 12 |
| 100–200 | 7 | 0 | 57 | 2 |
| over 200 | 0 | 0 | 116 | 43 |

- **Cutthroat above 40 m³/s:** 99 visits, 9 caught, on 7 streams in 7 groups. Every catch is on the Elk River (9 of 28 visits,
  2005–2014, 45 to 55 m³/s). None on the Slocan (36), Kettle (11), Illecillewaet (9), Kootenay (7 and 2), Lardeau (4) and Duncan
  (2). Three of those groups (`DUNC`, `SLOC`, `UARL`) caught no cutthroat at any size in this population, so their 51 visits
  could hardly have shown it. In `KETL`, `KOTR` and `SMAR` cutthroat were caught on smaller streams (4 of 206, 55 of 171, 51 of
  96), and their 20 visits above 40 caught none.
- **Size of those cutthroat:** 20 measured on 7 of the 9 visits: 6 under 70 mm, 13 of 70 to 149 mm, one of 428 mm. Six of
  the 7 visits hold a fish under 150 mm.
- **Bull trout above 100 m³/s:** 173 visits, 45 caught, 43 of them on the Iskut River (`LISR` 39, `ISKR` 4), one each on the
  Klinaklini and Bell-Irving. One fish was measured (77 mm). On regulated rivers above 100: 210 of 1,479 visits.
- **In the map's groups,** unregulated: no bull trout visit above 100 m³/s. Above 30: Elk River group 30 visits (5 caught), Pine 26
  (1). The Bridge, regulated: 7 of 90 visits between 30 and 100 m³/s, and 11 of 30 just above 100. The Bulkley and Morice main
  stems have next to no visits (#549).
- **Size of the bull trout on the Elk above 30 m³/s:** 15 fish measured on 3 of the 5 visits: ten of 59 to 72 mm on two visits, and
  five of 282 to 524 mm.
- **Visits with an area too small to count.** On the Kettle above 40 m³/s, 203 visits of 2010 recorded no cutthroat and an area
  of 1 m², under the population's 10 m². They read as point samples or a placeholder, and stay out, as in #549.
- **The tuning's own population** holds no unregulated cutthroat visit above 40 m³/s, 8 bull trout visits above 30 and one
  above 60. So neither published rule was scored on a river this size.

**The script.** Its random draws run in species order, and species with counts only draw none, so species added after steelhead
leave the committed rows alone (the review ran it: all 100 rows of the first three species came back the same, with 4 resamples).
It stops without `fdis_catch_age.csv`, which the published evidence folder does not hold; `knowledge/fdis/v3` publishes that
table. PR #559 adds an argument to `.tune_population()` and leaves its default as it is.

## Analysis specification (fixed 2026-12-30, before the script was changed)

Seen before this was written: every count above. The plan review also saw how many bull trout visits and streams a ratio would
rest on, and no ratio. There is none in this specification, so nothing here is a test that could be fitted to a result; it says how
the counts will be described.

- **Population, river size and response:** #549's, unchanged
  (`planning/archive/2026-12-issue-301-large-river-flow-limits/findings.md`, "Analysis specification").
- **Classes.** Cutthroat: up to 1, 1–10, 10–30, 30–40, 40–80, over 80. Bull trout: up to 1, 1–10, 10–30, 30–100, 100–200, over 200.
- **Fish size** is shown as under 70 mm, 70 to 149 mm and longer, never as one "young" class: resident cutthroat and bull trout can
  mature small, and no source for a size is held here. Fish under 70 mm are called young of the year only if a source supports it.
- **How the counts will be read, set now.**
  - *The map's rivers.* For each, what was caught, on how many visits, and how long the fish were. One river answers for itself.
  - *`link`'s 40 m³/s for cutthroat.* The page says: use above 40 is shown on the Elk River; for other rivers the records do not
    say, since most of the empty visits are in groups where these records never show cutthroat; and #549's test for clearing a limit
    (10 visits, 5 streams, 3 groups) is not met. It prints that #549's rule, read literally, would say *against* (39 empty visits
    in 4 groups that catch cutthroat, 19 of them on the Elk), and why that reading fails on a river where a third of visits caught
    them. It names the 203 Kettle visits left out. The recommendation is that a limit of 40 is contradicted on the Elk and
    untested elsewhere; whether to open it is `link`'s decision.
  - *Bull trout.* No limit is judged. The page says where they were caught above 100 m³/s, and that this is nearly all the Iskut.

## Results, 2026-12-30

- **Counts** (`data/large_river_use.csv`, log `scripts/logs/habitat/20261230_large_river_use.txt`): the 100 chinook, coho and
  steelhead rows equal the committed ones in every column. A base-R recount that uses none of the script's functions gave every
  cutthroat and bull trout class count, regulated and not, and the Elk group's rivers with their fish sizes. Two runs gave the same
  table and log.
- **Few places.** 21 of the 28 Elk visits above 40 m³/s are on one kilometre (km 23), from five years; the rest are at km 26, 50 to
  51 and 90. The nine catches are at four of those places (km 23, 26, 50, 90). Seen after the specification was fixed, so it is
  reported as a limit on the reading, not as a test.
- **Province's records** (log `20261230_large_river_records.txt`): every earlier figure for the four species on the Bulkley and
  Morice came back. On the Elk above 40 m³/s 14 records name young cutthroat, 13 of them from fish salvages. 11 of the 14 are in Elko Dam's pond, and the other 3 are visits the counts already hold or leave out for their area. No bull trout record on
  the four rivers names a life stage.
- **Report search.** Five stores at the bucket's md5s, by ranked search and by a scan of every chunk naming one of the six rivers,
  one of the species and a young stage: `westslope_cutthroat` 117 chunks, `bull_trout` 98, `habitat_modelling` 246, `pine` 1,
  `fraser` 32. Used, each read on its PDF page: Elk River Alliance 2020 p. 57 (side channel near Fernie, 62 m from a main-stem
  segment of 48 m³/s), Cope et al. 2016 p. 235, Cope and Morris 2001 p. 22 (cutthroat length at age, Wigwam River), McPhail and Baxter
  1996 pp. 22 and 24, Bustard and Schell 2002 p. 128, Hagen 2008 p. 38. Nothing on young of either species in the Pine, Fraser or
  Bridge main stems. Ford et al. 1995 p. 146 calls the Elk "the primary rearing area" of bull trout, but of adults, so it is not used.

## What code-check round 1 changed, 2026-12-30

- **Elko Dam.** The 21 Elk visits at km 23 are in the pond above it; the Province's records at the same measures name the dam's
  salvages. On the open river the evidence is 7 visits, 4 with cutthroat, at three places.
- **Visits with no fished area.** The exploration's "Pine 26 (1)" missed them: with them the Pine is 11 catches in 50 visits above
  10 m³/s (20 in 81 once round 3 added the visits the evidence build drops). A rate needs an area and a catch does not, so the log and the page list them beside the counts.
- **Bull trout catches count Dolly Varden** where `link` pools them: 270 of 855 up to 1 m³/s, none above 100.
- **The Elk's lowest 5.7 km** is a connector inside the reservoir on the Kootenay's flow; it is out of the records log.
- **Three groups "never" showing cutthroat** hold 8 counted-population catches above natural barriers and none below one; two visits dropped for distance caught them below.

## What code-check round 3 changed, 2026-12-30

- **The evidence build drops visits with neither an area nor a time,** so no table made from it can speak for "all visits". The log now
  takes every visit the export places on the map's rivers above 10 m³/s from `build/sites.rds`, gives each one reason, and stops on one
  with none: 374 visits, 211 counted for bull trout and 51 for cutthroat. The page's two river tables are that accounting.
- 66 of the 374 take the flow of the nearest evidence visit on the river, up to 82 km away, so those rows give no flow class.
- 54 placed visits have no kept visit on their river to borrow a flow from: 49 on unnamed lines and 2 on the Nanika, which carries about 30 m³/s.

## Issue context

**If we do it:** the tuned fish habitat definitions for bull trout, chinook, coho, grayling, sockeye, steelhead and westslope cutthroat are drawn on the network link draws, as GeoParquet and PMTiles that a review map reads, first for a few target watershed groups. We can explore them, show them to the people we work with, and learn from what they see. Each species and stage says whether its rule was tuned on fish records or is still link's `default`, and why. When we judge the outputs ready, they are drawn province-wide and a fixed version is released. **If we never do:** the tuned definitions stay in this repo's tables and articles, viewing the habitat they draw needs QGIS, a database and a clone, and errors in them surface only when someone happens to look.

Umbrella for the work. Each member is one piece, planned and run to its PR on its own; this issue holds the order and closes when the last member does. It folds in #220 (fish records, then thresholds, then grades), whose order it keeps.

## Roadmap

1. **Publish for review, on target watershed groups.** The fish records and the thresholds publish as public, versioned sets, as they do now: they are small, and link reads the thresholds by version. The habitat layers and the grades are drawn for a few target groups first, MORR, BULK, PINE and SETN (Morice, Bulkley, Pine, Seton; chosen 2026-12-24, see "Decided (2026-12-24)"), and since 2026-12-29 ELKR (Elk River), because we can only look at so much at once, and producing and storing province-wide layers for every review round is more than review needs. They are written to a working path each build overwrites; the bucket keeps a replaced copy for 30 days (NewGraphEnvironment/link#334), so a recent mistake can still be recovered.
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

Read from the thresholds link's review build logs (config `default_tuned_review`, run `20261229_065028-3e7a75b1` of 2026-12-29). The review map says this for each key, beside its status; #302's key table carries it.

| key | drawn | how it differs from the published rule |
|---|---|---|
| bull trout rearing | the published rule | - |
| bull trout spawning | part | sizes streams by flow (at least 0.041 m³/s), not width; stops at 5.49 %, not 25 % |
| chinook rearing | the published rule | - |
| coho rearing | the published rule | - |
| steelhead rearing | the published rule | - |
| westslope cutthroat rearing | the published rule, for review only (six groups, too few to trust) | - |
| grayling rearing | link's `default` thresholds | sizes streams by flow (at least 0.021 m³/s), not width |

Until 2026-12-28 link stopped chinook, coho and steelhead rearing at 100, 40 and 60 m³/s, limits of its own from no fish record. They are cleared (NewGraphEnvironment/link#690, decided 2026-12-28), and the build, grades, GeoParquet and tiles are made again. Drawn rearing over the four groups rises from 3,465 to 3,720 km for chinook, 4,370 to 4,735 for coho and 3,646 to 4,008 for steelhead, on the Bulkley, lower Morice (coho and steelhead), Fraser and Bridge rivers; no grade changes. Rearing drawn on a large river is the whole channel line, and most of the Bridge's added km lie below Terzaghi Dam, where the real flow is not the natural flow the build reads. What the records show on such rivers (#549, `research/large_rivers.md`): chinook were caught on 61 of 172 visits to unregulated rivers above their old limit and coho on 95 of 224, and no comparison shows clearly less use than on smaller rivers of the same groups, so the records support clearing both. Steelhead were caught on none of 177, which does not settle it; two reports describe young steelhead rearing in the Bulkley and Morice main stems. The visits sample river margins, not the whole channel. `research/review_grades.md` points at this finding since PR #552 merged (v0.23.7). `link`'s map text says so since the tiles of 2026-12-29.

link's `default` sizes these groups by channel width and the tuned build sizes them by flow, so the lines drawn for a key on `default`'s thresholds (grayling rearing, sockeye spawning, and the spawning of chinook, coho, grayling and steelhead) are not exactly the lines `default` itself draws. Coho rearing has a tuned rule and no grade: its curve predicts held-out groups no better than no rule, so its grades are withheld. Westslope cutthroat has no lines in the first four groups, where link does not model it. In the Elk River group its rearing rule draws 2,515 km beside `default`'s 2,049 (1,936 the same, 579 the rule alone, 114 `default` alone), most of the difference on slopes over 8.49 %. Its grades are withheld for the same reason as coho's. Its spawning has no tuned rule, and the two sides differ there only because one sizes streams by flow and the other by width.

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
| NewGraphEnvironment/link#694 | PMTiles of that GeoParquet for the target groups, with each segment's grade and what its rule is. Built and uploaded 2026-12-28 to the private `s3://fresh-bc/habitat/review_tiles/`, which each build replaces: `review.pmtiles` (65.8 MB, zooms 5 to 14), `keys.json` and `receipt.json`. One layer, `habitat_review`, a feature per segment; columns are `<species>_access` and `<species>_<stage>_<column>` in lower case (`bt_rear_habitat_tuned`, `ch_rear_grade_class`), a blank left absent. `keys.json` carries, per key, its column prefix, status and what is drawn of its rule in words, and the limits a map says beside the grades. Contract: link's `inst/extdata/review_tiles_v1.yaml`; look a segment up at zoom 14, the only one that holds them all. Done in NewGraphEnvironment/link#698 (link 0.119.0), closed the same day | NewGraphEnvironment/link#332 merged |
| NewGraphEnvironment/link#690 | Remove the upper flow limits no fish record set from chinook, coho and steelhead rearing, then make the build, the grades, the GeoParquet and the tiles again. All four are rebuilt and uploaded in place of the first ones 2026-12-28, and `keys.json` carries a fourth limit, on large rivers. Done in NewGraphEnvironment/link#699 (link 0.120.0), closed the same day; the grades page merged as PR #550 (v0.23.6) | NewGraphEnvironment/link#694 merged |
| #549 | What our fish records show for chinook, coho and steelhead above the upper flow limits NewGraphEnvironment/link#690 clears: counts by river size, large rivers against smaller ones, and what is recorded on the Bulkley and Morice main stems. It says what the map can tell a reader about those rivers; the rebuild did not wait on it. Done in PR #552 (v0.23.7), closed 2026-12-28: the records support having cleared the chinook and coho limits and do not settle steelhead (`research/large_rivers.md`) | - |
| NewGraphEnvironment/link#700 | Add the Elk River to the habitat review groups, so westslope cutthroat's tuned rule can be seen beside `default`. Built, exported and published 2026-12-29 for the five groups (run `20261229_065028-3e7a75b1`), in place of the last set and tiles; the first four groups' rows are unchanged. The rule lives in a config of its own, `default_tuned_review`, which only the review map reads, so `default_tuned` and `default_tuned_parent` keep their values. `keys.json` names that config, gives westslope cutthroat its columns and carries seven limits. Done in NewGraphEnvironment/link#701 (link 0.121.0), closed the same day; the grades page is PR #556 | - |
| NewGraphEnvironment/link#335 | PMTiles of the GeoParquet, per build, to the same working path. Closed 2026-12-01 (NewGraphEnvironment/link#559) with what it delivered: one province-wide PMTiles file per config, built from the published parts, before the habitat export it waited on; the grade-bearing target-group tiles are NewGraphEnvironment/link#694 | - |
| NewGraphEnvironment/link#490 | Stage 3: province-wide `default_parent` build: link's full network, read through the minimal network's slope. Run in link's backlog move 17 (NewGraphEnvironment/link#502) | owner |
| #303 | Stage 3: `0310` and `DEV=1 0320` on link's new provincial builds; each key's pick beside the published one, so the release is drawn from picks read on the build that draws it. A retune or promotion is on Al's word | NewGraphEnvironment/link#490 merged |
| #557 | Say what six watershed groups do and do not show for westslope cutthroat rearing | - |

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

## Decided (2026-12-28)

- **Every species with a tuned rule gets an area that holds it, with the tuned rule drawn beside link's `default`.** That comparison is what the map is for; species with no tuned rule are not added. Westslope cutthroat's rearing rule is the one with nowhere to look: it is in none of the first four groups, and link's tuned build keeps `default` for it because the rule is underpowered. ELKR (Elk River) joins the groups and the rule is drawn there for review, with its status beside it: NewGraphEnvironment/link#700. Drawing it for review does not adopt it.
- **The map links to the articles** on how the tuning works and what it found (`tuning-method`, `tuning-stream-splits`, `tuning-outcomes`, `tuning-chinook-rearing`), and each species and stage links to its own part of `tuning-outcomes`.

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

### Open at park, 2026-12-28

1. **Should we check fish records from big rivers before deciding whether the map leaves those rivers out?** The review map is set to show no chinook, coho or steelhead rearing on the Bulkley River, and none for coho or steelhead on the lower Morice. That comes from upper river-size limits taken from one published report, not from our fish records.
   - (a) Recommended: check first. You get a short page with a recommendation per species. Nothing published changes, and the map's tiles are not held up. A first count, mostly on the Lower Iskut and Kitlope, found coho on 97 of 226 visits, chinook on 63 of 174 and steelhead on none of 179. Almost none of those visits were on the Bulkley or Morice, so the page also lists what is recorded there. It may not settle steelhead.
   - (b) skip it. This session does nothing more here, and the limits are kept or removed without these counts. If they are removed after people have seen the map, they are shown a second version.
   If not answered: we check first, as (a).

### Answered at the plan gate, 2026-12-28

- 1 Should we check fish records from big: a (check first. You get a short page with a recommendation per species. Nothing published changes, and the map's tiles are not held up. A first count, mostly on the Lower Iskut and Kitlope, found coho on 97 of 226 visits, chinook on 63 of 174 and steelhead on none of 179. Almost none of those visits were on the Bulkley or Morice, so the page also lists what is recorded there. It may not settle steelhead.)
