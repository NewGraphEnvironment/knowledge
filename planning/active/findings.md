# Findings — Tune the habitat definitions and review them on a map (#301)

## Issue context

Other repositories' issue references are written as words here (`link` issue N).

**If we do it:** the tuned fish habitat definitions for bull trout, chinook, coho, grayling, sockeye and westslope cutthroat are drawn on the network link draws, as GeoParquet and PMTiles that a review map reads, first for a few target watershed groups. We can explore them, show them to the people we work with, and learn from what they see. Each species and stage says whether its rule was tuned on fish records or is still link's `default`, and why. When we judge the outputs ready, they are drawn province-wide and a fixed version is released. **If we never do:** the tuned definitions stay in this repo's tables and articles, viewing the habitat they draw needs QGIS, a database and a clone, and errors in them surface only when someone happens to look.

Umbrella for the work. Each member is one piece, planned and run to its PR on its own; this issue holds the order and closes when the last member does. It folds in #220 (fish records, then thresholds, then grades), whose order it keeps.

## Roadmap

1. **Publish for review, on target watershed groups.** The fish records and the thresholds publish as public, versioned sets, as they do now: they are small, and link reads the thresholds by version. The habitat layers and the grades are drawn for a few target groups first, chosen when that member is reached, because we can only look at so much at once, and producing and storing province-wide layers for every review round is more than review needs. They are written to a working path each build overwrites; the bucket keeps a replaced copy for 30 days (`link` issue 334), so a recent mistake can still be recovered.
2. **Review.** A review map reads the layers, for us and for the people we share it with. What we and they notice (errors, omissions, oversights) is weighed, filed as issues where it holds up and retuned where needed, and each new build publishes over the working path. The target groups can change or grow as the work asks. The open tuning work lands here as new versions, not as gates on the first map: grayling's baseline (#280, #281), westslope cutthroat (`link` issue 322, inside `link` issue 480), and the baseline review (#139).
3. **Release, when we judge the outputs ready.** The definitions drawn province-wide, the grades published as a versioned set, and a fixed copy of the layers kept at a versioned path outside the 30-day cycle. The call is ours, on the evidence and our professional judgment; review informs it and does not hold it.

## What is published

The six species, from the promoted run (`20261103_0838`, link's minimal network, promoted 2026-11-13 in #120), as `data/thresholds.csv` holds them:

| species | rearing | spawning |
|---|---|---|
| bull trout (BT) | tuned: MAD ≥ 0.35 m³/s, gradient ≤ 10.49 % | tuned: width ≥ 2 m, gradient ≤ 25 %, near-river exception 1 m³/s within 500 m |
| chinook (CH) | tuned: MAD ≥ 0.75 m³/s, gradient ≤ 9 %, 3 m³/s within 1,000 m | no response: link's `default` |
| coho (CO) | tuned: MAD ≥ 0.1 m³/s, gradient ≤ 5.49 %, 3 m³/s within 2,000 m | no response: link's `default` |
| grayling (GR) | tuned: width ≥ 1.5 m, gradient ≤ 5.49 % | no response: link's `default` |
| sockeye (SK) | no stream rule (lake rearing): link's `default` | no response: link's `default` |
| westslope cutthroat (WCT) | underpowered (6 groups): link's `default` | no response: link's `default` |

So 5 of the 12 species × stage keys carry a tuned rule. Electrofishing does not sample spawning, so spawning is tuned for bull trout only.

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
| #219 | `0325` names the minimal network and publishes the thresholds alone; then upload `knowledge/fdis/v3` and `knowledge/thresholds/v1`, each on Al's word. Code merged in PR #319; `knowledge/thresholds/v1` uploaded 2026-12-04 and checked against its manifest; `knowledge/fdis/v3` remains (16 tables since PR #336), and waits on #365 | #365 merged |
| #339 | The archive's batch of 2026-11-29 stores the `fdis_sites.csv` with #231's site span (`081ef5be…`), and #219 records a fresh `PULL=TRUE` restore that gave it (2026-12-04); every ask met; closes with the 2026-12-04 backlog pass's PR, on the owner's word | - |
| #365 | `0299` publishes v3 from the restored published evidence: names a build from before receipts by its visit tables' md5s, the run archive stores `bcfishobs_fdis_match` and `access_check`, and #219's recipe runs `0290`, `0294` and `0296` | - |
| #276 | Score bcfishpass's example parameter sets on chinook, so the review can say how the tuned rule compares. Done in PR #325 (knowledge 0.7.0): every set trails the tuned chinook rearing rule, 210 to 262 units of held-out deviance behind the best, at about link's `default`; spawning was scored in #323 (PR #362, knowledge 0.10.0) against bcfishpass's known spawning reaches (`research/parameter_sets.md`, "Spawning") | - |
| `link` issue 480 | `default_tuned` reads `knowledge/thresholds/v1` (`link` issues 346, 322 for WCT and 343 for GR) | #219 merged; owner: #139's decision of which method sets link's flow numbers |
| `link` issue 540 | Build `default_tuned`'s thresholds on the parent gradient for the target groups (chosen when reached), with the full and minimal builds, downstream groups and `streams_parent` those groups need, and its habitat export. link's runs at the current version stop at recompute today (`link` issue 531) | `link` issue 480 merged; `link` issue 531 merged |
| #302 | Regrade every key on the tuned build for the target groups, written to a private path link's GeoParquet reads, not to `knowledge/` | `link` issue 540 merged |
| `link` issue 332 | The habitat GeoParquet for the target groups: link's export cut from the Freshwater Atlas at its measures, with the thresholds' status and the grades, to a private working path each build overwrites | #302 merged |
| `link` issue 335 | PMTiles of the GeoParquet, per build, to the same working path | `link` issue 332 merged |
| `link` issue 490 | Stage 3: province-wide `default_parent` build: link's full network, read through the minimal network's slope. Run in link's backlog move 17 (`link` issue 502) | - |
| #303 | Stage 3: `0310` and `DEV=1 0320` on link's new provincial builds; each key's pick beside the published one, so the release is drawn from picks read on the build that draws it. A retune or promotion is on Al's word | `link` issue 490 merged |

Rows 1 and 2 do not wait on each other. `link` issue 490 runs on link's own backlog whenever it is reached; the review does not wait on it.

## To file when reached

- Stage 3, the release: the tuned build and regrade province-wide, `knowledge/habitat_grade/v1`, the GeoParquet and PMTiles at a versioned path outside the 30-day cycle, what "ready" means (the issues we choose to settle first, the rest deferred by name), and whether the release gets a DOI.

## Decided (2026-11-29)

- **Publish, then release.** The work publishes for review first; a release follows when we judge the outputs ready.
- **Target watershed groups first.** Review starts on a few groups, chosen when the tuned build is reached; province-wide layers wait for the release.
- **Link's network draws the layers:** `default_tuned`'s thresholds on the parent gradient. It keeps #220's order: grades only once they sit on the network link draws.
- **link writes the GeoParquet and the PMTiles** (`link` issue 332, `link` issue 335). Habitat and segments are link's to publish (decided in `floodplains` issue 123), and one writer keeps one contract.
- **Grayling publishes on its current pick**, and a new version follows #280.
- **The seven keys with no tuned rule show on the review map** as link's `default`, each labelled with its status (underpowered, no response, no stream rule): review is where a reader says whether a `default` is good enough.
- **PMTiles for the web map, GeoParquet for the data.** PMTiles serves every zoom from one file in the bucket by HTTP range requests: no server, a viewer fetches only the tiles in view, and a private file is read through signed URLs. gq's `gq_mapgl_style()` turns the style registry into MapLibre paint, so the map draws in the same styles as QGIS. Measured 2026-11-28 on chinook rearing's segments where the tuned or the `default` rule draws rearing (410,012 segments in 125 groups, full-resolution lines, 12 columns, GDAL 3.13, from the #92-era comparison GeoPackage):

  | format | size | write | to draw one group (BULK) | to draw the province |
  |---|---|---|---|---|
  | GeoPackage (source) | 184 MB | | | |
  | GeoParquet (ZSTD, bbox column, sorted by group) | 74 MB | 3 s | a reader prunes row groups by group; a browser needs DuckDB-Wasm | the whole file: no generalised geometry |
  | FlatGeobuf (spatial index) | 176 MB | 1 s | about 7.9 MB fetched by range request | the whole file: no overviews |
  | PMTiles, zoom 5 to 13, all 12 columns | 205 MB | 247 s | a few tiles per view | a few tiles per view |
  | PMTiles, zoom 5 to 12, 3 columns | 74 MB | 114 s | a few tiles per view | a few tiles per view |

  A QGIS tile server was set aside: our QGIS Server web map measured 9.0 s for one whole-watershed GetMap of its heaviest theme (2026-11-28), and it needs a host running. GDAL warned that some low-zoom tiles passed 500 kB and were drawn at lower resolution; on target groups the tiles are far smaller, and tippecanoe's feature dropping is the answer if it shows province-wide.

## Not here

- The review map's hosting for the people we work with, and how their comments are collected: shared infrastructure for review across our work (floodplains, study designs and others), tracked outside this repo.
- Retuning and promotion stay with the tuning and the backlog; the baseline review is #139's track.










## Phase 1 measurements (2026-12-23)

- #301's answer line "1 link?s PMTiles member closed on: a" is decision 1, option (a); the "?" is an apostrophe lost in
  transit. Recorded under the plan's decisions.
- Bucket: an unsigned GET of `knowledge/fdis/v3/manifest.json` answered 403, and v2's answered 200, so no v3 is there.
- crate 0.26.0 was already installed; its NEWS since 0.25.0 adds one optional column to link's habitat segment schema
  and nothing to the receipt. `test-receipt.R` with `NOT_CRAN=true`: 0 failed, 0 errors, 0 skipped.
- Database: the default database holds `fresh_default_minimal` with 4,987,761 segments, run `20261102_203300-60ab009d`,
  and wet's 2026-10-24 historical load; one active session (the probe's own).
- Run worktree detached at `origin/main` `12f0bc26`. `PULL=TRUE 0336` restored or kept 30 files. md5s:
  `visits_link` `c746c582…`, `visits_species` `6a2e28f1…`, `walks` `2e0f0f41…` (each grade record's `evidence_md5`),
  `fdis_sites.csv` `081ef5be…`, `bcfishobs_fdis_match.csv` `e39563a1…`, `access_check.csv` `29371f22…`,
  `fish.rds` `8cf27351…`.
- `PLACE=FALSE 0230`: the 26 extract files match `MANIFEST.md5`; 61,388 passes, 73,567 pass × species rows; `fish.rds`
  kept (contents equal). `ONLY=passes 0240` wrote the four pass and age CSVs only.
- `0290`, `0294` and `0296` ran clean; their ledgers (`scripts/logs/habitat/20261223_*_build_ledger.csv`) are
  byte-identical to the 2026-12-05 run's (`command cmp`), including `0294`'s 132 ambiguous placements.
